"""Mechanisms and books for the integrated Observatory areas."""

from itertools import permutations
from math import cos, sin, pi, tau
import re
import unicodedata

from art import BLUE, BRASS, DARK, GILT, STONE, TRIM, Mesh
from aurora import TYPE, Record, bite, dword, flt, integer, loc, ref, string
from module_io import append, edit, put, table, table_data
from plan import ZONES
from pracovna import erase, local_fields
from workart import LAB_MIRROR, LAB_SCREEN, LAB_SOURCE, PALE, RAY_AMBER, RAY_BLUE
from world import Area, variables

LEVER_POSITIONS = (
    ("Paprsková chodba", 45.45, 17.36, 0),
    ("Stará filtrovna", 52.61, 36.51, 270),
    ("Archiv", 25.28, 47.71, 0),
)
OPTICS_PAIRS = tuple(permutations(range(1, 6), 2))
BOOKS = (
    ("camp", (6, 2, 7)),
    ("halls", (19, 2, 6)),
    ("return", (29, 4, 8)),
    ("optic", (10, 5, 2)),
    ("dome", (13, 1, 3)),
    ("steps", (21, 2, 9)),
    ("gate", (34, 1, 4)),
    ("study", (25, 1, 5)),
    ("top", (17, 4, 1)),
)
GATE_BOOK_CLUES = {
    "camp": ("dvojice raznic", "pečeť do západního sloupu"),
    "steps": ("clona nad levou pečetí", "levá sousední pečeť", "pravá sousední pečeť"),
    "gate": ("clona s otiskem", "clona východně od otisku"),
}
SAFE_PASSWORDS = (
    "Souhvězdí", "Večernice", "Hvězdopis", "Rozednění",
    "Srpek noci", "Záře hvězd", "Druhé nebe", "Zlatý svit",
    "Stín clony", "Hvězdárna", "Pečeť nebe", "Nebe v mlze",
)
# Offsets to the tabletop in furniture-local coordinates. The study uses its desk drawer.
BOOK_SURFACES = {
    "camp": ("Stůl výpravy pod zadní stěnou", -.25, 0., .90),
    "halls": ("Pult služby a kniha střídání", .20, -.37, .88),
    "return": ("Pult optika v západním výklenku", -.42, -.28, .90),
    "optic": ("Pult optika v západním výklenku", .42, -.28, .90),
    "dome": ("Pozorovací stolec s deníkem", -.11, -.29, .88),
    "steps": ("Stůl obsluhy prvního schodiště", -.20, -.06, .90),
    "gate": ("Přijímací místo písaře pečetí", -.30, -.63, .88),
    "top": ("Zápisový stůl stráže pod schody", -.26, -.05, .90),
}
SAFE_INSCRIPTION = (
    "Na mosazné liště jsou iniciály S. V. a několik řádků.\n\n"
    "Můj deník z Kopule začíná slovy Za druhé noci měření. "
    "Od těch slov se počítá. První číslo dojde ke slovu, druhé k písmenu v něm "
    "a poslední mu najde místo v hesle. Seber všech devět trojic z téže výpravy. "
    "Devět písmen můžeš zapsat bez mezer a háčků.\n\nS. V."
)


def five_mark_console():
    mesh = Mesh()
    mesh.disc(DARK, (0, 0, 0), (0, 0, .18), .77, sides=10)
    mesh.tube(STONE, (0, 0, .18), (0, 0, .94), .47, .37, sides=10)
    mesh.disc(TRIM, (0, 0, .92), (0, 0, 1.10), .64)
    mesh.tube(BRASS, (0, 0, 1.11), (0, 0, 1.26), .58, .45, sides=18)
    mesh.ring(GILT, .49, .048, 1.27)
    mesh.disc(DARK, (0, 0, 1.258), (0, 0, 1.274), .475, sides=24)
    for mark in range(5):
        angle = pi / 2 + mark * tau / 5
        length = .35 if mark == 0 else .40
        mesh.trace(GILT, (length * cos(angle), length * sin(angle), 1.28),
                   (.48 * cos(angle), .48 * sin(angle), 1.28), .051)
    mesh.disc(BLUE, (0, 0, 1.25), (0, 0, 1.33), .17)
    return mesh


def optical_trace(west, east, source=LAB_SOURCE):
    mesh = Mesh()
    x, y = source
    mx, my = LAB_MIRROR
    sx, sy = LAB_SCREEN
    mirror = (mx - x, my - y, 1.72)
    screen = (sx - x, sy - y - .18, 1.76)
    mesh.tube(RAY_AMBER, (-.52, .224, 1.51), mirror, .025, .04, sides=8, open_ends=True)
    mesh.tube(RAY_BLUE, mirror, screen, .039, .023, sides=8, open_ends=True)
    # Reflected readings appear on the opposite side of the glass.
    for offset, count, material in ((-.37, east, PALE), (.37, west, GILT)):
        for mark in range(count):
            tick = screen[0] + offset + .119 * (mark - (count - 1) / 2)
            mesh.tube(material, (tick, screen[1] - .018, 1.46),
                      (tick, screen[1] - .018, 1.93), .030, sides=6)
    return mesh


def lever_plate():
    mesh = Mesh()
    mesh.box(DARK, 0, 0, 1.02, .47, .119, .68)
    mesh.box(BRASS, 0, -.055, 1.07, .40, .068, .58)
    mesh.box(DARK, 0, -.091, 1.16, .135, .033, .41)
    for x in (-.145, .145):
        for z in (1.13, 1.58):
            mesh.disc(GILT, (x, -.084, z), (x, -.114, z), .036, sides=8)
    return mesh


def lever_arm(isolated):
    mesh = Mesh()
    hinge = (0., -.128, 1.34)
    grip = (0., -.32, 1.13 if isolated else 1.58)
    mesh.tube(BRASS, hinge, grip, .040, .030, sides=10)
    mesh.disc(GILT if isolated else DARK, (-.119, grip[1], grip[2]),
              (.119, grip[1], grip[2]), .071, sides=12)
    return mesh


def assets_and_blueprints(resources, assets, inherited_looks):
    columns, rows = table(assets["placeables.2da"])
    next_appearance = max(rows) + 1
    new_looks = {}
    traces = {f"hvd_lab_trace{west}{east}": optical_trace(west, east) for west, east in OPTICS_PAIRS}
    parts = {
        "kxh_lever_plate": lever_plate(),
        "kxh_lever_up": lever_arm(False),
        "kxh_lever_down": lever_arm(True),
    }
    for name, mesh in (traces | parts).items():
        assets[f"{name}.mdl"] = mesh.mdl(name)
        appearance = inherited_looks.get(name)
        if appearance is None:
            appearance = next_appearance
            next_appearance += 1
            rows[appearance] = f"{name} 8932 {name} **** **** **** **** 0 1 0 **** **** 1"
        new_looks[name] = appearance
        if name != "kxh_lever_plate" and (name, TYPE["utp"]) not in resources:
            template = edit(resources, "hvd_lab_trace12", "utp")
            template.fields.update(Tag=string(name), TemplateResRef=ref(name),
                                   Appearance=dword(appearance), LocName=loc(""))
            put(resources, name, "utp", template)
    assets["hvd_console.mdl"] = five_mark_console().mdl("hvd_console")
    assets["placeables.2da"] = table_data(columns, rows)
    return new_looks


def safe_password(text):
    letters = unicodedata.normalize("NFD", text.upper())
    return "".join(char for char in letters if not (char.isspace() or unicodedata.combining(char)))


def safe_codes(words):
    passwords = tuple(map(safe_password, SAFE_PASSWORDS))
    if not 1 <= len(passwords) <= 25 or len(set(passwords)) != len(passwords):
        raise ValueError("The safe needs a pool of 1–25 distinct passwords")
    if any(not re.fullmatch(r"[A-Z]{9}", word) for word in passwords):
        raise ValueError("Each safe password must normalize to nine letters")

    positions = {}
    for word, text in enumerate(words, 1):
        for letter, char in enumerate(text, 1):
            positions.setdefault(safe_password(char), []).append((word, letter))
    codes = {"kxh_safe_count": len(passwords)}
    for variant, password in enumerate(passwords, 1):
        codes[f"kxh_safe_word_{variant}"] = password
        used = set()
        for kind, (_, _, slot) in BOOKS:
            char = password[slot - 1]
            available = [point for point in positions.get(char, ()) if point not in used]
            if not available:
                raise ValueError(f"The diary opening lacks a letter {char} for {SAFE_PASSWORDS[variant - 1]}")
            early = [point for point in available if point[0] <= 34] or available
            word, letter = early[(variant - 1) % len(early)]
            used.add((word, letter))
            codes[f"kxh_safe_mark_{variant}_hvd_book_{kind}"] = f"{word}-{letter}-{slot}"
    return codes


def install_books(resources, draft):
    text = draft.read_text(encoding="utf-8").split("\nAUTORSKÝ KLÍČ KE STOPÁM\n")[0]
    sections = re.split(r"(?m)^(\d\d)  [^\n]+\n", text)[1:]
    expected_numbers = [f"{number:02}" for number in range(1, len(BOOKS) + 2)]
    if sections[::2] != expected_numbers:
        raise ValueError("Number the nine books and the test sheet from 01 through 10 in order")
    pages = [section.split("\n\n", 1)[1].strip() for section in sections[1::2]]
    diary = pages[4]
    if not diary.startswith("Za druhé noci měření"):
        raise ValueError("The diary opening carries the safe cipher")
    words = re.findall(r"[^\W\d_]+", diary.split("\n\n", 1)[0])
    for (kind, (word, letter, slot)), page in zip(BOOKS, pages):
        clues = re.findall(r"\{([^{}]+)\}", page)
        if sorted(clues) != sorted(GATE_BOOK_CLUES.get(kind, ())):
            raise ValueError(f"Unexpected gate clue markers in the {kind} book")
        if kind != "dome":
            page = "[Opis ze svazku správkyně clon]\n\n" + page
        book_id = "hvd_book_" + kind
        book = edit(resources, book_id, "uti")
        description = loc(page + f"\n\nS. V. · {word}-{letter}-{slot}")
        book.fields.update(Description=description, DescIdentified=description)
        put(resources, book_id, "uti", book)
    return safe_codes(words)


def install_book_displays(resources, assets):
    columns, rows = table(assets["placeables.2da"])
    display_count = 0
    for zone in ZONES:
        key = "hvd_" + zone
        git = edit(resources, key, "git")
        placed = git.value("Placeable List")
        scene = Area(key, "", "", 0, 0, [], "")
        for spot in git.value("WaypointList"):
            if spot.value("Tag") != "hvd_find":
                continue
            settings = local_fields(spot)
            resource = settings["find"].value("Value")
            suffix = resource.removeprefix("hvd_book_")
            if suffix not in BOOK_SURFACES:
                continue
            furniture, dx, dy, height = BOOK_SURFACES[suffix]
            support = next(prop for prop in placed if
                           prop.value("LocName", (0, {}))[1].get(0) == furniture.encode("cp1250"))
            angle = support.value("Bearing")
            x = support.value("X") + dx * cos(angle) - dy * sin(angle)
            y = support.value("Y") + dx * sin(angle) + dy * cos(angle)
            # The underside of the book model is 1.4 cm above its origin.
            z = support.value("Z") + height - .012
            tag = f"hvd_read_{suffix}"
            book = edit(resources, resource, "uti")
            model = f'it_book_{book.value("ModelPart1"):03d}'
            appearance = max(rows) + 1
            rows[appearance] = f"{tag} 8932 {model} **** **** **** **** 0 1 0 **** **** 1"
            scene.prop(appearance, "", x, y, z=z, bearing=angle * 180.0 / pi,
                       tag=tag, action="book", find=resource, clue=settings["clue"].value("Value"))
            display = scene.places[-1]
            display.fields.update(TemplateResRef=ref(tag), LocName=book.fields["LocalizedName"])
            template = {name: data for name, data in display.fields.items() if name not in ("X", "Y", "Z", "Bearing")}
            put(resources, tag, "utp", Record(PaletteID=bite(0), **template))
            spot.fields.update(XPosition=flt(x), YPosition=flt(y), ZPosition=flt(z),
                               XOrientation=flt(cos(angle)), YOrientation=flt(sin(angle)))
            spot.value("VarTable").extend(variables(hvd_book_display=tag)[1])
            display_count += 1
        if scene.places:
            put(resources, key, "git", git)
    if display_count != len(BOOK_SURFACES):
        raise ValueError(f"Expected {len(BOOK_SURFACES)} book displays, got {display_count}")
    assets["placeables.2da"] = table_data(columns, rows)


def strip_transition_labels(git, gic, sill_looks):
    props = git.value("Placeable List")
    comments = gic.value("Placeable List")
    for index in reversed(range(len(props))):
        if props[index].value("Appearance") in sill_looks:
            props.pop(index)
            comments.pop(index)
    for point in git.value("WaypointList"):
        if point.value("Tag") in {"hvd_route", "hvd_upper_note"}:
            point.fields.update(HasMapNote=bite(0), MapNoteEnabled=bite(0), MapNote=loc(""))
    for trigger in git.value("TriggerList"):
        if trigger.value("Tag").startswith("hvt_") or trigger.value("Tag") in {
            "kv_c_a", "kv_a_c", "kv_c_r", "kv_r_c",
        }:
            trigger.fields.update(Type=integer(0), Cursor=bite(0), LinkedToFlags=bite(0),
                                  LocalizedName=loc(""), TransitionDestin=loc(""))


def update_areas(resources, assets, inherited_looks, draft_path):
    looks = assets_and_blueprints(resources, assets, inherited_looks)
    codes = install_books(resources, draft_path)
    sill_looks = {index for name, index in inherited_looks.items() if name.startswith("hvd_sill")}
    if not sill_looks:
        raise ValueError("Missing Observatory threshold appearances")
    remove = {
        "camp": {"hvd_reset"}, "works": {"hvd_work_chime", "hvd_keycase"},
        "steps": {"hvd_steps_chime"}, "walks": {"hvd_walk_cache"},
        "gate": {"hvd_gate_rest_fire"},
    }
    for area in ("camp", "works", "steps", "walks", "gate", "halls", "dome", "study"):
        key = "hvd_" + area
        git, gic = (edit(resources, key, kind) for kind in ("git", "gic"))
        erase(git, gic, "Placeable List", remove.get(area, ()))
        by_tag = {prop.value("Tag"): prop for prop in git.value("Placeable List")}
        if area == "works":
            cache = by_tag["hvd_work_cache"]
            cache.fields.update(LocName=loc("Zásobní pouzdro brusírny"), Locked=bite(0),
                                KeyName=string(""), Lockable=bite(0), OpenLockDC=bite(0),
                                Description=loc("Dílenské zásoby v západním koutě brusírny."))
        elif area == "gate":
            erase(git, gic, "WaypointList", {"hvd_gate_rest"})
        elif area == "halls":
            hall = Area(key, "", "hvd_interior", 7, 6, [], "")
            for index, (name, x, y, bearing) in enumerate(LEVER_POSITIONS, 1):
                if not any(x0 < x < x1 and y0 < y < y1 for x0, y0, x1, y1 in ZONES["halls"].rooms):
                    raise ValueError(f"Service lever outside the corridor {name}")
                hall.prop(looks["kxh_lever_plate"], f"Páka odstávky · {name}", x, y, bearing=bearing,
                          tag=f"kxh_hall_lever{index}", action="hall_switch", control=index,
                          text="Ovládá tutéž větev jako její tlačítko v ohlašovně. Odstávka trvá jednu herní hodinu.", z=0.)
                hall.point(f"kxh_lever_home{index}", x, y, bearing + 90, z=0.)
            append(git, gic, "Placeable List", hall.places)
            append(git, gic, "WaypointList", hall.waypoints)
        elif area == "dome":
            by_tag["hvd_refractor"].fields["Description"] = loc(
                "Obě clony seřizují obraz v refraktoru. Zkušenost předchozí obsluhy zachycuje deník u západní stěny.")
        elif area == "study":
            safe = by_tag["hvd_study_cache"]
            safe.fields.update(LocName=loc("Sejf správkyně"), Description=loc(SAFE_INSCRIPTION),
                               Locked=bite(1), Lockable=bite(1), KeyRequired=bite(1),
                               OpenLockDC=bite(255), KeyName=string("kxh_safe_code"),
                               OnClick=ref("kxh_safe_open"))
            safe.fields.setdefault("VarTable", variables())[1].extend(variables(**codes)[1])
        for kind, data in (("git", git), ("gic", gic)):
            put(resources, key, kind, data)

    dungeon = {"hvd_" + name for name in ZONES} | {"hvd_service"}
    for key in sorted(dungeon):
        git, gic = (edit(resources, key, kind) for kind in ("git", "gic"))
        strip_transition_labels(git, gic, sill_looks)
        put(resources, key, "git", git)
        put(resources, key, "gic", gic)
    workkey = edit(resources, "hvd_workkey", "uti")
    description = loc(
        "Klíč správkyně odemkne oboje dveře pracovny a odpojí pasti v přilehlé chodbě. "
        "Otevře také skalní západku ve spáře na Výstupové římse.")
    workkey.fields.update(Description=description, DescIdentified=description)
    put(resources, "hvd_workkey", "uti", workkey)
    install_book_displays(resources, assets)

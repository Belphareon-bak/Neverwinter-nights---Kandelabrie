"""Draw the current standalone Observatory, its actual thresholds and books."""

from argparse import ArgumentParser
from dataclasses import replace
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

from reportlab.lib.colors import HexColor
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas

from aurora import TYPE, erf_index, gff_decode
from flights import deck_bounds
from mechanismy import BOOKS
from plan import (JOINS, SKY_DECKS, TEMPLE_EAVES, TILE, TOP_COLUMNS, WORK_YARD_WALLS,
                  ZONES as BUILD_ZONES, bank_outline)
from pracovna import ROOMS
from scree import terrain
from temple import PLINTH_WIDTH

PAPER = "#f5f2eb"
INK = "#24323e"
MUTED = "#4a5966"
GRID = "#babec3"
FRAME = "#7d8591"
DOOR = "#236367"
LOCK = "#97552a"
SECRET = "#3b6a54"
BOOK = "#73345b"
PATROL = "#9c5522"
WALL = "#858591"
FLOORS = {
    "camp": "#d9e3e3", "rim": "#d9e3e3", "halls": "#e7ddc9", "works": "#d3dfdf",
    "dome": "#e7ddc9", "steps": "#dcd8eb", "walks": "#d7ddea", "gate": "#dfd9e9",
    "top": "#e2dce8", "study": "#cfe0d7", "service": "#cfe2dd",
}
ZONES = {
    **BUILD_ZONES,
    "study": replace(BUILD_ZONES["study"], rooms=ROOMS),
    "service": replace(BUILD_ZONES["service"], origin=(17, 3)),
}
SIZE = (1105, 1810)
SCALE = 3.56
ZERO = (169, 91)
LEGEND_X = 778
FONTS = Path("/usr/share/fonts/truetype/dejavu")

# Each pair uses two actual trigger tags. Suffixes separate the two workshop doors.
LINKS = (
    ("1", "camp_rim", "rim_camp", "Tábor ↔ Výstupová římsa", DOOR),
    ("2", "rim_works", "works_rim", "Římsa ↔ Vstupní síň Dílen", DOOR),
    ("3", "works_halls_lab", "halls_works_lab", "Zkušebna ↔ Chodby clon", DOOR),
    ("4", "works_halls", "halls_works", "Horní dílna ↔ Archiv clon", DOOR),
    ("5", "works_dome", "dome_works", "Horní dílna ↔ Kopule", DOOR),
    ("6", "dome_steps", "steps_dome", "Kopule ↔ Schody · refraktor", LOCK),
    ("7", "steps_walks", "walks_steps", "Schody ↔ Visuté ochozy", DOOR),
    ("8", "steps_gate", "gate_steps", "Schody ↔ Předbraní · západní vstup", DOOR),
    ("9", "walks_gate", "gate_walks", "Ochozy ↔ Předbraní · východní vstup", DOOR),
    ("10", "gate_top", "top_gate", "Předbraní ↔ Ithrenův chrám · brána", LOCK),
    ("S1", "rim_study", "study_rim", "Římsa ↔ Pracovna · skrytá spára", SECRET),
    ("S2", "study_walks", "walks_study", "Pracovna ↔ Ochozy · volné dveře", SECRET),
    ("R1", "repair_halls", "repair_service", "Chodby ↔ Světelný servis · klíč", LOCK),
)
BOOK_SITES = (
    "Tábor · stůl v noclehu",
    "Chodby clon · pult v ohlašovně",
    "Dílny · zápisový pult u brusírny",
    "Dílny · tentýž zápisový pult",
    "Kopule · výklenek u západní stěny",
    "Schody · volná hrana stolku u paty",
    "Předbraní · stůl písaře",
    "Pracovna · přihrádka psacího stolu",
    "Ithrenův chrám · stůl stráže",
)


def px(x, y):
    return ZERO[0] + x * SCALE, ZERO[1] + y * SCALE


def ink(canvas, color, width=1):
    canvas.setStrokeColor(HexColor(color))
    canvas.setLineWidth(width)


def fill(canvas, color):
    canvas.setFillColor(HexColor(color))


def text(canvas, x, y, content, size, *, color=INK, bold=False, centered=False):
    fill(canvas, color)
    canvas.setFont("Bold" if bold else "Regular", size)
    draw = canvas.drawCentredString if centered else canvas.drawString
    draw(x, y, content)


def locals_of(record):
    return {entry.value("Name"): entry.value("Value") for entry in record.value("VarTable", [])}


def localized(value):
    return next(iter(value[1].values())).decode("cp1250")


def world(zone, record, x="XPosition", y="YPosition"):
    return ZONES[zone].world(record.value(x), record.value(y))


def read_module(path):
    resources = erf_index(path)

    def read(name, kind):
        return gff_decode(resources[name, TYPE[kind]], "cp1250")

    info = read("module", "ifo")
    actual = {item.value("Area_Name") for item in info.value("Mod_Area_list")}
    if actual != {"hvd_" + key for key in ZONES} or info.value("Mod_Entry_Area") != "hvd_camp":
        raise ValueError("Use the current standalone Observatory module.")

    titles, triggers, arrivals, books = {}, {}, {}, {}
    approaches, patrol = [], []
    book_ids = ["hvd_book_" + kind for kind, _ in BOOKS]
    for zone, geometry in ZONES.items():
        key = "hvd_" + zone
        area, objects = read(key, "are"), read(key, "git")
        if (area.value("Width"), area.value("Height")) != geometry.size:
            raise ValueError(f"Unexpected Toolset dimensions for {key}")
        titles[zone] = localized(area.value("Name"))
        props = {obj.value("Tag"): obj for obj in objects.value("Placeable List")}
        for trigger in objects.value("TriggerList"):
            tag = trigger.value("Tag")
            settings = locals_of(trigger)
            if settings.get("encounter") == "rim_end":
                approaches.append((ZONES[zone].world(settings["x0"], settings["y0"]),
                                   ZONES[zone].world(settings["x1"], settings["y1"])))
            if tag.startswith("hvt_"):
                target = settings.get("target") or trigger.value("LinkedTo")
                triggers[tag.removeprefix("hvt_")] = zone, world(zone, trigger), target
        for point in objects.value("WaypointList"):
            tag = point.value("Tag")
            if tag.startswith("hvd_land_"):
                arrivals[tag] = zone
            if tag.startswith("hvs_rim_end_"):
                patrol.append(world(zone, point))
            book = locals_of(point).get("find")
            if tag == "hvd_find" and book in book_ids:
                container = locals_of(point).get("find_in")
                position = world(zone, props[container], "X", "Y") if container else world(zone, point)
                name = localized(read(book, "uti").value("LocalizedName"))
                books[book] = name, position

    expected_tags = {tag for _, first, second, _, _ in LINKS for tag in (first, second)}
    if set(triggers) != expected_tags or set(books) != set(book_ids):
        raise ValueError("The map must include all thresholds and all nine published books.")
    for join in JOINS:
        for source, dest, _, _, _ in join.destinations():
            trigger_area, _, target = triggers[join.route(source, dest)]
            if trigger_area != source or arrivals[target] != dest:
                raise ValueError(f"Unexpected threshold from {source} to {dest}")
    if arrivals[triggers["repair_halls"][2]] != "service" or arrivals[triggers["repair_service"][2]] != "halls":
        raise ValueError("Unexpected portals for the Light Service")
    if len(approaches) != 2 or len(patrol) != 4:
        raise ValueError("The end of the walkways needs two approaches and four spawn points.")
    return titles, triggers, [books[book] for book in book_ids], approaches, patrol


def floor(c, code):
    zone = ZONES[code]
    if zone.banks:
        banks = zone.banks
        fill(c,FLOORS[code])
        ink(c,WALL,.54)
        for band in banks:
            outline=[px(*zone.world(*point)) for point in bank_outline(band)]
            shape=c.beginPath()
            shape.moveTo(*outline[0])
            for point in outline[1:]:
                shape.lineTo(*point)
            shape.close()
            c.drawPath(shape,fill=1,stroke=0)
        boundary=terrain()[1]
        for a,b in sorted(boundary):
            c.line(*px(*zone.world(*a)),*px(*zone.world(*b)))
        return
    boxes = zone.floor
    if code in SKY_DECKS:
        boxes = []
        for row in range(zone.size[1]):
            for col in range(zone.size[0]):
                bounds = deck_bounds(code,col,row)
                if bounds:
                    l,b,r,t = bounds
                    boxes.append((round(TILE*(col+.5)+l,4),TILE*(row+.5)+b,
                                  round(TILE*(col+.5)+r,4),TILE*(row+.5)+t))
    xs = sorted({v for l, _, r, _ in boxes for v in (l, r)})
    ys = sorted({v for _, lo, _, hi in boxes for v in (lo, hi)})
    cells = {}
    for i, (l, r) in enumerate(zip(xs, xs[1:])):
        for j, (b, t) in enumerate(zip(ys, ys[1:])):
            if any(left <= (l+r)/2 <= right and low <= (b+t)/2 <= high
                   for left, low, right, high in boxes):
                cells[i, j] = l, b, r, t
    fill(c, FLOORS[code])
    for l, b, r, t in cells.values():
        c.rect(*px(*zone.world(l, b)), (r-l)*SCALE, (t-b)*SCALE, fill=1, stroke=0)
    if zone.enclosed:
        fill(c, '#b6c7ce')
        for l, b, r, t in zone.enclosed:
            c.rect(*px(*zone.world(l,b)), (r-l)*SCALE, (t-b)*SCALE, fill=1, stroke=0)
    ink(c, WALL, .8)
    for (i, j), (l, b, r, t) in cells.items():
        for neighbor, p, q in (
            ((i-1,j), (l,b), (l,t)), ((i+1,j), (r,b), (r,t)),
            ((i,j-1), (l,b), (r,b)), ((i,j+1), (l,t), (r,t)),
        ):
            if neighbor not in cells:
                c.line(*px(*zone.world(*p)), *px(*zone.world(*q)))
    if code == 'works':
        ink(c,WALL,1.65)
        for a,b in WORK_YARD_WALLS:
            c.line(*px(*zone.world(*a)),*px(*zone.world(*b)))
    if code == 'top':
        l,b,r,t = TEMPLE_EAVES
        ink(c,FRAME,.85)
        fill(c,'#eee0c8')
        c.rect(*px(*zone.world(l,b)),(r-l)*SCALE,(t-b)*SCALE,fill=1,stroke=1)
        fill(c,WALL)
        for x,y in TOP_COLUMNS:
            half = PLINTH_WIDTH/2
            c.rect(*px(*zone.world(x-half,y-half)),PLINTH_WIDTH*SCALE,PLINTH_WIDTH*SCALE,
                   fill=1,stroke=0)
    for row in sorted({row for _, row in zone.stairs}):
        left, bottom = px(*zone.world(0, row*TILE))
        step = TILE * SCALE
        if code not in SKY_DECKS:
            fill(c, '#b0adc4')
            c.rect(left, bottom, zone.size[0]*step, step, fill=1, stroke=0)
        for xmin, xmax in zone.flights(row):
            edge = left + xmin*SCALE
            span = (xmax-xmin)*SCALE
            fill(c, '#ede8ee')
            c.rect(edge, bottom, span, step, fill=1, stroke=0)
            ink(c, FRAME, .68)
            for i in range(1, 8):
                y = bottom + i*step/8
                c.line(edge, y, edge + span, y)



def draw_area(canvas, code, title):
    zone = ZONES[code]
    x, y = px(*zone.world(0, 0))
    w, h = zone.size
    pitch = TILE * SCALE
    floor(canvas, code)
    ink(canvas, GRID, .45)
    for col in range(1, w):
        canvas.line(x + col * pitch, y, x + col * pitch, y + h * pitch)
    for row in range(1, h):
        canvas.line(x, y + row * pitch, x + w * pitch, y + row * pitch)
    ink(canvas, FRAME, .95)
    canvas.rect(x, y, w * pitch, h * pitch)
    size = 8.4 if w == 3 else 10.2
    lines = [title]
    if pdfmetrics.stringWidth(title, "Bold", size) > w * pitch - 10:
        prefix, separator, specific = title.partition(" - ")
        if separator:
            lines = [prefix + " -", specific]
    height = 16 + 11 * (len(lines) - 1)
    y += h * pitch - height - 1
    fill(canvas, PAPER)
    canvas.rect(x + 1, y, w * pitch - 2, height, stroke=0, fill=1)
    for index, line in enumerate(reversed(lines)):
        text(canvas, x + 5, y + 4 + 11 * index, line, size, bold=True)


def badge(canvas, x, y, value, color):
    width = 19 if len(value) < 3 else 26
    fill(canvas, color)
    ink(canvas, PAPER, 1)
    canvas.roundRect(x - width / 2, y - 7.5, width, 15, 3, stroke=1, fill=1)
    text(canvas, x, y - 3, value, 8.3, color="#ffffff", centered=True, bold=True)


def mark_link(canvas, a, b, number, color):
    ax, ay = px(*a)
    bx, by = px(*b)
    if number == "R1":
        for x, y in ((ax, ay), (bx, by)):
            badge(canvas, x + 18, y - 7, number, color)
            ink(canvas, color, 1.2)
            canvas.line(x, y, x + 8, y - 6)
        return
    ink(canvas, PAPER, 5.8)
    canvas.line(ax, ay, bx, by)
    ink(canvas, color, 2)
    canvas.line(ax, ay, bx, by)
    fill(canvas, color)
    for x, y in ((ax, ay), (bx, by)):
        canvas.circle(x, y, 2.8, stroke=0, fill=1)
    side, rise = (15, 12) if abs(ax - bx) < abs(ay - by) else (8, -11)
    x, y = (ax + bx) / 2, (ay + by) / 2
    canvas.line(x, y, x + side, y + rise)
    badge(canvas, x + side, y + rise, number, color)


def draw(target, module, font_dir):
    titles, triggers, books, approaches, patrol = read_module(module)
    for name, font in (("Regular", "DejaVuSans.ttf"), ("Bold", "DejaVuSans-Bold.ttf")):
        pdfmetrics.registerFont(TTFont(name, str(font_dir / font)))

    canvas = Canvas(str(target), pagesize=SIZE, invariant=1)
    canvas.setTitle("Hvězdárna druhého nebe — půdorys dungeonu")
    canvas.setLineCap(1)
    fill(canvas, PAPER)
    canvas.rect(0, 0, *SIZE, stroke=0, fill=1)
    text(canvas, 42, 1754, "Hvězdárna druhého nebe", 33, bold=True)
    text(canvas, 44, 1725, "Samostatná Hvězdárna · 11 oblastí · doporučené úrovně 35–40", 14, color=MUTED)
    text(canvas, LEGEND_X, 1750, "Sever ↑   Východ →", 14, bold=True)
    text(canvas, LEGEND_X, 1725, "1 pole = 1 dlaždice Aurora = 10 × 10 m", 11, color=MUTED)
    ink(canvas, GRID)
    canvas.line(42, 1700, 1063, 1700)

    for code, title in titles.items():
        draw_area(canvas, code, title)
    for number, first, second, _, color in LINKS:
        mark_link(canvas, triggers[first][1], triggers[second][1], number, color)
    ink(canvas, PATROL, 1.15)
    for lower, upper in approaches:
        left, bottom = px(*lower)
        right, top = px(*upper)
        canvas.rect(left, bottom, right-left, top-bottom, fill=0)
    fill(canvas, PATROL)
    for point in patrol:
        canvas.circle(*px(*point), 2.4, stroke=0, fill=1)
    last_x, last_y = px(*patrol[-1])
    badge(canvas, last_x - 20, last_y - 6, "H", PATROL)

    for number, (_, position) in enumerate(books, 1):
        x, y = px(*position)
        # Adjacent books on the same desk share space on the page.
        offset = {3: (-16, -15), 4: (16, 15)}.get(number, (0, 15))
        dx, dy = offset
        ink(canvas, BOOK, 1)
        canvas.line(x, y, x + dx, y + dy)
        fill(canvas, BOOK)
        canvas.circle(x, y, 2, stroke=0, fill=1)
        badge(canvas, x + dx, y + dy, f"B{number}", BOOK)

    text(canvas, LEGEND_X, 1643, "Prahy a spojky", 18, bold=True)
    text(canvas, LEGEND_X, 1624, "Stejné číslo označuje obě strany přechodu.", 10, color=MUTED)
    for row, (number, _, _, title, color) in enumerate(LINKS):
        y = 1599 - 28 * row
        badge(canvas, LEGEND_X + 9, y + 3, number, color)
        text(canvas, LEGEND_X + 28, y, title, 10.2)

    text(canvas, LEGEND_X, 1204, "Knihy podle nálezu", 18, bold=True)
    for number, ((name, _), site) in enumerate(zip(books, BOOK_SITES, strict=True), 1):
        y = 1174 - 42 * (number - 1)
        badge(canvas, LEGEND_X + 9, y + 1, f"B{number}", BOOK)
        text(canvas, LEGEND_X + 28, y, name, 11, bold=True)
        text(canvas, LEGEND_X + 28, y - 15, site, 9.5, color=MUTED)

    text(canvas, 42, 1272, "Horní okruh", 15, bold=True)
    text(canvas, 42, 1251, "Úrovně 38–40", 12, color=MUTED)
    text(canvas, 42, 687, "Dolní okruh", 15, bold=True)
    text(canvas, 42, 666, "Úrovně 35–37", 12, color=MUTED)
    text(canvas, LEGEND_X, 389, "Světelný servis je odsazený kvůli čitelnosti.", 10, color=MUTED)
    badge(canvas, LEGEND_X + 9, 799, "H", PATROL)
    text(canvas, LEGEND_X + 28, 796, "Hlídka na konci Visutých ochozů", 10.2, bold=True)
    text(canvas, LEGEND_X + 28, 781, "Obdélníky spouštějí střet, body označují příchod hlídky.", 8.6, color=MUTED)
    text(canvas, 42, 30, "Půdorysy ze zdrojů stavby · prahy a nálezy knih z vydaného modulu", 10, color=MUTED)
    canvas.showPage()
    canvas.save()


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("module", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--font-dir", type=Path, default=FONTS)
    args = parser.parse_args()
    if args.output.suffix == ".pdf":
        draw(args.output, args.module, args.font_dir)
    elif args.output.suffix == ".png":
        with TemporaryDirectory() as directory:
            pdf = Path(directory) / "pudorys.pdf"
            draw(pdf, args.module, args.font_dir)
            run(["pdftoppm", "-singlefile", "-scale-to", "3000", "-png", str(pdf),
                 str(args.output.with_suffix(""))], check=True)
    else:
        parser.error("Use a .pdf or .png output")


if __name__ == "__main__":
    main()

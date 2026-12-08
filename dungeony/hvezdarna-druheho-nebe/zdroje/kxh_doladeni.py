"""Finish the mountain approach on a saved Aurora module."""

from copy import deepcopy
from math import atan2, cos, pi, sin

from architecture import BASALT, BRASS, LIMESTONE, MASONRY, SLATE, SNOW, rosette
from art import Mesh
from aurora import TYPE, Record, bite, flt, gff_encode, integer, loc, lst, ref, string
from collision import rectangle, walkmesh
from mechanismy import OPTICS_PAIRS, optical_trace
from module_io import append, edit, put, table, table_data
from world import Area


AREA_NAMES = {
    "kv_vystup": "Hvězdná hora - Rozsedlina",
    "hvd_camp": "Hvězdná hora - Tábor",
    "hvd_rim": "Hvězdárna - Výstupová římsa",
    "hvd_works": "Hvězdárna - Dílny a servisní lávka",
    "hvd_halls": "Hvězdárna - Chodby clon",
    "hvd_service": "Hvězdárna - Světelný servis",
    "hvd_dome": "Hvězdárna - Kopule druhého nebe",
    "hvd_steps": "Hvězdárna - Schody do nebe",
    "hvd_walks": "Hvězdárna - Visuté ochozy",
    "hvd_study": "Hvězdárna - Pracovna správkyně",
    "hvd_gate": "Hvězdárna - Předbraní Horních sfér",
    "hvd_top": "Hvězdárna - Poslední stupeň",
}

CAMP_CENTER = (95.65, 79.8)
CAMP_SHELTER = "kxh_hlidka"
CAMP_POSTS = (-4.65, .25, 4.65)
CAMP_WALLS = ((0., 2.92, 10.36, .58), (-4.89, 1.36, .56, 3.02), (4.89, 1.83, .56, 2.14))
CAMP_REMOVALS = {"hvd_utp013", "hvd_utp014", "hvd_utp022", "hvd_utp023", "hvd_utp026"}

# Extra spawn points sit in the same fighting pocket as the original ones.
PACKS = {
    "kv_frost0": (3, ((57., 43.),)),
    "kv_frost1": (5, ((83., 50.), (85., 47.8), (79.5, 45.))),
    "kv_cloud0": (3, ((109.8, 92.9),)),
    "kv_cloud1": (3, ((109.5, 145.6), (111.6, 141.1))),
    "kv_cloud2": (3, ((119.3, 73.6), (116.5, 75.2))),
    "kv_wind0": (4, ((148.2, 81.), (152.8, 80.8))),
    "kv_wind1": (4, ((161.5, 135.2), (166.9, 134.3))),
}


def shelter_assets(hak):
    """Make the wall and column collision from the masonry dimensions."""
    mesh = Mesh()
    collision = []
    for x, y, width, depth in CAMP_WALLS:
        mesh.box(BASALT, x, y, -.53, width + .12, depth + .12, .94, tile_uv=.38)
        mesh.box(MASONRY, x, y, .39, width, depth, 2.71, tile_uv=.38)
        mesh.box(LIMESTONE, x, y, 2.89, width + .13, depth + .13, .22, tile_uv=.38)
        collision.append(rectangle(x, y, width + .12, depth + .12))
    for x in CAMP_POSTS:
        for z, size, height, mat in (
            (-.48, .90, .85, BASALT), (.36, .79, .19, LIMESTONE),
            (.55, .61, 2.17, MASONRY), (2.70, .83, .26, LIMESTONE),
        ):
            mesh.box(mat, x, -.92, z, size, size, height, tile_uv=.39)
        collision.append(rectangle(x, -.92, .9, .9))
    mesh.box(BASALT, 0, -.99, 2.96, 10.36, .68, .47, tile_uv=.30)
    mesh.box(BRASS, 0, -1.335, 3.19, 9.84, .035, .035)
    mesh.box(LIMESTONE, 0, 1.01, 3.36, 10.74, 5.14, .20, tile_uv=.33)
    # Slate panels overlap along the slope toward the front of the porch.
    for i in range(10):
        x = -5.34 + 1.068 * i
        top = ((x, -1.65, 3.58), (x + 1.07, -1.65, 3.58),
               (x + 1.07, 3.66, 4.03), (x, 3.66, 4.03))
        mesh.polygon(SLATE, top, ((0, 0), (1, 0), (1, 3), (0, 3)))
        mesh.box(SLATE, x + .533, -1.61, 3.43, 1.07, .19, .16)
        if i in (0, 1, 8, 9):
            mesh.polygon(SNOW, ((x + .08, 2.25, 3.92), (x + 1., 2.53, 3.943),
                                (x + 1., 3.59, 4.029), (x + .11, 3.58, 4.027)))
    for x in (-2.46, 2.56):
        mesh.disc(BASALT, (x, -1.33, 3.18), (x, -1.40, 3.18), .245, sides=12)
        rosette(mesh, x, -1.423, 3.18, .16, BRASS, spokes=4)
    hak[CAMP_SHELTER, TYPE["mdl"]] = mesh.mdl(CAMP_SHELTER)
    hak[CAMP_SHELTER, TYPE["pwk"]] = walkmesh(CAMP_SHELTER, collision)
    columns, rows = table(hak["placeables", TYPE["2da"]])
    model_column = columns.index("ModelName")
    appearance = max(rows) + 1
    fields = rows[16678].split()
    fields[0] = fields[model_column] = CAMP_SHELTER
    fields[columns.index("Static")] = "0"
    rows[appearance] = " ".join(fields)
    hak["placeables", TYPE["2da"]] = table_data(columns, rows)
    return appearance


def xyz(record, x, y, z):
    record.fields.update(X=flt(x), Y=flt(y), Z=flt(z))


def position(record, x, y, z):
    record.fields.update(XPosition=flt(x), YPosition=flt(y), ZPosition=flt(z))


def by_template(git):
    return {entry.value("TemplateResRef"): entry for entry in git.value("Placeable List")}


def mount(lamp, emitter, x, y, z, bearing=0.):
    xyz(lamp, x, y, z)
    lamp.fields["Bearing"] = flt(bearing)
    xyz(emitter, x + .45 * sin(bearing), y - .45 * cos(bearing), z + .40)


def finish_camp(resources, appearance, floor):
    git, gic = (edit(resources, "hvd_camp", ext) for ext in ("git", "gic"))
    props = by_template(git)
    lodge_z = floor(*CAMP_CENTER)
    for key, x, y, lift in (
        ("hvd_utp004", 91.78, 81.68, 0.),
        ("hvd_utp007", 100.3, 72.45, 0.),
        ("hvd_utp019", 98.76, 82.02, 0.),
        ("hvd_utp009", 99.69, 80.48, 0.),
    ):
        xyz(props[key], x, y, floor(x, y) + lift)
    props["hvd_utp019"].fields["Bearing"] = flt(0.)
    props["hvd_utp007"].fields["Bearing"] = flt(pi / 2)
    for prop in git.value("Placeable List"):
        if prop.value("Appearance") == 16838 and prop.value("X") == prop.value("Y") == 0.:
            xyz(prop, 10.9, 50.2, floor(10.9, 50.2))
    tip = props["hvd_utp024"]
    xyz(props["hvd_utp025"], tip.value("X"), tip.value("Y"), tip.value("Z") + 2.09)

    placed, comments = (record.value("Placeable List") for record in (git, gic))
    for index in reversed(range(len(placed))):
        if placed[index].value("TemplateResRef") in CAMP_REMOVALS or placed[index].value("Tag") == "hvd_supply":
            placed.pop(index)
            comments.pop(index)
    scene = Area("hvd_camp", "", "tpms1", 14, 11, [], "")
    scene.prop(appearance, "Kamenné závětří hvězdné hlídky", *CAMP_CENTER,
               tag="kxh_camp_shelter", z=lodge_z)
    scene.places[-1].fields["Static"] = bite(0)
    for x in (93.13, 97.99):
        y, z = CAMP_CENTER[1] + 2.64, lodge_z + 1.98
        scene.prop(16550, "Nástěnná svítilna hlídky", x, y, z=z)
        scene.prop(15113, "Světlo", x, y - .45, z=z + .4)
    scene.prop(16838, "Kamenný mezník Výstupové římsy", 115.15, 80.4,
               z=floor(115.15, 80.4) - .08, bearing=16)
    append(git, gic, "Placeable List", scene.places)

    rest = next(t for t in git.value("TriggerList") if t.value("Tag") == "RestArea")
    x, y, z = (rest.value(k) for k in ("XPosition", "YPosition", "ZPosition"))
    for vertex in rest.value("Geometry"):
        px, py = x + vertex.value("PointX"), y + vertex.value("PointY")
        if py > y:
            py = 81.98
            vertex.fields.update(PointY=flt(py - y), PointZ=flt(floor(px, py) - z))
    put(resources, "hvd_camp", "git", git)
    put(resources, "hvd_camp", "gic", gic)


def finish_workshops(resources, hak):
    git = edit(resources, "hvd_works", "git")
    props = by_template(git)
    switch = props["hvd_utp309"]
    source = switch.value("X"), switch.value("Y")
    for west, east in OPTICS_PAIRS:
        model = f"hvd_lab_trace{west}{east}"
        hak[model, TYPE["mdl"]] = optical_trace(west, east, source).mdl(model)

    # Pulley, capstan and ropes share the mounting offset of the lifting beam.
    hoist = props["hvd_utp3117"]
    x, y = hoist.value("X"), hoist.value("Y")
    for template in ("hvd_utp3120", "hvd_utp3121"):
        xyz(props[template], x, y, 5.)
    # Mount to the west half of the back wall of the moved dispatch shelter.
    mount(props["hvd_utp3118"], props["hvd_utp3119"], x - 3.74, y + 1.56, 7.07)
    sound = next(s for s in git.value("SoundList") if s.value("Tag") == "hvd_sfx_hoist")
    position(sound, x, y, 6.30)
    # Keep the frame clear of the outgoing lane on the east side of the court.
    xyz(props["hvd_utp3122"], x + 2.78, y - 1.43, 5.)
    xyz(props["hvd_utp3123"], x + 2.77, y - 2.61, 5.)
    put(resources, "hvd_works", "git", git)


def finish_walks(resources):
    git = edit(resources, "hvd_walks", "git")
    props = by_template(git)
    for index in (608, 610, 612, 614, 616, 618):
        lamp, emitter = props[f"hvd_utp{index}"], props[f"hvd_utp{index+1}"]
        xyz(emitter, lamp.value("X"), lamp.value("Y"), lamp.value("Z") + 2.15)
    lamp = props["hvd_utp607"]
    ward = next(w for w in git.value("WaypointList") if w.value("Tag") == "hvd_ward2")
    position(ward, lamp.value("X"), lamp.value("Y"), lamp.value("Z"))
    put(resources, "hvd_walks", "git", git)


def spawn_point(x, y, heading, floor):
    return Record(2, X=flt(x), Y=flt(y), Z=flt(floor(x, y) + .05), Orientation=flt(heading))


def update_encounter_template(resources, encounter):
    tag = encounter.value("TemplateResRef")
    kind = 2040
    omit = {"XPosition", "YPosition", "ZPosition", "Geometry", "SpawnPointList"}
    fields = {name: value for name, value in encounter.fields.items() if name not in omit}
    blueprint = Record(PaletteID=bite(0), **fields)
    resources[tag, kind] = tag, gff_encode("ute", blueprint)


def finish_ravine(resources, floor):
    git, gic = (edit(resources, "kv_vystup", ext) for ext in ("git", "gic"))
    encounters = {row.value("Tag"): row for row in git.value("Encounter List")}
    for tag, (capacity, extra) in PACKS.items():
        encounter = encounters[tag]
        x, y = encounter.value("XPosition"), encounter.value("YPosition")
        encounter.fields["MaxCreatures"] = integer(capacity)
        encounter.value("SpawnPointList").extend(
            spawn_point(a, b, atan2(y-b, x-a), floor) for a, b in extra
        )
        update_encounter_template(resources, encounter)

    dragon = encounters["kv_dragon"]
    # The saved trigger moved uphill with its polygon. Keep the saved wyrm and spawn.
    x, y = dragon.value("XPosition"), dragon.value("YPosition")
    dragon.fields["ZPosition"] = flt(floor(x, y))
    dragon.value("CreatureList")[0].fields["SingleSpawn"] = bite(1)
    update_encounter_template(resources, dragon)

    spur = deepcopy(encounters["kv_frost0"])
    x, y = 105.5, 32.
    spur.fields.update(
        Tag=string("kv_frost_spur"), TemplateResRef=ref("kv_frost_spur"),
        LocalizedName=loc("Obří hlídka u starého kotviště"), XPosition=flt(x), YPosition=flt(y),
        ZPosition=flt(floor(x, y)), Geometry=lst([
            Record(1, X=flt(dx), Y=flt(dy), Z=flt(.03))
            for dx, dy in ((-4.5, 8), (-4.5, -8), (3.4, -8), (3.4, 8))
        ]),
        SpawnPointList=lst([spawn_point(a,b,atan2(y-b,x-a),floor)
                            for a,b in ((111.8,31.0),(114.2,32.2),(113.8,26.8))]),
    )
    append(git, gic, "Encounter List", [spur])
    update_encounter_template(resources, spur)

    scene = Area("kv_vystup", "", "tpms1", 20, 20, [], "")
    for model, name, x, y, facing, description in (
        (16839, "Oko starého kotviště", 101.2, 25.8, 32,
         "Horalé tu uvazovali saně, když na stezce ležel tvrdý led. Ocelová skoba je pořád ve skále."),
        (16845, "Balvany u kotviště", 103.4, 25.02, 21, ""),
        (16840, "Zbytek sanic v závěji", 110.9, 36.2, 67, ""),
        (16838, "Zavátý mezník staršího obchvatu", 119.8, 135.8, 128, ""),
        (16846, "Kameny obnažené větrem", 152., 116.3, 51, ""),
    ):
        scene.prop(model, name, x, y, z=floor(x, y, walking=False) - .08, bearing=facing,
                   text=description)
    append(git, gic, "Placeable List", scene.places)
    # Aurora saved a second copy of this loop in the adjacent wind emitter.
    sounds, comments = (record.value("SoundList") for record in (git, gic))
    for index in reversed(range(len(sounds))):
        sound = sounds[index]
        if sound.value("Tag") == "kv_wind1" and sound.value("XPosition") > 90.:
            sounds.pop(index)
            comments.pop(index)
    put(resources, "kv_vystup", "git", git)
    put(resources, "kv_vystup", "gic", gic)


def apply(resources, previous, hak, floors):
    for key, label in AREA_NAMES.items():
        are = edit(resources, key, "are")
        if key in {"hvd_camp", "hvd_works", "hvd_walks", "kv_vystup"}:
            # Aurora resets terrain border options on custom tilesets.
            original = edit(previous, key, "are")
            for field in ("TileBrdrDisabled", "Grass_Density"):
                if field in original.fields:
                    are.fields[field] = original.fields[field]
                else:
                    are.fields.pop(field, None)
        are.fields["Name"] = loc(label)
        put(resources, key, "are", are)

    finish_camp(resources, shelter_assets(hak), floors["hvd_camp"])
    finish_workshops(resources, hak)
    finish_walks(resources)
    finish_ravine(resources, floors["kv_vystup"])

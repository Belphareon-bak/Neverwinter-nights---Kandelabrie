"""Curator's study and its two service approaches, in Toolset metres."""

from dataclasses import replace

from module_io import append, edit, put, reset_list, table, table_data
from aurora import SHORT, Record, bite, dword, flt, integer, loc, lst, ref, string
from world import Area, variables


STUDY = "hvd_study"
RIM = "hvd_rim"
WALKS = "hvd_walks"
SIZE = (3, 16)
ROOMS = (
    # Rock entry, vestibule and the two legs of the protected approach.
    (0, 12.1, 6, 17.9), (6, 11.3, 12.1, 19.4), (8, 19.4, 11.5, 24.4),
    (8, 24.4, 16.45, 28), (13, 28, 16.45, 31.85), (13.6, 31.85, 15.8, 34.1),
    # The office, its map archive and the start of the service tunnel.
    (5.1, 34.1, 23.7, 47.65), (6, 47.65, 8.9, 49.3), (5.2, 49.3, 12.4, 55.6),
    (19.9, 47.65, 22.1, 49.8), (18.6, 49.8, 23.5, 55.8), (18.6, 55.8, 26, 58.6),
    (20, 58.6, 26, 83), (26, 72, 28.8, 80), (10, 83, 26, 89),
    (10, 89, 16, 117), (6.5, 99, 10, 107), (10, 117, 23, 123),
    (17, 123, 23, 144), (23, 130, 28.5, 141), (12, 144, 23, 150),
    (12, 150, 18, 153.8), (13.86, 153.8, 16.14, 157.6), (12, 157.6, 18, 160),
)
ENTRY_DOOR = (14.7, 33.1)
GAS_LEVER = (16.57, 34.32)
REAR_DOOR = (21., 48.7)
EXIT_DOOR = (15., 155.15)
DESK = (21.95, 40.95)
CEILING_ORIGIN = (14.4, 40.0)
STUDY_ROOMS = ROOMS[6:9]
# Flush with the fixed talus on the south side of the movable rock.
KEYHOLE = (86.297, 22.867, 1.17)
KEYHOLE_BEARING = 331.12
TRAPS = (
    ("kxh_study_elec", "Řetězový výboj u římsy", (7.99, 21., 11.51, 22.55), 23),
    ("kxh_study_frost", "Mrazivé trysky u římsy", (11.65, 24.39, 13.15, 28.01), 31),
    ("kxh_rear_elec", "Řetězový výboj v servisní štole", (19.95, 80.4, 26.05, 82.4), 23),
    ("kxh_rear_frost", "Mrazivé trysky v servisní štole", (19.95, 60.8, 26.05, 62.8), 31),
)


def assets(tiles, placeables):
    from architecture import BASALT, BRASS, MASONRY
    from art import Material, Mesh
    from flights import as_tile
    from interiors import WALL, chamber_tile, grid, minimap

    occupied = grid(SIZE, ROOMS)
    frames = ((1.55, 15, 90, 5.72), (10, 19.7, 0, 3.4),
              (*ENTRY_DOOR, 0, 2.20), (*REAR_DOOR, 0, 2.20),
              (*EXIT_DOOR, 0, 2.28), (15, 158.95, 0, 5.75))
    resources = {}
    wall = replace(WALL, shadow=0)
    for index, tile in enumerate(tiles):
        x, y = index % SIZE[0], index // SIZE[0]
        model, mesh, cells = chamber_tile(x, y, occupied, 3.32, frames, SIZE)
        # The many adjacent wall strips otherwise cast separate shadow volumes
        # across the room. Keep the light and the shadows of actual furnishings.
        if WALL in model.faces:
            model.faces[wall] = model.faces.pop(WALL)
        name = f"hvd_i{tile.value('Tile_ID'):02d}"
        resources.update(as_tile(name, model, mesh))
        resources[f"mi_{name}.tga"] = minimap(cells)

    # The lock fits flush with the rock. The vents and plates sit clear of foot traffic.
    shadow = Material((.048, .05, .048), "hvd_stone")
    keyhole = Mesh()
    keyhole.box(BASALT, 0., 0., -.095, .15, .105, .19)
    keyhole.disc(BASALT, (-.07, 0., .035), (-.086, 0., .035), .045, sides=12)
    keyhole.disc(shadow, (-.086, 0., .025), (-.088, 0., .025), .027, sides=12)
    keyhole.box(shadow, -.088, 0., -.045, .004, .020, .069)
    def pressure_plate(width):
        mesh = Mesh()
        mesh.box(BASALT, 0., 0., .007, width, .66, .022)
        for x in range(-int(width / 1.45), int(width / 1.45) + 1):
            mesh.box(BRASS, .72 * x, 0., .029, .074, .53, .014)
        return mesh

    ceiling = Mesh()
    stone = replace(MASONRY, shadow=0)
    for x0, y0, x1, y1 in STUDY_ROOMS:
        ceiling.box(stone, (x0 + x1) / 2 - CEILING_ORIGIN[0], (y0 + y1) / 2 - CEILING_ORIGIN[1], 3.28,
                    x1 - x0 + .20, y1 - y0 + .20, .22, tile_uv=.3)
    vent = Mesh()
    vent.box(BRASS, 0., 0., 0., .44, .12, .28)
    for x in (-.12, 0., .12):
        vent.box(shadow, x, -.066, .048, .043, .018, .162)

    lever = Mesh()
    lever.box(BASALT, 0., .08, -.02, .38, .19, .42)
    lever.box(BRASS, 0., -.026, 0., .24, .08, .25)
    lever.tube(BRASS, (0., -.08, -.04), (0., -.28, .24), .038, sides=8)
    lever.box(MASONRY, 0., -.28, .24, .20, .092, .088)

    sill = Mesh()
    for x in (-1.87, -.62, .62, 1.87):
        sill.box(MASONRY, x, 0., -.020, 1.22, .34, .044)
    for name in ("hvd_sill20", "hvd_sill21"):
        resources[f"{name}.mdl"] = sill.mdl(name)
    cols, rows = table(placeables)
    ids = {}
    for index, (name, mesh) in enumerate((
        ("kxh_keyhole", keyhole), ("kxh_plate", pressure_plate(3.33)), ("kxh_vent", vent),
        ("kxh_gas_lever", lever), ("kxh_wideplate", pressure_plate(5.72)), ("kxh_study_roof", ceiling),
    ), max(rows) + 1):
        ids[name] = index
        resources[f"{name}.mdl"] = mesh.mdl(name)
        rows[index] = f"{name} 8932 {name} **** **** **** **** 0 1 0 **** **** 1"
    resources["placeables.2da"] = table_data(cols, rows)
    return resources, ids


def local_fields(record):
    return {value.value("Name"): value for value in record.value("VarTable", [])}


def set_local_field(record, name, typed_value):
    local_fields(record)[name].fields["Value"] = typed_value


def erase(git, gic, collection, tags):
    indices = [i for i, obj in enumerate(git.value(collection)) if obj.value("Tag") in tags]
    for data in (git, gic):
        for index in reversed(indices):
            data.value(collection).pop(index)


def open_service_route(git, gic, way_out, landing):
    gate = next(trigger for trigger in git.value("TriggerList") if trigger.value("Tag") == way_out)
    gate.fields.update(Cursor=bite(0), Type=integer(0), LinkedTo=string(""),
                       LinkedToFlags=bite(0))
    set_local_field(gate, "require", string(""))
    set_local_field(gate, "minimum_level", integer(0))
    set_local_field(gate, "hidden_route", integer(0))
    indices = [i for i, wp in enumerate(git.value("WaypointList"))
               if wp.value("Tag") == "hvd_route" and
               local_fields(wp)["target"].value("Value") == landing]
    for data in (git, gic):
        for index in reversed(indices):
            data.value("WaypointList").pop(index)


def add_guardian(combined, git, gic):
    ghost = "hvd_study_ghost"
    guard = edit(combined, ghost, "utc")
    tag = "hvd_study_guard"
    reusable = dict(
        Tag=string(tag), LocalizedName=loc("Strážce pracovny"), TemplateResRef=ref(tag),
        Active=bite(1), Difficulty=integer(2), DifficultyIndex=integer(2),
        Faction=dword(1), MaxCreatures=integer(1), RecCreatures=integer(1), PlayerOnly=bite(1),
        Reset=bite(1), ResetTime=integer(600), Respawns=integer(-1), SpawnOption=integer(0),
        CreatureList=lst([Record(0, Appearance=integer(guard.value("Appearance_Type")),
                                 CR=guard.fields["ChallengeRating"], ResRef=ref(ghost), SingleSpawn=bite(1))]),
        **{event: ref("") for event in ("OnEntered", "OnExit", "OnExhausted", "OnHeartbeat", "OnUserDefined")},
    )
    put(combined, tag, "ute", Record(PaletteID=bite(0), **reusable))
    # One polygon covers the office floor beyond both doors and shares one respawn timer.
    x, y = 14.4, 40.9
    bounds = ((5.15, 34.11), (23.65, 34.11), (23.65, 47.64), (5.15, 47.64))
    encounter = Record(
        7, **reusable, XPosition=flt(x), YPosition=flt(y), ZPosition=flt(0),
        Geometry=lst([Record(1, X=flt(px - x), Y=flt(py - y), Z=flt(0)) for px, py in bounds]),
        SpawnPointList=lst([Record(2, X=flt(x), Y=flt(y), Z=flt(0), Orientation=flt(-1.57))]),
    )
    append(git, gic, "Encounter List", [encounter])


def refurnish(scene, looks, ids):
    def prop(model, name, x, y, bearing=0, *, z=0., **kwargs):
        scene.prop(looks[model], name, x, y, bearing=bearing, z=z, **kwargs)

    def sconce(x, y, angle, warm=True):
        prop("hvd_sconce", "Nástěnná svítilna", x, y, angle, z=2.12)
        offsets = {0: (0., -.22), 90: (.22, 0.), 180: (0., .22), 270: (-.22, 0.)}
        dx, dy = offsets[angle]
        scene.prop(15113 if warm else 15107, "", x+dx, y+dy, z=2.50)

    prop("hvd_stockrack", "Police na pláště a přikrývky", 8.8, 11.87, 180)
    prop("hvd_crate", "Přepravka oleje do svítilen", 11.25, 12.12, 183)
    sconce(11.88, 17.0, 270, False)
    sconce(16.24, 30.2, 270, False)
    for x, y, angle in ((9.75, 21.78, 0), (12.4, 26.2, 90)):
        scene.prop(ids["kxh_plate"], "Mosazná deska mezi dlaždicemi", x, y, bearing=angle)
    for y in (81.4, 61.8):
        scene.prop(ids["kxh_wideplate"], "Mosazná deska mezi dlaždicemi", 23., y)
    for x, y, angle, z in ((8.05, 21.8, 90, .35), (11.44, 21.8, 270, .35),
                           (12.40, 27.94, 0, .25), (12.40, 24.45, 180, .25),
                           (13.68, 33.1, 90, .60), (15.72, 33.1, 270, .60),
                           (20.15, 81.4, 90, .35), (25.85, 81.4, 270, .35),
                           (20.15, 61.8, 90, .25), (25.85, 61.8, 270, .25)):
        scene.prop(ids["kxh_vent"], "Zapuštěná štěrbina", x, y, bearing=angle, z=z)

    # Notes, measuring tools and map storage all face their usable aisle.
    scene.stash(looks["hvd_writedesk"], "Psací stůl správkyně", *DESK,
                "kxh_study_desk", bearing=270, text="Ve vysouvací přihrádce správkyně uchovávala zápis služby.")
    prop("hvd_oillamp", "Stolní lampa správkyně", 21.96, 41.62, z=.89)
    scene.prop(15113, "", 21.96, 41.62, z=1.41)
    scene.prop(182, "Stolička u stolu", 20.48, 41.28, bearing=55)
    scene.prop(15176, "Tkaný koberec pod psacím stolem", 19.36, 40.95, bearing=90, z=.008)
    prop("hvd_sealstand", "Stejnopis Kotvy ve schránce", 22.62, 44.5, 270,
         action="study_anchor", tag="hvd_study_anchor",
         text="Správkyně ukládala stejnopis pečeti do tohoto pouzdra před odchodem na horní službu.")
    prop("hvd_drawers", "Zásuvky na měření výšek", 5.75, 42.55, 90)
    prop("hvd_bookpanel", "Skříně se svazky o clonách", 5.40, 37.8, 90)
    prop("hvd_shelf", "Police na pracovní svazky", 9.95, 47.12, 0)
    prop("hvd_wallchart", "Kresba souhvězdí s pracovními poznámkami", 15.05, 47.48, z=-.28)
    prop("hvd_lectern", "Služební plán podlaží", 8.1, 43.8, 145)
    prop("hvd_armillary", "Model nebeských kruhů", 6.10, 45.74, 90)
    sconce(5.31, 43.01, 90)
    sconce(23.5, 42.5, 270)
    sconce(10.8, 34.33, 180)
    scene.prop(ids["kxh_gas_lever"], "", *GAS_LEVER, bearing=180, z=1.20,
               tag="kxh_study_lever", action="study_gas", door="kxh_study_door")
    scene.places[-1].fields["OnUsed"] = ref("kxh_study_lever")
    prop("hvd_drawers", "Archiv vyřazených map", 11.77, 52.79, 270)
    prop("hvd_planrail", "Výkresy nad přihrádkami", 12.24, 52.79, 270, z=.34)
    scene.stash(7, "Pouzdro soukromých map", 6.58, 54.84, "hvd_study_cache", bearing=0,
                text="Mezi složenými nákresy zbyla uzavřená pouzdra na optické pomůcky.")
    sconce(8.72, 55.34, 0)

    for x, y, angle in ((18.87, 52, 90), (25.76, 62.5, 270), (20.23, 75.55, 90),
                       (10.23, 88.12, 90), (10.23, 96.0, 90), (15.76, 110, 270),
                       (20.3, 117.23, 180), (17.24, 130.06, 90), (22.76, 142.1, 270),
                       (12.24, 148, 90), (17.76, 151.65, 270)):
        sconce(x, y, angle, False)
    prop("hvd_stockrack", "Náhradní závěsy k horní podestě", 28.05, 74.68, 270)
    prop("hvd_crate", "Přepravka vyschlých knotů", 7.5, 103.8, 72)
    prop("hvd_drawers", "Služební výstroj ochozů", 27.92, 135.88, 270)
    prop("hvd_rimbolt", "Vnitřní západka", 4.42, 17.55, 0, z=1.19,
         action="study_latch", flag="hvd_secret_rim", tag="hvd_latch_rim")
    prop("hvd_adit_view", "Zasněžená podesta ochozů", 15., 158.45)
    scene.prop(ids["kxh_study_roof"], "", *CEILING_ORIGIN, tag="kxh_study_roof", cover=1)


def update(combined, looks, ids):
    for key in (STUDY, RIM, WALKS):
        are, git, gic = (edit(combined, key, ext) for ext in ("are", "git", "gic"))
        scene = Area(key, "", are.value("Tileset"), are.value("Width"), are.value("Height"), [], "")
        if key == STUDY:
            refurnish(scene, looks, ids)
            add_guardian(combined, git, gic)
            are.fields["ShadowOpacity"] = bite(28)
            reset_list(git, gic, "Placeable List", scene.places)
            erase(git, gic, "WaypointList", {"hvd_study_exit_cover_home"})
            open_service_route(git, gic, "hvt_study_walks", "hvd_land_walks_study")
            for spot in git.value("WaypointList"):
                tag = spot.value("Tag")
                if tag == "hvd_land_study_walks":
                    spot.fields["YPosition"] = flt(156.6)
                if tag == "hvd_find":
                    spot.value("VarTable").extend(variables(find_in="kxh_study_desk")[1])
                    spot.fields.update(XPosition=flt(DESK[0]), YPosition=flt(DESK[1]), ZPosition=flt(.88))
            for tag, title, position, side in (
                ("kxh_study_door", "Dveře pracovny", ENTRY_DOOR, 1),
                ("kxh_rear_door", "Dveře pracovny ze štoly", REAR_DOOR, -1),
            ):
                scene.door(tag, title, *position, key="")
                door = scene.doors[-1].fields
                door.update(
                    KeyRequired=bite(0), OpenLockDC=bite(75),
                    OnFailToOpen=ref("kxh_study_door"), OnOpen=ref("kxh_study_open"),
                    OnUnlock=ref("kxh_study_unlk"), OnClosed=ref("kxh_study_close"),
                    VarTable=variables(kxh_inside=side),
                )
                if side < 0:
                    door.update(
                        Plot=bite(0), HP=(SHORT, 500), CurrentHP=(SHORT, 500), Hardness=bite(30),
                        OnDeath=ref("kxh_study_open"),
                        Description=loc("Těžké dveře na konci štoly. Opakované silné rány mohou zárubeň vyrazit."),
                    )
                    continue
                door.update(
                    TrapFlag=bite(1),
                    TrapType=bite(27), TrapOneShot=bite(0), TrapDetectable=bite(1),
                    TrapDetectDC=bite(23), TrapDisarmable=bite(1), DisarmDC=bite(70),
                    OnDisarm=ref("kxh_gas_disarm"), OnTrapTriggered=ref("kxh_gas_trigger"),
                    Description=loc("Mosazné štěrbiny vedle zárubně nesou nazelenalou usazeninu."),
                )
            scene.door("kxh_walks_door", "Dveře k ochozům", *EXIT_DOOR, key="", generic=1)
            scene.doors[-1].fields.update(Locked=bite(0), Lockable=bite(0), KeyRequired=bite(0),
                                          OnFailToOpen=ref(""), Description=loc("Služební dveře k visutým ochozům."))
            append(git, gic, "Door List", scene.doors)
            for tag, title, box, kind in TRAPS:
                trap = scene.trigger(title, tag, box, "")
                trap.fields.update(Type=integer(2), Faction=dword(1), TrapFlag=bite(1), TrapType=bite(kind),
                                   TrapOneShot=bite(0), TrapDetectable=bite(1), TrapDetectDC=bite(25),
                                   TrapDisarmable=bite(1), DisarmDC=bite(60),
                                   OnTrapTriggered=ref("kxh_study_floor"))
            append(git, gic, "TriggerList", scene.triggers)
        elif key == RIM:
            erase(git, gic, "Placeable List", {"hvd_latch_outer"})
            erase(git, gic, "TriggerList", {"hvd_scan_rim"})
            scene.prop(ids["kxh_keyhole"], "Spára ve skále", *KEYHOLE[:2], z=KEYHOLE[2],
                       bearing=KEYHOLE_BEARING,
                       tag="kxh_study_keyhole", action="keyhole")
            scene.places[-1].fields["OnUsed"] = ref("kxh_study_key")
            append(git, gic, "Placeable List", scene.places)
            for trigger in git.value("TriggerList"):
                if trigger.value("Tag") == "hvt_rim_study":
                    set_local_field(trigger, "minimum_level", integer(0))
            for wp in git.value("WaypointList"):
                if wp.value("Tag") == "hvd_route" and local_fields(wp)["required"].value("Value") == "hvd_secret_rim":
                    set_local_field(wp, "minimum_level", integer(0))
        else:
            erase(git, gic, "Placeable List", {"hvd_latch_walks"})
            erase(git, gic, "TriggerList", {"hvd_scan_walks"})
            erase(git, gic, "WaypointList", {"hvd_walks_cover_home"})
            open_service_route(git, gic, "hvt_walks_study", "hvd_land_study_walks")
            scene.prop(looks["hvd_join_hall"], "Pokračování do služební štoly", 75., 1.55, z=5., bearing=180)
            append(git, gic, "Placeable List", scene.places)
        for ext, record in zip(("are", "git", "gic"), (are, git, gic), strict=True):
            put(combined, key, ext, record)

    item = edit(combined, "hvd_workkey", "uti")
    _, localized = item.value("Description")
    description = localized[0].decode("cp1250")
    item.fields["Description"] = loc(description + "\n\nZub klíče nese značku správkyně. Stejný vryp hledej "
                                     "nízko u skály za posledním ohybem Výstupové římsy.")
    put(combined, "hvd_workkey", "uti", item)

    book = edit(combined, "hvd_book_study", "uti")
    _, localized = book.value("Description")
    description = localized[0].decode("cp1250")
    book.fields["Description"] = loc(description.partition("Severní závoru")[0] +
                                     "Dveře přímo u ochozů pouštějí do štoly. V obou přístupových chodbách "
                                     "hlídají cestu k pracovně elektrické dlaždice a mrazivé trysky. "
                                     "Plyn je přivedený jen k zárubni od římsy a uzavírá se pákou uvnitř pracovny. "
                                     "Zárubeň na konci štoly lze vyrazit silnými údery.")
    put(combined, "hvd_book_study", "uti", book)

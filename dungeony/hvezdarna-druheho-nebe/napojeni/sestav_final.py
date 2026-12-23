"""Combine the local K1 base, the mountain approach, market and current Observatory."""

import argparse
import json
from pathlib import Path
import shlex
import struct
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "zdroje"))
from architecture import BASALT, LIMESTONE
from art import GILT, Mesh
from aurora import EXT, TYPE, GameResources, Record, bite, dword, erf_encode, flt, gff_decode, gff_encode, integer, loc, lst, ref, string, word
from build import compile_scripts
from module_io import append, table_data
from sestav_k1 import digest, read_archive, write_archive
from world import Area, object_fields, variables


MODULE = "Kandelabrie - Finalni sestava.mod"
HAK = "kand_hvezdarna"
LEGACY_ART = "kxh_vez_v1"
BASE_SHA = "c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66"
APPROACH_SHA = "f90bef08264f044aeff5632d38e20387eb2c06da04c28241ed6665f0a776eaf4"
MARKET_SHA = "37d0dca8fffa3013b474d9b8c3844c87d55353dc2e43d5645b54d293b837e23b"
GLOBAL = {("module", TYPE["ifo"]), ("module", TYPE["jrl"]), ("repute", 2038), ("creaturepalcus", 2030)}


def decode(resources, name, extension):
    return gff_decode(resources[name, TYPE[extension]][1], "latin1")


def encode(resources, name, extension, record):
    key = name, TYPE[extension]
    original = resources.get(key, (name, b""))[0]
    resources[key] = original, gff_encode(extension, record, "latin1")


def localized(value):
    return loc(value.encode("cp1250"))


def hak_files(path, types=None, *, keys_only=False):
    """Read the selected resources without loading the complete CEP into memory."""
    data = {}
    with path.open("rb") as stream:
        header = stream.read(160)
        if header[:8] != b"HAK V1.0":
            raise ValueError(f"Neplatný HAK {path}")
        count, _, keys_at, resources_at = struct.unpack_from("<4I", header, 16)
        stream.seek(keys_at)
        keys = stream.read(count * 24)
        stream.seek(resources_at)
        offsets = stream.read(count * 8)
        for raw, slot, kind, _ in struct.iter_unpack("<16sIHH", keys):
            if types is None or kind in types:
                key = raw.rstrip(b"\0").decode("ascii").lower(), kind
                if keys_only:
                    data[key] = b""
                    continue
                start, size = struct.unpack_from("<II", offsets, slot * 8)
                stream.seek(start)
                data[key] = stream.read(size)
    return data


def tables(raw):
    lines = [row.strip() for row in raw.decode("latin1").splitlines() if row.strip()]
    if len(lines) > 1 and lines[1].startswith("DEFAULT:"):
        del lines[1]
    rows = {}
    for row in lines[2:]:
        fields = row.split(None, 1)
        if len(fields) == 2 and fields[0].isdigit():
            rows[int(fields[0])] = fields[1]
    return lines[1].split(), rows


def merged_tables(game, art, upstream):
    maps = {}
    for key, raw in tuple(art.items()):
        name, kind = key
        if kind != TYPE["2da"] or name.startswith("hvd_"):
            continue
        columns, source = tables(raw)
        vanilla_cols, vanilla = tables(game.read(name, "2da"))
        base_cols, base = tables(upstream.get(key, game.read(name, "2da")))
        if [c.lower() for c in columns] != [c.lower() for c in vanilla_cols] or [
            c.lower() for c in columns
        ] != [c.lower() for c in base_cols]:
            raise ValueError(f"Nesouhlasí schéma {name}.2da")
        changed = {index: row for index, row in source.items()
                   if row.split() != vanilla.get(index, "").split() and set(row.split()) != {"****"}}
        assignments = {}
        lookup_column = {"placeables": 2, "cloakmodel": 0, "loadscreens": 2}.get(name)
        lookup = {}
        if lookup_column is not None:
            for index, row in base.items():
                fields = shlex.split(row, posix=False)
                if len(fields) > lookup_column and fields[lookup_column] != "****":
                    lookup[fields[lookup_column].lower()] = index
        free = max(base) + 1
        for index, row in changed.items():
            existing = base.get(index, "")
            if name == "itemprops":
                previous = existing.split()
                baseline = vanilla[index].split()
                changes = row.split()
                if not len(previous) == len(baseline) == len(changes) == len(columns):
                    raise ValueError(f"Neúplný řádek itemprops {index}")
                base[index] = " ".join(new if new != default else current
                                       for new, default, current in zip(changes, baseline, previous))
                continue
            if lookup_column is not None:
                value = shlex.split(row, posix=False)[lookup_column].lower()
                target = lookup.get(value)
                if target is None:
                    target = index if set(existing.split()) <= {"****"} else free
                    lookup[value] = target
            else:
                if set(existing.split()) - {"****"} and existing.split() != row.split():
                    raise ValueError(f"Obsazené číslo {index} v {name}.2da")
                target = index
            free = max(free, target + 1)
            assignments[index] = target
            base[target] = row
        maps[name] = assignments
        art[key] = table_data(columns, base)
    return maps


def namespace_inventory(game, art, upstream, mapping, occupied):
    """Keep CEP's complete sets of stock inventory icons untouched."""
    data_type = TYPE["2da"]
    key = "baseitems", data_type
    columns, rows = tables(upstream.get(key, game.read("baseitems", "2da")))
    item_class = next(index for index, value in enumerate(columns) if value.lower() == "itemclass")
    namespaces = {24: ("it_smlmisc", "it_hvseal"), 29: ("it_midmisc", "it_hvstone"),
                  74: ("it_book", "it_hvbook")}
    replacements = {}
    for base, (stock, unique) in namespaces.items():
        fields = shlex.split(rows[base], posix=False)
        if len(fields) != len(columns) or fields[item_class].lower() != stock:
            raise ValueError(f"Nesouhlasí předloha typu předmětu {base}")
        fields[item_class] = unique
        new_base = max(rows) + 1
        rows[new_base] = " ".join(fields)
        for (resource, kind), payload in tuple(art.items()):
            if not resource.startswith((stock + "_", "i" + stock + "_")):
                continue
            suffix = resource.rsplit("_", 1)[1]
            if not suffix.isdigit():
                continue
            name = resource.replace(stock, unique)
            if (name, kind) in occupied or (name, kind) in art:
                raise ValueError(f"Obsazené jméno prostředku {name}")
            del art[resource, kind]
            art[name, kind] = payload.replace(resource.encode(), name.encode()) if kind == TYPE["mdl"] else payload
            replacements[base, int(suffix)] = new_base
    art[key] = table_data(columns, rows)

    style = "hvd_iounstyle", data_type
    columns, rows = tables(art[style])
    art[style] = table_data(columns, {
        row: f"{data.split()[0]} {replacements[29, 220 + row]}" for row, data in rows.items()
    })

    # The cloak appearance refers separately to its texture and inventory palette.
    key = "cloakmodel", data_type
    columns, rows = tables(art[key])
    row_index = next(i for i, row in rows.items() if row.split()[0] == "DruhaObloha")
    fields = rows[row_index].split()
    palette = int(fields[columns.index("TEXTURE")])
    prefixes = ("cloak_", "icloak_m_")
    free = next(i for i in range(1, 256)
                if all((f"{prefix}{i:03d}", TYPE["plt"]) not in occupied for prefix in prefixes))
    for prefix in prefixes:
        art[f"{prefix}{free:03d}", TYPE["plt"]] = art.pop((f"{prefix}{palette:03d}", TYPE["plt"]))
    fields[columns.index("TEXTURE")] = str(free)
    fields[columns.index("ICON")] = str(free)
    rows[row_index] = " ".join(fields)
    art[key] = table_data(columns, rows)
    mapping["baseitems"] = replacements


def transfer_areas(resources, source, mountain, mapping):
    ifo = decode(source, "module", "ifo")
    areas = [entry.value("Area_Name") for entry in ifo.value("Mod_Area_list")]
    for name in areas:
        standalone_area = decode(source, name, "are")
        are = decode(mountain if name == "hvd_camp" else source, name, "are")
        are.fields["Name"] = standalone_area.fields["Name"]
        screen = standalone_area.value("LoadScreenID")
        are.fields["LoadScreenID"] = word(mapping["loadscreens"][screen])
        if name != "hvd_camp":
            sky = are.value("SkyBox")
            are.fields["SkyBox"] = bite(mapping["skyboxes"].get(sky, sky))
        encode(resources, name, "are", are)

        git = decode(source, name, "git")
        for prop in git.value("Placeable List", []):
            appearance = prop.value("Appearance")
            if appearance in mapping["placeables"]:
                prop.fields["Appearance"] = dword(mapping["placeables"][appearance])
        if name == "hvd_camp":
            new_threshold = next(p for p in git.value("Placeable List")
                                 if p.value("Appearance") == mapping["placeables"][
                                     decode(source, "hvd_sill00", "utp").value("Appearance")])
            git = decode(mountain, name, "git")
            gic = decode(mountain, name, "gic")
            marker = next(w for w in git.value("WaypointList") if w.value("Tag") == "hvd_route")
            for axis, key in zip("XYZ", ("XPosition", "YPosition", "ZPosition"), strict=True):
                new_threshold.fields[axis] = flt(marker.value(key) + (.10 if axis == "Z" else 0))
            new_threshold.fields["TemplateResRef"] = ref("hvd_sill00")
            git.value("Placeable List").append(new_threshold)
            gic.value("Placeable List").append(Record(new_threshold.ident, Comment=string("")))
            encode(resources, name, "gic", gic)
        elif name == "hvd_rim":
            gic = decode(source, name, "gic")
            mount = decode(mountain, name, "git")
            index = next(i for i, t in enumerate(git.value("TriggerList")) if t.value("Tag") == "hvt_rim_camp")
            git.value("TriggerList")[index] = next(t for t in mount.value("TriggerList") if t.value("Tag") == "kv_r_c")
            encode(resources, name, "gic", gic)
        encode(resources, name, "git", git)

    for name, kind in source:
        if kind == TYPE["utp"]:
            template = decode(source, name, "utp")
            appearance = template.value("Appearance")
            if appearance in mapping["placeables"]:
                template.fields["Appearance"] = dword(mapping["placeables"][appearance])
                encode(resources, name, "utp", template)
        elif kind == TYPE["uti"]:
            item = decode(source, name, "uti")
            appearance = item.value("ModelPart1")
            base = item.value("BaseItem")
            model = (base, appearance)
            if model in mapping["baseitems"]:
                item.fields["BaseItem"] = integer(mapping["baseitems"][model])
                encode(resources, name, "uti", item)
            elif base == 80 and appearance in mapping["cloakmodel"]:
                item.fields["ModelPart1"] = bite(mapping["cloakmodel"][appearance])
                encode(resources, name, "uti", item)


def install_events(resources, base, mount, market, observatory, game, compiler):
    ifo = decode(base, "module", "ifo")
    mountain = decode(mount, "module", "ifo")
    selection = decode(market, "module", "ifo")
    stand = decode(observatory, "module", "ifo")
    ifo.fields.update({
        "Mod_Area_list": mountain.fields["Mod_Area_list"],
        "Mod_HakList": lst([Record(8, Mod_Hak=string(HAK)), *(
            row for row in mountain.value("Mod_HakList") if row.value("Mod_Hak") != LEGACY_ART
        )]),
        "Mod_Name": localized("Kandelábrie I - Hvězdárna a výlohy"),
        "VarTable": lst([*ifo.value("VarTable", []), *stand.value("VarTable", [])]),
    })
    events = {
        "Mod_OnModLoad": ("k1f_load", selection.value("Mod_OnModLoad"), "hvd_load"),
        "Mod_OnClientEntr": ("k1f_enter", selection.value("Mod_OnClientEntr"), "hvd_client"),
        "Mod_OnAcquirItem": ("k1f_pickup", ifo.value("Mod_OnAcquirItem"), "hvd_pickup"),
        "Mod_OnPlrEqItm": ("k1f_equip", ifo.value("Mod_OnPlrEqItm"), "hvd_gear_equip"),
        "Mod_OnPlrRest": ("k1f_rest", ifo.value("Mod_OnPlrRest"), "hvd_ioun_rest"),
    }
    activate = ifo.value("Mod_OnActvtItem")
    ifo.fields["Mod_OnActvtItem"] = ref("k1f_activate")
    wrappers = {"k1f_activate": f"""void main()
{{
    object item = GetItemActivated();
    if (GetLocalInt(item, "hvd_ioun_kind") || GetResRef(item) == "hvd_shape_seal")
        ExecuteScript("hvd_ioun_use", OBJECT_SELF);
    else ExecuteScript("{activate}", OBJECT_SELF);
}}
"""}
    scripts = Path(__file__).with_name("skripty")
    for name in ("k1f_rope", "k1f_sacred", "k1f_frost_see", "k1f_frost_death",
                 "k1f_frost_loot", "k1f_frost_share", "k1f_fire_use", "k1f_fire_close",
                 "k1f_fire_done", "k1f_fire_state"):
        wrappers[name] = (scripts / (name + ".nss")).read_text(encoding="utf-8")
    for field, (wrapper, original, added) in events.items():
        ifo.fields[field] = ref(wrapper)
        wrappers[wrapper] = f'''void main()
{{
    ExecuteScript("{original}", OBJECT_SELF);
    ExecuteScript("{added}", OBJECT_SELF);
}}
'''
    with TemporaryDirectory(prefix="k1-events-") as directory:
        sources = Path(directory)
        for name, code in wrappers.items():
            (sources / (name + ".nss")).write_text(code, encoding="utf-8")
        compiled = {}
        compile_scripts(compiled, game, compiler, sources)
        for filename, code in compiled.items():
            name, extension = filename.split(".")
            resources[name, TYPE[extension]] = name, code
    encode(resources, "module", "ifo", ifo)
    return [entry.value("Mod_Hak") for entry in ifo.value("Mod_HakList")]


def merge(base, mountain, market, observatory):
    resources = dict(base)
    for key, item in mountain.items():
        name, _ = key
        if key not in GLOBAL and not name.startswith(("hvd_", "hvi_", "hvw_", "hvb_", "hvl_", "hvs_")):
            resources[key] = item
    for key, item in market.items():
        if key in GLOBAL or item == base.get(key):
            continue
        if resources.get(key) not in (base.get(key), item):
            raise ValueError(f"Kolize Hvězdné hory a výloh {key}")
        resources[key] = item
    for key, item in observatory.items():
        if key not in GLOBAL:
            if key in base and resources[key] != item:
                raise ValueError(f"Kolize Hvězdárny a původní Kandelábrie {key}")
            resources[key] = item

    journal = decode(base, "module", "jrl")
    categories = journal.value("Categories")
    used = {entry.value("Tag").lower() for entry in categories}
    for quest in decode(observatory, "module", "jrl").value("Categories", []):
        if quest.value("Tag").lower() in used:
            raise ValueError(f"Opakovaný deníkový záznam {quest.value('Tag')}")
        categories.append(quest)
    encode(resources, "module", "jrl", journal)
    return resources


def install_valley_rope(resources, art):
    model = "k1f_ropepost"
    rope = Mesh()
    rope.box(BASALT, 0, 0, .13, 1.03, .76, .52)
    rope.box(LIMESTONE, 0, 0, .92, .42, .42, 1.42)
    rope.box(BASALT, 0, 0, 1.61, .49, .49, .18)
    for z in (.98, 1.08, 1.18):
        rope.tube(GILT, (0, 0, z - .026), (0, 0, z + .026), .255, sides=12)
    rope.trace(GILT, (0, -.22, 1.09), (.85, -.16, .95), .10)
    rope.trace(GILT, (.85, -.16, .95), (1.45, -.13, .52), .10)
    table_key = "placeables", TYPE["2da"]
    columns, rows = tables(art[table_key])
    appearance = max(rows) + 1
    rows[appearance] = f"{model} 8932 {model} **** **** **** **** 0 1 0 **** **** 1"
    art[model, TYPE["mdl"]] = rope.mdl(model)
    art[table_key] = table_data(columns, rows)

    code = "draudo"
    git, gic = (decode(resources, code, extension) for extension in ("git", "gic"))
    placed = Area(code, "", "", 1, 1, [], "")
    sides = (
        ("low", "Lano na horní stezku", (77.75, 6.7, 15.11), 0, "kv_v_sedlo"),
        ("high", "Lano dolů do Sněhového Údolí", (107.15, 7.0, 25.49), 180, "k1f_rope_landing"),
    )
    for side, label, (x, y, z), facing, dest in sides:
        tag = "k1f_rope_" + side
        placed.prop(appearance, label, x, y, z=z, tag=tag, bearing=facing,
                    action="climb", landing=dest)
        item = placed.places[-1]
        item.fields.update(OnUsed=ref("k1f_rope"), TemplateResRef=ref(tag), LocName=localized(label))
        placed.point(tag + "_map", x, y, facing, label, z=z)
        placed.waypoints[-1].fields.update(LocalizedName=localized(label), MapNote=localized(label))
        template = Record(PaletteID=bite(0), **{field: value for field, value in item.fields.items()
                          if field not in ("X", "Y", "Z", "Bearing")})
        encode(resources, tag, "utp", template)
    placed.point("k1f_rope_landing", 75.5, 6.0, 270, z=15.10)
    append(git, gic, "Placeable List", placed.places)
    append(git, gic, "WaypointList", placed.waypoints)
    encode(resources, code, "git", git)
    encode(resources, code, "gic", gic)


def prepare_mountain_camp(resources, art):
    _, appearances = tables(art["placeables", TYPE["2da"]])
    models = {fields[2].lower(): index for index, row in appearances.items()
              if len(fields := shlex.split(row, posix=False)) > 2}
    cairn = models["kv_cairn"]
    oathstone = models["plc_x0_rs1"]
    reference = decode(resources, "kanzap01", "git")
    stock_fire = next(place for place in reference.value("Placeable List") if place.value("Tag") == "Ohnist")
    stock_rest = next(trigger for trigger in reference.value("TriggerList") if trigger.value("Tag") == "RestArea")
    menu = decode(resources, stock_fire.value("Conversation"), "dlg")
    menu.fields.update(EndConversation=ref("k1f_fire_done"), EndConverAbort=ref("k1f_fire_done"))
    encode(resources, "k1f_fire_menu", "dlg", menu)
    for area in ("sevkanddr", "draudo", "kv_vystup", "hvd_camp", "hvd_rim"):
        git, gic = (decode(resources, area, field) for field in ("git", "gic"))
        kept = []
        comments = []
        for place, comment in zip(git.value("Placeable List"), gic.value("Placeable List"), strict=True):
            name = place.value("LocName") or place.value("LocalizedName")
            label = next(iter(name[1].values()), b"").decode("cp1250") if name else ""
            if area == "hvd_camp" and place.value("Tag") == "hvd_campfire":
                fields = dict(stock_fire.fields)
                fields.update({key: place.fields[key] for key in ("X", "Y", "Z", "Bearing")})
                fields.update(LocName=localized("Táborové ohniště"), Description=localized(
                    "V závětří u ohně můžeš odpočívat. Do ohniště lze vložit syrové maso a opéct je."),
                    Conversation=ref("k1f_fire_menu"), OnUsed=ref("k1f_fire_use"), OnClosed=ref("k1f_fire_close"))
                kept.append(Record(place.ident, **fields))
                comments.append(comment)
            elif area == "hvd_camp" and label == "Kamenný mezník Výstupové římsy":
                place.fields.update(Tag=string("k1f_sacred_stone"), LocName=localized("Kámen vyvolených"),
                                    Description=localized("Tato stezka je posvátná. Kráčet po ní smějí jen vyvolení."),
                                    Appearance=dword(oathstone), Static=bite(0), Useable=bite(1),
                                    Plot=bite(1), OnUsed=ref("k1f_sacred"))
                kept.append(place)
                comments.append(comment)
            elif place.value("Appearance") != cairn and not (area == "hvd_rim" and label == "Zlomený mezník"):
                kept.append(place)
                comments.append(comment)
        git.fields["Placeable List"] = lst(kept)
        gic.fields["Placeable List"] = lst(comments)
        for marker in git.value("WaypointList"):
            if marker.value("Tag") in ({"kv_tabor_mapa", "hvd_route"} if area == "hvd_camp" else {"kv_tabor_mapa"}):
                marker.fields.update(HasMapNote=bite(0), MapNoteEnabled=bite(0))
        if area == "hvd_camp":
            rest = next(t for t in git.value("TriggerList") if t.value("Tag") == "RestArea")
            rest.fields.update({key: stock_rest.fields[key] for key in ("ScriptOnEnter", "ScriptOnExit")})
        encode(resources, area, "git", git)
        encode(resources, area, "gic", gic)


def install_frost_dragon(resources, game_assets):
    dragon_key = "k1f_frostwyrm"
    dragon = decode(resources, "drggreen004", "utc")
    white = gff_decode(game_assets.read("nw_drgwhite003", "utc"), "latin1")
    skin = decode(resources, "it_creitemdrl001", "uti")
    white_skin = gff_decode(game_assets.read("nw_it_creitemdru", "uti"), "latin1")
    skin_key = "k1f_frost_skin"
    skin.fields.update(Tag=string(skin_key), TemplateResRef=ref(skin_key))
    skin.fields["PropertiesList"] = lst([
        *(prop for prop in skin.value("PropertiesList") if prop.value("PropertyName") != 20),
        *(prop for prop in white_skin.value("PropertiesList") if prop.value("PropertyName") in (20, 24)),
    ])
    encode(resources, skin_key, "uti", skin)
    for item in dragon.value("Equip_ItemList"):
        if item.value("EquippedRes") == "it_creitemdrl001":
            item.fields["EquippedRes"] = ref(skin_key)
    innate = list(white.value("SpecAbilityList"))
    # Native Ice Storm and Cone of Cold, twice each, at the caster level of Arg’Krah's spells.
    for spell in (368, 368, 25, 25):
        innate.append(Record(4, Spell=word(spell), SpellFlags=bite(1), SpellCasterLevel=bite(15)))
    dragon.fields.update(
        TemplateResRef=ref(dragon_key), Tag=string(dragon_key), FirstName=localized("Prastarý ledový drak"),
        Appearance_Type=white.fields["Appearance_Type"], SoundSetFile=white.fields["SoundSetFile"],
        PortraitId=white.fields["PortraitId"], Conversation=ref(""),
        Description=localized("Starý strážce rozsedliny. Na bílé šupiny mu sedá jinovatka."),
        SpecAbilityList=lst(innate), ItemList=lst([]), Lootable=bite(0),
        ScriptOnNotice=ref("k1f_frost_see"), ScriptDeath=ref("k1f_frost_death"),
    )
    encode(resources, dragon_key, "utc", dragon)
    area = "kv_vystup"
    git = decode(resources, area, "git")
    instance = next(record for record in git.value("Encounter List") if record.value("Tag") == "kv_dragon")
    template = gff_decode(resources["kv_dragon", 2040][1], "latin1")
    for encounter in (instance, template):
        members = encounter.value("CreatureList")
        if len(members) != 1:
            raise ValueError("Dutina pod ledem nemá očekávaný jediný střet s drakem.")
        members[0].fields.update(ResRef=ref(dragon_key), CR=dragon.fields["ChallengeRating"])
    resources["kv_dragon", 2040] = "kv_dragon", gff_encode("ute", template, "latin1")
    encode(resources, area, "git", git)

    stock = next(place for place in decode(resources, "slotzbran", "git").value("Placeable List")
                 if place.value("Tag") == "container_socket_tier3")
    contents = list(dict.fromkeys(item.value("TemplateResRef") for item in stock.value("ItemList")))
    metals = ("wswmgs4", "astralcep4", "wswmrp4", "wswmsc4")
    slots = [item for item in contents if item.startswith("slot_3_0_")]
    stones = [item for item in contents if item.startswith("kamenslot_")
              and (item.endswith("_09") or item == "kamenslot_at4")]
    pools = {"metal": metals, "slot": slots, "stone": stones}
    rolls = {}
    for kind, choices in pools.items():
        if not choices or any((item, TYPE["uti"]) not in resources for item in choices):
            raise ValueError(f"Chybí předlohy kořisti ledového draka pro {kind}.")
        rolls[f"k1f_{kind}_count"] = len(choices)
        rolls.update({f"k1f_{kind}_{index}": item for index, item in enumerate(choices)})
    remains = "k1f_frost_bones"
    fields = object_fields(remains, "Ostatky ledového draka", "Mezi kostmi se pod sněhem leskne dračí kořist.")
    fields.update(LocName=localized("Ostatky ledového draka"),
                  Description=localized("Mezi kostmi se pod sněhem leskne dračí kořist."),
                  TemplateResRef=ref(remains), Appearance=dword(186), PaletteID=bite(0),
                  Static=bite(0), Useable=bite(1), HasInventory=bite(0), OnUsed=ref("k1f_frost_loot"),
                  Plot=bite(1), VarTable=variables(**rolls))
    encode(resources, remains, "utp", Record(**fields))


def build_final(base, mountain, market, observatory, profile, game, compiler, output):
    for path, expected in ((base, BASE_SHA), (mountain, APPROACH_SHA), (market, MARKET_SHA)):
        if digest(path) != expected:
            raise ValueError(f"Nesouhlasí ověřený vstup {path}")
    head, local, base_data = read_archive(base)
    _, _, mount_data = read_archive(mountain)
    _, _, market_data = read_archive(market)
    _, _, obs_data = read_archive(observatory)
    art_source = observatory.with_name("hvd_obs_v24.hak")
    art = hak_files(art_source)
    upstream = {}
    game_assets = GameResources(game)
    occupied = set(game_assets.index)
    old_art = profile / "hak" / (LEGACY_ART + ".hak")
    mount_info = decode(mount_data, "module", "ifo")
    for entry in mount_info.value("Mod_HakList"):
        path = profile / "hak" / (entry.value("Mod_Hak") + ".hak")
        for key, data in hak_files(path, {TYPE["2da"]}).items():
            if key in art or key == ("baseitems", TYPE["2da"]):
                upstream.setdefault(key, data)
        if entry.value("Mod_Hak") != LEGACY_ART:
            occupied.update(hak_files(path, keys_only=True))
    mapping = merged_tables(game_assets, art, upstream)
    namespace_inventory(game_assets, art, upstream, mapping, occupied)
    for key, data in hak_files(old_art).items():
        name, kind = key
        if (kind != TYPE["2da"] and key not in occupied and
                not name.startswith(("iit_", "it_", "cloak_", "icloak_"))):
            art.setdefault(key, data)
    resources = merge(base_data, mount_data, market_data, obs_data)
    transfer_areas(resources, obs_data, mount_data, mapping)
    prepare_mountain_camp(resources, art)
    install_valley_rope(resources, art)
    install_frost_dragon(resources, game_assets)
    required = install_events(resources, base_data, mount_data, market_data, obs_data, game, compiler)
    output.mkdir()
    with (output / MODULE).open("xb") as file:
        write_archive(file, head, local, resources)
    (output / (HAK + ".hak")).write_bytes(erf_encode(
        {f"{name}.{EXT[kind]}": payload for (name, kind), payload in art.items()}, "HAK"
    ))
    manifest = {
        "inputs": {name: digest(path) for name, path in (
            ("kandelabrie", base), ("hvezdna_hora", mountain), ("vylohy", market),
            ("hvezdarna", observatory), ("hvezdarna_hak", art_source)
        )},
        "outputs": {path.name: digest(path) for path in output.iterdir()},
        "haks": required,
        "tlk": mount_info.value("Mod_CustomTlk") + ".tlk",
        "areas": len(mount_info.value("Mod_Area_list")),
    }
    (output / "obsah.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(manifest, indent=2))


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    for argument in ("base", "mountain", "market", "observatory", "profile", "game", "compiler", "output"):
        cli.add_argument("--" + argument, type=Path, required=True)
    build_final(**vars(cli.parse_args()))

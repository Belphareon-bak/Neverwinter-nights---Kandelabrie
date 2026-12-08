#!/usr/bin/env python3
"""Vlož frakční války do doloženého MODu Kandelábrie I."""

import argparse
from copy import deepcopy
import json
from math import atan2, cos, degrees, dist, radians, sin
from pathlib import Path
import re
import subprocess
import sys
from tempfile import NamedTemporaryFile, TemporaryDirectory

HERE = Path(__file__).resolve().parent
OBSERVATORY = HERE.parents[1] / "dungeony" / "hvezdarna-druheho-nebe"
sys.path[:0] = [str(OBSERVATORY / "zdroje"), str(OBSERVATORY / "napojeni")]

from aurora import (SHORT, TYPE, GameResources, Record, bite, dword, flt, gff_decode,
                    gff_encode, integer, loc, lst, ref, string, word)
from sestav_k1 import digest, read_archive, write_archive
import buildy
import nativni

CONFIG = json.loads((HERE / "svet.json").read_text())
BASE_SHA = "c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66"
ENCODING = "cp1250"
REGISTER_APPEARANCE = 2972
REGISTER, RELIQUARY, CAGE, CACHE = range(1, 5)
EQUIPMENT = (
    {2: "nw_aarcl004", 16: "nw_wswls001", 32: "nw_ashsw001"},
    {2: "nw_aarcl001", 16: "nw_wbwsh001", 1 << 11: "nw_wamar001"},
    {2: "nw_aarcl001", 16: "nw_wblml001", 32: "nw_ashsw001"},
)


def variables(**values):
    return lst([Record(0, Name=string(name), Type=dword(1), Value=integer(value))
                for name, value in values.items()])


def put(records, name, ext, raw):
    key = name, TYPE[ext]
    if key in records or not 1 <= len(name) <= 16:
        raise ValueError(f"Kolize nebo neplatný ResRef {name}.{ext}")
    records[key] = name, raw


def config_script(rules):
    def lookup(function, values):
        body = [f"string {function}(int id)", "{"]
        body.extend(f'    if (id == {i}) return "{value}";' for i, value in enumerate(values, 1))
        return "\n".join([*body, '    return "";', "}"])

    factions = CONFIG["factions"]
    guilds = " ".join(f"if (side == {i}) return {row['pgs']};"
                      for i, row in enumerate(factions, 1) if row["pgs"])
    parts = [
        lookup("KfName", [row["name"] for row in factions]),
        lookup("KfOath", [row.get("oath", "") for row in factions]),
        lookup("KfRelic", CONFIG["relics"]),
        lookup("KfRelicBonus", CONFIG["relic_bonuses"]),
        lookup("KfRole", CONFIG["roles"]),
        lookup("KfStronghold", [row["stronghold"] for row in factions]),
        lookup("KfExpeditionRegion", [row["region"] for row in CONFIG["expeditions"]]),
        lookup("KfGateHint", [" / ".join(gate["name"] for gate in row["city"]["gates"]) for row in factions]),
        lookup("KfGateLabel", [gate["name"] for row in factions for gate in row["city"]["gates"]]),
        "int KfGuild(int side) { " + guilds + " return 0; }",
        "int KfMaxLevel() { return " + str(max(CONFIG["levels"])) + "; }",
        f"const int KF_FACTION_COUNT = {len(factions)};",
        f"const int KF_RELIC_COUNT = {len(CONFIG['relics'])};",
        f"const int KF_GATE_COUNT = {sum(len(row['city']['gates']) for row in factions)};",
        f"const int KF_PAID_MAX_LEVEL = {buildy.MAX_LEVEL};",
        lookup("KfPaidName", buildy.NAMES),
    ]
    for function, entries in (("KfPaidPrice", buildy.PRICES), ("KfPaidTier", buildy.TIERS)):
        if function == "KfPaidPrice":
            body = " ".join(f"if (level == {i}) return {value};" for i, value in entries.items())
            parts.append(f"int {function}(int level) {{ {body} return 0; }}")
        else:
            body = " ".join(f'if (level == {i}) return "{value}";' for i, value in entries.items())
            parts.append(f'string {function}(int level) {{ {body} return ""; }}')
    for name, spells in (
        ("MageBuff", buildy.MAGE_BUFFS), ("ClericBuff", buildy.CLERIC_BUFFS),
        ("MageAttack", buildy.MAGE_ATTACK), ("ClericAttack", buildy.CLERIC_ATTACK),
        ("ClericHeal", buildy.CLERIC_HEAL),
    ):
        array = json.dumps([rules.id("SPELL", spell) for spell in spells], separators=(",", ":"))
        parts.append(f'json Kf{name}() {{ return JsonParse("{array}"); }}')
    parts.extend(f"const int KF_{key.upper()} = {value};" for key, value in CONFIG["balance"].items())
    return "\n\n".join(parts) + "\n"


def scripts(records, game, compiler, sources=None):
    replacements = {}
    recompile = {}
    if sources is None:
        sources = {p.name: p.read_text() for p in (HERE / "skripty").glob("*.nss")}
        stock = GameResources(game)
        sources["kf_config.nss"] = config_script(buildy.Rules(stock))
        replacements = nativni.module_hooks(records)
        spells = nativni.extend_hooks(records, stock)
        replacements.update(spells)
        recompile = nativni.craft_callers(records)
        print(f"Prodloužení: {len(spells)} skriptů kouzel. Řemesla: {len(recompile)} hlavních skriptů.", flush=True)
    raw_sources = {Path(name).stem: script.encode(ENCODING) for name, script in sources.items()}
    raw_sources.update(recompile)
    raw_sources.update(replacements)
    with TemporaryDirectory(prefix="kf-compile-") as directory:
        work = Path(directory)
        source, compiled = work / "source", work / "compiled"
        source.mkdir()
        compiled.mkdir()

        def write_source(name, raw):
            target = source / (name + ".nss")
            if target.exists():
                return
            target.write_bytes(raw)
            for entry in nativni.INCLUDE.findall(raw):
                include = entry.decode("ascii").lower()
                old = records.get((include, TYPE["nss"]))
                if include in raw_sources:
                    write_source(include, raw_sources[include])
                elif old:
                    write_source(include, old[1])

        mains = []
        allowed = set()
        for name, raw in sorted(raw_sources.items()):
            write_source(name, raw)
            if name in replacements:
                records.pop((name, TYPE["nss"]), None)
                allowed.add((name, TYPE["nss"]))
            if name in replacements or name not in recompile:
                put(records, name, "nss", raw)
            if nativni.MAIN.search(raw):
                mains.append(source / (name + ".nss"))
        subprocess.run(
            [str(compiler), "--root", str(game), "--userdirectory", str(work),
             "--dirs", str(source), "--nwn-encoding", "windows-1250", "-j", "2",
             "-c", "-d", str(compiled), *map(str, mains)],
            cwd=source, check=True, timeout=300,
        )
        for main in mains:
            code = (compiled / (main.stem + ".ncs")).read_bytes()
            if not code.startswith(b"NCS V1.0"):
                raise ValueError(f"Neplatný NCS pro {main.stem}")
            if main.stem in replacements or main.stem in recompile:
                records.pop((main.stem, TYPE["ncs"]), None)
                allowed.add((main.stem, TYPE["ncs"]))
            put(records, main.stem, "ncs", code)
    return allowed


def placeable(key, title, appearance, action, side=0, inventory=False):
    on_click = "kf_click" if action else ""
    if inventory:
        on_click = "kf_cache_click"
    return Record(
        TemplateResRef=ref(key), Tag=string(key), LocName=loc(title.encode(ENCODING)),
        Description=loc("Válečná služba Kandelábrie.".encode(ENCODING)),
        Appearance=dword(appearance), Type=bite(0), Static=bite(0), Useable=bite(1), Plot=bite(1),
        Lockable=bite(inventory), Locked=bite(inventory), HasInventory=bite(inventory),
        Faction=dword(2), AnimationState=bite(0), HP=word(100), CurrentHP=word(100),
        OnUsed=ref("kf_use" if action else ""), OnClick=ref(on_click),
        OnOpen=ref("kf_loot" if inventory else ""), OnClosed=ref(""), TrapFlag=bite(0),
        ItemList=lst([]), VarTable=variables(kf_station=side, kf_action=action),
    )


def waypoint(key, point, title=""):
    x, y, z, angle = point
    return Record(
        5, TemplateResRef=ref("nw_waypoint001"), Tag=string(key),
        LocalizedName=loc((title or key).encode(ENCODING)),
        HasMapNote=bite(bool(title)), MapNoteEnabled=bite(bool(title)),
        MapNote=loc(title.encode(ENCODING)), Appearance=bite(1), LinkedTo=string(""),
        XPosition=flt(x), YPosition=flt(y), ZPosition=flt(z),
        XOrientation=flt(cos(radians(angle))), YOrientation=flt(sin(radians(angle))),
    )


def paid_dialogue():
    def line(text, script=""):
        return Record(0, Text=loc(text), Script=ref(script), Delay=dword(0xFFFFFFFF),
                      Animation=dword(0), AnimLoop=bite(1), Comment=string(""),
                      Sound=ref(""), Quest=string(""))

    replies = []
    links = []
    for order, text in (
        ("follow", "Pojď se mnou."),
        ("stay", "Hlídej tady."),
        ("post", "Vrať se na stanoviště."),
        ("buff", "Sešli posilovací kouzla na družinu."),
        ("", "To je vše."),
    ):
        params = lst([Record(0, Key=string("order"), Value=string(order))] if order else [])
        links.append(Record(0, Index=dword(len(replies)), IsChild=bite(0),
                            Active=ref("kf_paid_can" if order else ""), ConditionParams=params))
        reply = line(text, "kf_paid_reply" if order else "")
        reply.fields.update(ActionParams=params, EntriesList=lst([]))
        replies.append(reply)
    greeting = line("<CUSTOM9740>")
    greeting.fields.update(Speaker=string(""), RepliesList=lst(links))
    return Record(DelayEntry=dword(0), DelayReply=dword(0), NumWords=dword(0),
                  EndConversation=ref(""), EndConverAbort=ref(""), PreventZoomIn=bite(0),
                  EntryList=lst([greeting]), ReplyList=lst(replies),
                  StartingList=lst([Record(0, Index=dword(0), Active=ref(""))]))


def populate(records):
    areas = {}
    raid_entries = set()

    def git(area):
        if area not in areas:
            areas[area] = gff_decode(records[area, TYPE["git"]][1], "latin1")
        return areas[area]

    def add_point(area, key, point):
        git(area).value("WaypointList").append(waypoint(key, point))

    def add_object(area, key, point, title, appearance, script, side=0, inventory=False):
        x, y, z, angle = point
        blueprint = placeable(key, title, appearance, script, side, inventory)
        put(records, key, "utp", gff_encode("UTP", blueprint, "latin1"))
        placed = Record(9, **deepcopy(blueprint.fields))
        placed.fields.update(X=flt(x), Y=flt(y), Z=flt(z), Bearing=flt(radians(angle)))
        git(area).value("Placeable List").append(placed)

    for side, faction in enumerate(CONFIG["factions"], 1):
        area = faction["area"]
        for key, point in faction["places"].items():
            tag = f"kf_{key}{side}"
            if key == "claim":
                add_object(area, tag, point, "Schrána otisků", faction.get("claim_appearance", 76), RELIQUARY, side)
            elif key == "cage":
                add_object(area, tag, point, "Klec pro zajatce", 71, CAGE, side)
            elif key in ("desk", "home"):
                add_point(faction.get("master_area", area), tag, point)
            else:
                add_point(area, tag, point)
        if "door" in faction:
            doors = [node for node in git(faction["city"]["area"]).value("Door List")
                     if node.value("Tag") == faction["door"]]
            if len(doors) != 1 or doors[0].value("OnFailToOpen") != "pgs_door_ofto":
                raise ValueError(f"Vstupní dveře {faction['door']} mají jiné původní zapojení.")
            doors[0].fields["OnFailToOpen"] = ref("kf_druid_door")
        raid_entries.add(area)

    gate_id = 0
    for side, faction in enumerate(CONFIG["factions"], 1):
        city = faction["city"]
        raid_entries.add(city["area"])
        for gate in city["gates"]:
            gate_id += 1
            add_point(gate["from"], f"kf_gout{gate_id}", gate["outside"])
            arrival = gate.get("arrival")
            if "waypoint" in gate:
                ends = [node for node in git(city["area"]).value("WaypointList")
                        if node.value("Tag", "").lower() == gate["waypoint"]]
                if len(ends) != 1:
                    raise ValueError(f"Vstup {gate['name']} nemá jednoznačný původní cíl.")
                end = ends[0]
                facing = degrees(atan2(end.value("YOrientation", 0.0), end.value("XOrientation", 1.0)))
                native = [end.value(axis) for axis in ("XPosition", "YPosition", "ZPosition")] + [facing]
                if arrival is None:
                    arrival = native
                else:
                    add_point(city["area"], f"kf_gnat{gate_id}", native)
            git(city["area"]).value("WaypointList").append(Record(
                5, **waypoint(f"kf_gin{gate_id}", arrival).fields, VarTable=variables(kf_gate_side=side)))
            for slot, pos in enumerate(gate["guards"], 1):
                add_point(city["area"], f"kf_gg{gate_id}_{slot}", pos)

    for area in raid_entries:
        key = area, TYPE["are"]
        original = gff_decode(records[key][1], "latin1")
        previous = original.value("OnEnter", "")
        area_objects = git(area)
        variables_on_area = area_objects.value("VarTable", [])
        if any(node.value("Name") == "kf_previous_enter" for node in variables_on_area):
            raise ValueError(f"Kolize vstupního skriptu oblasti {area}.")
        area_objects.fields["VarTable"] = lst([*variables_on_area,
            Record(0, Name=string("kf_previous_enter"), Type=dword(3), Value=string(previous))])
        original.fields["OnEnter"] = ref("kf_raid_enter")
        records[key] = area, gff_encode("ARE", original, "latin1")

    patrol = CONFIG["patrol"]
    for key, point in patrol["places"].items():
        if key == "desk":
            add_object(patrol["area"], "kf_patdesk", point, "Hlášení zvědů", REGISTER_APPEARANCE, REGISTER)
        elif key == "loot":
            add_object(patrol["area"], "kf_cache", point, "Zásoby hlídky", 8, 0, inventory=True)
        else:
            add_point(patrol["area"], f"kf_pat{key}", point)
    if len(CONFIG["expeditions"]) != len(CONFIG["factions"]):
        raise ValueError("Každý spolek potřebuje dvojici skrýší v okolí svého sídla.")
    for side, route in enumerate(CONFIG["expeditions"], 1):
        add_point(route["area"], f"kf_road{side}", route["origin"])
        if len(route["sites"]) != 2:
            raise ValueError(f"{route['region']} potřebuje dvě skrýše.")
        for site, point in enumerate(route["sites"], 1):
            if dist(point["trail"][:3], point["chest"][:3]) > 3.0:
                raise ValueError(f"Skrýš u {route['region']} je příliš daleko od stezky.")
            add_point(route["area"], f"kf_trail{side}_{site}", point["trail"])
            add_object(route["area"], f"kf_find{side}_{site}", point["chest"], "Skrýš s kořistí", 8,
                       CACHE, side * 10 + site)
    for area, entry in areas.items():
        records[area, TYPE["git"]] = area, gff_encode("GIT", entry, "latin1")
    return set(areas), raid_entries


def creature(key, role, level, faction):
    name = "Válečný komisař" if role == 0 else CONFIG["roles"][role - 1]
    hp = 8 + level * (6 if role == 1 else 4)
    constitution = 12
    equipment = {} if role == 0 else dict(EQUIPMENT[role - 1])
    if role == 0:
        equipment[2] = "nw_aarcl001"
    return Record(
        TemplateResRef=ref(key), Tag=string(key), FirstName=loc(name), LastName=loc(""),
        Description=loc("Příslušník válečné posádky."), FactionID=word(faction),
        Race=bite(6), Appearance_Type=word(6), Appearance_Head=bite(5 + role),
        Gender=bite(0), Phenotype=integer(0), Color_Skin=bite(3), Color_Hair=bite(17),
        IsPC=bite(0), Plot=bite(role == 0), Disarmable=bite(0), BodyBag=bite(0),
        Str=bite(16 if role == 1 else 12), Dex=bite(16 if role == 2 else 12),
        Con=bite(constitution), Int=bite(10), Wis=bite(15 if role == 3 else 10), Cha=bite(10),
        NaturalAC=bite(min(7, level // 5)), WalkRate=integer(0), PerceptionRange=bite(11),
        HitPoints=(SHORT, hp - level), MaxHitPoints=(SHORT, hp), CurrentHitPoints=(SHORT, hp),
        fortbonus=(SHORT, 1), refbonus=(SHORT, 1), willbonus=(SHORT, 1),
        GoodEvil=bite(50), LawfulChaotic=bite(50), ChallengeRating=flt(level / 2),
        SkillList=lst([Record(0, Rank=bite(0)) for _ in range(28)]),
        FeatList=lst([Record(1, Feat=word(feat)) for feat in (2, 3, 4, 32, 45)]),
        ClassList=lst([Record(2, Class=integer({0: 4, 1: 4, 2: 7, 3: 2}[role]),
                              ClassLevel=(SHORT, level))]),
        Equip_ItemList=lst([Record(slot, EquippedRes=ref(item)) for slot, item in equipment.items()]),
        ItemList=lst([]), ScriptDeath=ref("kf_death" if role else ""),
    )


def drow_creature(key, role, level, faction, model):
    unit = creature(key, role, level, faction)
    for field in ("Race", "Appearance_Type", "Appearance_Head", "Gender", "Phenotype",
                  "Color_Skin", "Color_Hair", "Color_Tattoo1", "Color_Tattoo2"):
        if field in model.fields:
            unit.fields[field] = model.fields[field]
    return unit


def city_creature(key, level, faction, model, name):
    unit = drow_creature(key, 1, level, faction, model)
    for field in ("BodyPart_LFoot", "BodyPart_RFoot", "BodyPart_LShin", "BodyPart_RShin",
                  "BodyPart_LThigh", "BodyPart_RThigh", "BodyPart_Pelvis", "BodyPart_Torso",
                  "BodyPart_Neck", "BodyPart_LFArm", "BodyPart_RFArm", "BodyPart_LBicep",
                  "BodyPart_RBicep", "BodyPart_LHand", "BodyPart_RHand"):
        unit.fields[field] = model.fields.get(field, bite(1))
    unit.fields["FirstName"] = loc(name)
    items = [item for item in model.value("Equip_ItemList", []) if item.ident in (2, 4, 16, 32)]
    if items:
        unit.fields["Equip_ItemList"] = lst(items)
    return unit


def combat_factions(records):
    key = "repute", TYPE["fac"]
    table = gff_decode(records[key][1], "latin1")
    factions = table.value("FactionList")
    relations = table.value("RepList")
    defender, invader = len(factions), len(factions) + 1
    for label in ("Válečná posádka", "Válečná výprava"):
        factions.append(Record(0, FactionParentID=dword(0xFFFFFFFF),
                               FactionName=string(label.encode(ENCODING).decode("latin1")), FactionGlobal=word(0)))
    for source in range(len(factions)):
        for target in range(len(factions)):
            if source < defender and target < defender:
                continue
            reputation = 100 if source == target else 50
            if {source, target} == {defender, invader}:
                reputation = 0
            relations.append(Record(0, FactionID1=dword(source), FactionID2=dword(target),
                                    FactionRep=dword(reputation)))
    records[key] = "repute", gff_encode("FAC", table, "latin1")
    return defender, invader


def assemble(base, game, compiler, output):
    if digest(base) != BASE_SHA:
        raise ValueError("Vstupní MOD má jiný otisk než ověřená Kandelábrie I.")
    header, local, records = read_archive(base)
    before = records.copy()
    areas, raid_entries = populate(records)
    defenders, invaders = combat_factions(records)
    stock = GameResources(game)
    for item in {*[item for role in EQUIPMENT for item in role.values()], "nw_it_mpotion001", "nw_it_mpotion002"}:
        if (item, TYPE["uti"]) not in records:
            stock.read(item, "uti")
    for prefix, faction in (("unit", defenders), ("raid", invaders)):
        for role in range(1, 4):
            for level in CONFIG["levels"]:
                key = f"kf_{prefix}{role}_{level}"
                put(records, key, "utc", gff_encode("UTC", creature(key, role, level, faction)))
    for side, faction in enumerate(CONFIG["factions"], 1):
        city = faction["city"]
        model = gff_decode(records[city["guard"], TYPE["utc"]][1], "latin1")
        for level in (5, 10, 15, 20):
            key = f"kf_city{side}_{level}"
            put(records, key, "utc", gff_encode("UTC", city_creature(key, level, defenders, model, city["name"])))
    put(records, "kf_scribe", "utc", gff_encode("UTC", creature("kf_scribe", 0, 5, 2)))
    olath_guard = gff_decode(records["lyc_drowucitel", TYPE["utc"]][1], "latin1")
    olath_priestess = gff_decode(records["lyc_prvnidcera", TYPE["utc"]][1], "latin1")
    druid = gff_decode(records["dr_skladnik", TYPE["utc"]][1], "latin1")
    for prefix, faction in (("ddef", defenders), ("datk", invaders)):
        for role in range(1, 4):
            appearance = olath_priestess if role == 3 else olath_guard
            for level in CONFIG["levels"]:
                key = f"kf_{prefix}{role}_{level}"
                put(records, key, "utc", gff_encode("UTC", drow_creature(key, role, level, faction, appearance)))
    for prefix, allegiance in (("gdef", defenders), ("gatk", invaders)):
        for role in range(1, 4):
            for level in CONFIG["levels"]:
                key = f"kf_{prefix}{role}_{level}"
                unit = drow_creature(key, role, level, allegiance, druid)
                unit.value("ClassList")[0].fields["Class"] = integer(3 if role == 3 else 7)
                put(records, key, "utc", gff_encode("UTC", unit))
    put(records, "kf_dscribe", "utc", gff_encode("UTC", drow_creature("kf_dscribe", 0, 5, 2, olath_guard)))
    put(records, "kf_gscribe", "utc", gff_encode("UTC", drow_creature("kf_gscribe", 0, 5, 2, druid)))
    for key, unit in (("kf_master", creature("kf_master", 0, 5, 2)),
                      ("kf_dmaster", drow_creature("kf_dmaster", 0, 5, 2, olath_priestess)),
                      ("kf_gmaster", drow_creature("kf_gmaster", 0, 5, 2, druid))):
        unit.fields["ScriptDialogue"] = ref("kf_talk")
        put(records, key, "utc", gff_encode("UTC", unit))
    put(records, "kf_paid_dlg", "dlg", gff_encode("DLG", paid_dialogue()))
    rules = buildy.Rules(stock)
    for equipment in buildy.EQUIPMENT:
        for item in equipment.values():
            if (item, TYPE["uti"]) not in records:
                stock.read(item, "uti")
    for suffix in ("", "d"):
        for role in range(1, len(buildy.NAMES) + 1):
            if role == 5 and not suffix:
                continue
            for level in range(min(buildy.PRICES), buildy.MAX_LEVEL + 1):
                key = f"kf_p{suffix}{role}_{level}"
                unit = (drow_creature(key, 0, level, 2, olath_priestess if role == 3 else olath_guard)
                        if suffix else creature(key, 0, level, 2))
                put(records, key, "utc", gff_encode("UTC", buildy.configure(unit, rules, role, level, bool(suffix))))

    info = gff_decode(records["module", TYPE["ifo"]][1], "latin1")
    for event, previous, wrapper in (
        ("Mod_OnModLoad", "_ev_onmodload", "kf_load"),
        ("Mod_OnHeartbeat", "_ev_onheartbeat", "kf_tick"),
        ("Mod_OnPlrRest", "_ev_onrest", "kf_rest"),
        ("Mod_OnClientLeav", "_ev_onleave", "kf_leave"),
    ):
        if info.value(event) != previous:
            raise ValueError(f"Vstupní {event} má odlišné zapojení.")
        info.fields[event] = ref(wrapper)
    info.fields["Mod_Name"] = loc("Kandelábrie I · Frakční války".encode(ENCODING))
    records["module", TYPE["ifo"]] = "module", gff_encode("IFO", info, "latin1")
    hooks = scripts(records, game, compiler)
    changed = {key for key, value in before.items() if records[key] != value}
    required = {("module", TYPE["ifo"]), ("repute", TYPE["fac"]),
                *((area, TYPE["git"]) for area in areas), *((area, TYPE["are"]) for area in raid_entries)}
    if not required <= changed <= required | hooks:
        raise ValueError(f"Neočekávané změny vstupních prostředků {changed - (required | hooks)}")
    if any(not key[0].startswith("kf_") and key not in hooks for key in records.keys() - before.keys()):
        raise ValueError("Nový prostředek mimo jmenný prostor kf_.")
    with NamedTemporaryFile(dir=output.parent, prefix=".kf-", delete=False) as stream:
        temporary = Path(stream.name)
    try:
        with temporary.open("wb") as stream:
            write_archive(stream, header, local, records)
        output.hardlink_to(temporary)
    finally:
        temporary.unlink(missing_ok=True)
    print(f"{output}\nsha256 {digest(output)}\n{len(before)} původních prostředků, "
          f"{len(changed)} změněných, {len(records) - len(before)} přidaných")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    for option in ("base", "game", "compiler", "output"):
        cli.add_argument(f"--{option}", type=Path, required=True)
    args = cli.parse_args()
    try:
        if args.output.exists():
            raise FileExistsError(args.output)
        assemble(args.base.resolve(), args.game.resolve(), args.compiler.resolve(), args.output.resolve())
    except (OSError, ValueError, KeyError, subprocess.SubprocessError) as error:
        cli.exit(1, f"{error}\n")


if __name__ == "__main__":
    main()

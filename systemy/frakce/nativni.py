"""Vstupy do původního náboru, metamagie a řemesel K1."""

import re
import shlex

from aurora import TYPE


INCLUDE = re.compile(rb'^[ \t]*#include[ \t]+"([^"]+)"', re.M)
MAIN = re.compile(rb"^[ \t]*(?:void\s+main|int\s+StartingConditional)\s*\(", re.M)
GET_METAMAGIC = re.compile(rb"\bGetMetaMagicFeat\s*\(\s*\)")


def patch(raw, anchor, substitute):
    if b"\r\n" in raw:
        anchor, substitute = (part.replace(b"\n", b"\r\n") for part in (anchor, substitute))
    if raw.count(anchor) != 1:
        raise ValueError(f"V původním skriptu chybí jednoznačný vstup {anchor!r}")
    return raw.replace(anchor, substitute)


def module_hooks(records):
    def source(name):
        return records[name, TYPE["nss"]][1]

    xp = b"    GiveXPToCreature(oPC, nXP);"
    invite = b"    int iJoiningFee = GetModuleGuildJoiningFee (iJoiningGuild);"
    award = b"    int iNewValue = iCurrentValue + iValue;"
    craft = b"    int iNewSkill = iCurrentSkill + 1;"
    raise_skill = b"void ATS_RaiseTradeskill(object oPlayer, string sTradeSkillType, int iValue)\n{"
    bonus = b"""int KfCraftGain(object pc, string skill, int gain, int current)
{
    int space = ATS_GetMaxSkill(skill) - current - gain;
    if (gain <= 0 || space <= 0 || !KfHasPower(pc, KF_TOPAZ)) return gain;
    string key = "kf_craft_half_" + skill;
    int doubled = gain + ATS_GetPersistentInt(pc, key);
    int extra = doubled / 2;
    ATS_SetPersistentInt(pc, key, doubled % 2);
    if (extra > space) extra = space;
    return gain + extra;
}

"""
    affiliation = b"""    int iKfSide = KfGuildSide(iJoiningGuild, GetLocalString(oSender, "Player_Guild_Name"));
    if (iKfSide && !KfMayJoin(oPlayer, iKfSide))
    {
        SendMessageToPC(oPlayer, KfOath(iKfSide));
        return;
    }
"""
    return {
        "pwfxp": patch(source("pwfxp"), xp, xp + b'\n  SetLocalInt(oPC, "kf_xp_award", nXP);\n'
                       b'  ExecuteScript("kf_xp", oPC);'),
        "pgs_inv_accept": b'#include "kf_affil"\n' + patch(source("pgs_inv_accept"), invite,
                                                         affiliation + invite),
        "ats_inc_skill": b'#include "kf_artifact"\n' + patch(
            patch(source("ats_inc_skill"), raise_skill, bonus + raise_skill),
            award, b"    iValue = KfCraftGain(oPlayer, sTradeSkillType, iValue, iCurrentValue);\n" + award),
        "ats_inc_cr_begin": patch(source("ats_inc_cr_begin"), craft,
                                  b"    int iNewSkill = iCurrentSkill + KfCraftGain(oPlayer, sTargetSkill, 1, iCurrentSkill);"),
    }


def craft_callers(records):
    sources = {name: raw for (name, kind), (_, raw) in records.items() if kind == TYPE["nss"]}
    callers = set()
    include_by_name = {}
    for name, raw in sources.items():
        if name != "ats_inc_skill" and (b"ATS_RaiseTradeskill(" in raw or b"Direct_RaiseCraftSkill(" in raw):
            callers.add(name)
        include_by_name[name] = {value.decode("ascii").lower() for value in INCLUDE.findall(raw)}

    reachable = {"ats_inc_skill", "ats_inc_cr_begin"}
    while True:
        added = {name for name, links in include_by_name.items() if links & reachable}
        if added <= reachable:
            break
        reachable |= added

    active = callers & reachable
    while True:
        added = {name for name in reachable if include_by_name[name] & active}
        if added <= active:
            break
        active |= added
    return {name: sources[name] for name in active
            if (name, TYPE["ncs"]) in records and MAIN.search(sources[name])}


def extend_hooks(records, game):
    table = records.get(("spells", TYPE["2da"]))
    data = table[1] if table else game.read("spells", "2da")
    lines = [line for line in data.decode("latin1").splitlines()[1:] if line.strip()]
    columns = lines[0].split()
    impact = 1 + columns.index("ImpactScript")
    meta = 1 + columns.index("MetaMagic")
    user_type = 1 + columns.index("UserType")
    hooks = {}
    for line in lines[1:]:
        row = shlex.split(line)
        if (len(row) <= user_type or row[user_type] != "1" or row[meta] == "****"
                or not int(row[meta], 0) & 2 or row[impact] == "****"):
            continue
        name = row[impact].lower()
        if name in hooks:
            continue
        resource = records.get((name, TYPE["nss"]))
        if resource:
            raw = resource[1]
        elif (name, TYPE["ncs"]) in records or (name, TYPE["nss"]) not in game.index:
            continue
        else:
            raw = game.read(name, "nss")
        if b"METAMAGIC_EXTEND" in raw and GET_METAMAGIC.search(raw) and MAIN.search(raw):
            hooks[name] = b'#include "kf_artifact"\n' + GET_METAMAGIC.sub(b"KfMetaMagic()", raw)
    if not {"nw_s0_bless", "nw_s0_haste"} <= hooks.keys():
        raise ValueError("Chybí očekávaná běžná kouzla s podporou metamagie Prodloužení.")
    return hooks

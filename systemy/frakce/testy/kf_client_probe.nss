#include "kf_world"
#include "ats_inc_cr_begin"

void ClientCheck(string label, int value)
{
    PrintString("KFCLIENT|" + label + "|" + KfNum(value != 0));
}

string ClientVector(vector p)
{
    return FloatToString(p.x, 6, 2) + "," + FloatToString(p.y, 6, 2) + "," + FloatToString(p.z, 6, 2);
}

void ClientPosition(object pc)
{
    vector p = GetPosition(pc);
    PrintString("KFCLIENT|POS|" + GetResRef(GetArea(pc)) + "|" + ClientVector(p));
}

void Survey(object pc)
{
    object area = GetArea(pc);
    object unit;
    for (unit = GetFirstObjectInArea(area); GetIsObjectValid(unit); unit = GetNextObjectInArea(area))
        if (GetObjectType(unit) == OBJECT_TYPE_CREATURE && !GetIsPC(unit))
            PrintString("KFCLIENT|ACTOR|" + GetResRef(area) + "|" + GetResRef(unit) + "|"
                + GetName(unit) + "|" + ClientVector(GetPosition(unit)) + "|"
                + KfNum(GetIsEnemy(unit, pc)) + "|" + KfNum(GetLocalInt(unit, "kf_kind")));
}

void ClientGuild(object pc, int side)
{
    SetLocalInt(pc, "Player_Guild_Number", KfGuild(side));
    SetLocalString(pc, "Player_Guild_Name", KfName(side));
    SetLocalInt(pc, "Player_Guild_Rank", 6);
}

void ClientHaste(object pc, int pass)
{
    effect item;
    float seconds = 0.0;
    for (item = GetFirstEffect(pc); GetIsEffectValid(item); item = GetNextEffect(pc))
    {
        if (GetEffectSpellId(item) != SPELL_HASTE) continue;
        float remaining = IntToFloat(GetEffectDurationRemaining(item));
        if (remaining > seconds) seconds = remaining;
        RemoveEffect(pc, item);
    }
    PrintString("KFCLIENT|HASTE|" + KfNum(pass) + "|" + FloatToString(seconds, 8, 2));
    if (pass == 1)
    {
        SetLocalFloat(pc, "qa_haste", seconds);
        KfExec("UPDATE relic SET owner=2 WHERE id=3");
        AssignCommand(pc, ActionCastSpellAtObject(SPELL_HASTE, pc, METAMAGIC_NONE, TRUE, 0,
            PROJECTILE_PATH_TYPE_DEFAULT, TRUE));
        DelayCommand(6.0, ClientHaste(pc, 2));
    }
    else
    {
        float base = GetLocalFloat(pc, "qa_haste");
        ClientCheck("automatic-extend", base > 0.0 && seconds > 1.8 * base
            && seconds < 2.2 * base + 6.0);
        KfExec("UPDATE relic SET owner=3 WHERE id=3");
    }
}

void ClientStartHaste(object pc)
{
    AssignCommand(pc, ActionCastSpellAtObject(SPELL_HASTE, pc, METAMAGIC_NONE, TRUE, 0,
        PROJECTILE_PATH_TYPE_DEFAULT, TRUE));
    DelayCommand(6.0, ClientHaste(pc, 1));
}

void ClientSaveLoss(object pc, int ac, int fort, int reflex, int will)
{
    ClientCheck("saves-plus-two", GetFortitudeSavingThrow(pc) == fort - 2
        && GetReflexSavingThrow(pc) == reflex - 2 && GetWillSavingThrow(pc) == will - 2);
    ClientCheck("lost-relic-removes-ac", GetAC(pc) == ac);
    PrintString("KFCLIENT|SAVES|" + KfNum(fort) + "," + KfNum(reflex) + "," + KfNum(will) + "|"
        + KfNum(GetFortitudeSavingThrow(pc)) + "," + KfNum(GetReflexSavingThrow(pc)) + ","
        + KfNum(GetWillSavingThrow(pc)));
    KfExec("UPDATE relic SET owner=2 WHERE id=2");
}

void ClientPowers(object pc)
{
    ClientGuild(pc, 2);
    KfExec("UPDATE relic SET owner=id");
    KfBonuses();
    int ac = GetAC(pc);
    int fort = GetFortitudeSavingThrow(pc);
    int reflex = GetReflexSavingThrow(pc);
    int will = GetWillSavingThrow(pc);
    KfExec("UPDATE relic SET owner=2 WHERE id IN (1,5)");
    KfBonuses();
    int attack;
    effect item;
    for (item = GetFirstEffect(pc); GetIsEffectValid(item); item = GetNextEffect(pc))
        if (GetEffectTag(item) == "kf_relic_1" && GetEffectType(item) == EFFECT_TYPE_ATTACK_INCREASE
            && GetEffectInteger(item, 0) == 2) attack++;
    ClientCheck("ac-plus-two", GetAC(pc) == ac + 2);
    ClientCheck("attack-plus-two", attack == 1);
    KfExec("UPDATE relic SET owner=id WHERE id IN (1,5)");
    KfExec("UPDATE relic SET owner=1 WHERE id=2");
    KfBonuses();
    DelayCommand(2.0, ClientSaveLoss(pc, ac, fort, reflex, will));
    string skill = CSTR_SKILLNAME_MINING;
    ATS_SetTradeskill(pc, skill, 10, FALSE, TRUE);
    ATS_RaiseTradeskill(pc, skill, 1);
    ATS_RaiseTradeskill(pc, skill, 1);
    ClientCheck("ats-native-baseline", ATS_GetTradeskill(pc, skill) == 12);
    KfExec("UPDATE relic SET owner=2 WHERE id=4");
    ATS_SetPersistentInt(pc, "kf_craft_half_" + skill, 0);
    ATS_RaiseTradeskill(pc, skill, 1);
    ATS_RaiseTradeskill(pc, skill, 1);
    ClientCheck("ats-plus-half", ATS_GetTradeskill(pc, skill) == 15);
    skill = CSTR_SKILLNAME_ALCHYM;
    ATS_SetTradeskill(pc, skill, 10, FALSE, TRUE);
    ATS_SetPersistentInt(pc, "kf_craft_half_" + skill, 0);
    Direct_RaiseCraftSkill(pc, "potion");
    Direct_RaiseCraftSkill(pc, "potion");
    ClientCheck("ats-direct-plus-half", ATS_GetTradeskill(pc, skill) == 13);
    KfExec("UPDATE relic SET owner=4 WHERE id=4");
    DelayCommand(3.0, ClientStartHaste(pc));
}

void ScoutExpedition(object pc, int side)
{
    int now = KfNow();
    struct KfExpedition trip = KfReadExpedition(side);
    if (trip.phase) return;
    KfExec("UPDATE expedition SET next_at=" + KfNum(now) + " WHERE side=" + KfNum(side));
    KfStartExpedition(KfReadExpedition(side), now, KfPresence());
    object origin = KfSite("road", side);
    vector point = GetPosition(origin);
    point.x -= 2.8;
    point.y += 1.4;
    AssignCommand(pc, ActionJumpToLocation(Location(GetArea(origin), point, GetFacing(origin))));
}

void ClientRaid(object pc, int side)
{
    if (KfReadWar().phase) return;
    ClientGuild(pc, 1);
    KfRecordRecruit(1, KF_MERC, 4, 30);
    KfRecordRecruit(1, KF_MERC, 2, 30);
    KfRecordRecruit(1, KF_MERC, 3, 25);
    KfRecordRecruit(side, KF_GUARD, 4, 20);
    KfRecordRecruit(side, KF_GUARD, 3, 20);
    KfTickRoster(KfReadWar());
    KfGo(pc, KfSite("entry", 1));
    SetPlotFlag(pc, TRUE);
}

void main()
{
    object pc = GetPCChatSpeaker();
    string cmd = GetPCChatMessage();
    if (!GetIsPC(pc) || GetStringLeft(cmd, 3) != "qa ") return;
    SetPCChatMessage("");
    KfExec("UPDATE war SET next_raid=" + KfNum(KfNow() + 1800) + " WHERE phase=0");
    KfExec("UPDATE expedition SET next_at=MAX(next_at," + KfNum(KfNow() + 1800) + ") WHERE phase=0");
    string arg = GetSubString(cmd, 8, 80);
    int side = StringToInt(GetStringRight(cmd, 1));
    if (cmd == "qa powers") ClientPowers(pc);
    if (cmd == "qa shelter") SetPlotFlag(pc, TRUE);
    if (cmd == "qa noon") SetTime(12, 0, 0, 0);
    if (cmd == "qa survey") Survey(pc);
    if (cmd == "qa pos") ClientPosition(pc);
    if (cmd == "qa admission")
    {
        PrintString("KFCLIENT|AFFILIATION|" + KfNum(GetHitDice(pc)) + "|" + KfNum(KfMayJoin(pc, 1))
            + "|" + KfNum(KfMayJoin(pc, 4)) + "|" + KfNum(KfMayJoin(pc, 5)));
    }
    if (GetStringLeft(cmd, 8) == "qa trip ") ScoutExpedition(pc, side);
    if (GetStringLeft(cmd, 8) == "qa raid ") ClientRaid(pc, side);
    if (GetStringLeft(cmd, 8) == "qa jump ") KfGo(pc, GetObjectByTag(arg));
    if (GetStringLeft(cmd, 8) == "qa gate ")
    {
        object entry = KfSite("gout", side);
        vector p = GetPosition(entry);
        p.y += 5.0;
        AssignCommand(pc, ActionJumpToLocation(Location(GetArea(entry), p, 180.0)));
    }
    if (GetStringLeft(cmd, 8) == "qa hire ")
    {
        object npc = GetLocalObject(GetModule(), "kf_master_" + KfNum(side));
        SetLocalObject(pc, "kf_console", npc);
        SetLocalInt(pc, "kf_enlist", side);
        ExecuteScript("kf_pgs", pc);
        PrintString("KFCLIENT|MEMBER|" + KfNum(KfMember(pc)));
    }
    if (GetStringLeft(cmd, 8) == "qa walk ")
    {
        object target = GetObjectByTag(arg);
        if (GetArea(target) == GetArea(pc)) AssignCommand(pc, ActionMoveToObject(target, TRUE, 1.2));
    }
    if (GetStringLeft(cmd, 8) == "qa open ")
    {
        object door = GetObjectByTag(arg);
        if (KfNear(pc, door, 3.2)) AssignCommand(pc, ActionOpenDoor(door));
    }
    if (GetStringLeft(cmd, 8) == "qa scan ")
    {
        object target = GetObjectByTag(arg);
        vector p = GetPosition(target);
        PrintString("KFCLIENT|GROUND|" + arg + "|" + ClientVector(p)
            + "|" + FloatToString(GetGroundHeight(GetLocation(target)), 8, 2));
    }
    if (cmd == "qa attack")
    {
        struct KfWar war = KfReadWar();
        int kind = KF_SIEGE;
        if (war.stage == KF_CITY_FIGHT) kind = KF_CITY_GUARD;
        int n;
        for (n = 1; n <= 4; n++)
        {
            object enemy = KfUnit(kind, n);
            if (KfLiving(enemy) && GetArea(enemy) == GetArea(pc))
                AssignCommand(pc, ActionAttack(enemy));
        }
    }
}

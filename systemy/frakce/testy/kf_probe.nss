#include "kf_world"

void Check(string name, int valid)
{
    PrintString("KFTEST|" + name + "|" + KfNum(valid != 0));
}

int Tries(int role)
{
    return KfScalar(KfQuery("SELECT tries FROM contract WHERE faction=1 AND role=" + KfNum(role)));
}

int Grade(int role)
{
    return KfScalar(KfQuery("SELECT level FROM contract WHERE faction=1 AND role=" + KfNum(role)));
}

void CheckWalk(object unit, object goal, string name)
{
    Check(name, KfNear(unit, goal, 2.7));
    vector actual = GetPosition(unit);
    vector target = GetPosition(goal);
    PrintString("KFPATH|" + name + "|" + FloatToString(actual.x, 6, 2) + "," + FloatToString(actual.y, 6, 2)
        + "," + FloatToString(actual.z, 6, 2) + "|" + FloatToString(target.x, 6, 2) + ","
        + FloatToString(target.y, 6, 2) + "," + FloatToString(target.z, 6, 2));
    DestroyObject(unit);
}

void Walk(object home, object goal, string name, float seconds = 12.0)
{
    object unit = CreateObject(OBJECT_TYPE_CREATURE, "kf_scribe", GetLocation(home));
    if (!GetIsObjectValid(unit) || !GetIsObjectValid(goal))
    {
        Check(name, FALSE);
        return;
    }
    SetAILevel(unit, AI_LEVEL_NORMAL);
    AssignCommand(unit, ActionForceMoveToLocation(GetLocation(goal), TRUE, seconds));
    DelayCommand(seconds + 2.0, CheckWalk(unit, goal, name));
}

void WalkBoth(object a, object b, string name, float at)
{
    DelayCommand(at, Walk(a, b, name));
    DelayCommand(at + 16.0, Walk(b, a, name + "-return"));
}

void CheckScene()
{
    struct KfCaptive captive = KfReadCaptive();
    Check("prison-guards", KfScene(KF_PRISON) == captive.id && captive.id && KfCountAlive(KF_PRISON, 1, 2) == 2);
    Check("olath-prison-guards", captive.captor == KF_OLATH
        && GetRacialType(KfUnit(KF_PRISON, 1)) == RACIAL_TYPE_ELF);
    object captiveNPC = GetLocalObject(GetModule(), "kf_commissioner2");
    Check("prisoner-in-cell", captive.id && GetLocalInt(captiveNPC, "kf_jailed")
        && KfNear(captiveNPC, KfSite("cage", captive.captor), 2.5));
    Check("rescue-commit", KfLiberate(captive, TRUE));
    Check("rescue-idempotent", !KfLiberate(captive, TRUE));
    KfPrison(KfReadCaptive(), KfNow());
    Check("prisoner-returned", !KfScene(KF_PRISON)
        && KfNear(GetLocalObject(GetModule(), "kf_commissioner2"), KfSite("scribe", 2), 2.5));

    struct KfPatrol patrol = KfReadPatrol();
    Check("patrol-guards", patrol.faction == KF_OLATH && KfScene(KF_PATROL) == patrol.id
        && KfCountAlive(KF_PATROL, 1, 2) == 2 && GetRacialType(KfUnit(KF_PATROL, 2)) == RACIAL_TYPE_ELF);
    Check("native-cache-inventory", GetHasInventory(GetObjectByTag("kf_cache")));
    Check("patrol-loot-commit", KfPatrolLoot(patrol.id, 1));
    Check("patrol-loot-idempotent", !KfPatrolLoot(patrol.id, 1));
    KfExec("UPDATE patrol SET deadline=0,next_patrol=0");
    KfPatrolScene(KfReadPatrol(), KfNow());
    Check("patrol-reset", !KfScene(KF_PATROL) && !KfReadPatrol().faction && GetLocked(GetObjectByTag("kf_cache")));
    PrintString("KFTEST|STATE_DONE");
}

void ContractAndIdentity()
{
    struct KfWar war = KfReadWar();
    Check("initial-holdings", KfOwner(1) == 1 && KfOwner(2) == 2 && KfOwner(3) == 3
        && KfOwner(4) == KF_OLATH && KfOwner(5) == KF_DRUIDS);
    Check("olath-temple", GetTag(GetArea(KfSite("entry", KF_OLATH))) == "ol_artefakt"
        && KfNear(KfSite("entry", KF_OLATH), KfSite("desk", KF_OLATH), 4.0));
    Check("olath-local-guild", KfName(KF_OLATH) == "Rod Olath" && KfGuild(KF_OLATH) == 3
        && KfSupplies(KF_OLATH) == KF_INITIAL_SUPPLY);
    Check("initial-budget", KfSupplies(1) == KF_INITIAL_SUPPLY);
    Check("watch-one", KfReinforce(1));
    Check("watch-two", KfReinforce(1));
    Check("watch-cap", !KfReinforce(1) && KfWatch(1) == 2 && KfSupplies(1) == KF_INITIAL_SUPPLY - 2 * KF_WATCH_COST);
    Check("hire-sword", KfHire(1, 1, 10) && Tries(1) == 2 && Grade(1) == 10);
    Check("hire-bow", KfHire(1, 2, 5) && Tries(2) == 2 && Grade(2) == 5);
    Check("contract-duplicate", !KfHire(1, 2, 5));
    Check("contract-cap", !KfHire(1, 3, 5));
    Check("level-cap", !KfHire(2, 1, 35));
    Check("no-friendly-raid", !KfDeclare(1, 1, 1, "", FALSE, 10));
    Check("no-wrong-holder", !KfDeclare(1, 2, 3, "", FALSE, 10));
    Check("muster", KfDeclare(1, 2, 2, "qa", TRUE, 10));
    Check("global-exclusive-muster", !KfDeclare(3, 1, 1, "", FALSE, 10));
    Check("muster-cancel", KfFinish(KfReadWar(), -1) && Tries(1) == 2 && Tries(2) == 2);
    Check("arm", KfDeclare(1, 2, 2, "qa", TRUE, 10) && KfArm(KfReadWar()));
    Check("arm-once", !KfArm(KfReadWar()) && Tries(1) == 1 && Tries(2) == 1);
    war = KfReadWar();
    KfCreateBattle(war);
    Check("field-guards-and-two-contracts", KfScene(KF_SIEGE) == war.id
        && KfCountAlive(KF_SIEGE, 1, 4) == 2 && KfCountAlive(KF_SIEGE, 5, 8) == 2);
    Check("native-enmity", GetIsReactionTypeHostile(KfUnit(KF_SIEGE, 5), KfUnit(KF_SIEGE, 1))
        && GetIsReactionTypeHostile(KfUnit(KF_SIEGE, 1), KfUnit(KF_SIEGE, 5)));
    object archer = KfUnit(KF_SIEGE, 6);
    Check("archer-level", GetHitDice(archer) == 5 && GetClassByPosition(1, archer) == CLASS_TYPE_RANGER);
    Check("archer-equipped", GetItemStackSize(GetItemInSlot(INVENTORY_SLOT_ARROWS, archer)) == 99
        && GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, archer)) == BASE_ITEM_SHORTBOW);
    Check("relic-once", KfFinish(war, 1) && KfOwner(2) == 1 && !KfFinish(war, 1));
    KfClean(KF_SIEGE);
    Check("train-surviving-contract", Grade(1) == 15 && Grade(2) == 10 && Tries(1) == 1);
    Check("deploy-again", KfDeclare(1, KF_OLATH, 4, "qa", TRUE, 10) && KfArm(KfReadWar()));
    KfCreateBattle(KfReadWar());
    Check("olath-defends-topaz", KfCountAlive(KF_SIEGE, 1, 4) == 2
        && GetRacialType(KfUnit(KF_SIEGE, 1)) == RACIAL_TYPE_ELF
        && GetArea(KfUnit(KF_SIEGE, 1)) == GetArea(KfSite("claim", KF_OLATH))
        && GetIsReactionTypeHostile(KfUnit(KF_SIEGE, 1), KfUnit(KF_SIEGE, 5)));
    Check("second-attempt-exhausted", Tries(1) == 0 && Tries(2) == 0 && KfFinish(KfReadWar(), 0));
    KfClean(KF_SIEGE);
    Check("hire-at-30", KfHire(2, 3, 30) && KfDeclare(2, 1, 1, "qa", TRUE, 30) && KfArm(KfReadWar()));
    war = KfReadWar();
    KfCreateBattle(war);
    object healer = KfUnit(KF_SIEGE, 7);
    Check("healer-level", GetHitDice(healer) == 30 && GetClassByPosition(1, healer) == CLASS_TYPE_CLERIC);
    Check("four-defenders", KfCountAlive(KF_SIEGE, 1, 4) == 4);
    Check("refunded-technical-abort", KfFinish(war, -2)
        && KfScalar(KfQuery("SELECT tries FROM contract WHERE faction=2 AND role=3")) == 2);
    KfClean(KF_SIEGE);
    Check("olath-declares-raid", KfDeclare(KF_OLATH, 2, 0, "", FALSE, 10) && KfArm(KfReadWar()));
    KfCreateBattle(KfReadWar());
    Check("olath-two-archers", KfCountAlive(KF_SIEGE, 5, 8) == 4
        && GetLocalInt(KfUnit(KF_SIEGE, 6), "kf_role") == 2 && GetLocalInt(KfUnit(KF_SIEGE, 7), "kf_role") == 2);
    Check("olath-priestess", GetClassByPosition(1, KfUnit(KF_SIEGE, 8)) == CLASS_TYPE_CLERIC
        && GetGender(KfUnit(KF_SIEGE, 8)) == GENDER_FEMALE
        && GetIsReactionTypeHostile(KfUnit(KF_SIEGE, 8), KfUnit(KF_SIEGE, 1)));
    Check("capture-commit", KfFinish(KfReadWar(), 1));
    KfClean(KF_SIEGE);
    Check("one-captive", !KfDeclare(3, 1, 0, "", FALSE, 10));
    Check("captivity-suspends-recruitment", !KfHire(2, 1, 5) && !KfReinforce(2));
    KfPrison(KfReadCaptive(), KfNow());
    KfExec("UPDATE patrol SET id=1,faction=" + KfNum(KF_OLATH) + ",deadline=" + KfNum(KfNow() + 90) + ",looted=0");
    KfPatrolScene(KfReadPatrol(), KfNow());
    DelayCommand(1.0, CheckScene());
}

void SetupRestart()
{
    Check("active-battle-before-restart", KfDeclare(2, 1, 1, "qa", TRUE, 30) && KfArm(KfReadWar()));
    KfSaveLoss(KF_SIEGE, KfReadWar().id, 1);
}

void CheckPaidArmor(object unit, int role)
{
    Check("paid-armor-" + KfNum(role), GetIsObjectValid(GetItemInSlot(INVENTORY_SLOT_CHEST, unit)));
    KfPaidRemove(unit);
}

void CheckBuilds()
{
    int role;
    for (role = 1; role <= 5; role++)
    {
        int level;
        int valid = TRUE;
        for (level = 15; level <= 40; level++)
        {
            struct KfRecruit row;
            row.id = 800 + role;
            row.side = 4;
            row.kind = KF_GUARD;
            row.role = role;
            row.xp = KfPaidXP(level);
            object unit = KfPaidSpawn(row, GetLocation(KfSite("entry", 4)));
            if (GetHitDice(unit) != level || GetPlotFlag(unit)) valid = FALSE;
            if (role == 1 && (!GetLevelByClass(CLASS_TYPE_SORCERER, unit)
                || GetLevelByClass(CLASS_TYPE_BLACKGUARD, unit) != 2 || !GetHasSpell(SPELL_HASTE, unit)
                || !GetHasFeat(FEAT_PRESTIGE_DARK_BLESSING, unit))) valid = FALSE;
            if (role == 2 && (GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER, unit) != level - 7
                || GetItemStackSize(GetItemInSlot(INVENTORY_SLOT_ARROWS, unit)) != 99
                || !GetHasFeat(FEAT_PRESTIGE_SEEKER_ARROW_1, unit))) valid = FALSE;
            if (role == 3 && (GetLevelByClass(CLASS_TYPE_FIGHTER, unit) != 4
                || GetLevelByClass(CLASS_TYPE_CLERIC, unit) != level - 4
                || !GetHasSpell(SPELL_DEATH_WARD, unit))) valid = FALSE;
            if (role == 4 && (!GetLevelByClass(CLASS_TYPE_WEAPON_MASTER, unit)
                || !GetLevelByClass(CLASS_TYPE_ROGUE, unit) || !GetHasFeat(FEAT_KI_CRITICAL, unit))) valid = FALSE;
            if (role == 5 && (!GetLevelByClass(CLASS_TYPE_ASSASSIN, unit)
                || !GetLevelByClass(CLASS_TYPE_SHADOWDANCER, unit)
                || !GetHasFeat(FEAT_HIDE_IN_PLAIN_SIGHT, unit))) valid = FALSE;
            if (level == 40) DelayCommand(3.0, CheckPaidArmor(unit, role));
            else KfPaidRemove(unit);
        }
        Check("paid-build-" + KfNum(role), valid);
    }
    Check("gold-tiers", KfPaidPrice(15) == 10000 && KfPaidPrice(20) == 20000
        && KfPaidPrice(25) == 30000 && KfPaidPrice(30) == 40000 && !KfPaidPrice(40));
    Check("assassin-only-olath", !KfPaidRoleAllowed(1,5) && !KfPaidRoleAllowed(2,5)
        && !KfPaidRoleAllowed(3,5) && KfPaidRoleAllowed(4,5));
    Check("xp-threshold-and-cap", KfPaidLevel(KfPaidXP(16)-1) == 15
        && KfPaidLevel(KfPaidXP(16)) == 16 && KfPaidLevel(KfPaidXP(40)+100) == 40);
    int side;
    int masters = 0;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
    {
        object guildmaster = GetLocalObject(GetModule(), "kf_master_" + KfNum(side));
        if (GetLocalInt(guildmaster, "kf_guildmaster") == side && KfNear(guildmaster,KfSite("desk",side),1.0))
            masters++;
    }
    Check("five-local-guildmasters", masters == KF_FACTION_COUNT);
    Check("oprah-no-guild-objects", !GetIsObjectValid(GetObjectByTag("kf_intro"))
        && !GetIsObjectValid(GetObjectByTag("kf_return")));
}

void CheckMarch()
{
    int fighter = KfRecordRecruit(4, KF_MERC, 4, 25);
    int mage = KfRecordRecruit(4, KF_MERC, 1, 25);
    Check("march-declared", KfDeclareMarch(4, 1, 1, "qa-route", 30));
    struct KfWar war = KfReadWar();
    Check("march-activated-at-once", war.phase == KF_BATTLE && war.stage == KF_MARCHING && !war.gate);
    Check("march-deploys-all-contracts", KfScalar(KfQuery("SELECT COUNT(*) FROM recruit_deployment WHERE war="
        + KfNum(war.id))) == 2 && KfReadRecruit(fighter).tries == 1
        && KfReadRecruit(mage).tries == 1);
    Check("march-no-early-claim", !KfFinish(war, 1) && KfOwner(1) == 1
        && !KfAdvanceStage(war, KF_STRONGHOLD_FIGHT, 1, KF_BATTLE_SECONDS));
    Check("march-expired-gate", KfExec("UPDATE war SET deadline=" + KfNum(KfNow() - 1))
        && !KfAdvanceStage(war, KF_CITY_FIGHT, 1, KF_CITY_SECONDS) && KfReadWar().stage == KF_MARCHING);
    KfExec("UPDATE war SET deadline=" + KfNum(KfNow() + KF_MARCH_SECONDS));
    Check("march-city-stage", KfAdvanceStage(war, KF_CITY_FIGHT, 1, KF_CITY_SECONDS));
    war = KfReadWar();
    KfAdvanceRoute(war, KfNow());
    Check("march-city-guards-hold", KfReadWar().stage == KF_CITY_FIGHT && KfScene(KF_CITY_GUARD) == war.id
        && KfCountAlive(KF_CITY_GUARD, 1, KF_CITY_GUARDS) == 2 && !KfScene(KF_SIEGE)
        && !KfFinish(war, 1) && !KfAdvanceStage(war, KF_TO_STRONGHOLD, 2, KF_APPROACH_SECONDS));
    int slot;
    for (slot = 1; slot <= KF_CITY_GUARDS; slot++)
    {
        KfSaveLoss(KF_CITY_GUARD, war.id, slot);
        DestroyObject(KfUnit(KF_CITY_GUARD, slot));
        DeleteLocalObject(GetModule(), KfRuntime(KF_CITY_GUARD, slot));
    }
    KfAdvanceRoute(war, KfNow());
    war = KfReadWar();
    Check("march-city-clear-before-stronghold", war.stage == KF_TO_STRONGHOLD && war.gate == 1
        && !KfScene(KF_CITY_GUARD) && !KfScene(KF_SIEGE) && !KfFinish(war, 1));
    Check("march-stronghold-stage", KfAdvanceStage(war, KF_STRONGHOLD_FIGHT, 1, KF_BATTLE_SECONDS));
    war = KfReadWar();
    KfAdvanceRaid(war, KfNow());
    Check("march-stronghold-defenders", KfScene(KF_SIEGE) == war.id && KfCountAlive(KF_SIEGE, 1, 4) == 2);
    KfSettle(war, 0);
    Check("march-clears-route-after-result", !KfReadWar().stage && KfOwner(1) == 1
        && !KfScalar(KfQuery("SELECT COUNT(*) FROM raid_route")) && !KfScene(KF_SIEGE));
}

void CheckExpeditions()
{
    int now = KfNow();
    int n;
    for (n = 1; n <= KF_FACTION_COUNT; n++)
    {
        int side = n;
        string prefix = "expedition-" + KfNum(side) + "-";
        string where = " WHERE side=" + KfNum(side);
        KfExec("UPDATE expedition SET next_at=" + KfNum(now) + where);
        struct KfExpedition trip = KfReadExpedition(side);
        Check(prefix + "logged-in-member-suppresses", !KfStartExpedition(trip, now, 1 << (side - 1)));
        Check(prefix + "starts-empty", KfStartExpedition(trip, now, 0) && !KfStartExpedition(trip, now, 0));
        trip = KfReadExpedition(side);
        Check(prefix + "local-site-and-24h", trip.phase == KF_OUTBOUND && trip.site >= 1 && trip.site <= 2
            && trip.nextAt == now + 86400 && trip.deadline == now + KF_EXPEDITION_OUTBOUND
            && GetArea(KfFind(side, trip.site)) == GetArea(KfSite("road", side))
            && GetLocalInt(KfFind(side, trip.site), "kf_full"));
        int supply = KfSupplies(side);
        KfExpeditionScene(trip, trip.deadline);
        trip = KfReadExpedition(side);
        Check(prefix + "returns-with-loot-unobserved", trip.phase == KF_RETURNING && trip.taken == KF_TAKEN_NPC
            && KfSupplies(side) == KfMin(KF_MAX_SUPPLY, supply + KF_PATROL_SUPPLY)
            && !GetLocalInt(KfFind(side, trip.site), "kf_full") && !KfClaimFind(trip));
        KfExpeditionScene(trip, trip.deadline);
        trip = KfReadExpedition(side);
        Check(prefix + "ends-no-repeat", !trip.phase && trip.taken == KF_TAKEN_NPC
            && !KfStartExpedition(trip, now + 86399, 0));
        Check(prefix + "next-day", KfStartExpedition(trip, now + 86400, 0));
        trip = KfReadExpedition(side);
        Check(prefix + "player-can-claim-once", KfClaimFind(trip) && !KfClaimFind(trip));
        KfExpeditionScene(KfReadExpedition(side), trip.deadline);
        trip = KfReadExpedition(side);
        Check(prefix + "no-npc-pay-after-player", trip.phase == KF_RETURNING && trip.taken == KF_TAKEN_PC
            && KfSupplies(side) == KfMin(KF_MAX_SUPPLY, supply + KF_PATROL_SUPPLY));
    }
}

void CheckNewFactions()
{
    object master = GetLocalObject(GetModule(), "kf_master_5");
    Check("druid-guild-and-hall", KfGuildSide(4, "Druidové") == KF_DRUIDS
        && GetResRef(GetArea(master)) == "druid_dilny" && GetLocalInt(master, "kf_guildmaster") == KF_DRUIDS
        && GetResRef(GetArea(KfSite("claim", KF_DRUIDS))) == "druid_rest001");
    object door = GetObjectByTag("Territory_Door_4");
    Check("druid-native-door", GetResRef(GetArea(door)) == "druid_hajek"
        && GetResRef(GetArea(GetTransitionTarget(door))) == "druid_rest001");
    Check("five-artifact-names-and-cap", KF_RELIC_COUNT == 5 && KF_RELIC_CAP == 3 && KfRelic(5) != "");
    KfExec("UPDATE relic SET owner=1 WHERE id IN (2,3)");
    Check("cap-blocks-fourth-artifact", KfHoldings(1) == 3 && !KfDeclare(1, 4, 4, "", FALSE, 10));
    KfExec("UPDATE relic SET owner=id WHERE id IN (2,3)");
    CheckExpeditions();
}

void Run()
{
    int completed = KfScalar(KfQuery("SELECT COUNT(*) FROM history"));
    if (completed)
    {
        Check("restart-relic", KfOwner(2) == 1 && KfOwner(1) == 1 && KfOwner(3) == 3
            && KfOwner(4) == KF_OLATH && KfOwner(5) == KF_DRUIDS);
        Check("restart-contract", Grade(1) == 15 && Tries(1) == 0);
        Check("restart-capture-and-history", !KfReadCaptive().id && completed == 5);
        struct KfWar resumed = KfReadWar();
        Check("restart-phase", resumed.phase == KF_BATTLE && resumed.id == 6);
        Check("restart-field-automatically", KfScene(KF_SIEGE) == resumed.id);
        Check("restart-preserves-casualty", KfCountAlive(KF_SIEGE, 1, 4) == 3 && !KfLiving(KfUnit(KF_SIEGE, 1)));
        Check("restart-keeps-deployment", KfCountAlive(KF_SIEGE, 5, 8) == 1
            && GetHitDice(KfUnit(KF_SIEGE, 7)) == 30
            && KfScalar(KfQuery("SELECT tries FROM contract WHERE faction=2 AND role=3")) == 1);
        KfSettle(resumed, -2);
        CheckMarch();
        CheckNewFactions();
        PrintString("KFTEST|RESTART_DONE");
        return;
    }
    ContractAndIdentity();
    DelayCommand(8.0, CheckBuilds());
    int side;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
    {
        WalkBoth(KfSite("attack", side), KfSite("goal", side), "claim-path-" + KfNum(side), 0.1);
        WalkBoth(KfSite("entry", side), KfSite("prison", side), "rescue-path-" + KfNum(side), 32.1);
        WalkBoth(KfSite("attack", side), KfSite("scribe", side), "capture-path-" + KfNum(side), 64.1);
    }
    WalkBoth(GetObjectByTag("kf_patentry"), GetObjectByTag("kf_patattack"), "patrol-path", 0.1);
    WalkBoth(KfSite("entry", KF_OLATH), KfSite("attack", KF_OLATH), "olath-entry-path", 0.1);
    WalkBoth(KfSite("entry", KF_DRUIDS), KfSite("claim", KF_DRUIDS), "druid-entry-to-relic", 0.1);
    object groveEntry = KfSite("gin", KF_GATE_COUNT);
    object groveHall = GetObjectByTag("hajek_ubytovna_vychod");
    DelayCommand(4.0, Walk(groveEntry, groveHall, "grove-from-gate-to-hall", 28.0));
    DelayCommand(38.0, Walk(groveHall, groveEntry, "grove-from-gate-to-hall-return", 28.0));
    int site;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
        for (site = 1; site <= 2; site++)
            WalkBoth(KfSite("road", side), KfTrail(side, site),
                "treasure-path-" + KfNum(side) + "-" + KfNum(site), 32.4 + (site - 1) * 32.0);
    int gate;
    for (gate = 1; gate <= KF_GATE_COUNT; gate++)
    {
        string id = KfNum(gate);
        object arrival = KfSite("gin", gate);
        Check("gate-" + id + "-entry", GetLocalInt(arrival, "kf_gate_side") > 0
            && GetIsObjectValid(GetArea(KfSite("gout", gate))) && GetArea(arrival) != GetArea(KfSite("gout", gate)));
        Walk(arrival, GetObjectByTag("kf_gg" + id + "_1"), "gate-" + id + "-first-guard");
        DelayCommand(18.0, Walk(arrival, GetObjectByTag("kf_gg" + id + "_2"), "gate-" + id + "-second-guard"));
    }
    DelayCommand(94.0, SetupRestart());
    DelayCommand(96.0, PrintString("KFTEST|ALL_DONE"));
}

void main()
{
    ExecuteScript("kf_load", OBJECT_SELF);
    DelayCommand(1.0, Run());
}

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
        + "|" + FloatToString(target.x, 6, 2) + "," + FloatToString(target.y, 6, 2));
    DestroyObject(unit);
}

void Walk(object home, object goal, string name)
{
    object unit = CreateObject(OBJECT_TYPE_CREATURE, "kf_scribe", GetLocation(home));
    if (!GetIsObjectValid(unit) || !GetIsObjectValid(goal))
    {
        Check(name, FALSE);
        return;
    }
    SetAILevel(unit, AI_LEVEL_NORMAL);
    AssignCommand(unit, ActionForceMoveToLocation(GetLocation(goal), TRUE, 12.0));
    DelayCommand(14.0, CheckWalk(unit, goal, name));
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
    object captiveNPC = GetLocalObject(GetModule(), "kf_commissioner2");
    Check("prisoner-in-cell", captive.id && GetLocalInt(captiveNPC, "kf_jailed")
        && KfNear(captiveNPC, KfSite("cage", captive.captor), 2.5));
    Check("rescue-commit", KfLiberate(captive, TRUE));
    Check("rescue-idempotent", !KfLiberate(captive, TRUE));
    KfPrison(KfReadCaptive(), KfNow());
    Check("prisoner-returned", !KfScene(KF_PRISON)
        && KfNear(GetLocalObject(GetModule(), "kf_commissioner2"), KfSite("scribe", 2), 2.5));

    struct KfPatrol patrol = KfReadPatrol();
    Check("patrol-guards", patrol.faction == 3 && KfScene(KF_PATROL) == patrol.id
        && KfCountAlive(KF_PATROL, 1, 2) == 2);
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
    Check("initial-holdings", KfOwner(1) == 1 && KfOwner(2) == 2 && KfOwner(3) == 3);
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
    Check("deploy-again", KfDeclare(1, 3, 3, "qa", TRUE, 10) && KfArm(KfReadWar()));
    Check("second-attempt-exhausted", Tries(1) == 0 && Tries(2) == 0 && KfFinish(KfReadWar(), 0));
    Check("hire-at-30", KfHire(2, 3, 30) && KfDeclare(2, 1, 1, "qa", TRUE, 30) && KfArm(KfReadWar()));
    war = KfReadWar();
    KfCreateBattle(war);
    object healer = KfUnit(KF_SIEGE, 7);
    Check("healer-level", GetHitDice(healer) == 30 && GetClassByPosition(1, healer) == CLASS_TYPE_CLERIC);
    Check("four-defenders", KfCountAlive(KF_SIEGE, 1, 4) == 4);
    Check("refunded-technical-abort", KfFinish(war, -2)
        && KfScalar(KfQuery("SELECT tries FROM contract WHERE faction=2 AND role=3")) == 2);
    KfClean(KF_SIEGE);
    Check("capture-commit", KfDeclare(3, 2, 0, "", FALSE, 10)
        && KfArm(KfReadWar()) && KfFinish(KfReadWar(), 1));
    Check("one-captive", !KfDeclare(3, 1, 0, "", FALSE, 10));
    Check("captivity-suspends-recruitment", !KfHire(2, 1, 5) && !KfReinforce(2));
    KfPrison(KfReadCaptive(), KfNow());
    KfExec("UPDATE patrol SET id=1,faction=3,deadline=" + KfNum(KfNow() + 90) + ",looted=0");
    KfPatrolScene(KfReadPatrol(), KfNow());
    DelayCommand(1.0, CheckScene());
}

void SetupRestart()
{
    Check("active-battle-before-restart", KfDeclare(2, 1, 1, "qa", TRUE, 30) && KfArm(KfReadWar()));
    KfSaveLoss(KF_SIEGE, KfReadWar().id, 1);
}

void Run()
{
    int completed = KfScalar(KfQuery("SELECT COUNT(*) FROM history"));
    if (completed)
    {
        Check("restart-relic", KfOwner(2) == 1 && KfOwner(1) == 1 && KfOwner(3) == 3);
        Check("restart-contract", Grade(1) == 15 && Tries(1) == 0);
        Check("restart-capture-and-history", !KfReadCaptive().id && completed == 5);
        struct KfWar resumed = KfReadWar();
        Check("restart-phase", resumed.phase == KF_BATTLE && resumed.id == 6);
        KfCreateBattle(resumed);
        Check("restart-preserves-casualty", KfCountAlive(KF_SIEGE, 1, 4) == 3 && !KfLiving(KfUnit(KF_SIEGE, 1)));
        Check("restart-keeps-deployment", KfCountAlive(KF_SIEGE, 5, 8) == 1
            && GetHitDice(KfUnit(KF_SIEGE, 7)) == 30
            && KfScalar(KfQuery("SELECT tries FROM contract WHERE faction=2 AND role=3")) == 1);
        PrintString("KFTEST|RESTART_DONE");
        return;
    }
    ContractAndIdentity();
    int side;
    for (side = 1; side <= 3; side++)
    {
        WalkBoth(KfSite("attack", side), KfSite("goal", side), "claim-path-" + KfNum(side), 0.1);
        WalkBoth(KfSite("entry", side), KfSite("prison", side), "rescue-path-" + KfNum(side), 32.1);
        WalkBoth(KfSite("attack", side), KfSite("scribe", side), "capture-path-" + KfNum(side), 64.1);
    }
    WalkBoth(GetObjectByTag("kf_patentry"), GetObjectByTag("kf_patattack"), "patrol-path", 0.1);
    DelayCommand(94.0, SetupRestart());
    DelayCommand(96.0, PrintString("KFTEST|ALL_DONE"));
}

void main()
{
    ExecuteScript("kf_load", OBJECT_SELF);
    DelayCommand(1.0, Run());
}

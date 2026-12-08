const int KF_OUTBOUND = 1;
const int KF_RETURNING = 2;
const int KF_TAKEN_NPC = 1;
const int KF_TAKEN_PC = 2;

struct KfExpedition
{
    int side;
    int serial;
    int site;
    int phase;
    int deadline;
    int nextAt;
    int taken;
    int level;
    int size;
};

struct KfExpedition KfReadExpedition(int side)
{
    struct KfExpedition trip;
    trip.side = side;
    sqlquery query = KfQuery("SELECT serial,site,phase,deadline,next_at,taken,level,size FROM expedition WHERE side="
        + KfNum(side));
    if (!SqlStep(query)) return trip;
    trip.serial = SqlGetInt(query, 0);
    trip.site = SqlGetInt(query, 1);
    trip.phase = SqlGetInt(query, 2);
    trip.deadline = SqlGetInt(query, 3);
    trip.nextAt = SqlGetInt(query, 4);
    trip.taken = SqlGetInt(query, 5);
    trip.level = SqlGetInt(query, 6);
    trip.size = SqlGetInt(query, 7);
    return trip;
}

int KfExpeditionKind(int side) { return KF_EXPEDITION_FIRST + side - 1; }

string KfTripWhere(struct KfExpedition trip)
{
    return " WHERE side=" + KfNum(trip.side) + " AND serial=" + KfNum(trip.serial)
        + " AND phase=" + KfNum(trip.phase);
}

object KfFind(int side, int site)
{
    return GetObjectByTag("kf_find" + KfNum(side) + "_" + KfNum(site));
}

object KfTrail(int side, int site)
{
    return GetObjectByTag("kf_trail" + KfNum(side) + "_" + KfNum(site));
}

void KfMarkCache(object cache, int present)
{
    if (GetLocalInt(cache, "kf_full") == present) return;
    SetLocalInt(cache, "kf_full", present);
    if (present) AssignCommand(cache, PlayAnimation(ANIMATION_PLACEABLE_CLOSE));
    else AssignCommand(cache, PlayAnimation(ANIMATION_PLACEABLE_OPEN));
}

int KfStartExpedition(struct KfExpedition trip, int now, int presence)
{
    if (trip.phase || trip.nextAt <= 0 || trip.nextAt > now || (presence & (1 << (trip.side - 1)))
        || !KfExec("BEGIN IMMEDIATE")) return FALSE;
    int site = 1 + Random(2);
    int okay = KfExec("UPDATE expedition SET serial=serial+1,site=" + KfNum(site)
        + ",phase=1,deadline=" + KfNum(now + KF_EXPEDITION_OUTBOUND) + ",next_at="
        + KfNum(now + KF_EXPEDITION_INTERVAL) + ",taken=0,level=0,size=0" + KfTripWhere(trip))
        && KfScalar(KfQuery("SELECT changes()")) == 1;
    if (!KfCommit(okay && KfExec("DELETE FROM casualty WHERE kind=" + KfNum(KfExpeditionKind(trip.side)))))
        return FALSE;
    KfMarkCache(KfFind(trip.side, site), TRUE);
    PrintString("KFWAR|EXPEDITION|" + KfNum(trip.side) + "|" + KfNum(trip.serial + 1) + "|" + KfNum(site));
    return TRUE;
}

void KfScaleExpedition(struct KfExpedition trip, object observer)
{
    int level = GetHitDice(observer);
    int count = 1;
    object pc;
    for (pc = GetFirstFactionMember(observer, TRUE); GetIsObjectValid(pc); pc = GetNextFactionMember(observer, TRUE))
    {
        if (pc == observer || !KfLiving(pc) || GetIsDM(pc) || !KfNear(pc, observer, 32.0)) continue;
        level += GetHitDice(pc);
        count++;
    }
    level = KfMin(KfMaxLevel(), KfMax(5, ((level / count + 2) / 5) * 5));
    int size = KfMin(4, count + 1);
    if (KfExec("UPDATE expedition SET level=" + KfNum(level) + ",size=" + KfNum(size)
        + KfTripWhere(trip) + " AND size=0") && KfScalar(KfQuery("SELECT changes()")) == 1)
        PrintString("KFWAR|EXP_SCALE|" + KfNum(trip.side) + "|" + KfNum(level) + "|" + KfNum(size));
}

int KfExpeditionReturn(struct KfExpedition trip, int now, int reached)
{
    if (trip.phase != KF_OUTBOUND || !KfExec("BEGIN IMMEDIATE")) return FALSE;
    int taken = trip.taken;
    if (reached && !taken) taken = KF_TAKEN_NPC;
    int okay = KfExec("UPDATE expedition SET phase=2,taken=" + KfNum(taken)
        + ",deadline=" + KfNum(now + KF_EXPEDITION_INBOUND) + KfTripWhere(trip)
        + " AND taken=" + KfNum(trip.taken)) && KfScalar(KfQuery("SELECT changes()")) == 1;
    if (okay && taken != trip.taken)
        okay = KfExec("UPDATE faction SET supply=MIN(" + KfNum(KF_MAX_SUPPLY) + ",supply+"
            + KfNum(KF_PATROL_SUPPLY) + ") WHERE id=" + KfNum(trip.side));
    if (!KfCommit(okay)) return FALSE;
    KfMarkCache(KfFind(trip.side, trip.site), taken == 0);
    PrintString("KFWAR|EXP_RETURN|" + KfNum(trip.side) + "|" + KfNum(trip.serial) + "|" + KfNum(taken));
    return TRUE;
}

int KfClaimFind(struct KfExpedition trip)
{
    return trip.phase && !trip.taken
        && KfExec("UPDATE expedition SET taken=2" + KfTripWhere(trip) + " AND taken=0")
        && KfScalar(KfQuery("SELECT changes()")) == 1;
}

void KfSearchCache(object pc, object cache, int key)
{
    int side = key / 10;
    int site = key % 10;
    if (!KfLiving(pc) || !GetIsPC(pc) || GetIsDM(pc) || !KfNear(pc, cache, 4.0)) return;
    struct KfExpedition trip = KfReadExpedition(side);
    if (trip.site != site || !trip.serial)
        SendMessageToPC(pc, "Ve skrýši teď žádná kořist neleží.");
    else if (trip.taken == KF_TAKEN_NPC)
        SendMessageToPC(pc, "Skrýš je prázdná. Kořist už odnesl spolek " + KfName(side) + ".");
    else if (KfClaimFind(trip))
    {
        int gold = 250 + 30 * KfLevel(pc);
        GiveGoldToCreature(pc, gold);
        KfMarkCache(cache, FALSE);
        SendMessageToPC(pc, "Ve skrýši nacházíš " + KfNum(gold) + " zlatých.");
        PrintString("KFWAR|EXP_LOOT|" + KfNum(side) + "|" + KfNum(trip.serial));
    }
    else SendMessageToPC(pc, "Skrýš je prázdná.");
}

int KfExpeditionActor(object unit, object goal)
{
    object rival = GetLocalObject(unit, "kf_trouble");
    if (KfLiving(rival) && KfNear(unit, rival, 22.0) && GetObjectSeen(rival, unit))
    {
        if (GetCurrentAction(unit) != ACTION_ATTACKOBJECT && !KfDruidCast(unit, rival))
            AssignCommand(unit, ActionAttack(rival));
        return FALSE;
    }
    if (GetIsObjectValid(rival))
    {
        DeleteLocalObject(unit, "kf_trouble");
        AssignCommand(unit, ClearAllActions());
    }
    if (KfNear(unit, goal, 3.8)) return TRUE;
    if (GetLocalObject(unit, "kf_move_goal") != goal || GetCurrentAction(unit) != ACTION_MOVETOPOINT)
    {
        SetLocalObject(unit, "kf_move_goal", goal);
        AssignCommand(unit, ClearAllActions());
        AssignCommand(unit, ActionForceMoveToLocation(GetLocation(goal), FALSE, 10.0));
    }
    return FALSE;
}

void KfExpeditionScene(struct KfExpedition trip, int now)
{
    int kind = KfExpeditionKind(trip.side);
    object origin = KfSite("road", trip.side);
    object cache = KfFind(trip.side, trip.site);
    object first = origin;
    object trail = KfTrail(trip.side, trip.site);
    object goal = trail;
    if (trip.phase == KF_RETURNING)
    {
        first = trail;
        goal = origin;
    }
    object observer;
    for (observer = GetFirstPC(); GetIsObjectValid(observer); observer = GetNextPC())
        if (!GetIsDM(observer) && KfLiving(observer)
            && (KfNear(observer, origin, 40.0) || KfNear(observer, cache, 40.0))) break;

    if (GetIsObjectValid(observer) && KfScene(kind) != trip.serial)
    {
        if (!trip.size)
        {
            KfScaleExpedition(trip, observer);
            trip = KfReadExpedition(trip.side);
        }
        int slot;
        int okay = trip.size > 0;
        for (slot = 1; slot <= trip.size; slot++)
        {
            int role = 2;
            if (slot == 1) role = 1;
            if (slot == 4 || (slot == 2 && trip.side == KF_DRUIDS)) role = 3;
            if (!KfPlaced(kind, trip.serial, slot, trip.side, role, trip.level, first, slot - 1)) okay = FALSE;
        }
        if (okay)
        {
            SetLocalInt(GetModule(), KfRuntime(kind, 0), trip.serial);
            PrintString("KFWAR|EXP_FIELD|" + KfNum(trip.side) + "|" + KfNum(trip.serial) + "|" + KfNum(trip.phase));
        }
    }

    int survived = trip.size;
    int reached = FALSE;
    int i;
    for (i = 1; i <= trip.size; i++)
    {
        if (KfIsLoss(kind, trip.serial, i)) survived--;
        object unit = KfUnit(kind, i);
        if (KfLiving(unit) && KfExpeditionActor(unit, goal)) reached = TRUE;
    }
    int wiped = trip.size && !survived;
    if (trip.phase == KF_OUTBOUND)
    {
        if (reached || wiped || now >= trip.deadline)
            KfExpeditionReturn(trip, now, reached || (!wiped && !GetIsObjectValid(observer)));
        return;
    }
    if (now < trip.deadline) return;
    if (KfExec("UPDATE expedition SET phase=0" + KfTripWhere(trip)))
    {
        KfClean(kind);
        KfMarkCache(cache, FALSE);
        PrintString("KFWAR|EXP_END|" + KfNum(trip.side) + "|" + KfNum(trip.serial));
    }
}

void KfExpeditions(int now, int presence)
{
    int side;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
    {
        struct KfExpedition trip = KfReadExpedition(side);
        if (!trip.phase) KfStartExpedition(trip, now, presence);
        else
        {
            KfMarkCache(KfFind(side, trip.site), !trip.taken);
            KfExpeditionScene(trip, now);
        }
    }
}

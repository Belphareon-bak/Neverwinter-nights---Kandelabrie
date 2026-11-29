void KXH_FollowThrough(object player, object threshold, object arrival)
{
    object giant = OBJECT_SELF;
    if (GetIsDead(giant) || GetIsDead(player) ||
        GetArea(giant) != GetArea(threshold) || GetArea(player) != GetArea(arrival) ||
        GetDistanceBetween(giant, threshold) > 3.0)
        return;

    ActionJumpToLocation(GetLocation(arrival));
    ActionAttack(player);
}

void KXH_QueuePursuit(object player, object threshold, object arrival)
{
    object giant = OBJECT_SELF;
    object target = GetAttackTarget(giant);
    if (!GetIsObjectValid(target)) target = GetAttemptedAttackTarget();
    if (!GetIsObjectValid(target)) target = GetLocalObject(giant, "AI_TO_ATTACK");

    if (GetIsObjectValid(target))
    {
        if (target != player) return;
    }
    else
    {
        // During the approach between attacks, K1 may have no current target.
        if (!GetIsInCombat(giant) || GetDistanceBetween(giant, player) > 6.0 ||
            GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC, giant, 1,
                               CREATURE_TYPE_IS_ALIVE, TRUE) != player)
            return;
    }

    ClearAllActions();
    ActionForceMoveToLocation(GetLocation(threshold), TRUE, 8.0);
    ActionDoCommand(KXH_FollowThrough(player, threshold, arrival));
}

void KXH_StartPursuit(object player, object threshold, object arrival)
{
    object place = GetArea(threshold);
    object giant = GetFirstObjectInArea(place, OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(giant))
    {
        string blueprint = GetResRef(giant);
        if ((blueprint == "gntfrost001" || blueprint == "gntfrost_sw" || blueprint == "cloudgiant") &&
            !GetIsDead(giant) && GetIsEnemy(player, giant) &&
            GetDistanceBetween(giant, threshold) <= 15.0)
            AssignCommand(giant, KXH_QueuePursuit(player, threshold, arrival));
        giant = GetNextObjectInArea(place, OBJECT_TYPE_CREATURE);
    }
}

int KXH_Travel(object player, object threshold)
{
    if (!GetIsPC(player) || GetIsDead(player) || GetArea(player) != GetArea(threshold))
        return FALSE;

    object arrival = GetWaypointByTag(GetLocalString(threshold, "landing"));
    if (!GetIsObjectValid(arrival)) return FALSE;
    if (GetLocalObject(player, "kxh_cross_gate") == threshold) return TRUE;

    SetLocalObject(player, "kxh_cross_gate", threshold);
    DelayCommand(.8, DeleteLocalObject(player, "kxh_cross_gate"));
    string tag = GetTag(threshold);
    if (tag == "kv_a_c") SetLocalInt(player, "kxh_camp_leg", 1);
    else if (tag == "kv_c_a") SetLocalInt(player, "kxh_camp_leg", -1);
    else DeleteLocalInt(player, "kxh_camp_leg");
    KXH_StartPursuit(player, threshold, arrival);
    AssignCommand(player, ClearAllActions());
    AssignCommand(player, JumpToLocation(GetLocation(arrival)));
    return TRUE;
}

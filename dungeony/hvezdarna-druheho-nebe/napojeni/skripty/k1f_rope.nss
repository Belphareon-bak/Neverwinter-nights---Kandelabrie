void main()
{
    object player = GetLastUsedBy();
    object arrival = GetWaypointByTag(GetLocalString(OBJECT_SELF, "landing"));
    if (!GetIsPC(player) || GetIsDead(player) || !GetIsObjectValid(arrival) ||
        GetArea(player) != GetArea(OBJECT_SELF) || GetDistanceBetween(player, OBJECT_SELF) > 4.0)
        return;

    AssignCommand(player, ClearAllActions());
    AssignCommand(player, JumpToLocation(GetLocation(arrival)));
}

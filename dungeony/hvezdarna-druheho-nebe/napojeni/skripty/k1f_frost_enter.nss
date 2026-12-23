void main()
{
    object area = OBJECT_SELF;
    object player = GetEnteringObject();
    ExecuteScript("kxh_k1_enter", area);

    if (!GetIsPC(player) || GetIsDM(player) || GetIsDead(player)) return;
    if (GetLocalInt(area, "k1f_frost_defeated") || GetIsObjectValid(GetObjectByTag("k1f_frostwyrm"))) return;

    // Outside a native encounter, dropddrag does not start its despawn timer.
    object lair = GetWaypointByTag("k1f_frost_home");
    if (GetIsObjectValid(lair))
        CreateObject(OBJECT_TYPE_CREATURE, "k1f_frostwyrm", GetLocation(lair));
}

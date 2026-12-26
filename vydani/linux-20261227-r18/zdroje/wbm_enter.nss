#include "wbd_enc"

const string WB_MAUG_FOOT = "wbmg_maugfoot";
const string WB_MAUG_LIEUTENANT = "wbmg_mauglieu";
const string WB_MAUG_SERGEANT = "wbmg_maugserg";
const string WB_MAUG_LOOP_FOOT = "wbmg_maugfxp";
const string WB_MAUG_LOOP_LEADER = "wbmg_mauglxp";

void WBMStartPatrol(object player, object group)
{
    if (!WBDLiving(player) || !GetIsObjectValid(group) || GetLocalInt(group, "wbd_active")) return;
    if (!WBDIn(player, GetArea(group),
        GetLocalFloat(group, "wbd_fromx") - .65, GetLocalFloat(group, "wbd_fromy") - .65,
        GetLocalFloat(group, "wbd_tox") + .65, GetLocalFloat(group, "wbd_toy") + .65)) return;

    int level = GetHitDice(player);
    int allies = 0;
    object ally = GetFirstFactionMember(player, TRUE);
    while (GetIsObjectValid(ally))
    {
        if (ally != player && WBDNearGroup(ally, group))
        {
            ++allies;
            if (GetHitDice(ally) > level) level = GetHitDice(ally);
        }
        ally = GetNextFactionMember(player, TRUE);
    }

    int count = 3;
    string leader = WB_MAUG_LIEUTENANT;
    string escort = WB_MAUG_FOOT;
    string regular = escort;
    string localElite = GetLocalString(group, "wbm_elite");
    if (GetLocalInt(group, "wbm_guard"))
    {
        count = 3 + allies;
        leader = localElite;
        escort = GetLocalString(group, "wbm_elite_escort");
        regular = WB_MAUG_SERGEANT;
    }
    else if (GetLocalInt(group, "wbm_loop") && (level < 26 || localElite == ""))
    {
        count = 3 + allies;
        leader = WB_MAUG_LOOP_LEADER;
        escort = WB_MAUG_LOOP_FOOT;
        regular = WB_MAUG_LOOP_FOOT;
    }
    else if (level > 21)
    {
        count = 2 + allies + (level >= 27) + (level >= 33);
        leader = WB_MAUG_SERGEANT;
        escort = WB_MAUG_LIEUTENANT;
        if (level >= 26 && localElite != "")
        {
            leader = localElite;
            escort = GetLocalString(group, "wbm_elite_escort");
        }
    }

    if (count > 5) count = 5;
    SetLocalInt(group, "wbd_min", count);
    SetLocalInt(group, "wbd_cap", count);
    SetLocalString(group, "wbd_roster_0", leader);
    SetLocalString(group, "wbd_roster_1", escort);
    int index;
    for (index = 2; index < count; ++index)
        SetLocalString(group, "wbd_roster_" + IntToString(index), regular);
    WBDStartGroup(group, player);
}

void main()
{
    object player = GetEnteringObject();
    if (!WBDLiving(player)) return;
    object group = WBDTag(GetLocalString(OBJECT_SELF, "wbd_group"));
    DelayCommand(.22, WBMStartPatrol(player, group));
}

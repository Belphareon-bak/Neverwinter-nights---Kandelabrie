#include "wbd_enc"

const string WB_MAUG_FOOT = "wbmg_maugfoot";
const string WB_MAUG_LIEUTENANT = "wbmg_mauglieu";
const string WB_MAUG_SERGEANT = "wbmg_maugserg";
const string WB_MAUG_HAMMER = "wbmg_maugham";
const string WB_MAUG_CAPTAIN = "wbmg_maugcap";

int WBMPatrolSize(int level)
{
    if (level < 20) return 3;
    if (level == 20) return 4;
    if (level == 21 || level == 23) return 5;
    return 6;
}

string WBMPatrolMember(object group, int level, int index)
{
    int guard = GetLocalInt(group, "wbm_guard");
    int treasury = GetTag(group) == "wbs_maugtres_m";
    string tag = GetTag(group);
    if (tag=="wbs_p2_water_m" || treasury || tag=="wbs_maugarm_m" ||
        tag=="wbs_n1_market_m" || tag=="wbs_n2_sl_m" || tag=="wbs_n3_s_m")
    {
        if (index==0) return WB_MAUG_CAPTAIN;
        guard=FALSE;
        if (level>=25) return index<3 ? WB_MAUG_HAMMER : WB_MAUG_SERGEANT;
    }
    if (level >= 25)
    {
        if (level >= 26 && (guard || GetLocalInt(group, "wbm_captain")))
        {
            if (treasury && index == 0) return WB_MAUG_CAPTAIN;
            if (index == 5) return treasury ? WB_MAUG_HAMMER : WB_MAUG_CAPTAIN;
        }
        return index < 3 ? WB_MAUG_HAMMER : WB_MAUG_SERGEANT;
    }
    if (level >= 23)
    {
        if (index < 2) return WB_MAUG_LIEUTENANT;
        if (index < 4) return WB_MAUG_SERGEANT;
        return WB_MAUG_HAMMER;
    }
    if (level >= 20)
    {
        if (index < 2) return WB_MAUG_FOOT;
        if (index < 4) return WB_MAUG_LIEUTENANT;
        return WB_MAUG_SERGEANT;
    }

    if (guard)
    {
        if (index == 0)
        {
            string elite = GetLocalString(group, "wbm_elite");
            return elite == WB_MAUG_CAPTAIN ? WB_MAUG_HAMMER : elite;
        }
        if (index == 1) return GetLocalString(group, "wbm_elite_escort");
        return index >= 4 ? WB_MAUG_HAMMER : WB_MAUG_SERGEANT;
    }
    if (index == 0 || index >= 4) return WB_MAUG_LIEUTENANT;
    if (index == 3) return WB_MAUG_SERGEANT;
    return WB_MAUG_FOOT;
}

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
            int allyLevel = GetHitDice(ally);
            if (allyLevel > level) level = allyLevel;
        }
        ally = GetNextFactionMember(player, TRUE);
    }

    int count = WBMPatrolSize(level) + allies;
    if (count > 6) count = 6;
    SetLocalInt(group, "wbd_min", count);
    SetLocalInt(group, "wbd_cap", count);
    int index;
    for (index = 0; index < count; ++index)
        SetLocalString(group, "wbd_roster_" + IntToString(index), WBMPatrolMember(group, level, index));
    WBDStartGroup(group, player);
}

void main()
{
    object player = GetEnteringObject();
    if (!WBDLiving(player)) return;
    object group = WBDTag(GetLocalString(OBJECT_SELF, "wbd_group"));
    DelayCommand(.22, WBMStartPatrol(player, group));
}

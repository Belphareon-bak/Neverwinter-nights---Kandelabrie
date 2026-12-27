#include "wbd_enc"

const string WB_MAUG_FOOT = "wbmg_maugfoot";
const string WB_MAUG_LIEUTENANT = "wbmg_mauglieu";
const string WB_MAUG_SERGEANT = "wbmg_maugserg";
const string WB_MAUG_HAMMER = "wbmg_maugham";
const string WB_MAUG_CAPTAIN = "wbmg_maugcap";

string WBMPatrolMember(object group, int level, int index)
{
    int guard = GetLocalInt(group, "wbm_guard");
    string elite = GetLocalString(group, "wbm_elite");
    if (level >= 25)
    {
        if (index == 0 && guard && elite == WB_MAUG_CAPTAIN) return WB_MAUG_CAPTAIN;
        if (index == 5 && (guard || GetLocalInt(group, "wbm_captain"))) return WB_MAUG_CAPTAIN;
        return index < 3 ? WB_MAUG_HAMMER : WB_MAUG_SERGEANT;
    }

    if (guard)
    {
        if (index == 0) return elite;
        if (index == 1) return GetLocalString(group, "wbm_elite_escort");
        return index >= 4 ? WB_MAUG_HAMMER : WB_MAUG_SERGEANT;
    }

    if (level >= 24)
    {
        if (index == 0 || index == 4) return WB_MAUG_HAMMER;
        return index == 2 ? WB_MAUG_LIEUTENANT : WB_MAUG_SERGEANT;
    }

    if (index == 0)
    {
        if (level < 23) return WB_MAUG_LIEUTENANT;
        return elite == WB_MAUG_HAMMER ? WB_MAUG_HAMMER : WB_MAUG_SERGEANT;
    }
    if (index == 3 && level < 23) return WB_MAUG_SERGEANT;
    return index >= 3 ? WB_MAUG_LIEUTENANT : WB_MAUG_FOOT;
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

    int count = 3 + allies + (level >= 23) + (level >= 24) + (level >= 25);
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

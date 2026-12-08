#include "kf_config"

const int KF_GUARDS = 1;
const int KF_OLATH = 4;
const int KF_DRUIDS = 5;

int KfGuildSide(int guild, string name)
{
    int side;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
        if (guild == KfGuild(side) && name == KfName(side)) return side;
    return 0;
}

int KfMayJoin(object pc, int side)
{
    if (side == KF_GUARDS) return !GetLevelByClass(CLASS_TYPE_PALEMASTER, pc);
    if (side == KF_OLATH) return !GetLevelByClass(CLASS_TYPE_PALADIN, pc);
    if (side == KF_DRUIDS)
        return GetLevelByClass(CLASS_TYPE_DRUID, pc) || GetLevelByClass(CLASS_TYPE_RANGER, pc);
    return TRUE;
}

int KfMember(object pc)
{
    if (!GetIsPC(pc) || GetIsDM(pc) || GetIsDMPossessed(pc)
        || GetLocalInt(pc, "Player_Guild_Rank") <= 0) return 0;
    int side = KfGuildSide(GetLocalInt(pc, "Player_Guild_Number"), GetLocalString(pc, "Player_Guild_Name"));
    if (side && KfMayJoin(pc, side)) return side;
    return 0;
}

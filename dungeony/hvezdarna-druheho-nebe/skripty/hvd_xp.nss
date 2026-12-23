#include "hvd_core"

const string HVD_LOWER_XP = "110|100|090|080|070|060|048|037|027|018|012";
const string HVD_ELITE_XP = "115|112|111|105|100|096|094|092|085|070|060";
// Keep the Kandelábrie I subrace adjustment for this dungeon's table.
const string HVD_ECL = "1-AASIMAR|1-TIEFLING|1-AIR GENASI|1-FIRE GENASI|1-WATER GENASI|1-EARTH GENASI|2-DROW|2-GRAY|2-DUERGAR|3-DEEP|3-SVIRFNEBLIN|";

int HVD_XPReward(object mob, int level)
{
    if (level < 30) level = 30;
    if (level > 40) level = 40;
    int role = GetLocalInt(mob, "role");
    int elite = role >= 4 || GetLocalInt(mob, "elite");
    int award = StringToInt(GetSubString(elite ? HVD_ELITE_XP : HVD_LOWER_XP, 4 * (level - 30), 3));
    if (role == 7) return award + 35;
    if ((role >= 4 && role <= 6) || role == 9) return award + 15;
    return award;
}

int HVD_XPLevel(object player)
{
    int trained = GetHitDice(player);
    int earned = FloatToInt(0.5 + sqrt(0.25 + IntToFloat(GetXP(player)) / 500.0));
    if (trained > earned) return trained;
    return earned;
}

float HVD_XPRaceFactor(object player)
{
    string subrace = GetStringUpperCase(GetSubRace(player));
    int match = FindSubString(HVD_ECL, "-" + subrace + "|");
    if (match <= 0) return 1.0;
    float level = IntToFloat(GetHitDice(player));
    return level / (level + StringToFloat(GetSubString(HVD_ECL, match - 1, 1)));
}

int HVD_XPNearby(object member, object mob, object killer)
{
    return member == killer ||
           (GetArea(member) == GetArea(mob) && GetDistanceBetween(member, mob) <= 30.0);
}

void HVD_KandelabrieXP(object mob, object killer)
{
    if (!GetIsObjectValid(killer) || GetFactionEqual(killer, mob)) return;
    int count, totalLevels;
    float divisor;
    object member = GetFirstFactionMember(killer, FALSE);
    while (GetIsObjectValid(member))
    {
        if (HVD_XPNearby(member, mob, killer))
        {
            if (GetIsPC(member) && !GetIsDM(member))
            {
                ++count;
                divisor += 1.0;
                totalLevels += HVD_XPLevel(member);
            }
            else if (!GetIsPC(member) && !GetAssociateType(member)) divisor += 0.5;
        }
        member = GetNextFactionMember(killer, FALSE);
    }
    if (!count) return;

    float average = IntToFloat(totalLevels) / IntToFloat(count);
    member = GetFirstFactionMember(killer, TRUE);
    while (GetIsObjectValid(member))
    {
        if (!GetIsDM(member) && HVD_XPNearby(member, mob, killer))
        {
            int level = HVD_XPLevel(member);
            float distance = fabs(average - IntToFloat(level));
            float share = IntToFloat(count) / divisor;
            if (distance > 3.0) share *= (6.0 - distance) / 3.0;
            // The curve is calibrated to the solo award, including the last-hit bonus.
            if (member != killer) share /= 1.1;
            int award = FloatToInt(IntToFloat(HVD_XPReward(mob, level)) * HVD_XPRaceFactor(member) * share);
            if (award < 1) award = 1;
            SetXP(member, GetXP(member) + award);
        }
        member = GetNextFactionMember(killer, TRUE);
    }
}

void HVD_AwardXP(object mob, object killer)
{
    if (GetLocalInt(mob, "hvd_xp_paid")) return;
    SetLocalInt(mob, "hvd_xp_paid", TRUE);
    if (ResManGetAliasFor("pwfxp", RESTYPE_NCS) != "")
    {
        HVD_KandelabrieXP(mob, killer);
        return;
    }

    object player = GetFirstPC();
    while (GetIsObjectValid(player))
    {
        if (HVD_PlayerIn(player, GetArea(mob)) && GetDistanceBetween(player, mob) < 36.0)
            SetXP(player, GetXP(player) + HVD_XPReward(mob, HVD_XPLevel(player)));
        player = GetNextPC();
    }
}

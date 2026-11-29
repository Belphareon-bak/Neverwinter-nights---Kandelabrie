#include "hvd_core"

int KXH_ExpeditionOccupied(object crossing)
{
    object member = GetFirstPC();
    while (GetIsObjectValid(member))
    {
        if (member != crossing && !GetIsDM(member) &&
            GetStringLeft(GetTag(GetArea(member)), 4) == "hvd_") return TRUE;
        member = GetNextPC();
    }
    return FALSE;
}

void KXH_LeaveCamp(object player)
{
    if (GetLocalInt(player, "kxh_camp_leg") != -1) return;
    DeleteLocalInt(player, "kxh_camp_leg");
    if (!KXH_ExpeditionOccupied(player)) SetLocalInt(HVD_Module(), "kxh_camp_empty", TRUE);
}

void KXH_ReturnToCamp(object player)
{
    int fromRavine = GetLocalInt(player, "kxh_camp_leg") == 1;
    DeleteLocalInt(player, "kxh_camp_leg");
    object module = HVD_Module();
    if (!fromRavine || !GetLocalInt(module, "kxh_camp_empty") || KXH_ExpeditionOccupied(player)) return;

    DeleteLocalInt(module, "kxh_camp_empty");
    HVD_NewRun();
    HVD_AreaMessage(GetArea(player), "Hvězdárna je připravená na novou výpravu.");
}

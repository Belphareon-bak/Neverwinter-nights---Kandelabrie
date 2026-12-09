#include "hvd_final"
#include "hvd_xp"

void main()
{
    object area = GetArea(OBJECT_SELF);
    int role = GetLocalInt(OBJECT_SELF, "role");
    if (role == 7 || role == 8) AssignCommand(area, DelayCommand(0.3, HVD_GuardVictory(area)));
    if (GetLocalString(OBJECT_SELF, "hvd_group") == "bourna") HVD_RefreshStormMusic(area);
    int seal = GetLocalInt(OBJECT_SELF, "hvd_seal");
    if (seal)
    {
        SetLocalInt(HVD_Module(), "hvd_ready" + IntToString(seal), TRUE);
        HVD_AreaMessage(area, "Strážce padl. Nyní lze vyzvednout pečeť " + HVD_Sign(seal) + ".");
    }
    HVD_AwardXP(OBJECT_SELF, GetLastKiller());
}

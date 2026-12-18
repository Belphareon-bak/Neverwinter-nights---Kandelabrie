#include "hvd_core"

void ResetGuardianWhenEmpty(object area, int run)
{
    if (HVD_Run() == run && !HVD_AreaCount(area) && !GetLocalInt(HVD_Module(), "hvd_won"))
        HVD_ResetBoss();
}

void main()
{
    object player = GetExitingObject();
    if (!GetIsPC(player) || GetIsDM(player)) return;
    if (HVD_WindyArea(OBJECT_SELF)) HVD_RemoveUpperWind(player);
    if (GetTag(OBJECT_SELF) == "hvd_top")
        DelayCommand(1.0, ResetGuardianWhenEmpty(OBJECT_SELF, HVD_Run()));
}

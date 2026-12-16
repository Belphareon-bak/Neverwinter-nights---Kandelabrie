#include "hvd_final"
#include "hvd_reward_look"

void main()
{
    object player = GetEnteringObject();
    if (!HVD_IsPlayer(player)) return;
    HVD_ClearTokens(player);
    HVD_RepairWeaponLooks(player);
    HVD_PlaceBooks(OBJECT_SELF);
    HVD_UpdateUpperWind(player, OBJECT_SELF, TRUE);
    string area = GetTag(OBJECT_SELF);
    if (area == "hvd_camp") HVD_PlaceDifficultyBoard();
    else HVD_LockDifficulty();
    int visit = GetLocalInt(OBJECT_SELF, "hvd_visit");
    SetLocalInt(OBJECT_SELF, "hvd_visit", visit + 1);
    if (area == "hvd_top") HVD_EnsureGuardian();
    if (area == "hvd_rim" && !GetLocalInt(OBJECT_SELF, "kxh_study_check") &&
        !GetLocalInt(HVD_Module(), "hvd_secret_rim"))
    {
        SetLocalInt(OBJECT_SELF, "kxh_study_check", TRUE);
        DelayCommand(1.0, ExecuteScript("kxh_study_find", OBJECT_SELF));
    }
}

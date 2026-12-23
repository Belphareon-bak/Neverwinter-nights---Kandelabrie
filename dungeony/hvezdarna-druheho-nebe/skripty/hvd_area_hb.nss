#include "hvd_final"

void main()
{
    if (GetTag(OBJECT_SELF) == "hvd_halls")
    {
        KXH_SyncHall();
        HVD_RepairDoorView(GetObjectByTag("hvd_repairdoor"));
    }
    HVD_UpdateAreaWind(OBJECT_SELF);
    HVD_RefreshStormMusic(OBJECT_SELF);
    if (!HVD_AreaCount(OBJECT_SELF))
    {
        if (GetTag(OBJECT_SELF) == "hvd_top" && !GetLocalInt(HVD_Module(), "hvd_won") &&
            (HVD_GuardState() == HVD_GUARD_COMBAT || HVD_GuardState() == HVD_GUARD_DUEL ||
             GetIsObjectValid(HVD_Guardian()))) HVD_ResetBoss();
        return;
    }
    if (GetTag(OBJECT_SELF) == "hvd_top" && HVD_LanternCharged() &&
        !GetIsObjectValid(GetLocalObject(HVD_Module(), "hvd_sun_caster"))) HVD_StartLantern();
    HVD_StartWalkEncounterChecks(OBJECT_SELF);
    object trigger = GetFirstObjectInArea(OBJECT_SELF, OBJECT_TYPE_TRIGGER);
    while (GetIsObjectValid(trigger))
    {
        object next = GetNextObjectInArea(OBJECT_SELF, OBJECT_TYPE_TRIGGER);
        int kind = GetLocalInt(trigger, "hazard");
        string secret = GetLocalString(trigger, "secret");
        string group = GetLocalString(trigger, "encounter");
        if (group != "" && !HVD_EncounterActive(OBJECT_SELF, group))
            HVD_ActivateEncounterForOccupant(OBJECT_SELF, trigger, group);
        else if (kind || secret != "")
        {
            object player = HVD_PlayerOnTrigger(trigger, secret != "");
            if (GetIsObjectValid(player))
            {
                if (secret != "") HVD_InspectSecret(player, secret);
                else if (kind == 3) HVD_GuardGreet(player);
                else HVD_Trap(trigger, kind);
            }
        }
        trigger = next;
    }
}

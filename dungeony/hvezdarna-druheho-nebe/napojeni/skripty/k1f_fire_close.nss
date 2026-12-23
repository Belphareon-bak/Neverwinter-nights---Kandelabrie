#include "k1f_fire_state"

void ReleaseIfIdle(object pc)
{
    if (GetLocalObject(OBJECT_SELF, "k1f_cook_owner") == pc && !IsInConversation(pc))
        ReleaseCampfire();
}

void OfferCooking(object pc)
{
    if (GetLocalObject(OBJECT_SELF, "k1f_cook_owner") != pc) return;
    if (!IsAtCampfire(pc) || IsInConversation(pc))
    {
        ReleaseCampfire();
        return;
    }
    ActionStartConversation(pc, "k1f_fire_menu", TRUE, FALSE);
    DelayCommand(3.0, ReleaseIfIdle(pc));
}

void main()
{
    if (GetLocalInt(OBJECT_SELF, "k1f_fire_reserved")) return;

    object pc = GetLastClosedBy();
    if (!IsAtCampfire(pc) || GetLocalObject(OBJECT_SELF, "ats_current_user") != pc
        || !GetIsObjectValid(GetItemPossessedBy(OBJECT_SELF, "ATS_R_N_MEA")))
    {
        ReleaseCampfire();
        return;
    }

    SetLocalInt(OBJECT_SELF, "k1f_fire_reserved", TRUE);
    SetLocalObject(OBJECT_SELF, "k1f_cook_owner", pc);
    SetLocked(OBJECT_SELF, TRUE);
    // Let the client close the inventory before it opens the cooking dialogue.
    DelayCommand(0.35, OfferCooking(pc));
}

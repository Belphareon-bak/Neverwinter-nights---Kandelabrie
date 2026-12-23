int IsAtCampfire(object pc)
{
    return GetIsPC(pc) && !GetIsDead(pc) && GetArea(pc) == GetArea(OBJECT_SELF)
        && GetDistanceBetween(pc, OBJECT_SELF) <= 4.0;
}

void ReleaseCampfire()
{
    DeleteLocalInt(OBJECT_SELF, "k1f_fire_reserved");
    DeleteLocalObject(OBJECT_SELF, "k1f_cook_owner");
    DeleteLocalObject(OBJECT_SELF, "ats_current_user");
    DeleteLocalString(OBJECT_SELF, "ats_current_username");
    DeleteLocalInt(OBJECT_SELF, "ats_onused");
    SetLocked(OBJECT_SELF, FALSE);
}

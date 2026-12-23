#include "k1f_fire_state"

void main()
{
    object cook = GetLocalObject(OBJECT_SELF, "k1f_cook_owner");
    if (GetLocalInt(OBJECT_SELF, "k1f_fire_reserved"))
    {
        if (IsAtCampfire(cook)) return;
        ReleaseCampfire();
    }
    ExecuteScript("ats_forge_use", OBJECT_SELF);
}

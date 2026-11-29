#include "kxh_study_gas"

void main()
{
    if (GetLocalInt(OBJECT_SELF, "kxh_study_rearm"))
        KXH_ArmStudyDoor(OBJECT_SELF);
}

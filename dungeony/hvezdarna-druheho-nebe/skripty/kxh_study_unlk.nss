#include "kxh_study_inc"

void main()
{
    object door = OBJECT_SELF;
    object pc = GetLastUnlocked(door);
    if (KXH_StudyHasKey(pc)) KXH_BypassStudyTraps(door);
    else if (KXH_StudyInside(pc, door))
        SetLocked(door, TRUE);
}

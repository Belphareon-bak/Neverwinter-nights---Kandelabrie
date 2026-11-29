#include "kxh_study_inc"

void main()
{
    object door = OBJECT_SELF;
    object pc = GetLastUnlocked(door);
    if (KXH_StudyInside(pc, door) && (!KXH_StudyHasKey(pc) || KXH_StudyGasActive(door)))
        SetLocked(door, TRUE);
}

#include "kxh_study_inc"

void main()
{
    object door = OBJECT_SELF;
    object pc = GetClickingObject();
    if (!GetIsObjectValid(pc)) pc = GetLastOpenedBy(door);
    if (!KXH_OpenStudyDoorWithKey(pc, door)) KXH_StartStudyGas(door);
}

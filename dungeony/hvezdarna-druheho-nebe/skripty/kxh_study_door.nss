#include "kxh_study_inc"

void main()
{
    object door = OBJECT_SELF;
    if (!GetLocked(door)) return;
    object pc = GetClickingObject();
    if (!GetIsObjectValid(pc)) pc = GetLastOpenedBy(door);
    if (KXH_OpenStudyDoorWithKey(pc, door)) return;
    if (!KXH_StudyInside(pc, door) || GetDistanceBetween(pc, door) > 3.3) return;
    SendMessageToPC(pc, "Vnitřní zámek vyžaduje klíč správkyně.");
}

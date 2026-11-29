#include "kxh_study_inc"

void main()
{
    object pc = GetLastUsedBy();
    object door = GetObjectByTag("kxh_study_door");
    if (!KXH_StudyInside(pc, door) || GetDistanceBetween(pc, OBJECT_SELF) > 2.8) return;
    if (!KXH_StudyGasActive(door)) return;
    KXH_StopStudyGas(door);
    SendMessageToPC(pc, "Přívod plynu se uzavřel.");
}

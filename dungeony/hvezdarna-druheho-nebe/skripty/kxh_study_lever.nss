#include "kxh_study_inc"

void main()
{
    object pc = GetLastUsedBy();
    string tag = GetLocalString(OBJECT_SELF, "door");
    if (tag == "") tag = "kxh_study_door";
    object door = GetObjectByTag(tag);
    if (!KXH_StudyInside(pc, door) || GetDistanceBetween(pc, OBJECT_SELF) > 2.8) return;
    if (!KXH_StudyGasActive(door) && !GetLocalInt(door, "kxh_gas_lingering")) return;
    KXH_StopStudyGas(door);
    SendMessageToPC(pc, "Přívod plynu se uzavřel.");
}

#include "kxh_study_inc"

void main()
{
    object door = OBJECT_SELF;
    if (!GetLocked(door)) return;
    object pc = GetClickingObject();
    if (!GetIsObjectValid(pc)) pc = GetLastOpenedBy(door);
    if (!KXH_StudyInside(pc, door) || GetDistanceBetween(pc, door) > 3.3) return;
    if (!KXH_StudyHasKey(pc))
    {
        SendMessageToPC(pc, "Vnitřní zámek vyžaduje klíč správkyně.");
        return;
    }
    if (KXH_StudyGasActive(door))
    {
        SendMessageToPC(pc, "Z přívodu u zárubně stále uniká jedovatý plyn.");
        return;
    }
    SetLocked(door, FALSE);
    AssignCommand(pc, ActionOpenDoor(door));
}

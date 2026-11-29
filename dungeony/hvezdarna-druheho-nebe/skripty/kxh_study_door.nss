#include "kxh_study_inc"

void main()
{
    object door = OBJECT_SELF;
    if (!GetLocked(door)) return;
    object pc = GetClickingObject();
    if (!GetIsObjectValid(pc)) pc = GetLastOpenedBy(door);
    if (!HVD_IsPlayer(pc) || GetArea(pc) != GetArea(door) || GetDistanceBetween(pc, door) > 3.3) return;
    // The conventional latch is accessible from inside the office.
    if (GetPosition(pc).y <= GetPosition(door).y + 0.35) return;
    SetLocked(door, FALSE);
    AssignCommand(pc, ActionOpenDoor(door));
}

#include "kf_interact"

void main()
{
    object pc = GetPlaceableLastClickedBy();
    if (!GetIsPC(pc) || !KfLiving(pc) || GetArea(pc) != GetArea(OBJECT_SELF)) return;
    if (KfNear(pc, OBJECT_SELF, 4.0))
    {
        KfInteract(pc, OBJECT_SELF);
        return;
    }
    object station = OBJECT_SELF;
    AssignCommand(pc, ClearAllActions(TRUE));
    AssignCommand(pc, ActionMoveToObject(station, TRUE, 3.2));
    AssignCommand(pc, ActionDoCommand(KfInteract(pc, station)));
}

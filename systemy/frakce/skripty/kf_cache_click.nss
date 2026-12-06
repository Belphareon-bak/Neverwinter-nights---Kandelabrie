#include "kf_cache_inc"

void OpenCache(object pc, object chest)
{
    if (!KfStockCache(pc, chest))
    {
        SendMessageToPC(pc, "K zásobám se dostane výprava zapsaná u této hlídky po porážce stráže.");
        return;
    }
    AssignCommand(chest, PlayAnimation(ANIMATION_PLACEABLE_OPEN));
    object item = GetFirstItemInInventory(chest);
    while (GetIsObjectValid(item))
    {
        AssignCommand(pc, ActionTakeItem(item, chest));
        item = GetNextItemInInventory(chest);
    }
}

void main()
{
    object pc = GetPlaceableLastClickedBy();
    if (!GetIsPC(pc) || !KfLiving(pc) || GetArea(pc) != GetArea(OBJECT_SELF)) return;
    object chest = OBJECT_SELF;
    AssignCommand(pc, ClearAllActions(TRUE));
    AssignCommand(pc, ActionMoveToObject(chest, TRUE, 1.8));
    AssignCommand(pc, ActionDoCommand(OpenCache(pc, chest)));
}

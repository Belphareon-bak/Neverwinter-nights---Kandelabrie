#include "hvd_reward_level"

void main()
{
    object player = GetPCItemLastEquippedBy();
    int slot = GetPCItemLastEquippedSlot();
    if (slot < INVENTORY_SLOT_HEAD || slot > INVENTORY_SLOT_BELT ||
        !HVD_BlockedGearLevel(player, GetPCItemLastEquipped())) return;
    DelayCommand(0.0, HVD_CheckGearSlots(player, slot, slot));
}

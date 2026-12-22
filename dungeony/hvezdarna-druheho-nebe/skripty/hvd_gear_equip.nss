#include "hvd_reward_level"

void main()
{
    object player = GetPCItemLastEquippedBy();
    object item = GetPCItemLastEquipped();
    int slot = GetPCItemLastEquippedSlot();
    if (slot < INVENTORY_SLOT_HEAD || slot > INVENTORY_SLOT_BELT) return;
    if (!HVD_BlockedWeaponOwner(player, item) && !HVD_BlockedGearLevel(player, item)) return;
    DelayCommand(0.0, HVD_CheckGearSlots(player, slot, slot));
}

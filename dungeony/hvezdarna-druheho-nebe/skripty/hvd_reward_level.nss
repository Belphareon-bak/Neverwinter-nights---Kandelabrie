#include "hvd_reward_owner"

int HVD_RequiredGearLevel(object item)
{
    int level = GetLocalInt(item, "hvd_required_level");
    if (level) return level;

    // Exported copies from earlier versions did not carry the level field.
    string resource = GetResRef(item);
    string family = GetStringLeft(resource, 4);
    if (family == "hvw_" || (family == "hvl_" && GetBaseItemType(item) != BASE_ITEM_SCROLL) ||
        resource == "hvd_armor" || resource == "hvd_sword" || resource == "hvd_shield")
        return 30;
    return 0;
}

int HVD_BlockedGearLevel(object player, object item)
{
    if (!GetIsPC(player) || GetIsDM(player)) return 0;
    int level = HVD_RequiredGearLevel(item);
    if (GetHitDice(player) < level) return level;
    return 0;
}

void HVD_ShowGearLevel(object player, object item, int level)
{
    SendMessageToPC(player, GetName(item) + " vyžaduje " + IntToString(level) + ". úroveň postavy.");
}

void HVD_CheckGearSlots(object player, int first = INVENTORY_SLOT_HEAD, int last = INVENTORY_SLOT_BELT)
{
    int slot;
    int cleared = FALSE;
    for (slot = first; slot <= last; ++slot)
    {
        object item = GetItemInSlot(slot, player);
        int bound = HVD_BlockedWeaponOwner(player, item);
        int level = HVD_BlockedGearLevel(player, item);
        if (!bound && !level) continue;
        if (!cleared)
        {
            ClearAllActions(TRUE, player);
            cleared = TRUE;
        }
        AssignCommand(player, ActionUnequipItem(item));
        if (bound)
            SendMessageToPC(player, GetName(item) + " může používat jen postava, které ji Ithren daroval.");
        else
            HVD_ShowGearLevel(player, item, level);
    }
}

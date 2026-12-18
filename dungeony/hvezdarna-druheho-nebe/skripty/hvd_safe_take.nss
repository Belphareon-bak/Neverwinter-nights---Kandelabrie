#include "hvd_treasure"

void main()
{
    if (GetInventoryDisturbType() != INVENTORY_DISTURB_TYPE_REMOVED) return;
    object item = GetInventoryDisturbItem();
    string owner = GetLocalString(item, "hvd_safe_owner");
    if (owner == "") return;
    if (GetLocalInt(item, "hvd_run") != HVD_LootEpoch())
    {
        DestroyObject(item);
        return;
    }
    object player = GetLastDisturbed();
    if (!HVD_IsPlayer(player) || HVD_LootOwner(player) != owner)
    {
        object returned = CopyItem(item, OBJECT_SELF, TRUE);
        if (GetIsObjectValid(returned)) DestroyObject(item);
        if (GetIsPC(player)) SendMessageToPC(player, "Tento podíl je určený jiné postavě.");
        return;
    }
    SetName(item, GetLocalString(item, "hvd_safe_name"));
    DeleteLocalString(item, "hvd_safe_owner");
    DeleteLocalString(item, "hvd_safe_name");
    DeleteLocalString(item, "hvd_stock_from");
}

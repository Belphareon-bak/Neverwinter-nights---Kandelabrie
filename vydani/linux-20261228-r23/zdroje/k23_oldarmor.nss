// Legacy WB8 suits inherited Stolen from the crafting template.
// Mark each copy once so subsequent theft or enchantment stays effective.
void CheckSuit(object item)
{
    if (!GetIsObjectValid(item) || GetBaseItemType(item)!=BASE_ITEM_ARMOR ||
        GetPlotFlag(item) || GetLocalInt(item,"k23_origin")) return;
    string id=GetResRef(item);
    if (id!="wb8_chain1" && id!="wb8_plate2" && id!="wb8_plate3") return;
    if (GetTag(item)!=id) return;
    SetLocalInt(item,"k23_origin",1);
    if (GetStolenFlag(item)) SetStolenFlag(item,FALSE);
}
void CheckBag(object bag)
{
    object item=GetFirstItemInInventory(bag);
    while (GetIsObjectValid(item))
    {
        CheckSuit(item);
        if (GetHasInventory(item)) CheckBag(item);
        item=GetNextItemInInventory(bag);
    }
}
void main()
{
    CheckSuit(GetItemInSlot(INVENTORY_SLOT_CHEST));
    CheckBag(OBJECT_SELF);
}

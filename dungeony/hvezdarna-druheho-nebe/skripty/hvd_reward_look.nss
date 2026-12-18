void HVD_EnsureAstralWeapon(object item)
{
    if (!GetIsObjectValid(item)) return;
    string resource = GetResRef(item);
    if (resource != "hvw_" + IntToString(GetBaseItemType(item)) && resource != "hvw_monk") return;
    itemproperty visual = GetFirstItemProperty(item);
    while (GetIsItemPropertyValid(visual))
    {
        if (GetItemPropertyType(visual) == ITEM_PROPERTY_VISUALEFFECT && GetItemPropertySubType(visual) == ITEM_VISUAL_HOLY)
            return;
        visual = GetNextItemProperty(item);
    }
    AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyVisualEffect(ITEM_VISUAL_HOLY), item);
}

int HVD_OldWeaponLook(object item)
{
    if (!GetIsObjectValid(item) || GetLocalInt(item, "hvd_look_replaced")) return FALSE;
    string resource = GetResRef(item);
    if (resource != "hvw_" + IntToString(GetBaseItemType(item)) && resource != "hvl_blade" &&
        resource != "hvl_staff" && resource != "hvl_rapier" && resource != "hvl_mace") return FALSE;

    return GetItemAppearance(item, ITEM_APPR_TYPE_WEAPON_MODEL, ITEM_APPR_WEAPON_MODEL_BOTTOM) == 0 &&
        GetItemAppearance(item, ITEM_APPR_TYPE_WEAPON_MODEL, ITEM_APPR_WEAPON_MODEL_MIDDLE) == 0 &&
        GetItemAppearance(item, ITEM_APPR_TYPE_WEAPON_MODEL, ITEM_APPR_WEAPON_MODEL_TOP) == 0;
}

void HVD_EquipRepairedWeapon(object player, object item, int slot)
{
    if (GetItemPossessor(item) == player && !GetIsObjectValid(GetItemInSlot(slot, player)))
        AssignCommand(player, ActionEquipItem(item, slot));
}

void HVD_RepairWeaponLook(object player, object original, int slot = -1)
{
    HVD_EnsureAstralWeapon(original);
    if (!HVD_OldWeaponLook(original)) return;
    object replacement = original;
    int part;
    for (part = ITEM_APPR_WEAPON_MODEL_BOTTOM; part <= ITEM_APPR_WEAPON_MODEL_TOP; ++part)
    {
        // NWScript uses the design number alone. It leaves the part's finish intact.
        object copy = CopyItemAndModify(replacement, ITEM_APPR_TYPE_WEAPON_MODEL, part, 1, TRUE);
        if (replacement != original) DestroyObject(replacement);
        if (GetItemPossessor(copy) != player)
        {
            if (GetIsObjectValid(copy)) DestroyObject(copy);
            return;
        }
        replacement = copy;
    }

    SetPlotFlag(replacement, GetPlotFlag(original));
    SetItemCursedFlag(replacement, GetItemCursedFlag(original));
    SetPickpocketableFlag(replacement, GetPickpocketableFlag(original));
    SetLocalInt(original, "hvd_look_replaced", TRUE);
    DestroyObject(original);
    if (slot >= 0) DelayCommand(0.1, HVD_EquipRepairedWeapon(player, replacement, slot));
}

void HVD_RepairWeaponLooks(object player)
{
    object right = GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, player);
    object left = GetItemInSlot(INVENTORY_SLOT_LEFTHAND, player);
    HVD_RepairWeaponLook(player, right, INVENTORY_SLOT_RIGHTHAND);
    HVD_RepairWeaponLook(player, left, INVENTORY_SLOT_LEFTHAND);

    object item = GetFirstItemInInventory(player);
    while (GetIsObjectValid(item))
    {
        object next = GetNextItemInInventory(player);
        if (item != right && item != left) HVD_RepairWeaponLook(player, item);
        item = next;
    }
}

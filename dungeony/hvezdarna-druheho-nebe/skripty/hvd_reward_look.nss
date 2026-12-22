#include "hvd_reward_owner"

void HVD_EnsureAstralWeapon(object item)
{
    if (!HVD_IsIthrenWeapon(item)) return;
    itemproperty visual = GetFirstItemProperty(item);
    while (GetIsItemPropertyValid(visual))
    {
        if (GetItemPropertyType(visual) == ITEM_PROPERTY_VISUALEFFECT && GetItemPropertySubType(visual) == ITEM_VISUAL_HOLY)
            return;
        visual = GetNextItemProperty(item);
    }
    AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyVisualEffect(ITEM_VISUAL_HOLY), item);
}

void HVD_AddBowProperty(object bow, itemproperty wanted)
{
    int kind = GetItemPropertyType(wanted);
    int value = GetItemPropertyCostTableValue(wanted);
    itemproperty existing = GetFirstItemProperty(bow);
    while (GetIsItemPropertyValid(existing))
    {
        if (GetItemPropertyType(existing) == kind &&
            (kind == ITEM_PROPERTY_UNLIMITED_AMMUNITION || GetItemPropertyCostTableValue(existing) >= value))
            return;
        existing = GetNextItemProperty(bow);
    }
    AddItemProperty(DURATION_TYPE_PERMANENT, wanted, bow);
}

void HVD_UpdateRewardBow(object item)
{
    string resource = GetResRef(item);
    if (resource == "hvw_8" || resource == "hvw_11")
    {
        string name = "Dlouhý luk nebeské hlídky +5";
        if (resource == "hvw_11") name = "Krátký luk nebeské hlídky +5";
        if (GetName(item) != name)
        {
            SetName(item, name);
            SetDescription(item, "Luk si vytváří neomezené šípy za 2k6 božského zranění.\n\n" +
                "Vyžaduje 30. úroveň postavy." + HVD_WeaponOwnerDescription(item));
        }
        // The old bow contributed divine damage itself. Its arrows now provide that damage.
        itemproperty property = GetFirstItemProperty(item);
        while (GetIsItemPropertyValid(property))
        {
            if (GetItemPropertyType(property) == ITEM_PROPERTY_DAMAGE_BONUS &&
                GetItemPropertySubType(property) == IP_CONST_DAMAGETYPE_DIVINE &&
                GetItemPropertyCostTableValue(property) == IP_CONST_DAMAGEBONUS_1d8)
            {
                RemoveItemProperty(item, property);
                break;
            }
            property = GetNextItemProperty(item);
        }
        HVD_AddBowProperty(item, ItemPropertyAttackBonus(6));
        HVD_AddBowProperty(item, ItemPropertyKeen());
        HVD_AddBowProperty(item, ItemPropertyUnlimitedAmmo(16));
    }
    else if (resource != "hvl_aa_8" && resource != "hvl_aa_11" &&
        resource != "hvl_as_8" && resource != "hvl_as_11") return;
    HVD_AddBowProperty(item, ItemPropertyMaxRangeStrengthMod(7));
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

void HVD_UpdateRewardBook(object book)
{
    if (GetStringLeft(GetResRef(book), 4) != "hvb_") return;
    string description = GetDescription(book);
    int start = FindSubString(description, "Vyžaduje Čarozpyt 20.");
    if (start >= 0)
        SetDescription(book, GetStringLeft(description, start) + "Vyžaduje Čarozpyt 30 včetně bonusů.");
}

void HVD_RepairWeaponLook(object player, object original, int slot = -1)
{
    HVD_UpdateRewardBow(original);
    HVD_UpgradeIthrenWeapon(player, original);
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
    SetDroppableFlag(replacement, GetDroppableFlag(original));
    SetPickpocketableFlag(replacement, GetPickpocketableFlag(original));
    SetLocalInt(original, "hvd_look_replaced", TRUE);
    DestroyObject(original);
    if (slot >= 0) DelayCommand(0.1, HVD_EquipRepairedWeapon(player, replacement, slot));
}

void HVD_UpdateRewardGear(object player)
{
    object right = GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, player);
    object left = GetItemInSlot(INVENTORY_SLOT_LEFTHAND, player);
    HVD_RepairWeaponLook(player, right, INVENTORY_SLOT_RIGHTHAND);
    HVD_RepairWeaponLook(player, left, INVENTORY_SLOT_LEFTHAND);

    object item = GetFirstItemInInventory(player);
    while (GetIsObjectValid(item))
    {
        object next = GetNextItemInInventory(player);
        if (item != right && item != left)
        {
            HVD_RepairWeaponLook(player, item);
            if (GetIsObjectValid(item)) HVD_UpdateRewardBook(item);
        }
        item = next;
    }
}

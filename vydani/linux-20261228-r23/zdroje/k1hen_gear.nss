#include "k1hen_inc"

int K1HenGearSlot(int part)
{
    switch (part)
    {
        case 0: return INVENTORY_SLOT_RIGHTHAND;
        case 1: return INVENTORY_SLOT_CHEST;
        case 2: return INVENTORY_SLOT_LEFTRING;
        case 3: return INVENTORY_SLOT_NECK;
        case 4: return INVENTORY_SLOT_BELT;
        case 6: return INVENTORY_SLOT_LEFTHAND;
    }
    return INVENTORY_SLOT_BOOTS;
}

void K1HenRemoveOlder(object hen, string desired, int part)
{
    object item = GetFirstItemInInventory(hen);
    while (GetIsObjectValid(item))
    {
        object next = GetNextItemInInventory(hen);
        string key = GetResRef(item);
        if (GetLocalInt(item, "k1hen_kit_stock") && key != desired &&
            ((GetStringLeft(key, 5) == "k1hg_" && StringToInt(GetStringRight(key, 1)) == part) ||
             (GetStringLeft(key, 4) == "k1h_" && part < 2)))
            DestroyObject(item);
        item = next;
    }
}

void main()
{
    object hen = OBJECT_SELF;
    if (!K1HenBaseLevel(GetResRef(hen))) return;
    int role = K1HenRole(hen);
    int priest = GetLevelByClass(CLASS_TYPE_CLERIC,hen)>0;
    if (priest) role=0;
    int tier = GetHitDice(hen) / 5;
    if (tier > 6) tier = 6;
    string kitPrefix = tier >= 3 ? "k1hg_v2_" : "k1hg_";
    int part;
    int fighter = K1TavernRole(GetResRef(hen)) == 0;
    object mainHand = GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,hen);
    int ownWeapon = GetIsObjectValid(mainHand) && !GetLocalInt(mainHand,"k1hen_kit_stock");
    for (part = 0; part < (fighter ? 7 : 6); ++part)
    {
        int slot = K1HenGearSlot(part);
        string prefix = part == 1 && role < 2 ? "k1hg_plate_" : kitPrefix;
        string blueprint = prefix + IntToString(role) + IntToString(tier) + IntToString(part);
        if (priest && (part==0 || part==4))
            blueprint=kitPrefix+(part==4 ? "5" : (GetLevelByClass(CLASS_TYPE_FIGHTER,hen)>0 ? "1" : "3"))+IntToString(tier)+IntToString(part);
        if (fighter && (part==0 || part==6))
        {
            // Do not force a shield over a custom two-handed or ranged weapon.
            if (part==6 && ownWeapon && (GetWeaponRanged(mainHand) || StringToInt(Get2DAString("baseitems","WeaponSize",GetBaseItemType(mainHand)))>GetCreatureSize(hen))) continue;
            blueprint="k1hg_f"+IntToString(tier)+IntToString(part);
        }
        object worn = GetItemInSlot(slot, hen);
        if (GetIsObjectValid(worn) && GetResRef(worn) == blueprint) continue;
        object kit = GetItemPossessedBy(hen, blueprint);
        if (!GetIsObjectValid(kit)) kit = CreateItemOnObject(blueprint, hen);
        if (!GetIsObjectValid(kit)) continue;
        K1HenRemoveOlder(hen, blueprint, part);
        if (!GetIsObjectValid(worn) || GetLocalInt(worn, "k1hen_kit_stock"))
        {
            if (GetIsObjectValid(worn)) DestroyObject(worn);
            DelayCommand(0.1, ActionEquipItem(kit, slot));
        }
    }
}

int HVD_IsIthrenWeapon(object item)
{
    if (!GetIsObjectValid(item)) return FALSE;
    string resource = GetResRef(item);
    return resource == "hvw_monk" || resource == "hvw_" + IntToString(GetBaseItemType(item));
}

string HVD_WeaponOwnerDescription(object item)
{
    string owner = GetLocalString(item, "hvd_weapon_owner_name");
    if (owner == "") return "";
    return "\n\nZbraň může používat pouze " + owner + ".";
}

int HVD_BindIthrenWeapon(object player, object item)
{
    string owner = GetObjectUUID(player);
    if (owner == "" || GetLocalString(item, "hvd_weapon_owner") != "") return FALSE;
    SetLocalString(item, "hvd_weapon_owner", owner);
    SetLocalString(item, "hvd_weapon_owner_name", GetName(player, TRUE));
    SetDescription(item, GetDescription(item) + HVD_WeaponOwnerDescription(item));
    SetItemCursedFlag(item, FALSE);
    SetPlotFlag(item, FALSE);
    SetDroppableFlag(item, TRUE);
    return TRUE;
}

void HVD_UpgradeIthrenWeapon(object player, object item)
{
    // Earlier rewards could not leave the original recipient's inventory.
    if (HVD_IsIthrenWeapon(item) && GetItemPossessor(item) == player &&
        GetLocalString(item, "hvd_weapon_owner") == "" && GetItemCursedFlag(item) && GetPlotFlag(item))
        HVD_BindIthrenWeapon(player, item);
}

int HVD_BlockedWeaponOwner(object player, object item)
{
    if (!GetIsPC(player) || !HVD_IsIthrenWeapon(item)) return FALSE;
    HVD_UpgradeIthrenWeapon(player, item);
    string owner = GetLocalString(item, "hvd_weapon_owner");
    return owner == "" || owner != GetObjectUUID(player);
}

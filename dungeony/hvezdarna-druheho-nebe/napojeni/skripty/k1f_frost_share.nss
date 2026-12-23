string FrostLootKey(object pc)
{
    string id = GetObjectUUID(pc);
    if (id == "") return "";
    return "k1f_share_" + id;
}

string FrostLootPick(object remains, string pool)
{
    int count = GetLocalInt(remains, pool + "_count");
    if (count < 1) return "";
    return GetLocalString(remains, pool + "_" + IntToString(Random(count)));
}

void FrostLootReserve(object remains, object pc)
{
    string key = FrostLootKey(pc);
    if (key == "" || GetLocalInt(remains, key + "_gold") > 0) return;

    SetLocalInt(remains, key + "_gold", 2000 + Random(2001));
    SetLocalString(remains, key + "_metal", FrostLootPick(remains, "k1f_metal"));
    SetLocalString(remains, key + "_slot", FrostLootPick(remains, "k1f_slot"));
    if (d100() <= 20)
        SetLocalString(remains, key + "_stone", FrostLootPick(remains, "k1f_stone"));
}

int FrostLootGiveItem(object remains, object pc, string pending)
{
    string resource = GetLocalString(remains, pending);
    if (resource == "") return TRUE;

    object item = CreateItemOnObject(resource, pc);
    if (!GetIsObjectValid(item)) return FALSE;
    if (GetItemPossessor(item) != pc)
    {
        if (!GetIsObjectValid(GetItemPossessor(item))) DestroyObject(item);
        return FALSE;
    }
    DeleteLocalString(remains, pending);
    return TRUE;
}

int K1ZVIsSocketReward(string item)
{
    if (GetStringLeft(item, 9) == "slot_3_1_") return TRUE;
    if (GetStringLeft(item, 10) != "kamenslot_") return FALSE;
    return GetStringRight(item, 3) != "_08";
}

void K1ZVRollSocketLoot(object chest)
{
    if (d100() > 5) return;

    object storage = GetObjectByTag("container_socket_tier3");
    object item = GetFirstItemInInventory(storage);
    int eligible = 0;
    string chosen = "";
    while (GetIsObjectValid(item))
    {
        string resref = GetResRef(item);
        if (K1ZVIsSocketReward(resref))
        {
            ++eligible;
            if (Random(eligible) == 0) chosen = resref;
        }
        item = GetNextItemInInventory(storage);
    }
    if (chosen != "") CreateItemOnObject(chosen, chest);
}

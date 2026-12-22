void main()
{
    object player = GetLastUsedBy();
    if (!GetIsPC(player) || GetIsDead(player) || GetIsDM(player)) return;
    if (GetLocalInt(OBJECT_SELF, "k1h_picked")) return;

    string item = GetLocalString(OBJECT_SELF, "k1h_item");
    int minYield = GetLocalInt(OBJECT_SELF, "k1h_min_yield");
    int maxYield = GetLocalInt(OBJECT_SELF, "k1h_max_yield");
    if (item == "" || minYield < 1 || maxYield < minYield) return;
    SetLocalInt(OBJECT_SELF, "k1h_picked", TRUE);
    int amount = minYield + Random(maxYield - minYield + 1);
    object collected = CreateItemOnObject(item, player, amount);
    if (!GetIsObjectValid(collected))
    {
        DeleteLocalInt(OBJECT_SELF, "k1h_picked");
        return;
    }
    SendMessageToPC(player, "Sklizeno: " + IntToString(amount) + "x " + GetName(collected));
    SetPlotFlag(OBJECT_SELF, FALSE);
    DestroyObject(OBJECT_SELF);
}

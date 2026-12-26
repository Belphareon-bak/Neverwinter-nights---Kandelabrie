void main()
{
    object box = OBJECT_SELF;
    int total = GetLocalInt(box, "wb14_items");
    int filled = GetLocalInt(box, "wb14_filled");
    while (filled < total)
    {
        string index = IntToString(filled);
        string blueprint = GetLocalString(box, "wb14_item_" + index);
        int quantity = GetLocalInt(box, "wb14_qty_" + index);
        if (!GetIsObjectValid(CreateItemOnObject(blueprint, box, quantity))) return;
        ++filled;
        SetLocalInt(box, "wb14_filled", filled);
    }
    string onOpen = GetLocalString(box, "wb14_then");
    if (onOpen != "") ExecuteScript(onOpen, box);
}

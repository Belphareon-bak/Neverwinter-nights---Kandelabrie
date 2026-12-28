#include "k23_loot_i"
#include "k23_visit_i"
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
        object loot=CreateItemOnObject(blueprint, box, quantity);
        if (!GetIsObjectValid(loot)) return;
        // Only mine loot. Shared ATS crafting templates retain their restrictions.
        if (GetStringLeft(GetResRef(GetArea(box)),5)=="wbmi_" && !GetPlotFlag(loot) &&
            GetStolenFlag(loot)) SetStolenFlag(loot,FALSE);
        if (K23Mountain(GetTag(GetArea(box)))) K23Remember(box,loot,quantity);
        ++filled;
        SetLocalInt(box, "wb14_filled", filled);
    }
    string onOpen = GetLocalString(box, "wb14_then");
    if (onOpen != "") ExecuteScript(onOpen, box);
}

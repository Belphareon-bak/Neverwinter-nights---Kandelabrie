#include "k1hen_inc"

int K1HenStageReturn(object pc, object hen, object item, int index)
{
    if (!GetIsObjectValid(item) || GetLocalInt(item, "k1hen_stock")) return index;
    if (GetLocalInt(item, "k1hen_staged")) return index;

    object copy = CopyItem(item, pc, TRUE);
    if (!GetIsObjectValid(copy) || GetItemPossessor(copy) != pc)
    {
        if (GetIsObjectValid(copy)) DestroyObject(copy);
        return -1;
    }
    SetLocalInt(item, "k1hen_staged", TRUE);
    string key = IntToString(index);
    SetLocalObject(hen, "k1hen_returned_" + key, copy);
    SetLocalObject(hen, "k1hen_original_" + key, item);
    return index + 1;
}

void K1HenReturn(object pc, object hen)
{
    if (!K1HenOwner(pc) || K1HenActive(pc) != hen) return;
    if (!K1HenSave(pc, hen)) return;

    int count = 0;
    int result = 0;
    object next = GetFirstItemInInventory(hen);
    while (GetIsObjectValid(next) && result >= 0)
    {
        object item = next;
        next = GetNextItemInInventory(hen);
        result = K1HenStageReturn(pc, hen, item, count);
        if (result >= 0) count = result;
    }
    int slot;
    for (slot = 0; slot < NUM_INVENTORY_SLOTS && result >= 0; ++slot)
    {
        result = K1HenStageReturn(pc, hen, GetItemInSlot(slot, hen), count);
        if (result >= 0) count = result;
    }
    int released = result >= 0 && K1HenEnd(pc);
    int index;
    for (index = 0; index < count; ++index)
    {
        string key = IntToString(index);
        object copy = GetLocalObject(hen, "k1hen_returned_" + key);
        object original = GetLocalObject(hen, "k1hen_original_" + key);
        DeleteLocalInt(original, "k1hen_staged");
        DeleteLocalObject(hen, "k1hen_returned_" + key);
        DeleteLocalObject(hen, "k1hen_original_" + key);
        if (!released) DestroyObject(copy);
        else if (GetLocalInt(copy, "k1hen_drop_original"))
        {
            DeleteLocalInt(copy, "k1hen_drop_original");
            SetDroppableFlag(copy, TRUE);
        }
    }
    if (!released)
    {
        SendMessageToPC(pc, "Uvolni místo v inventáøi pro vìci žoldáka.");
        return;
    }
    RemoveHenchman(pc, hen);
    DestroyObject(hen);
    ExportSingleCharacter(pc);
    SendMessageToPC(pc, "Žoldák ukonèil službu a vrátil ti svìøené vìci.");
}

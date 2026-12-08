#include "hvd_core"

void main()
{
    object player = GetModuleItemAcquiredBy();
    object item = GetModuleItemAcquired();
    if (!HVD_IsPlayer(player) || GetObjectType(item) != OBJECT_TYPE_ITEM) return;
    string resource = GetResRef(item);
    if (GetStringLeft(resource, 9) != "hvd_book_") return;
    object module = HVD_Module();
    if (item == GetLocalObject(module, resource))
    {
        DeleteLocalObject(module, resource);
        DelayCommand(0.1, HVD_PlaceBooks());
    }
    if (GetLocalInt(item, "hvd_run") != HVD_Run())
    {
        DestroyObject(item);
        SendMessageToPC(player, "Tenhle zápis je ze starší výpravy. Vyhledej aktuální svazek.");
        return;
    }
    object other = GetFirstItemInInventory(player);
    while (GetIsObjectValid(other))
    {
        if (other != item && GetResRef(other) == resource && GetLocalInt(other, "hvd_run") == HVD_Run())
        {
            DestroyObject(item);
            SendMessageToPC(player, "Tenhle zápis už máš v inventáři.");
            return;
        }
        other = GetNextItemInInventory(player);
    }
    int clue = GetLocalInt(item, "hvd_clue");
    if (clue) SetLocalInt(module, "hvd_clue" + IntToString(clue), TRUE);
    if (resource == "hvd_book_return" || resource == "hvd_book_optic")
        SetLocalInt(module, "hvd_notes", TRUE);
}

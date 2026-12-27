#include "k1hen_inc"

void main()
{
    object hen = OBJECT_SELF;
    object pc = GetLocalObject(hen, K1_HEN_MASTER);
    if (!K1HenOwner(pc) || GetLocalObject(GetModule(), K1HenLiveKey(pc)) != hen)
    {
        string original = GetLocalString(hen, "k1hen_prev_death");
        if (original != "") ExecuteScript(original, hen);
        return;
    }

    SetLootable(hen, FALSE);
    if (!K1HenSaveState(pc, hen, TRUE))
    {
        SetIsDestroyable(FALSE, FALSE, FALSE);
        DelayCommand(2.0, ExecuteScript("k1hen_death", hen));
        return;
    }
    K1HenUntrack(pc);
    if (GetMaster(hen) == pc) RemoveHenchman(pc, hen);
    SendMessageToPC(pc, "Žoldák padl. Vyzvedni si ho u půjčovny nebo u Andělky. Nájem a výbava jsou uložené.");
    SetIsDestroyable(TRUE, FALSE, FALSE);
    DestroyObject(hen, 0.1);
}

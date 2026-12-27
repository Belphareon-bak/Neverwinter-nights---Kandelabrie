#include "k1hen_inc"

void main()
{
    object hen = OBJECT_SELF;
    string owner = GetLocalString(hen, K1_HEN_OWNER);
    if (owner == "" || GetLocalObject(GetModule(), "k1hen_live_" + owner) != hen)
    {
        string original = GetLocalString(hen, "k1hen_prev_death");
        if (original != "") ExecuteScript(original, hen);
        return;
    }
    SetLootable(hen, FALSE);
    SetIsDestroyable(FALSE, TRUE, TRUE, hen);
    if (GetLocalInt(hen, "k1hen_on_ground")) return;
    SetLocalInt(hen, "k1hen_on_ground", TRUE);
    if (!K1HenStore(owner, hen, 2))
    {
        DeleteLocalInt(hen, "k1hen_on_ground");
        DelayCommand(1.0, ExecuteScript("k1hen_death", hen));
        return;
    }
    object pc = GetLocalObject(hen, K1_HEN_MASTER);
    if (K1HenOwner(pc))
    {
        string contact = GetLocalString(hen, K1_HEN_HIRE_CONTACT);
        if (contact == "") contact = "hostinského nebo v pùjèovnì žoldákù";
        SendMessageToPC(pc, "Padlého žoldáka mùžeš do minuty oživit. Potom ho vyzvedneš u náboru: " + contact + ".");
    }
    DelayCommand(60.0, ExecuteScript("k1hen_corpse", hen));
}

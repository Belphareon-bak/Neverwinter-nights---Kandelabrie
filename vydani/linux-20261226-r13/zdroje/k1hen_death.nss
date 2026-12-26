#include "k1hen_inc"

void main()
{
    object pc = GetLocalObject(OBJECT_SELF, K1_HEN_MASTER);
    if (K1HenOwner(pc) && GetLocalObject(GetModule(), K1HenLiveKey(pc)) == OBJECT_SELF) K1HenEnd(pc);
    string original = GetLocalString(OBJECT_SELF, "k1hen_prev_death");
    if (original != "") ExecuteScript(original, OBJECT_SELF);
}

#include "k1hen_inc"

void main()
{
    string original = GetLocalString(OBJECT_SELF, "k1hen_prev_inv");
    if (original != "") ExecuteScript(original, OBJECT_SELF);
    object owner = GetMaster(OBJECT_SELF);
    if (K1HenOwner(owner) && K1HenActive(owner) == OBJECT_SELF &&
        K1HenSave(owner, OBJECT_SELF))
    {
        ExportSingleCharacter(owner);
        object other = GetLastDisturbed();
        if (other != owner && K1HenOwner(other)) ExportSingleCharacter(other);
    }
}

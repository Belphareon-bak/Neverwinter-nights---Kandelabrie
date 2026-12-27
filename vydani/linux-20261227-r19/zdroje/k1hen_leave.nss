#include "k1hen_inc"

void main()
{
    object pc = OBJECT_SELF;
    if (!K1HenOwner(pc)) return;
    object hen = K1HenActive(pc);
    if (!GetIsObjectValid(hen))
        hen = GetLocalObject(GetModule(), K1HenLiveKey(pc));
    if (!K1HenSave(pc, hen)) return;
    K1HenUntrack(pc);
    RemoveHenchman(pc, hen);
    DestroyObject(hen);
}

#include "k1hen_inc"

int StartingConditional()
{
    object pc = GetPCSpeaker();
    return K1HenOwner(pc) && GetIsObjectValid(K1HenActive(pc));
}

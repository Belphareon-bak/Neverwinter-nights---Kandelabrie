#include "k1hen_inc"

int StartingConditional()
{
    object pc = GetPCSpeaker();
    return K1HenOwner(pc) && K1HenIsFallen(pc);
}

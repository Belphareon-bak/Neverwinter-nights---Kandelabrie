#include "k1hen_inc"

int StartingConditional()
{
    object pc = GetPCSpeaker();
    return K1HenOwner(pc) && K1HenCanJoin(pc) && !GetIsObjectValid(K1HenActive(pc)) &&
        !K1HenHasSaved(pc);
}

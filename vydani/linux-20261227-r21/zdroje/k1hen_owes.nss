#include "k1hen_inc"

int StartingConditional()
{
    object pc = GetPCSpeaker();
    return K1HenOwner(pc) && K1HenActive(pc) == OBJECT_SELF &&
        GetLocalInt(OBJECT_SELF, "k1hen_wage_due") > 0;
}

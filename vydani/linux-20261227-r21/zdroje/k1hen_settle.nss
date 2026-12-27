#include "k1hen_inc"

void main()
{
    object pc = GetPCSpeaker();
    if (K1HenOwner(pc) && K1HenActive(pc) == OBJECT_SELF)
        K1HenBill(pc, OBJECT_SELF, TRUE);
}

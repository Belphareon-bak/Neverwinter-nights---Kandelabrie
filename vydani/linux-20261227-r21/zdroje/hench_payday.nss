#include "k1hen_return_i"

void main()
{
    object pc = GetPCSpeaker();
    K1HenReturn(pc, K1HenActive(pc));
}

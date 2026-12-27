#include "k1hen_inc"

void main()
{
    object pc = GetPCSpeaker();
    if (!K1HenAvailable(pc) || !K1HenIsFallen(pc)) return;
    if (!K1HenCanJoin(pc) || GetIsObjectValid(K1HenActive(pc)))
    {
        SendMessageToPC(pc, "Nejdřív uvolni místo v družině pro žoldáka.");
        return;
    }
    if (K1HenLoad(pc, TRUE))
        SendMessageToPC(pc, "Žoldák je zpět v družině se svou výbavou. Pokračuje stávající nájem.");
    else
        SendMessageToPC(pc, "Návrat se zatím nepodařil. Zkus si žoldáka vyzvednout ještě jednou.");
}

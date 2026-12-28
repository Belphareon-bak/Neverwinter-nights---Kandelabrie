#include "k1hen_inc"

void main()
{
    object pc = GetPCSpeaker();
    if (!K1HenAvailable(pc) || !K1HenCanClaimAt(pc, OBJECT_SELF)) return;
    if (!K1HenCanJoin(pc) || GetIsObjectValid(K1HenActive(pc)))
    {
        SendMessageToPC(pc, "Nejdøív uvolni místo v družinì pro žoldáka.");
        return;
    }
    if (!K1HenIsFallen(pc))
    {
        SetLocalInt(pc,K1_HEN_PENDING,TRUE);
        K1HenRestore(pc);
        if (GetIsObjectValid(K1HenActive(pc))) SendMessageToPC(pc,"Žoldák je zpìt. Pokraèuje stávající nájem.");
        return;
    }
    if (K1HenLoad(pc, TRUE, OBJECT_SELF))
        SendMessageToPC(pc, "Žoldák je zpìt v družinì se svou výbavou. Pokraèuje stávající nájem.");
    else
        SendMessageToPC(pc, "Návrat se zatím nepodaøil. Zkus si žoldáka vyzvednout ještì jednou.");
}

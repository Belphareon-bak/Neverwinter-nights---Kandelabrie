#include "k1hen_inc"

int K1HenAngel()
{
    return GetResRef(OBJECT_SELF) == "andelka" ||
        (GetResRef(OBJECT_SELF) == "zep_cleric" && GetResRef(GetArea(OBJECT_SELF)) == "chramuandelky001");
}

void main()
{
    object pc = GetPCSpeaker();
    if (!K1HenAngel() || !K1HenAvailable(pc) || !K1HenIsFallen(pc)) return;
    if (!K1HenCanJoin(pc) || GetIsObjectValid(K1HenActive(pc)))
    {
        SendMessageToPC(pc, "Nejdøív uvolni místo v družinì pro žoldáka.");
        return;
    }
    if (K1HenLoad(pc, TRUE))
        SendMessageToPC(pc, "Žoldák je zpìt v družinì se svou výbavou. Pokraèuje stávající nájem.");
    else
        SendMessageToPC(pc, "Návrat se zatím nepodaøil. Zkus si žoldáka vyzvednout ještì jednou.");
}

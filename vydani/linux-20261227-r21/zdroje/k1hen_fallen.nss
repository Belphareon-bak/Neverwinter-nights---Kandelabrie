#include "k1hen_inc"

int K1HenAngel()
{
    return GetResRef(OBJECT_SELF) == "andelka" ||
        (GetResRef(OBJECT_SELF) == "zep_cleric" && GetResRef(GetArea(OBJECT_SELF)) == "chramuandelky001");
}

int StartingConditional()
{
    object pc = GetPCSpeaker();
    return K1HenAngel() && K1HenOwner(pc) && K1HenIsFallen(pc);
}

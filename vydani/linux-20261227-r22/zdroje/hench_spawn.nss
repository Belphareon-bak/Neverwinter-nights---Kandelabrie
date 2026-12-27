// Henchmen System by Juraj H. (Mustafa). Rental and restoration use the same contract.
#include "k1hen_hire_i"

void main()
{
    object pc = GetPCSpeaker();
    string resref = GetLocalString(pc, "k1hen_quote");
    DeleteLocalString(pc, "k1hen_quote");
    K1HenHire(pc, resref, OBJECT_SELF);
}

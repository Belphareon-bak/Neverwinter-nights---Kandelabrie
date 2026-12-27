#include "k1hen_hire_i"

void K1TavernHire(string role)
{
    object pc = GetPCSpeaker();
    if (!K1HenOwner(pc)) return;
    int level = K1HenHireLevel(pc);
    if (level < 1) return;
    K1HenHire(pc, K1TavernBlueprint(role, level), OBJECT_SELF);
}

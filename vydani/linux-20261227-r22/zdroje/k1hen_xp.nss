#include "k1hen_inc"

void main()
{
    object pc = OBJECT_SELF;
    object hen = K1HenActive(pc);
    object enemy = GetLocalObject(pc, "k1hen_victim");
    int xp = GetLocalInt(pc, "k1hen_award");
    if (!K1HenOwner(pc) || !GetIsObjectValid(hen) || !GetIsObjectValid(enemy) ||
        GetLocalInt(hen, "k1hen_hold") || xp <= 0 ||
        GetArea(hen) != GetArea(enemy) || GetDistanceBetween(hen, enemy) > 30.0) return;

    string blueprint = GetResRef(hen);
    if (K1HenUsesSharedXP(hen))
    {
        if (GetHitDice(hen) >= K1_HEN_LEVEL_CAP) return;
        int total = K1HenContractXP(hen) + xp;
        if (total > K1TavernXPForLevel(K1_HEN_LEVEL_CAP)) total = K1TavernXPForLevel(K1_HEN_LEVEL_CAP);
        K1HenSetContractXP(hen, total);
        K1HenSave(pc, hen);
        ExecuteScript("k1hen_rank", hen);
        return;
    }
    if (GetHitDice(hen) >= K1_HEN_LEVEL_CAP) return;
    int base = K1HenBaseLevel(blueprint);
    int cap = (base + K1_HEN_LEVEL_CAP - 1) * (K1_HEN_LEVEL_CAP - base) * 500;
    sqlquery query = K1HenQuery(pc,
        "INSERT INTO progress(owner, blueprint, xp) VALUES(@owner, @blueprint, MIN(@xp, @cap))"
        + " ON CONFLICT(owner, blueprint) DO UPDATE SET xp = MIN(progress.xp + @xp, @cap) RETURNING xp");
    SqlBindString(query, "@blueprint", blueprint);
    SqlBindInt(query, "@cap", cap);
    SqlBindInt(query, "@xp", xp);
    if (SqlStep(query))
    {
        SetXP(hen, base * (base - 1) * 500 + SqlGetInt(query, 0));
        ExecuteScript("k1hen_rank", hen);
    }
}

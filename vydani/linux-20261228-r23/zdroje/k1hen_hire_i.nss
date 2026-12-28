#include "k1hen_build_i"

void K1HenHire(object pc, string resref, object recruiter)
{
    if (!K1HenOwner(pc) || !K1HenCanJoin(pc) || GetIsObjectValid(K1HenActive(pc)) ||
        K1HenHasSaved(pc) || !K1HenIsRecruiter(recruiter)) return;

    int level = K1HenHireLevel(pc);
    if (level < 1 || !K1HenBaseLevel(resref)) return;
    int wage = 100 * level;

    int gold = GetGold(pc);
    if (gold < wage)
    {
        FloatingTextStringOnCreature("Chybí ti " + IntToString(wage - gold) + " zlatých.", pc, FALSE);
        return;
    }
    object hen = CreateObject(OBJECT_TYPE_CREATURE, resref, GetLocation(pc), TRUE);
    if (!GetIsObjectValid(hen)) return;
    int base = GetHitDice(hen);
    if (base != level && K1TavernRole(resref) < 0)
    {
        object adjusted = base < level ? K1HenGuildAdvance(hen, level - base) : K1HenGuildReduce(hen, level);
        DestroyObject(hen);
        hen = adjusted;
    }
    if (!GetIsObjectValid(hen)) return;
    if (GetHitDice(hen) != level)
    {
        DestroyObject(hen);
        return;
    }
    if (GetLevelByClass(CLASS_TYPE_WIZARD,hen)>0) SetLocalInt(hen,"k23_book",TRUE);
    int experience = GetXP(pc);
    int minimum = K1TavernXPForLevel(level);
    int maximum = level == K1_HEN_LEVEL_CAP ? minimum : K1TavernXPForLevel(level + 1) - 1;
    if (experience < minimum) experience = minimum;
    if (experience > maximum) experience = maximum;
    K1HenSetContractXP(hen, experience);
    K1HenSetHireSite(hen, recruiter);

    int paid = K1HenCharge(pc, wage);
    if (paid != wage)
    {
        if (paid > 0) GiveGoldToCreature(pc, paid);
        DestroyObject(hen);
        return;
    }
    SetLocalInt(hen, "hench_rent", wage);
    K1HenMarkWage(hen);
    K1HenCheckGear(hen, TRUE);
    SetLocalInt(hen, "k1hen_stock_marked", TRUE);
    AddHenchman(pc, hen);

    if (GetMaster(hen) != pc || !K1HenSave(pc, hen))
    {
        K1HenUntrack(pc);
        if (GetMaster(hen) == pc) RemoveHenchman(pc, hen);
        DestroyObject(hen);
        GiveGoldToCreature(pc, wage);
        SendMessageToPC(pc, "Pronájem se nepodaøilo uložit. Žold se ti vrátil.");
        return;
    }
    DeleteLocalInt(pc, K1_HEN_PENDING);
    ExecuteScript("k1hen_gear", hen);
    DelayCommand(2.0, ExecuteScript("k1hen_rank", hen));
    ExportSingleCharacter(pc);
    FloatingTextStringOnCreature("Zaplatil jsi " + IntToString(wage) + " zl. za 24 hodin služby.", pc, FALSE);
}

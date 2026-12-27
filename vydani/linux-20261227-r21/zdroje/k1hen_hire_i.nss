#include "k1hen_inc"

void K1HenHire(object pc, string resref)
{
    if (!K1HenOwner(pc) || !K1HenCanJoin(pc) || GetIsObjectValid(K1HenActive(pc)) ||
        K1HenHasSaved(pc)) return;

    int wage = K1HenBaseLevel(resref) * 100;
    if (wage == 0) return;

    int gold = GetGold(pc);
    if (gold < wage)
    {
        FloatingTextStringOnCreature("Chybí ti " + IntToString(wage - gold) + " zlatých.", pc, FALSE);
        return;
    }
    object hen = CreateObject(OBJECT_TYPE_CREATURE, resref, GetLocation(pc), TRUE);
    if (!GetIsObjectValid(hen)) return;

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
    FloatingTextStringOnCreature("Zaplatil jsi " + IntToString(wage) + " zl. za den služby.", pc, FALSE);
}

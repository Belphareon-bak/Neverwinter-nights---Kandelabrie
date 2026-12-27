// Henchmen System by Juraj H. (Mustafa). Rental and restoration use the same contract.
#include "nw_i0_plot"
#include "k1hen_inc"

void main()
{
    object pc = GetPCSpeaker();
    if (!K1HenOwner(pc) || !K1HenCanJoin(pc) || GetIsObjectValid(K1HenActive(pc)) ||
        K1HenHasSaved(pc)) return;

    string resref = GetLocalString(pc, "k1hen_quote");
    DeleteLocalString(pc, "k1hen_quote");
    int deposit = K1HenDailyRent(resref) * 10;
    if (deposit == 0) return;

    int gold = GetGold(pc);
    if (gold < deposit)
    {
        FloatingTextStringOnCreature("Chybí ti " + IntToString(deposit - gold) + " zlatých.", pc, FALSE);
        return;
    }
    object hen = CreateObject(OBJECT_TYPE_CREATURE, resref, GetLocation(pc), TRUE);
    if (!GetIsObjectValid(hen)) return;

    TakeGold(deposit, pc);
    int paid = gold - GetGold(pc);
    if (paid != deposit)
    {
        if (paid > 0) GiveGoldToCreature(pc, paid);
        DestroyObject(hen);
        return;
    }
    SetLocalInt(hen, "hench_rent", deposit);
    SetLocalInt(hen, "hench_payday", GetHoursEra() - 24);
    SetLocalInt(hen, "k1hen_hours", 24);
    SetLocalInt(hen, "k1hen_clock", K1HenGameHour());
    K1HenCheckGear(hen, TRUE);
    SetLocalInt(hen, "k1hen_stock_marked", TRUE);
    AddHenchman(pc, hen);

    if (GetMaster(hen) != pc || !K1HenSave(pc, hen))
    {
        K1HenUntrack(pc);
        if (GetMaster(hen) == pc) RemoveHenchman(pc, hen);
        DestroyObject(hen);
        GiveGoldToCreature(pc, deposit);
        SendMessageToPC(pc, "Pronájem se nepodařilo uložit. Záloha se ti vrátila.");
        return;
    }
    DeleteLocalInt(pc, K1_HEN_PENDING);
    DelayCommand(2.0, ExecuteScript("k1hen_rank", hen));
    ExportSingleCharacter(pc);
    FloatingTextStringOnCreature("Zaplatil jsi zálohu " + IntToString(deposit) + " zlatých. Nájem se odečte ze zálohy.", pc, FALSE);
}

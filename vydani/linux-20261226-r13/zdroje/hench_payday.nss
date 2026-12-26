// Henchmen System by Juraj H. (Mustafa). Returning a loan settles its saved deposit.
#include "k1hen_inc"

void main()
{
    object pc = GetPCSpeaker();
    if (!K1HenOwner(pc)) return;
    object hen = K1HenActive(pc);
    if (!GetIsObjectValid(hen))
    {
        FloatingTextStringOnCreature("Nemáš najatého pomocníka.", pc, FALSE);
        return;
    }
    if (GetLocalInt(hen, "k1hen_stock_marked") && K1HenCheckGear(hen))
    {
        SendMessageToPC(pc, "Nejdřív si od pomocníka vezmi vlastní výbavu a věci.");
        return;
    }
    int deposit = GetLocalInt(hen, "hench_rent");
    if (deposit != K1HenDailyRent(GetResRef(hen)) * 10) return;

    int refund = deposit - deposit * K1HenBilledHours(hen) / 240;
    K1HenEnd(pc);
    RemoveHenchman(pc, hen);
    DestroyObject(hen);
    if (refund > 0) GiveGoldToCreature(pc, refund);
    ExportSingleCharacter(pc);
    FloatingTextStringOnCreature("Bylo ti vráceno " + IntToString(refund) + " zlatých.", pc, FALSE);
}

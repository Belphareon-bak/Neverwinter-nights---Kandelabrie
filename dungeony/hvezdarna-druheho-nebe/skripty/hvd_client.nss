#include "hvd_core"
#include "hvd_reward_level"

void main()
{
    object player = GetEnteringObject();
    if (!HVD_IsPlayer(player)) return;
    if (!HVD_Run()) HVD_NewRun();
    HVD_ClearTokens(player);
    HVD_RepairJournal(player);
    HVD_CheckGearSlots(player);
    HVD_UpdateUpperWind(player, GetArea(player));
    SendMessageToPC(player, "Hvězdárna druhého nebe. Než vyrazíš z tábora, můžeš u pultu zvolit obtížnost výpravy.");
    if (GetHitDice(player) < 35)
        SendMessageToPC(player, "Dolní okruh je určen pro úrovně 35–37, horní pro 38–40.");
}

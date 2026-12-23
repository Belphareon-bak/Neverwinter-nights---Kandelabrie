#include "hvd_core"
#include "hvd_ioun"
#include "hvd_reward_look"
#include "hvd_shape_seal"

void main()
{
    object player = GetEnteringObject();
    if (!HVD_IsPlayer(player)) return;
    if (!HVD_Run()) HVD_NewRun();
    HVD_ClearTokens(player);
    HVD_RepairJournal(player);
    HVD_UpdateRewardGear(player);
    HVD_UpgradeIounStones(player);
    HVD_CheckGearSlots(player);
    HVD_SyncSealCharges(player);
    int activation = GetLocalInt(player, "hvd_seal_pending");
    if (activation) HVD_WatchSeal(player, activation);
    object area = GetArea(player);
    HVD_UpdateUpperWind(player, area);
    if (GetStringLeft(GetTag(area), 4) != "hvd_") return;
    SendMessageToPC(player, "Hvězdárna druhého nebe. Než vyrazíš z tábora, můžeš u pultu zvolit obtížnost výpravy.");
    if (GetHitDice(player) < 35)
        SendMessageToPC(player, "Dolní okruh je určen pro úrovně 35–37, horní pro 38–40.");
}

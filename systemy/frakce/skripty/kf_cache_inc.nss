#include "kf_world"

int KfStockCache(object pc, object chest)
{
    int side = KfMember(pc);
    struct KfPatrol patrol = KfReadPatrol();
    if (!side || !KfLiving(pc) || side == patrol.faction || !patrol.faction || KfNow() >= patrol.deadline
        || KfScene(KF_PATROL) != patrol.id || KfCountAlive(KF_PATROL, 1, 2)
        || GetLocalInt(pc, "kf_patrol") != patrol.id || !KfNear(pc, chest, 4.5)) return FALSE;
    if (patrol.looted) return TRUE;
    if (!KfPatrolLoot(patrol.id, side)) return FALSE;
    CreateItemOnObject("nw_it_mpotion001", chest, 2);
    CreateItemOnObject("nw_it_mpotion002", chest);
    SendMessageToPC(pc, "Válečný registr převzal zásoby. Lahvičky jsou v truhle.");
    PrintString("KFWAR|LOOT|" + KfNum(patrol.id) + "|" + KfNum(side));
    return TRUE;
}

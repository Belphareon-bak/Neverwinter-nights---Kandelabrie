#include "kf_world"

void main()
{
    object pc = GetLastOpenedBy();
    int side = KfMember(pc);
    struct KfPatrol patrol = KfReadPatrol();
    if (!side || side == patrol.faction || !patrol.faction || KfNow() >= patrol.deadline
        || KfScene(KF_PATROL) != patrol.id || KfCountAlive(KF_PATROL, 1, 2)
        || GetLocalInt(pc, "kf_patrol") != patrol.id || !KfNear(pc, OBJECT_SELF, 4.5)) return;
    if (!KfPatrolLoot(patrol.id, side)) return;
    CreateItemOnObject("nw_it_mpotion001", OBJECT_SELF, 2);
    CreateItemOnObject("nw_it_mpotion002", OBJECT_SELF);
    SendMessageToPC(pc, "Válečný registr převzal zásoby. Lahvičky jsou v truhle.");
    PrintString("KFWAR|LOOT|" + KfNum(patrol.id) + "|" + KfNum(side));
}

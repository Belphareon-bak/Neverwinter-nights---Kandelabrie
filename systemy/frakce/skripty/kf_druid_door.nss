#include "kf_world"

int KfGrovePass(object pc, object door, struct KfWar war)
{
    return GetLocalInt(GetModule(), "kf_enabled") && GetIsPC(pc) && KfLiving(pc) && KfNear(pc, door, 3.2)
        && war.defender == KF_DRUIDS && war.phase == KF_BATTLE
        && war.stage >= KF_TO_STRONGHOLD && KfNow() < war.deadline
        && GetLocalInt(pc, "kf_front") == war.id && KfMember(pc) == war.attacker;
}

void KfThroughGroveDoor(object pc, object door, int raid)
{
    struct KfWar war = KfReadWar();
    if (war.id == raid && KfGrovePass(pc, door, war)) KfGo(pc, GetTransitionTarget(door));
}

void main()
{
    object door = OBJECT_SELF;
    object pc = GetClickingObject();
    struct KfWar war = KfReadWar();
    if (KfGrovePass(pc, door, war))
    {
        ActionOpenDoor(door);
        DelayCommand(0.7, KfThroughGroveDoor(pc, door, war.id));
        return;
    }
    ExecuteScript("pgs_door_ofto", door);
}

#include "wbd_core"

void main()
{
    if (GetIsDead(OBJECT_SELF)) return;
    object area=GetArea(OBJECT_SELF);
    object target=GetLocalObject(OBJECT_SELF,"wbmg_hunted");
    if (GetResRef(OBJECT_SELF)=="wbmg_maugcap" && GetIsObjectValid(target) && !GetIsDead(target) &&
        GetArea(target)==area && GetDistanceToObject(target)<9.0 && GetObjectSeen(target)
        && !GetLocalInt(OBJECT_SELF,"k23_song") && GetHasFeat(FEAT_CURSE_SONG))
    {
        SetLocalInt(OBJECT_SELF,"k23_song",1);
        DelayCommand(60.0,DeleteLocalInt(OBJECT_SELF,"k23_song"));
        ClearAllActions(TRUE);
        ActionUseFeat(FEAT_CURSE_SONG,OBJECT_SELF);
        if (GetHasFeat(FEAT_BARD_SONGS)) ActionUseFeat(FEAT_BARD_SONGS,OBJECT_SELF);
        ActionAttack(target);
        return;
    }
    int attacking=GetCurrentAction()==ACTION_ATTACKOBJECT;
    if (WBDLiving(target) && GetArea(target)==area)
    {
        if (!attacking) ActionAttack(target);
        return;
    }

    DeleteLocalObject(OBJECT_SELF,"wbmg_hunted");
    if (attacking) ClearAllActions(TRUE);
    float reach=24.0;
    object pc=GetFirstPC();
    target=OBJECT_INVALID;
    while (GetIsObjectValid(pc))
    {
        if (WBDLiving(pc) && GetArea(pc)==area)
        {
            float distance=GetDistanceBetween(OBJECT_SELF,pc);
            if (distance<reach && GetIsEnemy(pc) && GetObjectSeen(pc))
            {
                reach=distance;
                target=pc;
            }
        }
        pc=GetNextPC();
    }
    if (GetIsObjectValid(target))
    {
        SetLocalObject(OBJECT_SELF,"wbmg_hunted",target);
        ActionAttack(target);
    }
}

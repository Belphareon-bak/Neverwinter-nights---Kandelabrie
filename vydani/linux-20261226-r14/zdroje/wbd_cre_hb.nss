#include "wbd_enc"

void main()
{
    object group=GetLocalObject(OBJECT_SELF,"wbd_controller");
    if (!GetIsObjectValid(group) || GetIsDead(OBJECT_SELF) || GetLocalInt(OBJECT_SELF,"wbmg_busy")) return;
    if (GetLocalInt(OBJECT_SELF,"wbmg_kind"))
    {
        object target=WBDPursuitTarget(OBJECT_SELF);
        if (!GetIsObjectValid(target)) target=WBDGroupTarget(group,OBJECT_SELF);
        if (!GetIsObjectValid(target))
        {
            DeleteLocalObject(OBJECT_SELF,"wbmg_hunted");
            return;
        }
        SetLocalObject(OBJECT_SELF,"wbmg_hunted",target);
        if (GetAttackTarget(OBJECT_SELF)!=target || GetCurrentAction()!=ACTION_ATTACKOBJECT)
        {
            SetIsTemporaryEnemy(target,OBJECT_SELF);
            ActionAttack(target);
        }
        SetLocalObject(OBJECT_SELF,"wbmg_target",target);
        ExecuteScript("wbmg_act",OBJECT_SELF);
        return;
    }
    object pc=WBDGroupTarget(group,OBJECT_SELF);
    location home=GetLocalLocation(OBJECT_SELF,"wbd_home");
    if (!GetIsObjectValid(pc) || GetDistanceBetweenLocations(GetLocation(OBJECT_SELF),home)>33.0)
    {
        ClearAllActions(TRUE);
        if (GetDistanceBetweenLocations(GetLocation(OBJECT_SELF),home)>.9)
            ActionMoveToLocation(home,TRUE);
        return;
    }
    if (GetAttackTarget(OBJECT_SELF)!=pc)
    {
        SetIsTemporaryEnemy(pc,OBJECT_SELF);
        ActionAttack(pc);
    }
    int cycle=GetLocalInt(OBJECT_SELF,"wbd_round")+1;
    SetLocalInt(OBJECT_SELF,"wbd_round",cycle);
    int divisor=3;
    if (GetLocalInt(group,"wbd_boss")) divisor=2;
    if (cycle%divisor==0 && GetDistanceBetween(pc,OBJECT_SELF)<=18.0)
        WBDTellAttack(OBJECT_SELF,group,pc);
}

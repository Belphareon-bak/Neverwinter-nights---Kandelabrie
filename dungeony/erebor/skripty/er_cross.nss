#include "er_core"

void CrossAfterMovement(object pc,object origin,object target,int tries)
{
    if (!GetIsPC(pc) || GetArea(pc)!=GetArea(origin) || GetDistanceBetween(pc,origin)>9.2) return;
    ERMove(pc,target);
    if (tries>1) DelayCommand(.28,CrossAfterMovement(pc,origin,target,tries-1));
}

void main()
{
    object pc=GetEnteringObject();
    if (!GetIsPC(pc) || GetIsDead(pc)) return;
    object target=GetWaypointByTag(GetLocalString(OBJECT_SELF,"er_destination"));
    if (!GetIsObjectValid(target)) return;
    PrintString("EREBOR|CROSS|"+GetTag(OBJECT_SELF)+"|"+GetTag(target));
    // Po dokončení přepočtu kroku už klient nepřepíše cílovou lokaci.
    DelayCommand(.20,CrossAfterMovement(pc,OBJECT_SELF,target,3));
}

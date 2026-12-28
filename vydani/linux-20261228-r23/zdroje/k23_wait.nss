#include "k1hen_inc"
void main()
{
    object pc=GetPCSpeaker();
    if (K1HenActive(pc)!=OBJECT_SELF || GetIsInCombat() || !K1HenSave(pc,OBJECT_SELF)) return;
    ClearAllActions(TRUE);
    RemoveHenchman(pc,OBJECT_SELF);
    SendMessageToPC(pc,"Pro návrat mì oslov nebo si mì vyzvedni u náboráøe.");
}

#include "wbd_enc"

void main()
{
    ExecuteScript("pwfxp",OBJECT_SELF);
    object group=GetLocalObject(OBJECT_SELF,"wbd_controller");
    if (GetIsObjectValid(group) && GetLocalInt(group,"wbd_boss"))
        SetLocked(WBDRewardChest(group),FALSE);
}

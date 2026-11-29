#include "kxh_expedition"

void main()
{
    object pc = GetExitingObject();
    if (GetIsPC(pc))
    {
        SetCameraFlags(pc);
        SetCameraHeight(pc);
        DeleteLocalInt(pc, "inrestzone");
        KXH_LeaveCamp(pc);
    }
    ExecuteScript("hvd_exit", OBJECT_SELF);
}

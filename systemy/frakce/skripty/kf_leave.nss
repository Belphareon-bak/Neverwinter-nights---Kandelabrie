#include "kf_world"

void main()
{
    object pc = GetExitingObject();
    if (GetIsPC(pc))
    {
        KfTakePaidXP(pc, 0);
        object unit;
        int n = 1;
        while (GetIsObjectValid(unit = GetHenchman(pc, n)))
        {
            if (GetLocalInt(unit, "kf_paid_id"))
            {
                DeleteLocalObject(unit, "kf_handler");
                DeleteLocalInt(unit, "kf_sleep");
                DeleteLocalInt(unit, "kf_stay");
                RemoveHenchman(pc, unit);
            }
            else n++;
        }
    }
    ExecuteScript("_ev_onleave", OBJECT_SELF);
}

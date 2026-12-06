#include "kf_world"

void KfPaidSleep(object pc, int restState)
{
    if (!GetIsPC(pc) || !GetLocalInt(GetModule(), "kf_enabled")) return;
    if (restState == REST_EVENTTYPE_REST_STARTED && !GetIsResting(pc)) return;
    int index = 1;
    object unit = GetHenchman(pc, index);
    while (GetIsObjectValid(unit))
    {
        if (GetLocalInt(unit, "kf_paid_id") && GetMaster(unit) == pc && KfLiving(unit))
        {
            if (restState == REST_EVENTTYPE_REST_STARTED && KfNear(unit, pc, 8.0) && !GetIsInCombat(unit))
            {
                SetLocalInt(unit, "kf_sleep", TRUE);
                SetCommandable(TRUE, unit);
                AssignCommand(unit, ClearAllActions(TRUE));
                AssignCommand(unit, ActionPlayAnimation(ANIMATION_LOOPING_DEAD_FRONT, 1.0, 30.0));
                PrintString("KFWAR|SLEEP|" + KfNum(GetLocalInt(unit, "kf_paid_id")));
            }
            else if (GetLocalInt(unit, "kf_sleep"))
            {
                DeleteLocalInt(unit, "kf_sleep");
                AssignCommand(unit, ClearAllActions(TRUE));
                AssignCommand(unit, ActionPlayAnimation(ANIMATION_LOOPING_PAUSE, 1.0, 0.1));
                if (restState == REST_EVENTTYPE_REST_FINISHED && KfNear(unit, pc, 8.0)) ForceRest(unit);
            }
        }
        unit = GetHenchman(pc, ++index);
    }
}

void main()
{
    object pc = GetLastPCRested();
    if (!GetIsPC(pc)) return;
    int restState = GetLastRestEventType();
    ExecuteScript("_ev_onrest", OBJECT_SELF);
    if (restState == REST_EVENTTYPE_REST_STARTED) DelayCommand(0.3, KfPaidSleep(pc, restState));
    else KfPaidSleep(pc, restState);
}

#include "kf_world"

void main()
{
    ExecuteScript("_ev_onmodload", OBJECT_SELF);
    if (!KfInit())
    {
        PrintString("KFWAR|INIT_FAILED");
        return;
    }
    SetLocalInt(GetModule(), "kf_enabled", TRUE);
    KfShowHoldings();
    PrintString("KFWAR|READY");
}

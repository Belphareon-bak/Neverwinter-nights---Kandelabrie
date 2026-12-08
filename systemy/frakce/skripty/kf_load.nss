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
    KfMasters();
    KfShowHoldings();
    ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectVisualEffect(VFX_DUR_LIGHT_PURPLE_15),
        KfSite("claim", KF_OLATH));
    if (KfReadWar().phase) KfStartRaidClock();
    DelayCommand(3.0, ExecuteScript("kf_exp_tick", OBJECT_SELF));
    PrintString("KFWAR|READY");
}

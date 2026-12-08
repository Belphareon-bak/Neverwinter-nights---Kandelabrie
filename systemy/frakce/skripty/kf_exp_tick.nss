#include "kf_world"

void main()
{
    if (!GetLocalInt(OBJECT_SELF, "kf_enabled")) return;
    DelayCommand(3.0, ExecuteScript("kf_exp_tick", OBJECT_SELF));
    int now = KfNow();
    if (now > 0) KfExpeditions(now, KfPresence());
}

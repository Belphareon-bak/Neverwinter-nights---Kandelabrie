#include "kf_panel"

void main()
{
    object pc = GetLastSpeaker();
    if (!GetIsPC(pc)) pc = GetPCSpeaker();
    if (!GetIsPC(pc) || !KfLiving(pc) || !KfNear(pc, OBJECT_SELF, 5.0)
        || !GetLocalInt(GetModule(), "kf_enabled")) return;
    if (!GetLocalInt(OBJECT_SELF, "kf_guildmaster") && !GetLocalInt(OBJECT_SELF, "kf_paid_id")) return;
    SetLocalObject(pc, "kf_console", OBJECT_SELF);
    KfPanel(pc, 0);
}

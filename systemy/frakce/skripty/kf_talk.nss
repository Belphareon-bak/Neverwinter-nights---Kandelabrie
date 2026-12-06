#include "kf_panel"

void KfTalkToRecruit(object pc)
{
    object unit = OBJECT_SELF;
    if (!KfLiving(unit) || GetLocalInt(unit, "kf_sleep") || GetIsInCombat(unit)) return;
    struct KfRecruit row = KfReadRecruit(GetLocalInt(unit, "kf_paid_id"));
    if (!row.id) return;
    string greeting = "Hlásím se.";
    if (GetLocalInt(unit, "kf_paid_front")) greeting = "Držím bojovou formaci.";
    else if (GetLocalInt(unit, "kf_stay")) greeting = "Hlídám tady.";
    int level = KfPaidLevel(row.xp);
    string status = greeting + "\n" + KfPaidName(row.role) + " · " + KfName(row.side)
        + "\nÚroveň " + KfNum(level) + " · XP " + KfNum(row.xp);
    if (level < KF_PAID_MAX_LEVEL)
        status += "\nDalší úroveň při " + KfNum(KfPaidXP(level + 1)) + " XP";
    object leader = GetMaster(unit);
    if (GetIsObjectValid(leader)) status += "\nDružina · " + GetName(leader);
    SetCustomToken(9740, status);
    BeginConversation("kf_paid_dlg", pc);
}

void main()
{
    object pc = GetLastSpeaker();
    if (!GetIsPC(pc)) pc = GetPCSpeaker();
    if (!GetIsPC(pc) || !KfLiving(pc) || !KfNear(pc, OBJECT_SELF, 5.0)
        || !GetLocalInt(GetModule(), "kf_enabled")) return;
    if (GetLocalInt(OBJECT_SELF, "kf_paid_id"))
    {
        KfTalkToRecruit(pc);
        return;
    }
    if (!GetLocalInt(OBJECT_SELF, "kf_guildmaster")) return;
    SetLocalObject(pc, "kf_console", OBJECT_SELF);
    KfPanel(pc, 0);
}

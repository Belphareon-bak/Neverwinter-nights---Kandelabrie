#include "kf_world"

void main()
{
    int id = GetLocalInt(OBJECT_SELF, "kf_paid_id");
    if (!id) return;
    int war = GetLocalInt(OBJECT_SELF, "kf_paid_front");
    string status = "dead=1";
    if (GetLocalInt(OBJECT_SELF, "kf_paid_kind") == KF_MERC && war)
        status = "fell=" + KfNum(war);
    KfExec("UPDATE recruit SET " + status + " WHERE id=" + KfNum(id));
    PrintString("KFWAR|PAID_FALL|" + KfNum(id) + "|" + KfNum(war));
    KfPaidRemove(OBJECT_SELF);
}

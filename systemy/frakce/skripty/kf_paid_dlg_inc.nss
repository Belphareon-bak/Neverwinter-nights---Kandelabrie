#include "kf_world"

int KfPaidCanOrder(object pc, object unit, string order)
{
    if (!GetLocalInt(GetModule(), "kf_enabled") || !KfLiving(pc) || !KfLiving(unit)
        || !KfNear(pc, unit, 5.0) || !GetLocalInt(unit, "kf_paid_id")
        || GetLocalInt(unit, "kf_sleep") || GetIsInCombat(unit)) return FALSE;
    int side = GetLocalInt(unit, "kf_side");
    object owner = GetMaster(unit);
    if (!side || KfMember(pc) != side || (GetIsObjectValid(owner) && owner != pc)) return FALSE;
    if (order == "buff")
    {
        int role = GetLocalInt(unit, "kf_paid_role");
        return owner == pc && (role == 1 || role == 3) && !GetIsInCombat(pc);
    }
    if (GetLocalInt(unit, "kf_paid_front")) return FALSE;
    if (order == "post") return owner == pc;
    return order == "follow" || order == "stay";
}

void KfPaidOrder(object pc, object unit, string order)
{
    if (!KfPaidCanOrder(pc, unit, order)) return;
    if (order == "buff")
    {
        KfPaidBuff(unit, pc);
        return;
    }
    KfTakePaidXP(pc, 0);
    SetCommandable(TRUE, unit);
    if (order == "post")
    {
        DeleteLocalObject(unit, "kf_handler");
        DeleteLocalInt(unit, "kf_stay");
        KfAttach(unit, OBJECT_INVALID);
    }
    else
    {
        SetLocalObject(unit, "kf_handler", pc);
        SetLocalInt(unit, "kf_stay", order == "stay");
        SetLocalLocation(unit, "kf_hold_post", GetLocation(unit));
        KfAttach(unit, pc);
    }
    AssignCommand(unit, ClearAllActions(TRUE));
    if (order == "stay") SetCommandable(FALSE, unit);
    PrintString("KFWAR|ORDER|" + KfNum(GetLocalInt(unit, "kf_paid_id")) + "|" + order);
}

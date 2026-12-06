#include "kf_world"

void main()
{
    object target = GetLastAttacker();
    if (!KfLiving(target)) target = GetLastSpellCaster();
    if (!KfPaidHostile(OBJECT_SELF, target)) return;
    SetLocalObject(OBJECT_SELF, "kf_paid_threat", target);
    KfPaidCombat(OBJECT_SELF, target);
}

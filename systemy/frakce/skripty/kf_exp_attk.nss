#include "kf_world"

void main()
{
    object attacker = GetLastAttacker();
    if (!GetIsObjectValid(attacker)) attacker = GetLastDamager();
    if (!KfLiving(attacker)) return;
    object master = GetMaster(attacker);
    if (GetIsPC(master)) attacker = master;
    if (!GetIsPC(attacker) || GetIsDM(attacker)) return;
    int kind = GetLocalInt(OBJECT_SELF, "kf_kind");
    int slot;
    for (slot = 1; slot <= KF_SLOTS; slot++)
    {
        object ally = KfUnit(kind, slot);
        if (!KfLiving(ally)) continue;
        SetLocalObject(ally, "kf_trouble", attacker);
        SetIsTemporaryEnemy(attacker, ally, TRUE, 45.0);
        SetIsTemporaryEnemy(ally, attacker, TRUE, 45.0);
    }
}

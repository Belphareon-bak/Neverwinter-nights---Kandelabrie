#include "hvd_combat"

void main()
{
    object mob = OBJECT_SELF;
    object attacker = GetLastDamager(mob);
    int returned = GetTotalDamageDealt() / 10;
    if (returned > 0 && GetIsObjectValid(attacker) && GetIsEnemy(attacker, mob) && !GetIsDead(attacker) &&
        GetResRef(GetItemInSlot(INVENTORY_SLOT_CHEST, mob)) == "hvd_kopiarmor" &&
        GetResRef(GetItemInSlot(INVENTORY_SLOT_CHEST, attacker)) != "hvd_kopiarmor")
    {
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_PULSE_COLD), attacker);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(returned, DAMAGE_TYPE_MAGICAL), attacker);
    }
    HVD_MobThink(mob);
}

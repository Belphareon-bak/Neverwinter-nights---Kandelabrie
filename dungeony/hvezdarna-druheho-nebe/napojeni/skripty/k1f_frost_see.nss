void main()
{
    ExecuteScript("nw_c2_default2", OBJECT_SELF);
    object target = GetLastPerceived();
    if (!GetLastPerceptionSeen() || !GetIsEnemy(target) || GetLocalInt(OBJECT_SELF, "k1f_frost_shield")) return;

    SetLocalInt(OBJECT_SELF, "k1f_frost_shield", TRUE);
    effect frost = EffectDamageShield(10, DAMAGE_BONUS_1d6, DAMAGE_TYPE_COLD);
    frost = EffectLinkEffects(frost, EffectVisualEffect(VFX_DUR_ICESKIN));
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, SupernaturalEffect(frost), OBJECT_SELF, 90.0);
}

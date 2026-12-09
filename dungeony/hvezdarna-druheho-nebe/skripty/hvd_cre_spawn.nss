#include "hvd_combat"

void main()
{
    int role = GetLocalInt(OBJECT_SELF, "role");
    if (role == 5 && GetLocalInt(OBJECT_SELF, "hvd_hard"))
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,
            ExtraordinaryEffect(EffectSkillIncrease(SKILL_DISCIPLINE, 5)), OBJECT_SELF);
    int attack = GetLocalInt(OBJECT_SELF, "combat_ab");
    if (attack)
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, ExtraordinaryEffect(EffectAttackIncrease(attack)), OBJECT_SELF);
    int damage = GetLocalInt(OBJECT_SELF, "combat_damage");
    if (role == 1 || role == 2) damage += GetAbilityModifier(ABILITY_STRENGTH, OBJECT_SELF);
    if (damage > 20) damage = 20;
    if (damage > 0)
    {
        int bonus = damage < 6 ? damage : DAMAGE_BONUS_6 + damage - 6;
        effect impact = EffectDamageIncrease(bonus, DAMAGE_TYPE_BASE_WEAPON);
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, ExtraordinaryEffect(impact), OBJECT_SELF);
    }

    if (role == 7)
    {
        SetImmortal(OBJECT_SELF, TRUE);
        SetObjectVisualTransform(OBJECT_SELF, OBJECT_VISUAL_TRANSFORM_SCALE, 1.09);
        return;
    }
    if (role >= 1 && role <= 4)
    {
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, TagEffect(ExtraordinaryEffect(EffectHaste()), "hvd_haste"),
                            OBJECT_SELF);
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, ExtraordinaryEffect(EffectConcealment(30)), OBJECT_SELF);
    }
    if (role >= 1 && role <= 3)
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,
            TagEffect(ExtraordinaryEffect(EffectSeeInvisible()), "hvd_see_invisible"), OBJECT_SELF);
    if (GetLocalInt(OBJECT_SELF, "elite") && role != 1)
        SetObjectVisualTransform(OBJECT_SELF, OBJECT_VISUAL_TRANSFORM_SCALE, 1.15);
    if (role == 2)
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_AURA_COLD)), OBJECT_SELF);
    if (role == 3 || role == 6)
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_AURA_CYAN)), OBJECT_SELF);
    if (role == 2 || role == 3) DelayCommand(1.0, HVD_PulseAura(OBJECT_SELF));
}

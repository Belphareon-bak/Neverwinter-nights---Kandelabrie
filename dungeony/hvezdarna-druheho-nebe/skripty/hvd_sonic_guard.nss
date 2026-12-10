void HVD_KeepSilence(object mob)
{
    effect ward = GetFirstEffect(mob);
    while (GetIsEffectValid(ward))
    {
        if (GetEffectSpellId(ward) == SPELL_SILENCE &&
            GetEffectType(ward) == EFFECT_TYPE_DAMAGE_IMMUNITY_INCREASE &&
            GetEffectInteger(ward, 0) == DAMAGE_TYPE_SONIC)
        {
            // The Silence aura removes its effect by spell ID and original caster.
            effect silence = EffectLinkEffects(EffectSilence(), EffectVisualEffect(VFX_DUR_CESSATE_NEGATIVE));
            silence = SetEffectSpellId(SetEffectCreator(silence, GetEffectCreator(ward)), SPELL_SILENCE);
            silence = SetEffectCasterLevel(silence, GetEffectCasterLevel(ward));
            int duration = GetEffectDurationType(ward);
            float remaining = IntToFloat(GetEffectDurationRemaining(ward));
            RemoveEffect(mob, ward);
            ApplyEffectToObject(duration, silence, mob, remaining);
            return;
        }
        ward = GetNextEffect(mob);
    }
}

void main()
{
    if (GetLastSpell() == SPELL_SILENCE) DelayCommand(0.05, HVD_KeepSilence(OBJECT_SELF));
}

void main()
{
    object target = GetSpellTargetObject();
    if (!GetIsObjectValid(target) || GetIsDead(target) || !GetIsEnemy(target)) return;
    if (!WillSave(target, 25, SAVING_THROW_TYPE_FEAR, OBJECT_SELF))
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, ExtraordinaryEffect(EffectFrightened()), target, 6.0);
    if (!WillSave(target, 25, SAVING_THROW_TYPE_SPELL, OBJECT_SELF))
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, ExtraordinaryEffect(EffectSlow()), target, 6.0);
}

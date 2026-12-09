const int KXH_LIGHTNING_DC = 45;
const int KXH_FROST_DC = 48;

int KXH_FloorVictim(object candidate)
{
    return GetIsObjectValid(candidate) && GetObjectType(candidate) == OBJECT_TYPE_CREATURE &&
           !GetIsDead(candidate) && !GetIsDM(candidate);
}

void KXH_FloorHit(object victim, int amount, int type, int dc, int visual)
{
    if (ReflexSave(victim, dc, SAVING_THROW_TYPE_TRAP, OBJECT_SELF)) amount /= 2;
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(visual), victim);
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(amount, type), victim);
}

object KXH_ChainTarget(object from, int hits)
{
    int index = 1;
    object candidate = GetNearestObject(OBJECT_TYPE_CREATURE, from, index);
    while (GetIsObjectValid(candidate) && GetDistanceBetween(from, candidate) <= 8.0)
    {
        int visited = FALSE;
        int j;
        for (j = 0; j < hits; ++j)
            if (GetLocalObject(OBJECT_SELF, "kxh_chain_" + IntToString(j)) == candidate) visited = TRUE;
        if (!visited && KXH_FloorVictim(candidate) && LineOfSightObject(from, candidate)) return candidate;
        candidate = GetNearestObject(OBJECT_TYPE_CREATURE, from, ++index);
    }
    return OBJECT_INVALID;
}

void KXH_ChainLightning(object first)
{
    int amount = d6(60);
    int count = 0;
    object victim = first;
    object from = OBJECT_INVALID;
    while (GetIsObjectValid(victim) && count < 6)
    {
        SetLocalObject(OBJECT_SELF, "kxh_chain_" + IntToString(count), victim);
        if (count)
            ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectBeam(VFX_BEAM_LIGHTNING, from, BODY_NODE_CHEST),
                                victim, 0.6);
        KXH_FloorHit(victim, count ? amount / 2 : amount, DAMAGE_TYPE_ELECTRICAL,
                     KXH_LIGHTNING_DC, VFX_IMP_LIGHTNING_S);
        from = victim;
        victim = KXH_ChainTarget(from, ++count);
    }
    while (count > 0) DeleteLocalObject(OBJECT_SELF, "kxh_chain_" + IntToString(--count));
}

void main()
{
    object victim = GetEnteringObject();
    if (!KXH_FloorVictim(victim) || !GetTrapActive(OBJECT_SELF)) return;
    if (GetTrapBaseType(OBJECT_SELF) == TRAP_BASE_TYPE_DEADLY_ELECTRICAL)
        KXH_ChainLightning(victim);
    else
        KXH_FloorHit(victim, d6(75), DAMAGE_TYPE_COLD, KXH_FROST_DC, VFX_IMP_FROST_L);
}

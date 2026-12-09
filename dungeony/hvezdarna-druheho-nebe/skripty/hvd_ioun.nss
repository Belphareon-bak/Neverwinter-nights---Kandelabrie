const string HVD_IOUN_DB = "hvezdarna_nebe";
const string HVD_IOUN_EFFECT = "hvd_ioun_orbit";

effect HVD_IounBonus(int kind, int value)
{
    if (kind == 1) return EffectAbilityIncrease(value, 2);
    if (kind == 2) return EffectACIncrease(2, AC_DODGE_BONUS);
    if (kind == 3) return EffectSavingThrowIncrease(SAVING_THROW_ALL, 5);
    if (kind == 4)
    {
        int damage = DAMAGE_TYPE_FIRE;
        if (value == 1) damage = DAMAGE_TYPE_COLD;
        if (value == 2) damage = DAMAGE_TYPE_ELECTRICAL;
        if (value == 3) damage = DAMAGE_TYPE_ACID;
        if (value == 4) damage = DAMAGE_TYPE_SONIC;
        return EffectDamageResistance(damage, 10);
    }
    effect physical = EffectLinkEffects(EffectDamageResistance(DAMAGE_TYPE_BLUDGEONING, 10),
        EffectDamageResistance(DAMAGE_TYPE_PIERCING, 10));
    return EffectLinkEffects(physical, EffectDamageResistance(DAMAGE_TYPE_SLASHING, 10));
}

int HVD_UseIoun(object player, object stone)
{
    int kind = GetLocalInt(stone, "hvd_ioun_kind");
    if (!GetIsPC(player) || GetIsDead(player) || GetItemPossessor(stone) != player || kind < 1 || kind > 5)
        return FALSE;
    if (GetHitDice(player) < 15)
    {
        SendMessageToPC(player, "Iounský kámen můžeš použít od 15. úrovně.");
        return FALSE;
    }
    if (GetCampaignInt(HVD_IOUN_DB, "ioun_used", player))
    {
        SendMessageToPC(player, "Další iounský kámen můžeš aktivovat po dokončení odpočinku.");
        return FALSE;
    }
    int value = GetLocalInt(stone, "hvd_ioun_value");
    effect bonus = EffectLinkEffects(HVD_IounBonus(kind, value), EffectVisualEffect(VFX_DUR_IOUNSTONE));
    SetCampaignInt(HVD_IOUN_DB, "ioun_used", TRUE, player);
    if (!GetCampaignInt(HVD_IOUN_DB, "ioun_used", player))
    {
        SendMessageToPC(player, "Použití kamene se nepodařilo uložit. Zkus to znovu.");
        return FALSE;
    }
    ApplyEffectToObject(DURATION_TYPE_PERMANENT, TagEffect(SupernaturalEffect(bonus), HVD_IOUN_EFFECT), player);
    SendMessageToPC(player, GetName(stone) + " obíhá kolem tebe. Účinek skončí po dokončení odpočinku.");
    return TRUE;
}

void HVD_IounRest(object player)
{
    if (!GetIsPC(player)) return;
    if (GetCampaignInt(HVD_IOUN_DB, "ioun_used", player))
        SetCampaignInt(HVD_IOUN_DB, "ioun_used", FALSE, player);
    effect current = GetFirstEffect(player);
    while (GetIsEffectValid(current))
    {
        effect next = GetNextEffect(player);
        if (GetEffectTag(current) == HVD_IOUN_EFFECT) RemoveEffect(player, current);
        current = next;
    }
}

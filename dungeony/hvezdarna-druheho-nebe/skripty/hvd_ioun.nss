const string HVD_IOUN_DB = "hvezdarna_nebe";
const string HVD_IOUN_EFFECT = "hvd_ioun_orbit";

int HVD_IounIndex(object stone)
{
    string resource = GetResRef(stone);
    if (GetStringLeft(resource, 4) != "hvi_") return -1;
    int index = StringToInt(GetStringRight(resource, GetStringLength(resource) - 4));
    if (resource != "hvi_" + IntToString(index)) return -1;
    return index;
}

void HVD_UpgradeIounStones(object player)
{
    object item = GetFirstItemInInventory(player);
    while (GetIsObjectValid(item))
    {
        object next = GetNextItemInInventory(player);
        int kind = GetLocalInt(item, "hvd_ioun_kind");
        int index = HVD_IounIndex(item);
        int appearance = index < 0 ? 0 : StringToInt(Get2DAString("hvd_iounstyle", "BaseItem", index));
        if (kind && appearance > 0 && GetBaseItemType(item) != appearance &&
            !GetLocalInt(item, "hvd_ioun_upgraded") &&
            GetBaseItemFitsInInventory(appearance, player))
        {
            object pendant = CreateItemOnObject(GetResRef(item), player);
            if (GetItemPossessor(pendant) == player && GetBaseItemType(pendant) == appearance &&
                GetLocalInt(pendant, "hvd_ioun_kind") == kind &&
                GetLocalInt(pendant, "hvd_ioun_value") == GetLocalInt(item, "hvd_ioun_value"))
            {
                itemproperty use = GetFirstItemProperty(item);
                itemproperty newUse = GetFirstItemProperty(pendant);
                SetItemPropertyUsesPerDayRemaining(pendant, newUse, GetItemPropertyUsesPerDayRemaining(item, use));
                SetLocalInt(item, "hvd_ioun_upgraded", TRUE);
                DestroyObject(item);
            }
            else if (GetIsObjectValid(pendant)) DestroyObject(pendant);
        }
        item = next;
    }
}

effect HVD_IounDodge()
{
    // Each attacker matches one alignment. These bonuses stack above ordinary Dodge AC.
    effect good = VersusAlignmentEffect(EffectACIncrease(2, AC_DODGE_BONUS), ALIGNMENT_ALL, ALIGNMENT_GOOD);
    effect neutral = VersusAlignmentEffect(EffectACIncrease(2, AC_DODGE_BONUS), ALIGNMENT_ALL, ALIGNMENT_NEUTRAL);
    effect evil = VersusAlignmentEffect(EffectACIncrease(2, AC_DODGE_BONUS), ALIGNMENT_ALL, ALIGNMENT_EVIL);
    return EffectLinkEffects(good, EffectLinkEffects(neutral, evil));
}

effect HVD_IounBonus(int kind, int value)
{
    if (kind == 1) return EffectAbilityIncrease(value, 2);
    if (kind == 2) return HVD_IounDodge();
    if (kind == 3) return EffectSavingThrowIncrease(SAVING_THROW_ALL, 5);
    if (kind == 4)
    {
        int damage = DAMAGE_TYPE_FIRE;
        if (value == 1) damage = DAMAGE_TYPE_COLD;
        if (value == 2) damage = DAMAGE_TYPE_ELECTRICAL;
        if (value == 3) damage = DAMAGE_TYPE_ACID;
        if (value == 4) damage = DAMAGE_TYPE_SONIC;
        return EffectDamageResistance(damage, 15);
    }
    // The engine adds a physical bonus to the weapon's own damage type.
    return EffectDamageIncrease(DAMAGE_BONUS_10, DAMAGE_TYPE_SLASHING);
}

int HVD_IounVisual(object stone)
{
    int index = HVD_IounIndex(stone);
    if (index < 0) return VFX_DUR_IOUNSTONE;
    int visual = StringToInt(Get2DAString("hvd_iounstyle", "VFX", index));
    return visual > 0 ? visual : VFX_DUR_IOUNSTONE;
}

int HVD_UseIoun(object player, object stone)
{
    int kind = GetLocalInt(stone, "hvd_ioun_kind");
    if (!GetIsPC(player) || GetIsDead(player) || GetItemPossessor(stone) != player || kind < 1 || kind > 5)
        return FALSE;
    if (GetHitDice(player) < 10)
    {
        SendMessageToPC(player, "Iounský kámen můžeš použít od 10. úrovně.");
        return FALSE;
    }
    if (GetCampaignInt(HVD_IOUN_DB, "ioun_used", player))
    {
        SendMessageToPC(player, "Další iounský kámen můžeš aktivovat po dokončení odpočinku.");
        return FALSE;
    }
    int value = GetLocalInt(stone, "hvd_ioun_value");
    effect bonus = EffectLinkEffects(HVD_IounBonus(kind, value), EffectVisualEffect(HVD_IounVisual(stone)));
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

#include "hvd_reward_level"

const string HVD_SHAPE_SEAL = "hvd_shape_seal";
const string HVD_SEAL_DB = "hvezdarna_nebe";
const string HVD_SEAL_SPENT = "shape_seal_spent";
const string HVD_SEAL_DIVINE = "hvd_seal_divine";
const int HVD_SEAL_USES = 2;

int HVD_DivineDice(object weapon)
{
    int base = GetBaseItemType(weapon);
    string dice = Get2DAString("baseitems", "NumDice", base);
    string sides = Get2DAString("baseitems", "DieToRoll", base);
    itemproperty damage = GetFirstItemProperty(weapon);
    while (GetIsItemPropertyValid(damage))
    {
        if (GetItemPropertyType(damage) == ITEM_PROPERTY_MONSTER_DAMAGE)
        {
            int cost = GetItemPropertyCostTableValue(damage);
            dice = Get2DAString("iprp_monstcost", "NumDice", cost);
            sides = Get2DAString("iprp_monstcost", "Die", cost);
            break;
        }
        damage = GetNextItemProperty(weapon);
    }
    if (!StringToInt(dice) || !StringToInt(sides)) return 0;

    int row;
    for (row = 1; row < Get2DARowCount("iprp_damagecost"); ++row)
        if (Get2DAString("iprp_damagecost", "NumDice", row) == dice &&
            Get2DAString("iprp_damagecost", "Die", row) == sides) return row;
    return 0;
}

int HVD_BlessFormWeapon(object weapon, string expected)
{
    if (!GetIsObjectValid(weapon) || GetResRef(weapon) != GetStringLowerCase(expected)) return FALSE;
    int dice = HVD_DivineDice(weapon);
    if (!dice) return FALSE;
    AddItemProperty(DURATION_TYPE_PERMANENT,
        TagItemProperty(ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_DIVINE, dice), HVD_SEAL_DIVINE), weapon);
    return TRUE;
}

int HVD_BlessCurrentForm(object player, int form)
{
    string held = Get2DAString("polymorph", "EQUIPPED", form);
    if (held != "" && held != "****")
    {
        object weapon = GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, player);
        if (weapon == GetLocalObject(player, "hvd_seal_old_hand")) return FALSE;
        return HVD_BlessFormWeapon(weapon, held);
    }

    int applied = FALSE;
    int slot;
    for (slot = INVENTORY_SLOT_CWEAPON_L; slot <= INVENTORY_SLOT_CWEAPON_B; ++slot)
    {
        string column = "CreatureWeapon" + IntToString(slot - INVENTORY_SLOT_CWEAPON_L + 1);
        if (HVD_BlessFormWeapon(GetItemInSlot(slot, player), Get2DAString("polymorph", column, form)))
            applied = TRUE;
    }
    return applied;
}

effect HVD_CurrentShape(object player)
{
    effect shape = GetFirstEffect(player);
    while (GetIsEffectValid(shape) && GetEffectType(shape) != EFFECT_TYPE_POLYMORPH)
        shape = GetNextEffect(player);
    return shape;
}

void HVD_ClearPendingSeal(object player)
{
    DeleteLocalInt(player, "hvd_seal_pending");
    DeleteLocalObject(player, "hvd_seal_old_hand");
}

void HVD_WatchSeal(object player, int activation)
{
    if (!GetIsPC(player) || GetLocalInt(player, "hvd_seal_pending") != activation) return;
    if (GetIsDead(player))
    {
        HVD_ClearPendingSeal(player);
        return;
    }
    effect shape = HVD_CurrentShape(player);
    if (!GetIsEffectValid(shape))
        SetLocalObject(player, "hvd_seal_old_hand", GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, player));
    else
    {
        int spell = GetEffectSpellId(shape);
        string impact = GetStringLowerCase(Get2DAString("spells", "ImpactScript", spell));
        if ((impact == "x2_s2_gwildshp" || impact == "nw_s2_wildshape" || impact == "x2_s2_wildshape") &&
            HVD_BlessCurrentForm(player, GetEffectInteger(shape, 0)))
        {
            HVD_ClearPendingSeal(player);
            SendMessageToPC(player, "Pečeť posílila útoky této podoby božským zraněním.");
            return;
        }
    }
    DelayCommand(0.25, HVD_WatchSeal(player, activation));
}

void HVD_SyncSealCharges(object player)
{
    int left = HVD_SEAL_USES - GetCampaignInt(HVD_SEAL_DB, HVD_SEAL_SPENT, player);
    object item = GetFirstItemInInventory(player);
    while (GetIsObjectValid(item))
    {
        if (GetResRef(item) == HVD_SHAPE_SEAL)
        {
            itemproperty use = GetFirstItemProperty(item);
            while (GetIsItemPropertyValid(use))
            {
                if (GetItemPropertyType(use) == ITEM_PROPERTY_CAST_SPELL && GetItemPropertySubType(use) == 335)
                    SetItemPropertyUsesPerDayRemaining(item, use, left);
                use = GetNextItemProperty(item);
            }
        }
        item = GetNextItemInInventory(player);
    }
}

void HVD_UseShapeSeal(object player, object seal)
{
    if (!GetIsPC(player) || GetIsDead(player) || GetItemPossessor(seal) != player) return;
    DelayCommand(0.1, HVD_SyncSealCharges(player));
    int level = HVD_BlockedGearLevel(player, seal);
    if (level)
    {
        HVD_ShowGearLevel(player, seal, level);
        return;
    }
    if (!GetLevelByClass(CLASS_TYPE_SHIFTER, player))
    {
        SendMessageToPC(player, "Pečeť může aktivovat jen měňavec.");
        return;
    }
    if (GetIsEffectValid(HVD_CurrentShape(player)))
    {
        SendMessageToPC(player, "Pečeť aktivuj před proměnou.");
        return;
    }
    if (GetLocalInt(player, "hvd_seal_pending"))
    {
        SendMessageToPC(player, "Pečeť už čeká na tvoji příští proměnu.");
        return;
    }
    int spent = GetCampaignInt(HVD_SEAL_DB, HVD_SEAL_SPENT, player);
    if (spent >= HVD_SEAL_USES) return;
    SetCampaignInt(HVD_SEAL_DB, HVD_SEAL_SPENT, spent + 1, player);
    if (GetCampaignInt(HVD_SEAL_DB, HVD_SEAL_SPENT, player) != spent + 1) return;

    int activation = GetLocalInt(player, "hvd_seal_activation") + 1;
    SetLocalInt(player, "hvd_seal_activation", activation);
    SetLocalInt(player, "hvd_seal_pending", activation);
    HVD_WatchSeal(player, activation);
    SendMessageToPC(player, "Pečeť je připravená na tvoji příští proměnu.");
}

void HVD_ResetShapeSeal(object player)
{
    if (!GetIsPC(player)) return;
    if (GetCampaignInt(HVD_SEAL_DB, HVD_SEAL_SPENT, player))
        SetCampaignInt(HVD_SEAL_DB, HVD_SEAL_SPENT, 0, player);
    HVD_ClearPendingSeal(player);
    HVD_SyncSealCharges(player);
}

#include "hvd_core"

string HVD_RandomScroll()
{
    string table = "hvd_odmeny";
    int rows = Get2DARowCount(table);
    string chosen = "";
    int options = 0;
    int index;
    for (index = 0; index < rows; ++index)
        if (Get2DAString(table, "Kind", index) == "scroll" && Random(++options) == 0)
            chosen = Get2DAString(table, "Resource", index);
    return chosen;
}

string HVD_RandomGem()
{
    int roll = Random(4);
    if (roll == 0) return "nw_it_gem001";
    if (roll == 1) return "nw_it_gem002";
    if (roll == 2) return "nw_it_gem003";
    return "nw_it_gem014";
}

string HVD_StudyPrize(object player)
{
    int level = GetHitDice(player);
    int arcane = GetLevelByClass(CLASS_TYPE_WIZARD, player) + GetLevelByClass(CLASS_TYPE_SORCERER, player)
        + GetLevelByClass(CLASS_TYPE_BARD, player);
    int divine = GetLevelByClass(CLASS_TYPE_CLERIC, player) + GetLevelByClass(CLASS_TYPE_DRUID, player);
    int roll = Random(3);
    if (3 * GetLevelByClass(CLASS_TYPE_MONK, player) >= level)
        return roll == 0 ? "hvl_gloves" : roll == 1 ? "hvl_boots" : "hvl_amulet";
    if (2 * arcane >= level)
        return roll == 0 ? "hvl_robe" : roll == 1 ? "hvl_ring" : "hvl_staff";
    if (2 * divine >= level)
        return roll == 0 ? "hvl_mace" : roll == 1 ? "hvl_amulet" : "hvl_shield";
    if (GetAbilityScore(player, ABILITY_DEXTERITY, TRUE) > GetAbilityScore(player, ABILITY_STRENGTH, TRUE))
        return roll == 0 ? "hvl_rapier" : roll == 1 ? "hvl_ring" : "hvl_boots";
    return roll == 0 ? "hvl_plate" : roll == 1 ? "hvl_shield" : "hvl_blade";
}

string HVD_LootOwner(object player)
{
    return GetPCPublicCDKey(player, TRUE) + "|" + GetName(player);
}

void HVD_StudyShare(object chest, object player)
{
    string database = "hvezdarna_nebe";
    int epoch = HVD_LootEpoch();
    if (GetCampaignInt(database, "study_share_run", player) == epoch) return;
    object item = HVD_StockItem(chest, HVD_StudyPrize(player));
    if (!GetIsObjectValid(item))
    {
        SendMessageToPC(player, "V sejfu není místo na tvůj podíl. Zkus ho otevřít znovu.");
        return;
    }

    SetCampaignInt(database, "study_share_run", epoch, player);
    if (GetCampaignInt(database, "study_share_run", player) != epoch)
    {
        DestroyObject(item);
        return;
    }
    SetLocalString(item, "hvd_safe_owner", HVD_LootOwner(player));
    SetLocalInt(item, "hvd_run", epoch);
    SetLocalString(item, "hvd_safe_name", GetName(item));
    SetName(item, GetName(item) + " · " + GetName(player));
    CreateItemOnObject(HVD_RandomScroll(), player);
    CreateItemOnObject(HVD_RandomGem(), player);
    int gold = 6000 + Random(2001);
    GiveGoldToCreature(player, gold);
    SendMessageToPC(player, "Tvůj podíl ze sejfu obsahuje " + IntToString(gold)
        + " zl. a drobnosti. Předmět označený tvým jménem vyzvedni z inventáře sejfu.");
}

void HVD_OpenTreasure(object chest, object opener)
{
    object area = GetArea(chest);
    int epoch = HVD_LootEpoch();
    if (!epoch || GetLocked(chest) || !HVD_PlayerIn(opener, area)) return;
    if (GetTag(chest) == "hvd_study_cache")
    {
        object player = GetFirstPC();
        while (GetIsObjectValid(player))
        {
            if (HVD_PlayerIn(player, area) && GetDistanceBetween(player, chest) <= 8.0)
                HVD_StudyShare(chest, player);
            player = GetNextPC();
        }
        return;
    }
    if (GetLocalInt(chest, "hvd_loot_run") == epoch) return;
    HVD_ClearStock(GetTag(chest));
    SetLocalInt(chest, "hvd_loot_run", epoch);
    int kind = GetLocalInt(chest, "hvd_loot_kind");
    if (kind == 1 && Random(4) != 0) HVD_StockItem(chest, HVD_RandomScroll());
    if (kind == 2) HVD_StockItem(chest, HVD_RandomGem());
    if (kind == 3) HVD_StockItem(chest, "nw_it_gold001", 150 + Random(301));
}

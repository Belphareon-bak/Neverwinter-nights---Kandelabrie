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

string HVD_StudyGroup(object player)
{
    int level = GetHitDice(player);
    if (5 * GetLevelByClass(CLASS_TYPE_MONK, player) >= level) return "monk";

    int wizard = GetLevelByClass(CLASS_TYPE_WIZARD, player);
    int sorcerer = GetLevelByClass(CLASS_TYPE_SORCERER, player);
    int bard = GetLevelByClass(CLASS_TYPE_BARD, player);
    if (2 * (wizard + sorcerer + bard) >= level)
    {
        int profession = CLASS_TYPE_WIZARD;
        if (sorcerer > wizard && sorcerer >= bard) profession = CLASS_TYPE_SORCERER;
        if (bard > wizard && bard > sorcerer) profession = CLASS_TYPE_BARD;
        return "arcane" + IntToString(profession);
    }

    int cleric = GetLevelByClass(CLASS_TYPE_CLERIC, player);
    int druid = GetLevelByClass(CLASS_TYPE_DRUID, player);
    if (2 * cleric >= level && cleric >= druid) return "divine" + IntToString(CLASS_TYPE_CLERIC);
    if (2 * druid >= level) return "divine" + IntToString(CLASS_TYPE_DRUID);
    if (GetAbilityScore(player, ABILITY_DEXTERITY, TRUE) > GetAbilityScore(player, ABILITY_STRENGTH, TRUE))
        return "dex";
    return "martial";
}

int HVD_StudyWeaponFeat(object player, int base, string name)
{
    int feat = StringToInt(Get2DAString("baseitems", name, base));
    return feat > 0 && GetHasFeat(feat, player);
}

int HVD_StudyWeapon(object player, int specialization, int allowRanged)
{
    string table = "hvd_studyarms";
    int equipped = GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, player));
    string normal = specialization ? "WeaponSpecializationFeat" : "WeaponFocusFeat";
    string epic = specialization ? "EpicWeaponSpecializationFeat" : "EpicWeaponFocusFeat";
    int choice = -1;
    int best = 0;
    int row;
    for (row = 0; row < Get2DARowCount(table); ++row)
    {
        if (!allowRanged && Get2DAString(table, "Type", row) != "Melee") continue;
        int base = StringToInt(Get2DAString(table, "BaseItem", row));
        int rank = 0;
        if (HVD_StudyWeaponFeat(player, base, epic)) rank = 2;
        else if (HVD_StudyWeaponFeat(player, base, normal)) rank = 1;
        if (rank && base == equipped) rank += 2;
        if (rank > best)
        {
            choice = base;
            best = rank;
        }
    }
    return choice;
}

string HVD_StudyBow(object player)
{
    int held = GetBaseItemType(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, player));
    if (held == BASE_ITEM_SHORTBOW || held == BASE_ITEM_LONGBOW) return "hvl_aa_" + IntToString(held);
    if (HVD_StudyWeaponFeat(player, BASE_ITEM_SHORTBOW, "WeaponFocusFeat") &&
        !HVD_StudyWeaponFeat(player, BASE_ITEM_LONGBOW, "WeaponFocusFeat"))
        return "hvl_aa_" + IntToString(BASE_ITEM_SHORTBOW);
    return "hvl_aa_" + IntToString(BASE_ITEM_LONGBOW);
}

json HVD_AddStudyPrize(json pool, string resource)
{
    int i;
    for (i = 0; i < JsonGetLength(pool); ++i)
        if (JsonGetString(JsonArrayGet(pool, i)) == resource) return pool;
    return JsonArrayInsert(pool, JsonString(resource));
}

json HVD_StudyChoices(object player)
{
    string table = "hvd_studyloot";
    string group = HVD_StudyGroup(player);
    json pool = JsonArray();
    int row;
    for (row = 0; row < Get2DARowCount(table); ++row)
        if (Get2DAString(table, "Group", row) == group)
            pool = JsonArrayInsert(pool, JsonString(Get2DAString(table, "Resource", row)));

    if (GetLevelByClass(CLASS_TYPE_PALADIN, player) || GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION, player))
    {
        int weapon = HVD_StudyWeapon(player, FALSE, FALSE);
        if (weapon >= 0) pool = HVD_AddStudyPrize(pool, "hvl_holy_" + IntToString(weapon));
    }
    if (GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER, player))
        pool = HVD_AddStudyPrize(pool, HVD_StudyBow(player));
    if (GetLevelByClass(CLASS_TYPE_ASSASSIN, player))
    {
        int weapon = HVD_StudyWeapon(player, TRUE, TRUE);
        if (weapon >= 0) pool = HVD_AddStudyPrize(pool, "hvl_as_" + IntToString(weapon));
    }
    if (GetLevelByClass(CLASS_TYPE_RANGER, player))
    {
        int weapon = HVD_StudyWeapon(player, TRUE, TRUE);
        if (weapon >= 0)
        {
            string prefix = weapon == BASE_ITEM_LONGBOW || weapon == BASE_ITEM_SHORTBOW ? "hvl_aa_" : "hvl_rg_";
            pool = HVD_AddStudyPrize(pool, prefix + IntToString(weapon));
        }
    }
    if (GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER, player)) pool = HVD_AddStudyPrize(pool, "hvl_dd_shield");
    if (GetLevelByClass(CLASS_TYPE_HARPER, player)) pool = HVD_AddStudyPrize(pool, "hvl_harp");
    if (GetLevelByClass(CLASS_TYPE_PALE_MASTER, player)) pool = HVD_AddStudyPrize(pool, "hvl_staff");
    return pool;
}

string HVD_StudyPrize(object player)
{
    json pool = HVD_StudyChoices(player);
    int count = JsonGetLength(pool);
    if (!count) return "";
    return JsonGetString(JsonArrayGet(pool, Random(count)));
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

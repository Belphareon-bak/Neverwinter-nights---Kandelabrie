#include "_inc_db_char"
#include "k1_loot_table"

int K1ZVClassGroup(int cls)
{
    switch (cls)
    {
        case CLASS_TYPE_FIGHTER: case CLASS_TYPE_BARBARIAN: case CLASS_TYPE_WEAPON_MASTER:
        case CLASS_TYPE_DWARVEN_DEFENDER: case CLASS_TYPE_PURPLE_DRAGON_KNIGHT:
        case CLASS_TYPE_DRAGON_DISCIPLE: return 0;
        case CLASS_TYPE_PALADIN: case CLASS_TYPE_BLACKGUARD: case CLASS_TYPE_DIVINE_CHAMPION: return 1;
        case CLASS_TYPE_RANGER: case CLASS_TYPE_ARCANE_ARCHER: return 2;
        case CLASS_TYPE_ROGUE: case CLASS_TYPE_ASSASSIN: case CLASS_TYPE_SHADOWDANCER:
        case CLASS_TYPE_HARPER: return 3;
        case CLASS_TYPE_BARD: return 4;
        case CLASS_TYPE_MONK: return 5;
        case CLASS_TYPE_CLERIC: return 6;
        case CLASS_TYPE_DRUID: case CLASS_TYPE_SHIFTER: return 7;
        case CLASS_TYPE_WIZARD: case CLASS_TYPE_SORCERER: case CLASS_TYPE_PALE_MASTER: return 8;
    }
    return -1;
}

int K1ZVMask(object pc)
{
    int mask = 0;
    int major = 0;
    int group;
    for (group = 0; group < 9; ++group)
    {
        int total = 0;
        int pos;
        for (pos = 1; pos <= 3; ++pos)
            if (K1ZVClassGroup(GetClassByPosition(pos, pc)) == group)
                total += GetLevelByPosition(pos, pc);
        if (!total) continue;
        mask = mask | (1 << group);
        if (total * 2 >= GetHitDice(pc)) major = major | (1 << group);
    }
    if (major) return major;
    if (mask) return mask;
    return 511;
}

struct K1ZVReward K1ZVPick(int mask, int skip)
{
    struct K1ZVReward chosen;
    int matches = 0;
    int i;
    for (i = 0; i < K1_ZV_COUNT; ++i)
    {
        struct K1ZVReward row = K1ZVDescribe(i);
        if ((row.mask & mask) && row.kind != skip)
            if (Random(++matches) == 0) chosen = row;
    }
    return chosen;
}

int K1ZVDamage(int element)
{
    switch (element)
    {
        case 0: return IP_CONST_DAMAGETYPE_ACID;
        case 1: return IP_CONST_DAMAGETYPE_COLD;
        case 2: return IP_CONST_DAMAGETYPE_ELECTRICAL;
        case 3: return IP_CONST_DAMAGETYPE_FIRE;
        case 4: return IP_CONST_DAMAGETYPE_SONIC;
    }
    return IP_CONST_DAMAGETYPE_NEGATIVE;
}

object K1ZVMake(object pc, struct K1ZVReward reward)
{
    object item = CreateItemOnObject(reward.blueprint, pc);
    if (!GetIsObjectValid(item)) return OBJECT_INVALID;
    if (GetItemPossessor(item) != pc)
    {
        DestroyObject(item);
        return OBJECT_INVALID;
    }
    if (reward.elements)
    {
        int first = Random(6);
        int second = Random(5);
        if (second >= first) ++second;
        if (reward.kind == 1)
        {
            AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyDamageBonus(K1ZVDamage(first), IP_CONST_DAMAGEBONUS_1d4), item);
            AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyDamageBonus(K1ZVDamage(second), IP_CONST_DAMAGEBONUS_1d4), item);
            AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyVisualEffect(first == 5 ? ITEM_VISUAL_EVIL : first), item);
        }
        else
        {
            int immunity = reward.elements == 2 ? IP_CONST_DAMAGEIMMUNITY_10_PERCENT : IP_CONST_DAMAGEIMMUNITY_5_PERCENT;
            AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyDamageImmunity(K1ZVDamage(first), immunity), item);
            if (reward.elements == 2)
                AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyDamageImmunity(K1ZVDamage(second), immunity), item);
        }
    }
    if (reward.staff)
    {
        int cls = CLASS_TYPE_WIZARD;
        if (GetLevelByClass(CLASS_TYPE_SORCERER, pc) > GetLevelByClass(cls, pc)) cls = CLASS_TYPE_SORCERER;
        AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyBonusLevelSpell(cls, 6), item);
        AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyBonusLevelSpell(cls, 7), item);
    }
    return item;
}

sqlquery K1ZVClaim(object pc, string statement)
{
    sqlquery query = SqlPrepareQueryCampaign("k1_zv_poklad", statement);
    SqlBindString(query, "@owner", GetCharacterGUID(pc));
    return query;
}

void K1ZVRewardPlayer(object pc)
{
    if (!GetIsPC(pc) || GetIsDM(pc) || GetIsDMPossessed(pc) || GetCharacterGUID(pc) == "") return;
    if (!GetLocalInt(GetModule(), "k1zv_schema"))
    {
        SqlStep(SqlPrepareQueryCampaign("k1_zv_poklad",
            "CREATE TABLE IF NOT EXISTS claims (owner TEXT PRIMARY KEY NOT NULL)"));
        SetLocalInt(GetModule(), "k1zv_schema", TRUE);
    }
    if (SqlStep(K1ZVClaim(pc, "SELECT 1 FROM claims WHERE owner = @owner"))) return;

    int mask = K1ZVMask(pc);
    struct K1ZVReward first = K1ZVPick(mask, 0);
    if (first.blueprint == "") return;
    struct K1ZVReward second;
    if (Random(100) < K1_ZV_SECOND) second = K1ZVPick(mask, first.kind);
    object a = K1ZVMake(pc, first);
    if (!GetIsObjectValid(a)) return;
    object b = OBJECT_INVALID;
    if (second.blueprint != "") b = K1ZVMake(pc, second);
    if ((second.blueprint != "" && !GetIsObjectValid(b)) ||
        !SqlStep(K1ZVClaim(pc, "INSERT OR IGNORE INTO claims(owner) VALUES(@owner) RETURNING 1")))
    {
        DestroyObject(a);
        if (GetIsObjectValid(b)) DestroyObject(b);
        return;
    }
    int gold = K1_ZV_GOLD_MIN + Random(K1_ZV_GOLD_MAX - K1_ZV_GOLD_MIN + 1);
    GiveGoldToCreature(pc, gold);
    ExportSingleCharacter(pc);
}

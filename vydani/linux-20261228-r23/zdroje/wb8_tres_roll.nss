#include "k23_loot_i"
#include "k1_loot_table"

int K1BZQuality()
{
    return Random(100) < K1_BZ_EXCEPTIONAL ? 2 : 1;
}

void main()
{
    object chest = OBJECT_SELF;
    object pc = GetLastOpenedBy();
    if (!GetIsPC(pc) || GetIsDM(pc) || GetIsDMPossessed(pc) || GetLocalInt(chest, "wb8_rolled")) return;

    int first = Random(K1_BZ_AXE_COUNT);
    int second = Random(K1_BZ_AXE_COUNT - 1);
    if (second >= first) ++second;
    string armor = K1BZArmor(Random(K1_BZ_ARMOR_COUNT)) + IntToString(K1BZQuality());
    string shield = K1BZShield(Random(K1_BZ_SHIELD_COUNT)) + IntToString(K1BZQuality());
    object axeTwo = CreateItemOnObject(K1BZAxe(first) + "2", chest);
    object axeOne = CreateItemOnObject(K1BZAxe(second) + "1", chest);
    object suit = CreateItemOnObject(armor, chest);
    object guard = CreateItemOnObject(shield, chest);
    int gold = K1_BZ_GOLD_MIN + Random(K1_BZ_GOLD_MAX - K1_BZ_GOLD_MIN + 1);
    object purse = CreateItemOnObject("wb8_tresgold", chest, gold);
    if (!GetIsObjectValid(axeTwo) || !GetIsObjectValid(axeOne) || !GetIsObjectValid(suit) ||
        !GetIsObjectValid(guard) || !GetIsObjectValid(purse))
    {
        DestroyObject(axeTwo);
        DestroyObject(axeOne);
        DestroyObject(suit);
        DestroyObject(guard);
        DestroyObject(purse);
        return;
    }
    K23Remember(chest,axeTwo);
    K23Remember(chest,axeOne);
    K23Remember(chest,suit);
    K23Remember(chest,guard);
    K23Remember(chest,purse,gold);
    SetLocalInt(chest, "wb8_rolled", TRUE);
    if (Random(100) < K1_BZ_GEM_CHANCE)
        K23Remember(chest,CreateItemOnObject(K1BZGem(Random(K1_BZ_GEM_COUNT)), chest));
}

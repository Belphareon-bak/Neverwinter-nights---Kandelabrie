#include "k1f_frost_share"

void main()
{
    object remains = OBJECT_SELF;
    object pc = GetLastUsedBy();
    if (!GetIsPC(pc) || GetIsDM(pc) || GetIsDead(pc) || GetArea(pc) != GetArea(remains)) return;

    string key = FrostLootKey(pc);
    int gold = GetLocalInt(remains, key + "_gold");
    if (gold == 0)
    {
        SendMessageToPC(pc, "Podíl v dračích ostatcích čeká na ty, kdo byli u porážky draka.");
        return;
    }
    if (GetLocalInt(remains, key + "_taken"))
    {
        SendMessageToPC(pc, "Svůj podíl z dračích ostatků už máš.");
        return;
    }
    if (!FrostLootGiveItem(remains, pc, key + "_metal") || !FrostLootGiveItem(remains, pc, key + "_slot") ||
        !FrostLootGiveItem(remains, pc, key + "_stone"))
    {
        SendMessageToPC(pc, "Uvolni místo v inventáři a vyzvedni si zbytek podílu.");
        return;
    }
    SetLocalInt(remains, key + "_taken", TRUE);
    GiveGoldToCreature(pc, gold);
    SendMessageToPC(pc, "Vyzvedl sis svůj podíl z dračích ostatků včetně " + IntToString(gold) + " zl.");
}

#include "hvd_final"
#include "nw_inc_nui"

const string HVD_PRIZE_DB = "hvezdarna_nebe";
const string HVD_PRIZE_TABLE = "hvd_odmeny";
const string HVD_PRIZE_WINDOW = "hvdPrizes";
const string HVD_PRIZE_WAIT = "Odměnu už jsi převzal.";

int HVD_WallTime()
{
    sqlquery clock = SqlPrepareQueryCampaign(HVD_PRIZE_DB, "SELECT CAST(strftime('%s','now') AS INTEGER)");
    if (!SqlStep(clock)) return 0;
    return SqlGetInt(clock, 0);
}

int HVD_PrizeClaimed(object player)
{
    string claim = GetCampaignString(HVD_PRIZE_DB, "ithren_claim", player);
    int split = FindSubString(claim, ":");
    return split >= 0 && StringToInt(GetSubString(claim, split + 1, GetStringLength(claim))) == HVD_LootEpoch();
}

int HVD_PrizeNearby(object player)
{
    object boss = HVD_Guardian();
    return GetLocalInt(HVD_Module(), "hvd_won") && HVD_GuardState() == HVD_GUARD_REPAIR &&
        GetIsObjectValid(boss) && HVD_PlayerIn(player, GetArea(boss)) &&
        GetDistanceBetween(player, boss) <= 14.0;
}

string HVD_PrizeResource(int index, string kind)
{
    if (index < 0 || index >= Get2DARowCount(HVD_PRIZE_TABLE) ||
        Get2DAString(HVD_PRIZE_TABLE, "Kind", index) != kind) return "";
    return Get2DAString(HVD_PRIZE_TABLE, "Resource", index);
}

string HVD_GrantPrize(object player, int choice, int stoneChoice)
{
    if (!HVD_PrizeNearby(player)) return "Odměnu můžeš převzít u Ithrena po dokončení opravy.";
    int now = HVD_WallTime();
    if (!now) return "Čas odměny se nepodařilo ověřit. Zkus to znovu.";
    if (HVD_PrizeClaimed(player)) return HVD_PRIZE_WAIT;
    string resource = HVD_PrizeResource(choice, "prize");
    string stoneResource = HVD_PrizeResource(stoneChoice, "stone");
    if (resource == "" || stoneResource == "") return "Vyber hlavní odměnu a jeden iounský kámen.";
    if (resource == HVD_SHAPE_SEAL && !GetLevelByClass(CLASS_TYPE_SHIFTER, player))
        return "Božskou pečeť si může vybrat měňavec.";

    object item = CreateItemOnObject(resource, player);
    object stone = CreateItemOnObject(stoneResource, player);
    if (GetItemPossessor(item) != player || GetItemPossessor(stone) != player)
    {
        if (GetIsObjectValid(item)) DestroyObject(item);
        if (GetIsObjectValid(stone)) DestroyObject(stone);
        return "Uvolni v inventáři místo pro obě odměny a zkus to znovu.";
    }

    if (HVD_IsIthrenWeapon(item))
    {
        if (!HVD_BindIthrenWeapon(player, item))
        {
            DestroyObject(item);
            DestroyObject(stone);
            return "Vazbu zbraně se nepodařilo uložit. Zkus to znovu.";
        }
    }
    else SetItemCursedFlag(item, TRUE);
    SetPickpocketableFlag(item, FALSE);
    string claim = IntToString(now) + ":" + IntToString(HVD_LootEpoch());
    SetCampaignString(HVD_PRIZE_DB, "ithren_claim", claim, player);
    if (GetCampaignString(HVD_PRIZE_DB, "ithren_claim", player) != claim)
    {
        DestroyObject(item);
        DestroyObject(stone);
        return "Odměnu se nepodařilo uložit. Zkus to znovu.";
    }
    GiveXPToCreature(player, 500);
    if (resource == HVD_SHAPE_SEAL) HVD_SyncSealCharges(player);
    SendMessageToPC(player, "Ithren ti předal " + GetName(item) + " a " + GetName(stone) + ".");
    return "";
}

json HVD_PrizeChoices(object player, string kind)
{
    json values = JsonArrayInsert(JsonArray(), NuiComboEntry("Vyber", Get2DARowCount(HVD_PRIZE_TABLE)));
    int i;
    for (i = 0; i < Get2DARowCount(HVD_PRIZE_TABLE); ++i)
    {
        string resource = HVD_PrizeResource(i, kind);
        if (resource == "" || (resource == HVD_SHAPE_SEAL && !GetLevelByClass(CLASS_TYPE_SHIFTER, player)))
            continue;
        values = JsonArrayInsert(values, NuiComboEntry(Get2DAString(HVD_PRIZE_TABLE, "Title", i), i));
    }
    return values;
}

void HVD_PrizeMenu(object player)
{
    if (!HVD_PrizeNearby(player) || NuiFindWindow(player, HVD_PRIZE_WINDOW)) return;
    int now = HVD_WallTime();
    if (!now)
    {
        SendMessageToPC(player, "Čas odměny se nepodařilo ověřit. Zkus to znovu.");
        return;
    }
    if (HVD_PrizeClaimed(player))
    {
        SendMessageToPC(player, HVD_PRIZE_WAIT);
        return;
    }
    json rows = JsonArray();
    float width = 448.0;
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiLabel(JsonString("Hlavní odměna"),
        JsonInt(NUI_HALIGN_LEFT), JsonInt(NUI_VALIGN_MIDDLE)), 24.0), width));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiCombo(HVD_PrizeChoices(player, "prize"), NuiBind("prize")), 32.0), width));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiLabel(JsonString("Iounský kámen"),
        JsonInt(NUI_HALIGN_LEFT), JsonInt(NUI_VALIGN_MIDDLE)), 24.0), width));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiCombo(HVD_PrizeChoices(player, "stone"), NuiBind("stone")), 32.0), width));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiLabel(NuiBind("notice"),
        JsonInt(NUI_HALIGN_LEFT), JsonInt(NUI_VALIGN_MIDDLE)), 28.0), width));
    rows = JsonArrayInsert(rows, NuiHeight(NuiId(NuiButton(JsonString("Převzít odměnu")), "claim"), 32.0));
    json geometry = NuiRect(-1.0, -1.0, 478.0, 239.0);
    json window = NuiWindow(NuiCol(rows), JsonString("Ithrenova odměna"),
        geometry, JSON_FALSE, JSON_FALSE, JSON_TRUE, JSON_FALSE, JSON_TRUE);
    int token = NuiCreate(player, window, HVD_PRIZE_WINDOW, "hvd_prize_event");
    if (!token) return;
    NuiSetUserData(player, token, JsonInt(HVD_Run()));
    int unselected = Get2DARowCount(HVD_PRIZE_TABLE);
    NuiSetBind(player, token, "prize", JsonInt(unselected));
    NuiSetBind(player, token, "stone", JsonInt(unselected));
    NuiSetBind(player, token, "notice", JsonString(""));
}

#include "hvd_difficulty"
#include "nw_inc_nui"

void main()
{
    object player = GetLastUsedBy();
    if (!HVD_IsPlayer(player) || NuiFindWindow(player, HVD_DIFFICULTY_WINDOW)) return;
    if (!HVD_CanChooseDifficulty(player))
    {
        SendMessageToPC(player, "Probíhající výprava má obtížnost: " + HVD_DifficultyName() + ".");
        return;
    }

    json rows = JsonArray();
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiLabel(JsonString("Zvolená obtížnost: " + HVD_DifficultyName()),
                                JsonInt(NUI_HALIGN_LEFT), JsonInt(NUI_VALIGN_MIDDLE)), 26.0), 380.0));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiId(NuiButton(JsonString("Doporučená · úrovně 35–40")),
                                "standard"), 34.0), 380.0));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiId(NuiButton(JsonString("Velmi těžká · sehraná družina")),
                                "hard"), 34.0), 380.0));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiLabel(JsonString("Po odchodu z tábora zůstane volba uzamčená."),
                                JsonInt(NUI_HALIGN_LEFT), JsonInt(NUI_VALIGN_MIDDLE)), 26.0), 380.0));
    json window = NuiWindow(NuiCol(rows), JsonString("Obtížnost výpravy"), NuiRect(-1.0, -1.0, 410.0, 207.0),
                            JSON_FALSE, JSON_FALSE, JSON_TRUE, JSON_FALSE, JSON_TRUE);
    int token = NuiCreate(player, window, HVD_DIFFICULTY_WINDOW, "hvd_diff_event");
    if (token) NuiSetUserData(player, token, JsonInt(HVD_Run()));
}

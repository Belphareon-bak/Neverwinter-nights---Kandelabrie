#include "hvd_core"
#include "nw_inc_nui"

void KXH_SafePrompt(object player, object safe)
{
    if (!HVD_PlayerIn(player, GetArea(safe)) || GetDistanceBetween(player, safe) > 3.6 ||
        !GetLocked(safe) || NuiFindWindow(player, "kxhSafe")) return;

    json rows = JsonArray();
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiLabel(
        JsonString("Zadej heslo sejfu správkyně."), JsonInt(NUI_HALIGN_LEFT),
        JsonInt(NUI_VALIGN_MIDDLE)), 24.0), 342.0));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiTextEdit(
        JsonString("Devět písmen"), NuiBind("phrase"), 24, FALSE), 32.0), 342.0));
    rows = JsonArrayInsert(rows, NuiWidth(NuiHeight(NuiLabel(NuiBind("notice"),
        JsonInt(NUI_HALIGN_LEFT), JsonInt(NUI_VALIGN_MIDDLE)), 25.0), 342.0));
    rows = JsonArrayInsert(rows, NuiHeight(NuiId(NuiButton(JsonString("Odemknout")), "unlock"), 32.0));

    json window = NuiWindow(NuiCol(rows), JsonString("Sejf správkyně"),
        NuiRect(-1.0, -1.0, 373.0, 197.0),
        JSON_FALSE, JSON_FALSE, JSON_TRUE, JSON_FALSE, JSON_TRUE);
    int token = NuiCreate(player, window, "kxhSafe", "kxh_safe_event");
    if (token)
    {
        NuiSetUserData(player, token, JsonInt(HVD_Run()));
        NuiSetBind(player, token, "phrase", JsonString(""));
        NuiSetBind(player, token, "notice", JsonString(""));
    }
}

void main()
{
    object safe = OBJECT_SELF;
    object player = GetPlaceableLastClickedBy();
    if (!GetLocked(safe) || !HVD_PlayerIn(player, GetArea(safe))) return;
    if (GetDistanceBetween(player, safe) <= 3.6)
        KXH_SafePrompt(player, safe);
    else
    {
        AssignCommand(player, ActionMoveToObject(safe, TRUE, 2.0));
        AssignCommand(player, ActionDoCommand(KXH_SafePrompt(player, safe)));
    }
}

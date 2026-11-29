#include "hvd_core"

void main()
{
    if (NuiGetEventType() != "click" || NuiGetEventElement() != "unlock") return;
    object player = NuiGetEventPlayer();
    int token = NuiGetEventWindow();
    object safe = GetObjectByTag("hvd_study_cache");
    if (token != NuiFindWindow(player, "kxhSafe")) return;
    if (!HVD_PlayerIn(player, GetArea(safe)) || GetDistanceBetween(player, safe) > 3.6 ||
        JsonGetInt(NuiGetUserData(player, token)) != HVD_Run())
    {
        NuiDestroy(player, token);
        return;
    }
    if (GetLocked(safe))
    {
        string entered = GetStringUpperCase(JsonGetString(NuiGetBind(player, token, "phrase")));
        if (entered != "SLUNOVRAT")
        {
            NuiSetBind(player, token, "notice", JsonString("Západka nepovolila."));
            return;
        }
        SetLocked(safe, FALSE);
        PlaySound("as_sw_lever1");
        SendMessageToPC(player, "Západka povolila. Sejf je otevřený.");
    }
    NuiDestroy(player, token);
    AssignCommand(player, ActionInteractObject(safe));
}

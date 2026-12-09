#include "hvd_prizes"

void main()
{
    if (NuiGetEventType() != "click" || NuiGetEventElement() != "claim") return;
    object player = NuiGetEventPlayer();
    int token = NuiGetEventWindow();
    if (token != NuiFindWindow(player, HVD_PRIZE_WINDOW)) return;
    if (JsonGetInt(NuiGetUserData(player, token)) != HVD_Run() || !HVD_PrizeNearby(player))
    {
        NuiDestroy(player, token);
        return;
    }
    string message = HVD_GrantPrize(player, JsonGetInt(NuiGetBind(player, token, "prize")),
        JsonGetInt(NuiGetBind(player, token, "stone")));
    if (message == "") NuiDestroy(player, token);
    else NuiSetBind(player, token, "notice", JsonString(message));
}

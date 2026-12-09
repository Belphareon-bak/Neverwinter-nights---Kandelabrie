#include "hvd_difficulty"

void main()
{
    if (NuiGetEventType() != "click") return;
    string choice = NuiGetEventElement();
    if (choice != "standard" && choice != "hard") return;
    object player = NuiGetEventPlayer();
    int token = NuiGetEventWindow();
    if (token != NuiFindWindow(player, HVD_DIFFICULTY_WINDOW)) return;
    if (JsonGetInt(NuiGetUserData(player, token)) == HVD_Run() &&
        !HVD_ChooseDifficulty(player, choice == "hard"))
        SendMessageToPC(player, "Obtížnost lze zvolit u pultu před začátkem výpravy.");
    NuiDestroy(player, token);
}

#include "hvd_core"

const string HVD_DIFFICULTY_WINDOW = "hvdDifficulty";

int HVD_CanChooseDifficulty(object player)
{
    object board = GetObjectByTag("hvd_dif_board");
    return HVD_PlayerIn(player, GetArea(board)) && GetDistanceBetween(player, board) <= 4.0 &&
           !GetLocalInt(HVD_Module(), "hvd_difficulty_lock");
}

int HVD_ChooseDifficulty(object player, int hard)
{
    if (!HVD_CanChooseDifficulty(player)) return FALSE;
    SetLocalInt(HVD_Module(), "hvd_hard_mode", hard);
    HVD_AreaMessage(GetArea(player), "Obtížnost výpravy: " + HVD_DifficultyName() +
                    ". Volba se uzamkne po odchodu z tábora.");
    return TRUE;
}

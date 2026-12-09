#include "hvd_prizes"

void main()
{
    object player = GetPCSpeaker();
    DelayCommand(0.2, HVD_PrizeMenu(player));
}

#include "hvd_prizes"

void main()
{
    object player = GetPCSpeaker();
    HVD_ReportRepair(player);
    DelayCommand(0.2, HVD_PrizeMenu(player));
}

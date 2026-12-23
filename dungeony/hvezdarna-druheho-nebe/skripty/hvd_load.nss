#include "hvd_core"
#include "hvd_book_gate"

void main()
{
    HVD_InstallBookGate();
    if (!HVD_Run()) HVD_NewRun();
    int count = 0;
    object area = GetFirstArea();
    while (GetIsObjectValid(area))
    {
        if (GetStringLeft(GetTag(area), 4) == "hvd_")
        {
            if (GetTilesetResRef(area) == "tcm02") SetAreaTileBorderDisabled(area, TRUE);
            ++count;
        }
        area = GetNextArea();
    }
    PrintString("HVEZDARNA loaded " + IntToString(count) + " areas; run " + IntToString(HVD_Run()));
}

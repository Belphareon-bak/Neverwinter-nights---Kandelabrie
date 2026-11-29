#include "hvd_core"

void main()
{
    if (!HVD_Run()) HVD_NewRun();
    int count = 0;
    object area = GetFirstArea();
    while (GetIsObjectValid(area))
    {
        if (GetStringLeft(GetTag(area), 4) == "hvd_" && GetTilesetResRef(area) == "tcm02") SetAreaTileBorderDisabled(area, TRUE);
        ++count;
        area = GetNextArea();
    }
    PrintString("HVEZDARNA loaded " + IntToString(count) + " areas; run " + IntToString(HVD_Run()));
}

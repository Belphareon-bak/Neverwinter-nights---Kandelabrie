#include "er_core"

void main()
{
    object pc=GetEnteringObject();
    if (!GetIsPC(pc) || GetIsDead(pc)) return;
    int lift=GetLocalInt(OBJECT_SELF,"er_lift");
    int floor=GetLocalInt(OBJECT_SELF,"er_floor");
    if (ERCanBoard(lift,floor))
        DelayCommand(.20,ERBoardThrough(pc,OBJECT_SELF,3));
    else if (!ERGet("remaining",lift) || ERGet("target",lift)!=floor)
        SendMessageToPC(pc,ERName(lift)+" · Přivolej klec pákou na podestě.");
}

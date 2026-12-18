#include "hvd_core"
void main()
{
    object pc = GetEnteringObject();
    ExecuteScript("_ev_area_enter", OBJECT_SELF);
    ExecuteScript("hvd_enter", OBJECT_SELF);
    ExecuteScript("kv_entry", OBJECT_SELF);
    if (HVD_IsPlayer(pc)) HVD_RepairJournal(pc);
}

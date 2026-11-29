#include "hvd_core"
void main()
{
    object pc = GetEnteringObject();
    object area = OBJECT_SELF;
    ExecuteScript("hvd_enter", area);
    ExecuteScript("kv_entry", area);
    if (!HVD_IsPlayer(pc) || GetLocalInt(area, "kxh_study_check") ||
        GetLocalInt(HVD_Module(), "hvd_secret_rim")) return;
    SetLocalInt(area, "kxh_study_check", TRUE);
    DelayCommand(1.0, ExecuteScript("kxh_study_find", area));
}

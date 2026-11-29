#include "kxh_study_inc"

void main()
{
    object area = OBJECT_SELF;
    object lock = GetObjectByTag("kxh_study_keyhole");
    if (GetLocalInt(HVD_Module(), "hvd_secret_rim") || !GetIsObjectValid(lock))
    {
        DeleteLocalInt(area, "kxh_study_check");
        return;
    }
    int occupied = FALSE;
    object pc = GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if (HVD_PlayerIn(pc, area))
        {
            occupied = TRUE;
            if (KXH_TryFindStudy(pc, lock))
            {
                DeleteLocalInt(area, "kxh_study_check");
                return;
            }
        }
        pc = GetNextPC();
    }
    if (occupied)
        DelayCommand(3.0, ExecuteScript("kxh_study_find", area));
    else
        DeleteLocalInt(area, "kxh_study_check");
}

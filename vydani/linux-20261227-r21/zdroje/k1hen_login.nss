#include "k1hen_inc"

void ResumeWhenReady(object pc)
{
    if (!K1HenOwner(pc)) return;
    SetLocalInt(pc, K1_HEN_PENDING, TRUE);
    K1HenRestore(pc);
}

void main()
{
    object pc = GetEnteringObject();
    if (!K1HenOwner(pc)) return;
    DelayCommand(8.0, ResumeWhenReady(pc));

    object mod = GetModule();
    if (!GetLocalInt(mod, "k1hen_ticking"))
    {
        SetLocalInt(mod, "k1hen_ticking", TRUE);
        DelayCommand(12.0, ExecuteScript("k1hen_tick", mod));
    }
}

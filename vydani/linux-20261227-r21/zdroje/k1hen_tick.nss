#include "k1hen_inc"

void main()
{
    object mod = GetModule();
    object pc = GetFirstPC();
    if (!GetIsObjectValid(pc))
    {
        DeleteLocalInt(mod, "k1hen_ticking");
        return;
    }
    DelayCommand(12.0, ExecuteScript("k1hen_tick", mod));
    while (GetIsObjectValid(pc))
    {
        if (K1HenOwner(pc))
        {
            if (GetLocalInt(pc, K1_HEN_PENDING)) K1HenRestore(pc);
            object hen = K1HenActive(pc);
            if (GetIsObjectValid(hen))
            {
                if (GetLocalInt(hen, "k1hen_on_ground")) ExecuteScript("k1hen_wake", hen);
                if (!GetLocalInt(hen, "k1hen_wage_v2")) K1HenSave(pc, hen);
                else K1HenBill(pc, hen);
                if (GetLocalInt(hen, "k1hen_rank_due")) ExecuteScript("k1hen_rank", hen);
            }
            else if (GetLocalInt(pc, K1_HEN_ATTACHED) &&
                     !GetIsObjectValid(GetLocalObject(mod, K1HenLiveKey(pc)))) K1HenUntrack(pc);
        }
        pc = GetNextPC();
    }
}

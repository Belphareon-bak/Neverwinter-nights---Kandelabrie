#include "k1hen_inc"

void main()
{
    object hen = OBJECT_SELF;
    if (!GetLocalInt(hen, "k1hen_on_ground") || GetIsDead(hen)) return;
    string owner = GetLocalString(hen, K1_HEN_OWNER);
    SetLocalInt(hen, "k1hen_clock_v2", K1HenWageClock());
    DeleteLocalInt(hen, "k1hen_on_ground");
    SetIsDestroyable(TRUE, TRUE, FALSE, hen);
    object pc = GetMaster(hen);
    if (!K1HenOwner(pc))
    {
        pc = GetLocalObject(hen, K1_HEN_MASTER);
        if (!K1HenOwner(pc) || GetCharacterGUID(pc) != owner)
        {
            pc = GetFirstPC();
            while (GetIsObjectValid(pc) && (!K1HenOwner(pc) || GetCharacterGUID(pc) != owner))
                pc = GetNextPC();
        }
        if (K1HenOwner(pc) && K1HenCanJoin(pc)) AddHenchman(pc, hen);
    }
    if (K1HenOwner(pc) && GetMaster(hen) == pc)
    {
        K1HenResetFollow(hen);
        if (GetLocalInt(hen, "k1hen_hold")) K1HenHold(hen, TRUE);
        if (K1HenSave(pc, hen)) return;
    }
    if (K1HenStore(owner, hen, FALSE))
    {
        if (GetMaster(hen) == pc && GetIsObjectValid(pc)) RemoveHenchman(pc, hen);
        DeleteLocalObject(GetModule(), "k1hen_live_" + owner);
        if (K1HenOwner(pc)) SetLocalInt(pc, K1_HEN_PENDING, TRUE);
        DestroyObject(hen);
        return;
    }
    SetLocalInt(hen, "k1hen_on_ground", TRUE);
    DelayCommand(1.0, ExecuteScript("k1hen_wake", hen));
}

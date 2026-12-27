#include "k1hen_inc"

void main()
{
    object hen = OBJECT_SELF;
    if (!GetLocalInt(hen, "k1hen_on_ground")) return;
    if (!GetIsDead(hen))
    {
        ExecuteScript("k1hen_wake", hen);
        return;
    }

    string owner = GetLocalString(hen, K1_HEN_OWNER);
    if (!SqlStep(K1HenOwnerQuery(owner,
        "UPDATE rental SET fallen = 1, ready_at = 0 WHERE owner = @owner AND fallen IN (1, 2)"
        + " AND ready_at <= CAST(strftime('%s','now') AS INTEGER) RETURNING 1")))
    {
        DelayCommand(1.0, ExecuteScript("k1hen_corpse", hen));
        return;
    }
    DeleteLocalObject(GetModule(), "k1hen_live_" + owner);
    object pc = GetMaster(hen);
    if (K1HenOwner(pc) && GetCharacterGUID(pc) == owner)
    {
        K1HenUntrack(pc);
        RemoveHenchman(pc, hen);
    }
    SetIsDestroyable(TRUE, FALSE, FALSE, hen);
    DestroyObject(hen);
}

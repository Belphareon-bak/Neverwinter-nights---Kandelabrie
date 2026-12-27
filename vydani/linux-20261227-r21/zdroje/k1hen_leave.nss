#include "k1hen_inc"

void main()
{
    object pc = OBJECT_SELF;
    if (!K1HenOwner(pc)) return;
    object hen = K1HenActive(pc);
    if (!GetIsObjectValid(hen))
        hen = GetLocalObject(GetModule(), K1HenLiveKey(pc));
    if (!GetIsObjectValid(hen)) return;
    if (GetIsDead(hen)) { DeleteLocalObject(hen, K1_HEN_MASTER); return; }
    int now = K1HenWageClock();
    int past = GetLocalInt(hen, "k1hen_clock_v2");
    if (past > 0 && now > past && !GetLocalInt(hen, "k1hen_hold"))
        SetLocalInt(hen, "k1hen_day_left", GetLocalInt(hen, "k1hen_day_left") - (now - past));
    SetLocalInt(hen, "k1hen_clock_v2", now);
    if (!K1HenSave(pc, hen)) return;
    K1HenUntrack(pc);
    RemoveHenchman(pc, hen);
    DestroyObject(hen);
}

#include "k1zv_reward"

void main()
{
    object chest = OBJECT_SELF;
    object pc = GetLastOpenedBy();
    if (!GetIsPC(pc) || GetIsDM(pc) || GetIsDMPossessed(pc)) return;

    K1ZVRewardPlayer(pc);
    if (GetLocalInt(chest, "nEmptied")) return;
    SetLocalInt(chest, "nEmptied", TRUE);
    DelayCommand(1800.0, DeleteLocalInt(chest, "nEmptied"));
    ExecuteScript("socket_tr_ch3", chest);
    ExecuteScript("art_truh_open", chest);
}

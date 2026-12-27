#include "k1zv_reward"
#include "k1zv_unikat_i"
#include "k1zv_slots_i"

void main()
{
    object chest = OBJECT_SELF;
    object pc = GetLastOpenedBy();
    if (!GetIsPC(pc) || GetIsDM(pc) || GetIsDMPossessed(pc)) return;

    K1ZVRewardPlayer(pc);
    if (GetLocalInt(chest, "nEmptied")) return;
    SetLocalInt(chest, "nEmptied", TRUE);
    DelayCommand(1800.0, DeleteLocalInt(chest, "nEmptied"));
    if (Random(100) < 99)
    {
        string item = K1ZVOriginalItem(Random(64));
        if (item != "") CreateItemOnObject(item, chest);
    }
    K1ZVRollSocketLoot(chest);
    ExecuteScript("art_truh_open", chest);
}

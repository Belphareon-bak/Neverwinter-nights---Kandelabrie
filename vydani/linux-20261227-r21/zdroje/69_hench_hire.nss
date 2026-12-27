//:://////////////////////////////////////////////////
//:: 69_hench_hire
//:: Copyright (c) 2002 Floodgate Entertainment
//:://////////////////////////////////////////////////
/*
Actions taken when a henchman rejoins his/her current
master.
 */
//:://////////////////////////////////////////////////
//:: Created By: 69MEH69
//:: Created On: Sep2004
//:://////////////////////////////////////////////////

#include "69_hench_lib"
#include "k1hen_inc"

void main()
{
    object oPC = GetPCSpeaker();
    int nAutoLevelup = GetLocalInt(GetModule(), "nAutoLevelup");

    int rental = GetLocalInt(OBJECT_SELF, "hench_rent") > 0 &&
        K1HenBaseLevel(GetResRef(OBJECT_SELF)) > 0;
    if (rental && (GetLocalString(OBJECT_SELF, K1_HEN_OWNER) != GetCharacterGUID(oPC) ||
        K1HenHasSaved(oPC))) return;
    HireHenchman69(oPC);
    if (rental && GetMaster(OBJECT_SELF) == oPC) K1HenSave(oPC, OBJECT_SELF);

    if (!rental && nAutoLevelup == 1 && GetCanLevelUp69(oPC, OBJECT_SELF))
    {

      DelayCommand(1.0, LevelUpHenchman69(OBJECT_SELF, oPC, 1));

    }
}

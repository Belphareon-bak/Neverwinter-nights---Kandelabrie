//:://////////////////////////////////////////////////
//:: 69_HENCH_FIRE
//:: Copyright (c) 2002 Floodgate Entertainment
//:://////////////////////////////////////////////////
/*
Fires the current henchman and leaves the player with
no henchman.
 */
//:://////////////////////////////////////////////////
//:: Created By: Naomi Novik
//:: Created On: 09/13/2002
//:: Modified By: 69MEH69 MAR2005
//:://////////////////////////////////////////////////


#include "x0_i0_henchman"
#include "69_hench_lib"
#include "k1hen_inc"

void main()
{   ClearAllActions();
    object pc = GetPCSpeaker();
    int rental = K1HenActive(pc) == OBJECT_SELF;
    FireHenchman(pc);
    if (rental && GetMaster(OBJECT_SELF) != pc) K1HenEnd(pc);
    if(GetLocalInt(OBJECT_SELF, "HasCompanion"))
    {
     HenchUnSummonCreature69();
    }
}

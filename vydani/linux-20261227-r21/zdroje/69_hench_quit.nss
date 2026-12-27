//:://////////////////////////////////////////////////
//:: 69_hench_quit
//:: Copyright (c) 2002 Floodgate Entertainment
//:://////////////////////////////////////////////////
/*
Actions taken when a henchman quits/refuses his/her current/former
master.
 */
//:://////////////////////////////////////////////////
//:: Created By: 69MEH69
//:: Created On: Apr2005
//:://////////////////////////////////////////////////

#include "69_hench_lib"
#include "k1hen_return_i"


void main()
{
  object oPC = GetPCSpeaker();
  if (K1HenActive(oPC) == OBJECT_SELF)
    {
        K1HenReturn(oPC, OBJECT_SELF);
        return;
    }
    QuitHenchman69(oPC);
}

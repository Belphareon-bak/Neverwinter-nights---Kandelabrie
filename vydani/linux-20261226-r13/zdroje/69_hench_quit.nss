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
#include "k1hen_inc"


void main()
{
  object oPC = GetPCSpeaker();
  int rental = K1HenActive(oPC) == OBJECT_SELF;
  QuitHenchman69(oPC);
  if (rental && GetMaster(OBJECT_SELF) != oPC) K1HenEnd(oPC);
}

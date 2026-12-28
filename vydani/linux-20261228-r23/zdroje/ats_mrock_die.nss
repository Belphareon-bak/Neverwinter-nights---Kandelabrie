/****************************************************
  Mineable Rock OnDeath Script
  ats_mrock_die

  Last Updated: August 25, 2002

  ***Ambrosia Tradeskill System***
    Created by Mojo(Allen Sun)

  This script is placed on an Mineable Rock's
  OnDeath trigger.  This is responsible for
  spawning a new Mineable Rock when one gets destroyed.

****************************************************/

#include "ats_config"
#include "ats_const_mat"
#include "ats_inc_common"
#include "ats_inc_material"
#include "ats_inc_msp"
#include "nw_i0_generic"

void K23Rock(object node,location point,int generation)
{
    if (GetLocalInt(node,"k23_vein")==generation)
        ATS_SpawnMineableRock(node,point);
}
void main()
{
    DEBUG_PrintString("Hornina byla vytezena!");
    string sTemplate = GetStringLowerCase(GetTag(OBJECT_SELF));
    location lCurrentLoc = GetLocation(OBJECT_SELF);
    object oMSP = GetLocalObject(OBJECT_SELF, "ats_msp_object");
    int iTotalRocks = GetLocalInt(oMSP, "ats_msp_totalrocks");
    if ( GetLocalInt(OBJECT_SELF, "ats_material_type")== CINT_MATERIAL_RUBICITE & d100()<=50 )
    {
     object oPC = GetLastAttacker();
     object oSpawn = CreateObject(OBJECT_TYPE_CREATURE, "ar_rubgolem", lCurrentLoc);
     SetIsTemporaryEnemy(oPC, oSpawn);
     AssignCommand(oSpawn, ActionAttack(oPC));
     AssignCommand(oSpawn, DetermineCombatRound(oPC));
    }
    SetLocalInt(oMSP, "ats_msp_totalrocks",  --iTotalRocks);


    if(GetLocalInt(oMSP, "ats_msp_refreshdone") == FALSE)
        return;

    int iTimeRange = GetLocalInt(oMSP, "ats_msp_XST") - GetLocalInt(oMSP, "ats_msp_MST") + 1;
    if(iTimeRange < 0)
        return;
    float fRespawnSeconds = IntToFloat(Random(iTimeRange) + GetLocalInt(oMSP, "ats_msp_MST"));
    DEBUG_PrintString("Respawn Time: " + FloatToString(fRespawnSeconds));
    if(GetLocalInt(oMSP, "ats_msp_CRS") == FALSE)
    {
        string area=GetTag(GetArea(oMSP));
        if (area=="wbmi_dobyvky" || area=="wbmi_dul1" || area=="wbmi_dul2")
        {
            int generation=GetLocalInt(oMSP,"k23_vein");
            AssignCommand(GetArea(oMSP),DelayCommand(fRespawnSeconds,K23Rock(oMSP,lCurrentLoc,generation)));
        }
        else
            AssignCommand( GetArea(oMSP),
                           DelayCommand(fRespawnSeconds, ATS_SpawnMineableRock(oMSP, lCurrentLoc)));
    }
    else if(iTotalRocks == 0)
    {
        AssignCommand(GetArea(oMSP),
                      DelayCommand(fRespawnSeconds, ATS_TriggerMiningSpawn(oMSP)));
    }

}

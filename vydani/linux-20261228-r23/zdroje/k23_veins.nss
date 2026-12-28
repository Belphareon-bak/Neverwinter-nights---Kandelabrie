#include "ats_config"
#include "ats_const_mat"
#include "ats_inc_common"
#include "ats_inc_material"
#include "ats_inc_msp"

void main()
{
    object node=GetFirstObjectInArea(OBJECT_SELF);
    while (GetIsObjectValid(node))
    {
        if (GetTag(node)=="ATS_MSP_WP" && GetLocalInt(node,"ats_msp_initialized") &&
            !GetLocalInt(node,"ats_msp_CLU"))
        {
            SetLocalInt(node,"k23_vein",GetLocalInt(node,"k23_vein")+1);
            object rock=GetLocalObject(node,"ats_msp_rock_1");
            if (GetIsObjectValid(rock))
            {
                int count=GetLocalInt(node,"ats_msp_material_count");
                int durability=GetLocalInt(node,"ats_msp_material_"+IntToString(count)+"_DUR");
                if (!durability) durability=GetLocalInt(node,"ats_msp_DUR");
                ATS_SetItemDurability(rock,durability);
            }
            else
            {
                SetLocalInt(node,"ats_msp_totalrocks",0);
                ATS_TriggerMiningSpawn(node);
            }
        }
        node=GetNextObjectInArea(OBJECT_SELF);
    }
}

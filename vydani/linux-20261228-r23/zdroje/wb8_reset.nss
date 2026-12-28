#include "wb8_transport"

void main()
{
    object m=GetModule();
    ExecuteScript("wbmg_reset",m);
    DeleteLocalInt(m,"wbd_mi_cross");
    DeleteLocalInt(m,"wbr_busy");
    DeleteLocalInt(m,"wb8_branch");
    SetObjectVisualTransform(WBDTag("wb8_switchblade"),OBJECT_VISUAL_TRANSFORM_ROTATE_X,0.0);
    WB8Animate(WBDTag("wb8_points"),FALSE);
    int slot;
    int parked=TRUE;
    for (slot=5;slot<=7;slot++)
    {
        object state=WBRCartHome(slot);
        string lane="h"+IntToString(slot)+"0";
        object cart=GetLocalObject(state,"wbr_cart");
        if (!GetIsObjectValid(state)) { parked=FALSE; continue; }
        if (!GetIsObjectValid(cart) || GetLocalInt(state,"wbr_docked") ||
            GetLocalInt(state,"wbr_cart_level")!=slot || GetLocalString(state,"wbr_cart_lane")!=lane)
        {
            if (!WBRPark(state,slot,FALSE,lane,state)) parked=FALSE;
        }
        else WBRAccess(cart,TRUE);
    }
    if (parked) ERDock(0,5);
    else WriteTimestampedLogEntry("Bila Zila: nelze bezpecne vratit vozik.");
    ERDock(1,5);
    WB8Reset();
    WBDClose(WBDTag("wb8_treasury"));
    WBDClose(WBDTag("wb8_armory"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_plus2"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_plus1"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_sestup"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_mesto"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_vyhne"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_dobyvky"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_dul1"));
    ExecuteScript("k23_rooms",WBDTag("wbmi_dul2"));
    ExecuteScript("k23_veins",WBDTag("wbmi_dobyvky"));
    ExecuteScript("k23_veins",WBDTag("wbmi_dul1"));
    ExecuteScript("k23_veins",WBDTag("wbmi_dul2"));
    SetLocalInt(m,"k23_resets",GetLocalInt(m,"k23_resets")+1);
}

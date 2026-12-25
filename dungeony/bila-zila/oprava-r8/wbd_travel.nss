#include "wbd_core"

void WBDTransitClear(object p, string cross)
{
    DeleteLocalInt(p,"wbd_travel_pending");
    if (cross!="")
    {
        int count=GetLocalInt(GetModule(),cross);
        if (count>0) SetLocalInt(GetModule(),cross,count-1);
    }
}

void main()
{
    object pc=GetEnteringObject();
    if (!GetIsObjectValid(pc))
    {
        pc=GetClickingObject();
        if (!GetIsObjectValid(pc) || GetDistanceBetween(pc,OBJECT_SELF)>2.35) return;
    }
    if (!WBDLiving(pc) || GetLocalInt(pc,"wbd_travel_pending")) return;
    object mod=GetModule();
    string check=GetLocalString(OBJECT_SELF,"wbd_check");
    if (check=="house" && !GetIsOpen(WBDTag(GetLocalString(OBJECT_SELF,"wbd_door")))) return;
    if (check=="m4" && GetLocalInt(mod,"wbd_mi")!=2)
    {
        WBDTell(pc,"Mříž drží brzda převodu. Otevři přívod S1, vyčisti česle S2 a spusť kolo stavidlem S3.");
        return;
    }
    if (check=="shaft" && !GetLocalInt(pc,"wbd_shaft_known") && !GetCampaignInt("k1_wb_bila_zila","shaft_known",pc))
    {
        WBDTell(pc,"Průlez do Bílé Žíly je zajištěný zevnitř. Západku odjistíš ve Spodních mithrilových štolách (P-5).");
        return;
    }
    if (check=="b" && !GetLocalInt(mod,"wbd_r"))
    {
        WBDTell(pc,"Z rozvaděče R se ještě neodjistilo rameno B.");
        return;
    }
    if (check=="k1")
    {
        object a=GetLocalObject(mod,"wbd_k1_a");
        object b=GetLocalObject(mod,"wbd_k1_b");
        int admitted=pc==a && WBDLiving(a);
        if (!WBDK1Solo())
            admitted=(pc==a || pc==b) && WBDLiving(a) && WBDLiving(b) && GetFactionEqual(a,b);
        if (!GetLocalInt(mod,"wbd_k1_ready") || !admitted)
        {
            WBDTell(pc,WBDK1Hint());
            return;
        }
    }
    object arrive=WBDTag(GetLocalString(OBJECT_SELF,"wbd_to"));
    if (!GetIsObjectValid(arrive)) return;
    if (check=="hr1") SetLocalInt(pc,"wbd_hr_entry",TRUE);
    string current=GetTag(GetArea(pc));
    string next=GetTag(GetArea(arrive));
    string cross="";
    if (GetStringLeft(current,5)=="wbmy_" || GetStringLeft(next,5)=="wbmy_")
        cross="wbd_my_cross";
    if (GetStringLeft(current,5)=="wbmi_" || GetStringLeft(next,5)=="wbmi_")
        cross="wbd_mi_cross";
    if (cross!="") SetLocalInt(mod,cross,GetLocalInt(mod,cross)+1);
    SetLocalInt(pc,"wbd_travel_pending",TRUE);
    AssignCommand(pc,ClearAllActions());
    AssignCommand(pc,JumpToLocation(GetLocation(arrive)));
    AssignCommand(mod,DelayCommand(0.9,WBDTransitClear(pc,cross)));
}

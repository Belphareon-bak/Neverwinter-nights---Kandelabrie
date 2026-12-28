// One visit covers all eight dungeon floors and both elevator cabins.
int K23Mountain(string tag)
{
    return tag=="wbmi_plus2" || tag=="wbmi_plus1" || tag=="wbmi_sestup" ||
           tag=="wbmi_mesto" || tag=="wbmi_vyhne" || tag=="wbmi_dobyvky" ||
           tag=="wbmi_dul1" || tag=="wbmi_dul2" || tag=="er_va" || tag=="er_vb";
}
int K23Occupied()
{
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if (K23Mountain(GetTag(GetArea(pc)))) return TRUE;
        pc=GetNextPC();
    }
    return FALSE;
}
void K23Arrive()
{
    object m=GetModule();
    if (GetLocalInt(m,"k23_visit")==1) return;
    SetLocalInt(m,"k23_visit",1);
    SetLocalInt(m,"k23_epoch",GetLocalInt(m,"k23_epoch")+1);
}
void K23Expire(int epoch)
{
    object m=GetModule();
    if (GetLocalInt(m,"k23_visit")!=2 || GetLocalInt(m,"k23_epoch")!=epoch) return;
    if (K23Occupied()) { K23Arrive(); return; }
    ExecuteScript("wb8_reset",m);
    DeleteLocalInt(m,"k23_visit");
}
void K23Poll()
{
    object m=GetModule();
    if (K23Occupied()) { K23Arrive(); return; }
    if (GetLocalInt(m,"k23_visit")!=1) return;
    SetLocalInt(m,"k23_visit",2);
    int epoch=GetLocalInt(m,"k23_epoch");
    AssignCommand(m,DelayCommand(300.0,K23Expire(epoch)));
}

#include "wbd_enc"

void WBDConfirmMineEntry(object pc, object group)
{
    // Po přesunu z klece může engine ohlásit vstup do vzdálené spouště.
    if (!WBDLiving(pc) || !WBDIn(pc,GetArea(OBJECT_SELF),
        GetLocalFloat(OBJECT_SELF,"x0")-.65,GetLocalFloat(OBJECT_SELF,"y0")-.65,
        GetLocalFloat(OBJECT_SELF,"x1")+.65,GetLocalFloat(OBJECT_SELF,"y1")+.65)) return;
    WBDStartGroup(group,pc);
}

void main()
{
    object pc=GetEnteringObject();
    if (!WBDLiving(pc)) return;
    object group=WBDTag(GetLocalString(OBJECT_SELF,"wbd_group"));
    string area=GetTag(GetArea(OBJECT_SELF));
    if (area=="wbmi_dul1" || area=="wbmi_dul2")
        DelayCommand(.22,WBDConfirmMineEntry(pc,group));
    else
        WBDStartGroup(group,pc);
}

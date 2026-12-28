#include "wbd_enc"

// Forget only this visit's generated items still in their original box.
void K23Empty(object box)
{
    int i;
    for (i=0;i<GetLocalInt(box,"k23_slots");++i)
    {
        string key="k23_generated_"+IntToString(i);
        object item=GetLocalObject(box,key);
        if (GetIsObjectValid(item) && GetItemPossessor(item,TRUE)==box)
        {
            int extra=GetItemStackSize(item)-GetLocalInt(box,key);
            if (extra>0) SetItemStackSize(item,extra);
            else { SetPlotFlag(item,FALSE); DestroyObject(item); }
        }
        DeleteLocalObject(box,key);
        DeleteLocalInt(box,key);
    }
    DeleteLocalInt(box,"k23_slots");
    DeleteLocalInt(box,"wb14_filled");
    DeleteLocalInt(box,"wb8_rolled");
    if (GetIsOpen(box)) AssignCommand(box,PlayAnimation(ANIMATION_PLACEABLE_CLOSE));
}
void main()
{
    object area=OBJECT_SELF;
    int keyFound=FALSE;
    location home=Location(area,Vector(27.39,28.32,0.985),90.0);
    object o=GetFirstObjectInArea(area);
    while (GetIsObjectValid(o))
    {
        int type=GetObjectType(o);
        if (type==OBJECT_TYPE_PLACEABLE && (GetLocalInt(o,"wb14_items")>0 ||
            GetLocalInt(o,"wb8_rolled") || GetLocalInt(o,"k23_slots"))) K23Empty(o);
        if (type==OBJECT_TYPE_WAYPOINT && GetLocalString(o,"wbd_group")!="" && GetLocalInt(o,"wbd_active"))
            WBDClearGroup(o);
        if (type==OBJECT_TYPE_ITEM && GetResRef(o)=="wb8_armory_key" &&
            !GetIsObjectValid(GetItemPossessor(o)) && GetDistanceBetweenLocations(GetLocation(o),home)<0.6)
            keyFound=TRUE;
        o=GetNextObjectInArea(area);
    }
    if (GetTag(area)=="wbmi_sestup" && !keyFound)
        CreateObject(OBJECT_TYPE_ITEM,"wb8_armory_key",home);
}

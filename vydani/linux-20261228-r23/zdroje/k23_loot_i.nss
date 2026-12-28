void K23Remember(object box,object item,int quantity=1)
{
    if (!GetIsObjectValid(item)) return;
    int i=GetLocalInt(box,"k23_slots");
    string key="k23_generated_"+IntToString(i);
    SetLocalObject(box,key,item);
    SetLocalInt(box,key,quantity);
    SetLocalInt(box,"k23_slots",i+1);
}

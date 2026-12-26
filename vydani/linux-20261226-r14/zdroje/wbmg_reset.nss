#include "wbd_enc"

void main()
{
    object group=GetLocalObject(OBJECT_SELF,"wbmg_boss_group");
    if (GetLocalInt(group,"wbd_active")) WBDClearGroup(group);
    int i;
    for (i=0;i<GetLocalInt(OBJECT_SELF,"wbmg_veins");++i)
    {
        string index=IntToString(i);
        DeleteLocalObject(OBJECT_SELF,"wbmg_rock_"+index);
        DeleteLocalInt(OBJECT_SELF,"wbmg_left_"+index);
    }
    DeleteLocalObject(OBJECT_SELF,"wbmg_boss_group");
    DeleteLocalInt(OBJECT_SELF,"wbmg_roll");
    DeleteLocalInt(OBJECT_SELF,"wbmg_snapshot");
    DeleteLocalInt(OBJECT_SELF,"wbmg_veins");
    DeleteLocalInt(OBJECT_SELF,"wbmg_capacity");
    DeleteLocalInt(OBJECT_SELF,"wbmg_mined");
    SetLocalInt(OBJECT_SELF,"wbmg_visit",GetLocalInt(OBJECT_SELF,"wbmg_visit")+1);
}

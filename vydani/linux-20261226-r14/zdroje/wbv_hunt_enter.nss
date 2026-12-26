#include "wbd_enc"

int WBVPatrolSize(object player)
{
    int level=GetHitDice(player);
    if (level>=32) return 4;
    if (level>=27) return 3;
    return 2;
}

void WBVStartPatrol(object player,object group)
{
    if (!WBDLiving(player) || !GetIsObjectValid(group) || GetLocalInt(group,"wbd_active")) return;
    if (!WBDIn(player,GetArea(group),GetLocalFloat(group,"wbd_fromx")-.65,
        GetLocalFloat(group,"wbd_fromy")-.65,GetLocalFloat(group,"wbd_tox")+.65,
        GetLocalFloat(group,"wbd_toy")+.65)) return;

    SetLocalInt(group,"wbd_active",TRUE);
    int size=WBVPatrolSize(player);
    int moreTrackers=GetLocalInt(group,"wbv_more_trackers");
    int spawned=0;
    int i;
    for (i=0;i<size;++i)
    {
        object point=WBDTag(GetTag(group)+"_"+IntToString(i));
        if (!GetIsObjectValid(point)) break;
        int archer=i==1 || i==3 || (i==2 && size==3 && moreTrackers);
        vector p=GetPosition(point);
        object orc=CreateObject(OBJECT_TYPE_CREATURE,archer ? "wbmi_stopar" : "wbmi_ranar",
                                WBDSurface(GetArea(group),p.x,p.y),TRUE);
        if (!GetIsObjectValid(orc)) break;
        SetLocalObject(orc,"wbd_controller",group);
        SetLocalLocation(orc,"wbd_home",GetLocation(orc));
        SetLocalObject(group,"wbd_member_"+IntToString(spawned),orc);
        ++spawned;
        ExecuteScript("wbv_orc_ai",orc);
    }
    SetLocalInt(group,"wbd_count",spawned);
    if (spawned!=size)
    {
        WBDClearGroup(group);
        return;
    }
    int generation=GetLocalInt(group,"wbd_generation")+1;
    SetLocalInt(group,"wbd_generation",generation);
    DelayCommand(6.0,WBDWatchGroup(group,generation));
}

void main()
{
    object player=GetEnteringObject();
    if (!WBDLiving(player)) return;
    object group=WBDTag(GetLocalString(OBJECT_SELF,"wbd_group"));
    DelayCommand(.22,WBVStartPatrol(player,group));
}

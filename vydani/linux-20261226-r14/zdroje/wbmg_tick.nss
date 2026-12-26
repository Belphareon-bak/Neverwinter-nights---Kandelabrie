#include "wbd_enc"

const int WBMG_VISIT_SECONDS = 900;
const int WBMG_MINING_PERCENT = 80;
const int WBMG_BLACKROCK_CHANCE = 50;

int WBMGMineFloor(object pc)
{
    string area=GetTag(GetArea(pc));
    if (area=="wbmi_dul1") return 4;
    if (area=="wbmi_dul2") return 5;
    return 0;
}

void WBMGSnapVeins()
{
    int floor;
    int count=0;
    int capacity=0;
    for (floor=4;floor<=5;++floor)
    {
        object area=GetArea(WBDTag("wbmg_black"+IntToString(floor)+"a"));
        object node=GetFirstObjectInArea(area);
        while (GetIsObjectValid(node))
        {
            if (GetTag(node)=="ATS_MSP_WP")
            {
                if (!GetLocalInt(node,"ats_msp_initialized")) return;
                object rock=GetLocalObject(node,"ats_msp_rock_1");
                if (GetLocalInt(rock,"ats_material_type")==10) // CINT_MATERIAL_MITHRAL v ATS
                {
                    int durability=GetLocalInt(rock,"ats_durability");
                    if (durability>0)
                    {
                        string index=IntToString(count++);
                        SetLocalObject(OBJECT_SELF,"wbmg_rock_"+index,rock);
                        SetLocalInt(OBJECT_SELF,"wbmg_left_"+index,durability);
                        capacity+=durability;
                    }
                }
            }
            node=GetNextObjectInArea(area);
        }
    }
    SetLocalInt(OBJECT_SELF,"wbmg_veins",count);
    SetLocalInt(OBJECT_SELF,"wbmg_capacity",capacity);
    SetLocalInt(OBJECT_SELF,"wbmg_snapshot",TRUE);
}

int WBMGMiningThreshold()
{
    if (!GetLocalInt(OBJECT_SELF,"wbmg_snapshot")) WBMGSnapVeins();
    int capacity=GetLocalInt(OBJECT_SELF,"wbmg_capacity");
    if (!capacity) return FALSE;
    int remaining=0;
    int i;
    for (i=0;i<GetLocalInt(OBJECT_SELF,"wbmg_veins");++i)
    {
        string index=IntToString(i);
        object rock=GetLocalObject(OBJECT_SELF,"wbmg_rock_"+index);
        int amount=GetLocalInt(OBJECT_SELF,"wbmg_left_"+index);
        if (GetIsObjectValid(rock))
        {
            int durability=GetLocalInt(rock,"ats_durability");
            if (durability<amount)
            {
                amount=durability>0 ? durability : 0;
                SetLocalInt(OBJECT_SELF,"wbmg_left_"+index,amount);
            }
        }
        remaining+=amount;
    }
    SetLocalInt(OBJECT_SELF,"wbmg_mined",capacity-remaining);
    return (capacity-remaining)*100 >= capacity*WBMG_MINING_PERCENT;
}

int WBMGOpenSite(object group,object pc)
{
    if (!GetIsObjectValid(group) || !WBDNearGroup(pc,group) ||
        GetDistanceBetween(group,pc)<5.0 || GetLocalInt(group,"wbd_active")) return FALSE;
    object creature=GetFirstObjectInShape(SHAPE_SPHERE,7.0,GetLocation(group),FALSE,OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(creature))
    {
        if (!GetIsDead(creature) && (!GetIsPC(creature) || GetDistanceBetween(creature,group)<4.0))
            return FALSE;
        creature=GetNextObjectInShape(SHAPE_SPHERE,7.0,GetLocation(group),FALSE,OBJECT_TYPE_CREATURE);
    }
    return TRUE;
}

void WBMGWake(object group,int visit)
{
    if (GetLocalInt(OBJECT_SELF,"wbmg_visit")!=visit || GetLocalInt(OBJECT_SELF,"wbmg_roll")!=3) return;
    object target=WBDGroupTarget(group,group);
    if (WBMGOpenSite(group,target)) WBDStartGroup(group,target);
    if (GetLocalInt(group,"wbd_active"))
    {
        SetLocalObject(OBJECT_SELF,"wbmg_boss_group",group);
        SetLocalInt(OBJECT_SELF,"wbmg_roll",4);
    }
    else SetLocalInt(OBJECT_SELF,"wbmg_roll",2);
}

void WBMGWarn(object pc,int floor,int visit)
{
    string prefix="wbmg_black"+IntToString(floor);
    int side=Random(2);
    object group=WBDTag(prefix+(side ? "b" : "a"));
    if (!WBMGOpenSite(group,pc))
        group=WBDTag(prefix+(side ? "a" : "b"));
    if (!WBMGOpenSite(group,pc)) return;
    SetLocalInt(OBJECT_SELF,"wbmg_roll",3);
    WBDTell(pc,"V bočním výklenku se probouzí těžký strážce.");
    ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,EffectVisualEffect(VFX_DUR_AURA_RED_LIGHT),
                          GetLocation(group),2.8);
    DelayCommand(3.0,WBMGWake(group,visit));
}

void main()
{
    int state=GetLocalInt(OBJECT_SELF,"wbmg_roll");
    if (state==1 || state>=3) return;
    int visit=GetLocalInt(OBJECT_SELF,"wbmg_visit");
    object present=OBJECT_INVALID;
    object elapsed=OBJECT_INVALID;
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if (WBDLiving(pc) && WBMGMineFloor(pc))
        {
            if (!GetIsObjectValid(present)) present=pc;
            if (GetLocalInt(pc,"wbmg_visit")!=visit)
            {
                SetLocalInt(pc,"wbmg_visit",visit);
                DeleteLocalInt(pc,"wbmg_elapsed");
            }
            int seconds=GetLocalInt(pc,"wbmg_elapsed")+1;
            SetLocalInt(pc,"wbmg_elapsed",seconds);
            if (seconds>=WBMG_VISIT_SECONDS) elapsed=pc;
        }
        pc=GetNextPC();
    }
    if (!GetIsObjectValid(present)) return;
    if (!state && (WBMGMiningThreshold() || GetIsObjectValid(elapsed)))
    {
        state=d100()<=WBMG_BLACKROCK_CHANCE ? 2 : 1;
        SetLocalInt(OBJECT_SELF,"wbmg_roll",state);
    }
    if (state==2)
    {
        if (GetIsObjectValid(elapsed)) present=elapsed;
        WBMGWarn(present,WBMGMineFloor(present),visit);
    }
}

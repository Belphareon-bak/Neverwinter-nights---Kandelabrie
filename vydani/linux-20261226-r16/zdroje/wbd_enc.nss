#include "wbd_core"

int WBDNearGroup(object pc, object group)
{
    return WBDLiving(pc) && WBDIn(pc,GetArea(group),
        GetLocalFloat(group,"wbd_fromx")-9.0,GetLocalFloat(group,"wbd_fromy")-9.0,
        GetLocalFloat(group,"wbd_tox")+9.0,GetLocalFloat(group,"wbd_toy")+9.0);
}

object WBDGroupTarget(object group, object near)
{
    object best=OBJECT_INVALID;
    float distance=1000000.0;
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if (WBDNearGroup(pc,group))
        {
            float d=GetDistanceBetween(near,pc);
            if (d>=0.0 && d<distance)
            {
                best=pc;
                distance=d;
            }
        }
        pc=GetNextPC();
    }
    return best;
}

object WBDPursuitTarget(object monster)
{
    object target=GetLocalObject(monster,"wbmg_hunted");
    if (WBDLiving(target) && GetArea(monster)==GetArea(target)) return target;
    return OBJECT_INVALID;
}

int WBDGroupInPursuit(object group)
{
    int i;
    for (i=0;i<GetLocalInt(group,"wbd_count");++i)
    {
        object monster=GetLocalObject(group,"wbd_member_"+IntToString(i));
        if (GetIsObjectValid(monster) && !GetIsDead(monster) &&
            GetIsObjectValid(WBDPursuitTarget(monster))) return TRUE;
    }
    return FALSE;
}

int WBDHasLivingMember(object group)
{
    int index;
    for (index = 0; index < GetLocalInt(group, "wbd_count"); ++index)
    {
        object monster = GetLocalObject(group, "wbd_member_" + IntToString(index));
        if (GetIsObjectValid(monster) && !GetIsDead(monster)) return TRUE;
    }
    return FALSE;
}

object WBDRewardChest(object group)
{
    string area=GetTag(GetArea(group));
    if (area=="wbad_srdce") return WBDTag("wbd_asr_t");
    return WBDTag("wbd_ks_ko");
}

void WBDClearGroup(object group)
{
    int i;
    for (i=0;i<GetLocalInt(group,"wbd_count");++i)
    {
        string key="wbd_member_"+IntToString(i);
        object creature=GetLocalObject(group,key);
        if (GetIsObjectValid(creature)) DestroyObject(creature);
        DeleteLocalObject(group,key);
    }
    DeleteLocalInt(group,"wbd_active");
    DeleteLocalInt(group,"wbd_count");
    DeleteLocalInt(group,"wbd_empty");
    DeleteLocalInt(group, "wbd_reset_started");
    if (GetLocalInt(group,"wbd_boss"))
    {
        object chest=WBDRewardChest(group);
        object item=GetFirstItemInInventory(chest);
        while (GetIsObjectValid(item))
        {
            DestroyObject(item);
            item=GetNextItemInInventory(chest);
        }
        DeleteLocalInt(chest,"wbd_reward_done");
        SetLocked(chest,TRUE);
    }
}

void WBDWatchGroup(object group,int generation)
{
    if (!GetIsObjectValid(group) || !GetLocalInt(group,"wbd_active") ||
        GetLocalInt(group,"wbd_generation")!=generation) return;
    int resetOnClear = GetLocalInt(group, "wbd_reset_on_clear");
    int cleared = resetOnClear && !WBDHasLivingMember(group);
    if (!cleared && (WBDGroupInPursuit(group) || GetIsObjectValid(WBDGroupTarget(group,group))))
    {
        SetLocalInt(group,"wbd_empty",0);
        DeleteLocalInt(group, "wbd_reset_started");
    }
    else if (resetOnClear && !GetLocalInt(group, "wbd_reset_started"))
        SetLocalInt(group, "wbd_reset_started", TRUE);
    else
    {
        int seconds=GetLocalInt(group,"wbd_empty")+6;
        SetLocalInt(group,"wbd_empty",seconds);
        if (seconds>=GetLocalInt(group,"wbd_reset"))
        {
            WBDClearGroup(group);
            return;
        }
    }
    DelayCommand(6.0,WBDWatchGroup(group,generation));
}

void WBDStartGroup(object group, object pc)
{
    if (!GetIsObjectValid(group) || GetLocalInt(group,"wbd_active")) return;
    SetLocalInt(group,"wbd_active",TRUE);
    int cap=GetLocalInt(group,"wbd_cap");
    string first=GetLocalString(group,"wbd_group");
    string alternative=GetLocalString(group,"wbmg_alt");
    string partner;
    if (alternative!="")
    {
        int flip=GetLocalInt(group,"wbmg_variant");
        if (flip) first=alternative;
        partner=GetLocalString(group,flip ? "wbmg_alt_mate" : "wbmg_partner");
        if (partner=="") cap=1;
    }
    int count=GetLocalInt(group,"wbd_min");
    if (count < 1) count=1;
    if (cap > 0 && count > cap) count=cap;
    object ally=GetFirstPC();
    while (GetIsObjectValid(ally) && count<cap)
    {
        if (ally!=pc && GetFactionEqual(ally,pc) && WBDNearGroup(ally,group)) ++count;
        ally=GetNextPC();
    }
    int i, spawned=0;
    for (i=0;i<count;++i)
    {
        object wp=WBDTag(GetTag(group)+"_"+IntToString(i));
        if (!GetIsObjectValid(wp)) continue;
        string blueprint = GetLocalString(group, "wbd_roster_" + IntToString(i));
        if (blueprint == "") blueprint = i>0 && partner!="" ? partner : first;
        object mob=CreateObject(OBJECT_TYPE_CREATURE,blueprint,GetLocation(wp),TRUE);
        if (!GetIsObjectValid(mob)) continue;
        SetLocalObject(mob,"wbd_controller",group);
        SetLocalLocation(mob,"wbd_home",GetLocation(wp));
        if (GetLocalInt(mob,"wbmg_kind"))
            SetLocalObject(mob,"wbmg_hunted",pc);
        SetLocalObject(group,"wbd_member_"+IntToString(spawned),mob);
        ++spawned;
        SetIsTemporaryEnemy(pc,mob);
        AssignCommand(mob,ActionAttack(pc));
    }
    if (!spawned)
    {
        DeleteLocalInt(group,"wbd_active");
        return;
    }
    if (alternative!="") SetLocalInt(group,"wbmg_variant",!GetLocalInt(group,"wbmg_variant"));
    SetLocalInt(group,"wbd_count",spawned);
    int generation=GetLocalInt(group,"wbd_generation")+1;
    SetLocalInt(group,"wbd_generation",generation);
    DelayCommand(6.0,WBDWatchGroup(group,generation));
}

void WBDStrikeZone(object mob, object group, float x0,float y0,float x1,float y1,int mode)
{
    if (GetIsDead(mob) || !GetIsObjectValid(WBDGroupTarget(group,mob))) return;
    object area=GetArea(group);
    WBDOutline(area,x0,y0,x1,y1,mode==3 ? VFX_IMP_SONIC : VFX_IMP_MAGBLUE);
    string style=GetLocalString(mob,"wbd_style");
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if (WBDLiving(pc) && WBDIn(pc,area,x0,y0,x1,y1))
        {
            int rank=GetLocalInt(mob,"wbd_lvl");
            int damageType=DAMAGE_TYPE_BLUDGEONING;
            int amount=d6(4)+(rank-25);
            if (style=="frost")
            {
                damageType=DAMAGE_TYPE_COLD;
                amount=d6(6);
            }
            if (style=="web")
            {
                damageType=DAMAGE_TYPE_MAGICAL;
                if (!ReflexSave(pc,33,SAVING_THROW_TYPE_NONE,mob))
                    ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectSlow(),pc,3.0);
            }
            if (mode>=2)
            {
                damageType=GetTag(area)=="wbad_srdce" ? DAMAGE_TYPE_SONIC : DAMAGE_TYPE_MAGICAL;
                amount=d6(mode==3 ? 9 : 7);
            }
            WBDDamage(pc,mob,amount,damageType,26+(rank-25)/2);
        }
        pc=GetNextPC();
    }
}

void WBDWarning(object mob,object group,float x0,float y0,float x1,float y1,int mode,float wait)
{
    if (GetIsDead(mob) || !GetIsObjectValid(WBDGroupTarget(group,mob))) return;
    object area=GetArea(group);
    int warning=mode>=2 ? VFX_IMP_FLAME_M : VFX_IMP_DUST_EXPLOSION;
    WBDOutline(area,x0,y0,x1,y1,warning);
    DelayCommand(1.0,WBDOutline(area,x0,y0,x1,y1,warning));
    AssignCommand(mob,PlayAnimation(ANIMATION_FIREFORGET_VICTORY2));
    DelayCommand(wait,WBDStrikeZone(mob,group,x0,y0,x1,y1,mode));
}

void WBDTellAttack(object mob,object group,object target)
{
    int boss=GetLocalInt(group,"wbd_boss");
    vector p=GetPosition(target);
    int hp=100*GetCurrentHitPoints(mob)/GetMaxHitPoints(mob);
    if (!boss || hp>70)
    {
        float width=boss ? 3.8 : 2.45;
        WBDWarning(mob,group,p.x-width,p.y-width,p.x+width,p.y+width,boss ? 2 : 1,2.5);
        return;
    }
    int flip=GetLocalInt(group,"wbd_sector");
    SetLocalInt(group,"wbd_sector",!flip);
    float center=145.0;
    float cx=GetTag(GetArea(group))=="wbad_srdce" ? 114.0 : 101.0;
    float side=GetTag(GetArea(group))=="wbad_srdce" ? 176.0 : 190.0;
    float south=GetTag(GetArea(group))=="wbad_srdce" ? 68.0 : 80.0;
    float north=GetTag(GetArea(group))=="wbad_srdce" ? 120.0 : 146.0;
    if (GetTag(GetArea(group))=="wbad_srdce" && hp>35)
    {
        float yy=flip ? 89.0 : 104.0;
        WBDWarning(mob,group,cx,yy,side,yy+4.4,3,3.0);
        return;
    }
    int power=hp<=35 ? 3 : 2;
    WBDWarning(mob,group,flip ? cx : center,south,flip ? center-.2 : side,north,power,3.0);
    if (hp<=35)
        DelayCommand(4.0,WBDWarning(mob,group,flip ? center : cx,south,flip ? side : center-.2,north,3,3.0));
}

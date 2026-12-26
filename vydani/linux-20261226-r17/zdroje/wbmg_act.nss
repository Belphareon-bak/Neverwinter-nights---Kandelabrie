#include "wbd_core"

const int WBMG_MITHRIL = 1;
const int WBMG_DAMAGED = 2;
const int WBMG_EMERALD = 3;
const int WBMG_BLACKROCK = 4;

int WBMGHits(int roll,int attack,int armor)
{
    return roll==20 || (roll>1 && roll+attack>=armor);
}

void WBMGResume(object target)
{
    DeleteLocalInt(OBJECT_SELF,"wbmg_busy");
    if (!GetIsDead(OBJECT_SELF) && WBDLiving(target) && GetArea(target)==GetArea(OBJECT_SELF))
        ActionAttack(target);
}

void WBMGStrike(object target)
{
    if (!GetIsDead(OBJECT_SELF) && WBDLiving(target) &&
        GetArea(target)==GetArea(OBJECT_SELF) && GetDistanceToObject(target)<=3.4 &&
        LineOfSightObject(OBJECT_SELF,target))
    {
        int attack=GetLocalInt(OBJECT_SELF,"wbd_ab");
        int armor=GetAC(target);
        int roll=d20();
        if (WBMGHits(roll,attack,armor))
        {
            int dice=4;
            int strength=GetAbilityModifier(ABILITY_STRENGTH,OBJECT_SELF);
            if (roll>=15 && WBMGHits(d20(),attack,armor) &&
                !GetIsImmune(target,IMMUNITY_TYPE_CRITICAL_HIT,OBJECT_SELF))
            {
                dice=12;
                strength*=3;
                WBDTell(target,"Píst poškozeného golema zasáhl kriticky.");
            }
            ApplyEffectToObject(DURATION_TYPE_INSTANT,
                EffectDamage(d8(dice)+strength,DAMAGE_TYPE_BLUDGEONING),target);
        }
    }
    WBMGResume(target);
}

void WBMGGate(object target,object destination)
{
    if (!GetIsDead(OBJECT_SELF) && WBDLiving(target) && GetArea(target)==GetArea(OBJECT_SELF) &&
        GetArea(destination)==GetArea(OBJECT_SELF))
    {
        JumpToLocation(GetLocation(destination));
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_STARBURST_GREEN),
                              GetLocation(destination));
    }
    WBMGResume(target);
}

void WBMGReleaseRage(object target)
{
    if (!GetIsDead(OBJECT_SELF))
    {
        effect aura=EffectAreaOfEffect(AOE_MOB_FEAR,"x2_s2_terrage_a","","");
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ExtraordinaryEffect(aura),OBJECT_SELF,RoundsToSeconds(3));
    }
    WBMGResume(target);
}

void WBMGRage(object target)
{
    if (GetIsDead(OBJECT_SELF) || GetLocalInt(OBJECT_SELF,"wbmg_raged") ||
        GetCurrentHitPoints(OBJECT_SELF)*2>GetMaxHitPoints(OBJECT_SELF)) return;
    ClearAllActions(TRUE);
    SetLocalInt(OBJECT_SELF,"wbmg_busy",TRUE);
    SetLocalInt(OBJECT_SELF,"wbmg_raged",TRUE);
    if (WBDLiving(target) && GetArea(target)==GetArea(OBJECT_SELF))
    {
        SetFacingPoint(GetPosition(target));
        WBDTell(target,"Blackrock se chvěje hrozivou zuřivostí.");
    }
    PlayAnimation(ANIMATION_FIREFORGET_VICTORY2);
    DelayCommand(1.2,WBMGReleaseRage(target));
}

int WBMGTryDisarm(object target)
{
    if (GetDistanceToObject(target) > 3.4 || !LineOfSightObject(OBJECT_SELF, target))
        return FALSE;

    object weapon = GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, target);
    if (!GetIsObjectValid(weapon) ||
        StringToInt(Get2DAString("baseitems", "WeaponType", GetBaseItemType(weapon))) <= 0)
        return FALSE;

    ClearAllActions(TRUE);
    ActionUseFeat(FEAT_DISARM, target);
    ActionAttack(target);
    return TRUE;
}

void main()
{
    object target=GetLocalObject(OBJECT_SELF,"wbmg_target");
    int kind=GetLocalInt(OBJECT_SELF,"wbmg_kind");
    if (kind==WBMG_BLACKROCK)
    {
        WBMGRage(target);
        return;
    }
    if (!WBDLiving(target) || GetArea(target)!=GetArea(OBJECT_SELF)) return;
    int round=GetLocalInt(OBJECT_SELF,"wbd_round")+1;
    SetLocalInt(OBJECT_SELF,"wbd_round",round);
    if ((kind == WBMG_MITHRIL || kind == WBMG_DAMAGED) &&
        round % 5 == kind && GetHasFeat(FEAT_DISARM) && WBMGTryDisarm(target))
        return;
    if (kind==WBMG_DAMAGED && round%2==0 && GetDistanceToObject(target)<=3.4)
    {
        ClearAllActions(TRUE);
        SetLocalInt(OBJECT_SELF,"wbmg_busy",TRUE);
        PlayAnimation(ANIMATION_FIREFORGET_VICTORY2);
        WBDTell(target,"Poškozenému golemovi se s trhnutím napíná píst.");
        DelayCommand(1.5,WBMGStrike(target));
    }
    if (kind==WBMG_EMERALD && round>=2 && round%3==2 &&
        GetLocalInt(OBJECT_SELF,"wbmg_gates")<2 && GetDistanceToObject(target)<12.0)
    {
        object group=GetLocalObject(OBJECT_SELF,"wbd_controller");
        object destination=WBDTag(GetTag(group)+"_gate");
        if (GetIsObjectValid(destination) && GetDistanceToObject(destination)<3.0)
            destination=WBDTag(GetTag(group)+"_0");
        if (!GetIsObjectValid(destination) || GetArea(destination)!=GetArea(OBJECT_SELF) ||
            GetDistanceToObject(destination)<3.0) return;
        ClearAllActions(TRUE);
        SetLocalInt(OBJECT_SELF,"wbmg_busy",TRUE);
        SetLocalInt(OBJECT_SELF,"wbmg_gates",GetLocalInt(OBJECT_SELF,"wbmg_gates")+1);
        ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,EffectVisualEffect(VFX_DUR_GLOW_GREEN),
                              GetLocation(destination),2.0);
        WBDTell(target,"Smaragdový golem kreslí na podlaze zelenou bránu.");
        DelayCommand(1.8,WBMGGate(target,destination));
    }
}

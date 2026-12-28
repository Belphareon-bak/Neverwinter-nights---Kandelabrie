#include "wbd_core"

void main()
{
    int kind=GetLocalInt(OBJECT_SELF,"wbmg_kind");
    int blackrock=kind==4;
    if (blackrock)
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectHaste()),OBJECT_SELF);
    int scale=GetCreatureSize(OBJECT_SELF);
    int sizeAB=0;
    if (scale==CREATURE_SIZE_TINY) sizeAB=2;
    if (scale==CREATURE_SIZE_SMALL) sizeAB=1;
    if (scale==CREATURE_SIZE_LARGE) sizeAB=-1;
    if (scale==CREATURE_SIZE_HUGE) sizeAB=-2;
    int actual=GetBaseAttackBonus(OBJECT_SELF)+GetAbilityModifier(ABILITY_STRENGTH,OBJECT_SELF)+sizeAB;
    int attack=GetLocalInt(OBJECT_SELF,"wbd_ab")-actual;
    if (attack>0)
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectAttackIncrease(attack)),OBJECT_SELF);
    if (attack<0)
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectAttackDecrease(-attack)),OBJECT_SELF);
    int delta=GetLocalInt(OBJECT_SELF,"wbd_ac")-GetAC(OBJECT_SELF);
    if (delta)
    {
        effect correction=EffectACIncrease(abs(delta),AC_DODGE_BONUS);
        if (delta<0) correction=EffectACDecrease(-delta,AC_DODGE_BONUS);
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(correction),OBJECT_SELF);
    }
    if (GetLocalString(OBJECT_SELF,"wbd_style")=="frost")
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,
            ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_AURA_BLUE_LIGHT)),OBJECT_SELF);
    if (kind==5)
    {
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,
            ExtraordinaryEffect(EffectSpellResistanceIncrease(GetLocalInt(OBJECT_SELF,"wbmg_sr"))),OBJECT_SELF);
        string rank=GetResRef(OBJECT_SELF);
        int fire=DAMAGE_BONUS_1d6;
        if (rank=="wbmg_maugfoot") fire=DAMAGE_BONUS_1d4;
        if (rank=="wbmg_maugham" || rank=="wbmg_maugcap") fire=DAMAGE_BONUS_1d8;
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectDamageIncrease(fire,DAMAGE_TYPE_FIRE)),OBJECT_SELF);
        int edged=GetLocalInt(OBJECT_SELF,"wbmg_edged_imm");
        int blunt=GetLocalInt(OBJECT_SELF,"wbmg_blunt_imm");
        effect armor=EffectLinkEffects(EffectDamageImmunityIncrease(DAMAGE_TYPE_SLASHING,edged),
                                      EffectDamageImmunityIncrease(DAMAGE_TYPE_PIERCING,edged));
        if (blunt) armor=EffectLinkEffects(armor,EffectDamageImmunityIncrease(DAMAGE_TYPE_BLUDGEONING,blunt));
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(armor),OBJECT_SELF);
        if (GetResRef(OBJECT_SELF)=="wbmg_maugcap")
        {
            ExecuteScript("wbmg_cap_arms",OBJECT_SELF);
            DelayCommand(.3,ExecuteScript("wbmg_cap_arms",OBJECT_SELF));
        }
        DelayCommand(.25,ExecuteScript("wbmg_maug_ai",OBJECT_SELF));
    }
    else if (kind)
    {
        int sharp=blackrock ? 75 : 50;
        int blunt=blackrock ? 75 : 25;
        effect armor=EffectLinkEffects(EffectDamageImmunityIncrease(DAMAGE_TYPE_SLASHING,sharp),
                                      EffectDamageImmunityIncrease(DAMAGE_TYPE_PIERCING,sharp));
        armor=EffectLinkEffects(armor,EffectDamageImmunityIncrease(DAMAGE_TYPE_BLUDGEONING,blunt));
        armor=EffectLinkEffects(armor,EffectDamageImmunityDecrease(DAMAGE_TYPE_ACID,25));
        armor=EffectLinkEffects(armor,EffectSpellResistanceIncrease(GetLocalInt(OBJECT_SELF,"wbmg_sr")));
        ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(armor),OBJECT_SELF);

        int speed=GetLocalInt(OBJECT_SELF,"wbmg_speed");
        if (speed)
        {
            effect gait;
            if (speed>0) gait=EffectMovementSpeedIncrease(speed);
            else gait=EffectMovementSpeedDecrease(-speed);
            ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(gait),OBJECT_SELF);
        }
    }
    if (kind) SetBaseAttackBonus(GetLocalInt(OBJECT_SELF,"wbmg_attacks"));
    SetLocalInt(OBJECT_SELF,"wbd_round",0);
}

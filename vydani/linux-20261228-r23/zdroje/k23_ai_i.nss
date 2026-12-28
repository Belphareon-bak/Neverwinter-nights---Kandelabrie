// One decision per action. Never clear a cast, rest, dialogue or lock/trap job.
int ReadyAlly(object a)
{
    return GetIsObjectValid(a) && !GetIsDead(a) && GetArea(a)==GetArea(OBJECT_SELF)
        && GetDistanceToObject(a)<16.0 && !GetIsEnemy(a);
}

int Cast23(int cl, int spell, object who, int meta=0)
{
    if (!GetIsObjectValid(who) || GetSpellUsesLeft(OBJECT_SELF,cl,spell,meta)<=0) return FALSE;
    ClearAllActions(TRUE);
    ActionCastSpellAtObject(spell,who,meta,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,FALSE,cl);
    return TRUE;
}

int Care23(object who,int battle)
{
    if (!ReadyAlly(who) || GetRacialType(who)==RACIAL_TYPE_UNDEAD || GetRacialType(who)==RACIAL_TYPE_CONSTRUCT) return FALSE;
    int missing=GetMaxHitPoints(who)-GetCurrentHitPoints(who);
    if (missing*100<GetMaxHitPoints(who)*(battle ? 40 : 25)) return FALSE;
    if (missing>=45 && (Cast23(2,79,who)||Cast23(2,114,who)||Cast23(2,80,who))) return TRUE;
    return (missing>22 && Cast23(2,31,who)) || (missing>14 && Cast23(2,35,who)) ||
           (missing>8 && Cast23(2,34,who)) || Cast23(2,32,who) || Cast23(2,35,who) ||
           Cast23(2,34,who) || Cast23(2,31,who) || Cast23(2,79,who) || Cast23(2,33,who);
}

int Restore23(object who)
{
    if (!ReadyAlly(who)) return FALSE;
    effect e=GetFirstEffect(who);
    while (GetIsEffectValid(e))
    {
        int kind=GetEffectType(e);
        int spell=-1;
        if (kind==EFFECT_TYPE_PARALYZE) spell=SPELL_REMOVE_PARALYSIS;
        if (kind==EFFECT_TYPE_DISEASE) spell=SPELL_REMOVE_DISEASE;
        if (kind==EFFECT_TYPE_POISON) spell=SPELL_NEUTRALIZE_POISON;
        if (kind==EFFECT_TYPE_NEGATIVELEVEL) spell=SPELL_RESTORATION;
        if (kind==EFFECT_TYPE_ABILITY_DECREASE && GetEffectDurationType(e)==DURATION_TYPE_TEMPORARY)
        {
            if (Cast23(2,SPELL_LESSER_RESTORATION,who)) return TRUE;
            spell=SPELL_RESTORATION;
        }
        if (spell>=0 && (Cast23(2,spell,who) || Cast23(2,SPELL_GREATER_RESTORATION,who))) return TRUE;
        e=GetNextEffect(who);
    }
    return FALSE;
}

// K1 represents a fallen PC by a separate corpse. Cast the real spell so
// the existing death system handles recovery, costs and the rental timer.
int Revive23(object a)
{
    object body=GetLocalObject(a,"ds_corpse");
    if (!GetIsObjectValid(body) || GetLocalObject(body,"ds_player")!=a) body=a;
    if (!GetIsObjectValid(body) || !GetIsDead(body) || GetArea(body)!=GetArea(OBJECT_SELF)
        || GetDistanceToObject(body)>15.0 || GetRacialType(body)==RACIAL_TYPE_UNDEAD ||
        GetRacialType(body)==RACIAL_TYPE_CONSTRUCT) return FALSE;
    if (body==a && !GetIsPC(a) && !GetLocalInt(a,"k1hen_on_ground")) return FALSE;
    return Cast23(2,SPELL_RESURRECTION,body) || Cast23(2,SPELL_RAISE_DEAD,body);
}

int Minister23(object pc,object other,int battle)
{
    if (Restore23(pc) || Restore23(OBJECT_SELF) || Restore23(other)) return TRUE;
    if (Care23(pc,battle) || Care23(OBJECT_SELF,battle) || Care23(other,battle)) return TRUE;
    if (Revive23(pc)) return TRUE;
    object ally=GetFirstFactionMember(pc,FALSE);
    while (GetIsObjectValid(ally))
    {
        if (ally!=pc && ally!=OBJECT_SELF && Revive23(ally)) return TRUE;
        ally=GetNextFactionMember(pc,FALSE);
    }
    if (battle && !GetHasSpellEffect(SPELL_PRAYER) &&
        (Cast23(2,SPELL_PRAYER,OBJECT_SELF,METAMAGIC_EXTEND) || Cast23(2,SPELL_PRAYER,OBJECT_SELF))) return TRUE;
    return FALSE;
}

int Enhance23(int cl,int spell,object who,int ext=TRUE)
{
    if (GetHasSpellEffect(spell,who)) return FALSE;
    object target=who;
    if (spell==542 || spell==545 || spell==546)
    {
        target=GetItemInSlot(spell==546 ? INVENTORY_SLOT_CHEST : INVENTORY_SLOT_RIGHTHAND,who);
        if (!GetIsObjectValid(target) || (spell==542 && GetWeaponRanged(target))) return FALSE;
    }
    string key="k23_try"+IntToString(spell);
    // Cooldowns must expire even after a database restore loses delayed commands.
    int now=1+GetTimeHour()*3600+GetTimeMinute()*60+GetTimeSecond();
    int last=GetLocalInt(target,key);
    if (last>0 && now>=last && now-last<45) return FALSE;
    if ((ext && Cast23(cl,spell,who,METAMAGIC_EXTEND)) || Cast23(cl,spell,who))
    {
        SetLocalInt(target,key,now);
        return TRUE;
    }
    return FALSE;
}

object Mate23(object pc)
{
    object ally=GetFirstFactionMember(pc,FALSE);
    while (GetIsObjectValid(ally))
    {
        if (ally!=pc && ally!=OBJECT_SELF && ReadyAlly(ally) && GetIsPC(ally)) return ally;
        ally=GetNextFactionMember(pc,FALSE);
    }
    ally=GetFirstFactionMember(pc,FALSE);
    while (GetIsObjectValid(ally))
    {
        if (ally!=pc && ally!=OBJECT_SELF && ReadyAlly(ally)) return ally;
        ally=GetNextFactionMember(pc,FALSE);
    }
    return OBJECT_INVALID;
}

int Team23(int cl,int spell,object pc,object other)
{
    if (ReadyAlly(pc) && Enhance23(cl,spell,pc)) return TRUE;
    if (ReadyAlly(other) && Enhance23(cl,spell,other)) return TRUE;
    return Enhance23(cl,spell,OBJECT_SELF);
}

int Support23(int cl,object pc,object other)
{
    if (cl==10)
    {
        if (Team23(cl,542,pc,other) || 
            Team23(cl,9,pc,other) || Team23(cl,545,pc,other) ||
            Team23(cl,78,pc,other) || Team23(cl,13,pc,other) || Team23(cl,49,pc,other) ||
            Team23(cl,102,pc,other) || Enhance23(cl,74,OBJECT_SELF) ||
            Team23(cl,172,pc,other) || Team23(cl,186,pc,other) || Team23(cl,88,pc,other)) return TRUE;
    }
    else if (cl==2)
    {
        if (Enhance23(cl,SPELL_BLESS,OBJECT_SELF) ||
            Team23(cl,SPELL_DEATH_WARD,pc,other) || Team23(cl,SPELL_NEGATIVE_ENERGY_PROTECTION,pc,other) ||
            Team23(cl,SPELL_FREEDOM_OF_MOVEMENT,pc,other) || Team23(cl,SPELL_MAGIC_VESTMENT,pc,other) ||
            Team23(cl,SPELL_GREATER_MAGIC_WEAPON,pc,other) || Team23(cl,SPELL_BULLS_STRENGTH,pc,other) ||
            Team23(cl,SPELL_PROTECTION_FROM_ELEMENTS,pc,other) || Team23(cl,SPELL_ENDURANCE,pc,other) ||
            Enhance23(cl,SPELL_OWLS_WISDOM,OBJECT_SELF) || Team23(cl,SPELL_SPELL_RESISTANCE,pc,other)) return TRUE;
    }
    return Team23(cl,151,pc,other);
}

int Innate23(int spell, object who)
{
    int i;
    for (i=GetSpellAbilityCount(OBJECT_SELF)-1;i>=0;i--)
    {
        if (GetSpellAbilitySpell(OBJECT_SELF,i)==spell && GetSpellAbilityReady(OBJECT_SELF,i))
        {
            ClearAllActions(TRUE);
            ActionCastSpellAtObject(spell,who);
            return TRUE;
        }
    }
    return FALSE;
}
int Strike23(int cl,object enemy)
{
    if (cl==17) return Innate23(107,enemy);
    if (cl==10)
        return Cast23(cl,448,enemy) || Cast23(cl,440,enemy) || Cast23(cl,447,enemy) ||
            Cast23(cl,463,enemy) || Cast23(cl,115,enemy) || Cast23(cl,107,enemy) ||
            Cast23(cl,132,enemy) || Cast23(cl,424,enemy);
    if (cl==2)
        return Cast23(cl,156,enemy) || Cast23(cl,366,enemy) || Cast23(cl,51,enemy) ||
            Cast23(cl,194,enemy) || Cast23(cl,183,enemy) || Cast23(cl,435,enemy) ||
            Cast23(cl,433,enemy) || Cast23(cl,432,enemy) || Cast23(cl,431,enemy);
    return FALSE;
}

void Melee23(object enemy)
{
    if (GetHasFeat(FEAT_EXPERTISE))
    {
        int threat=GetBaseAttackBonus(enemy)+GetAbilityModifier(ABILITY_STRENGTH,enemy)+11;
        int ac=GetAC(OBJECT_SELF)-(GetActionMode(OBJECT_SELF,ACTION_MODE_EXPERTISE) ? 5 : 0);
        int defend=(threat>=ac || GetCurrentHitPoints()*2<GetMaxHitPoints());
        if (GetStringLeft(GetResRef(OBJECT_SELF),7)=="k1tav_f")
        {
            // GetAC does not include the current Expertise mode in NWN:EE.
            // Account for an enchanted weapon and agile opponents.
            int bonus=0;
            object weapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,enemy);
            if (GetIsObjectValid(weapon))
            {
                itemproperty ip=GetFirstItemProperty(weapon);
                while (GetIsItemPropertyValid(ip))
                {
                    int type=GetItemPropertyType(ip);
                    if ((type==ITEM_PROPERTY_ENHANCEMENT_BONUS || type==ITEM_PROPERTY_ATTACK_BONUS)
                        && GetItemPropertyCostTableValue(ip)>bonus) bonus=GetItemPropertyCostTableValue(ip);
                    ip=GetNextItemProperty(weapon);
                }
            }
            int stat=GetAbilityModifier(ABILITY_STRENGTH,enemy);
            if (GetAbilityModifier(ABILITY_DEXTERITY,enemy)>stat) stat=GetAbilityModifier(ABILITY_DEXTERITY,enemy);
            defend=GetBaseAttackBonus(enemy)+stat+bonus+14>=GetAC(OBJECT_SELF)
                || GetCurrentHitPoints()*3<GetMaxHitPoints()*2;
        }
        int strong=GetHasFeat(FEAT_IMPROVED_POWER_ATTACK) ? ACTION_MODE_IMPROVED_POWER_ATTACK : ACTION_MODE_POWER_ATTACK;
        int press=!defend && GetBaseAttackBonus(OBJECT_SELF)+GetAbilityModifier(ABILITY_STRENGTH)+5>=GetAC(enemy);
        if (!press && GetActionMode(OBJECT_SELF,strong)) SetActionMode(OBJECT_SELF,strong,FALSE);
        if (GetActionMode(OBJECT_SELF,ACTION_MODE_EXPERTISE)!=defend) SetActionMode(OBJECT_SELF,ACTION_MODE_EXPERTISE,defend);
        if (press && !GetActionMode(OBJECT_SELF,strong)) SetActionMode(OBJECT_SELF,strong,TRUE);
    }
    int now=1+GetTimeHour()*3600+GetTimeMinute()*60+GetTimeSecond();
    int last=GetLocalInt(OBJECT_SELF,"k23_move");
    if (GetHasFeat(FEAT_KNOCKDOWN) && GetDistanceToObject(enemy)<4.0 && (last<=0 || now<last || now-last>=12))
    {
        int disarm=GetLocalInt(OBJECT_SELF,"k23_next") && GetHasFeat(FEAT_DISARM) && GetIsObjectValid(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,enemy));
        SetLocalInt(OBJECT_SELF,"k23_next",!disarm);
        SetLocalInt(OBJECT_SELF,"k23_move",now);
        ClearAllActions(TRUE);
        ActionUseFeat(disarm ? FEAT_DISARM : FEAT_KNOCKDOWN,enemy);
        ActionAttack(enemy);
    }
    else if (GetCurrentAction()!=ACTION_ATTACKOBJECT) ActionAttack(enemy);
}

int Hostile23(object enemy)
{
    return GetIsObjectValid(enemy) && GetArea(enemy)==GetArea(OBJECT_SELF) &&
        !GetIsDead(enemy) && GetIsEnemy(enemy) && GetObjectSeen(enemy) && GetDistanceToObject(enemy)<25.0;
}
int Think23(int pulse)
{
    object pc=GetMaster();
    if (GetLocalInt(OBJECT_SELF,"k1hen_hold") || GetIsDead(OBJECT_SELF) || !GetCommandable() || GetIsResting()) return TRUE;
    if (!GetIsObjectValid(pc)) return TRUE;
    int act=GetCurrentAction();
    if (act!=ACTION_INVALID && act!=ACTION_ATTACKOBJECT && act!=ACTION_FOLLOW && act!=ACTION_MOVETOPOINT && act!=ACTION_WAIT) return TRUE;
    if (GetLastAssociateCommand()==ASSOCIATE_COMMAND_STANDGROUND) return FALSE;
    object enemy=GetAttackTarget(pc);
    if (!Hostile23(enemy)) enemy=GetAttackTarget();
    if (!Hostile23(enemy)) enemy=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1,CREATURE_TYPE_IS_ALIVE,TRUE,CREATURE_TYPE_PERCEPTION,PERCEPTION_SEEN);
    int battle=Hostile23(enemy);
    if (!battle && !pulse) return TRUE;
    int cl=GetClassByPosition(1);
    object other;
    if (cl==2 || cl==10 || cl==17) other=Mate23(pc);
    if (cl==2 && Minister23(pc,other,battle)) return TRUE;
    if (battle)
    {
        // Open against heavily armoured opponents with a touch attack.
        if (cl==2 && GetAC(enemy)>GetBaseAttackBonus(OBJECT_SELF)+14 &&
            GetLocalObject(OBJECT_SELF,"k23_light")!=enemy && Cast23(2,156,enemy))
        {
            SetLocalObject(OBJECT_SELF,"k23_light",enemy);
            return TRUE;
        }
        if (cl==2 && GetLevelByClass(CLASS_TYPE_FIGHTER)>0 && GetDistanceToObject(enemy)<3.5)
            Melee23(enemy);
        else if (!Strike23(cl,enemy)) Melee23(enemy);
        return TRUE;
    }
    if (GetIsInCombat() || GetIsInCombat(pc) || GetArea(pc)!=GetArea(OBJECT_SELF) || GetDistanceToObject(pc)>10.0) return FALSE;
    if (cl==2 || cl==10) return Support23(cl,pc,other);
    if (cl==17)
    {
        if (!GetHasSpellEffect(9,pc) && Innate23(9,pc)) return TRUE;
        if (ReadyAlly(other) && !GetHasSpellEffect(9,other) && Innate23(9,other)) return TRUE;
        if (!GetHasSpellEffect(9) && Innate23(9,OBJECT_SELF)) return TRUE;
        if (!GetHasSpellEffect(151,pc) && Innate23(151,pc)) return TRUE;
        if (ReadyAlly(other) && !GetHasSpellEffect(151,other) && Innate23(151,other)) return TRUE;
        if (!GetHasSpellEffect(151) && Innate23(151,OBJECT_SELF)) return TRUE;
    }
    return FALSE;
}

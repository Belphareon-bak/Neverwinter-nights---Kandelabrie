#include "hvd_core"

float HVD_Dot(vector a, vector b)
{
    return a.x * b.x + a.y * b.y;
}

float HVD_Distance(vector a, vector b)
{
    vector delta = a - b;
    return sqrt(HVD_Dot(delta, delta));
}

float HVD_LineDistance(vector p, vector a, vector b)
{
    vector span = b - a;
    float length = HVD_Dot(span, span);
    if (length < 0.01) return HVD_Distance(p, a);
    float along = HVD_Dot(p - a, span) / length;
    if (along < 0.0) along = 0.0;
    if (along > 1.0) along = 1.0;
    return HVD_Distance(p, a + along * span);
}

int HVD_Covered(object area, vector origin, vector target)
{
    object slab = GetFirstObjectInArea(area);
    while (GetIsObjectValid(slab))
    {
        if (GetLocalInt(slab, "cover"))
        {
            vector point = GetPosition(slab);
            if (HVD_Distance(point, target) < 4.2 && HVD_LineDistance(point, origin, target) < 1.5 &&
                HVD_Dot(point - origin, target - point) > 0.0) return TRUE;
        }
        slab = GetNextObjectInArea(area);
    }
    return FALSE;
}

void HVD_Spark(object area, vector at, int effectId, float size = 1.0)
{
    location surface = Location(area, at, 0.0);
    float height = GetGroundHeight(surface);
    if (height > -5.9) at.z = height + 0.05;
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(effectId, FALSE, size), Location(area, at, 0.0));
}

void HVD_MarkLine(object area, vector start, vector end, int effectId)
{
    int step;
    int count = FloatToInt(HVD_Distance(start, end) / 3.0) + 1;
    if (count > 16) count = 16;
    for (step = 0; step <= count; ++step)
        HVD_Spark(area, start + (IntToFloat(step) / IntToFloat(count)) * (end - start), effectId, 0.7);
}

void HVD_MarkRing(object area, vector center, float radius, int visual)
{
    int index;
    for (index = 0; index < 8; ++index)
    {
        float angle = IntToFloat(index) * 0.785398;
        HVD_Spark(area, center + Vector(cos(angle) * radius, sin(angle) * radius, 0.0), visual, 0.65);
    }
}

int HVD_SafeStep(object player, vector center, float metres, int pull)
{
    vector start = GetPosition(player);
    vector delta = start - center;
    delta.z = 0.0;
    if (HVD_Dot(delta, delta) < 0.1) return FALSE;
    if (pull && HVD_Dot(delta, delta) < metres * metres) return FALSE;
    float direction = metres;
    if (pull) direction = -metres;
    vector end = start + direction * VectorNormalize(delta);
    object area = GetArea(player);
    location destination = Location(area, end, GetFacing(player));
    float height = GetGroundHeight(destination);
    if (abs(FloatToInt(10.0 * (height - start.z))) > 9) return FALSE;
    int material = GetSurfaceMaterial(destination);
    location halfway = Location(area, start + 0.5 * (end - start), 0.0);
    if (Get2DAString("surfacemat", "Walk", material) != "1" ||
        Get2DAString("surfacemat", "Walk", GetSurfaceMaterial(halfway)) != "1") return FALSE;
    if (!LineOfSightVector(start + Vector(0.0, 0.0, 1.0), end + Vector(0.0, 0.0, 1.0))) return FALSE;
    end.z = height;
    AssignCommand(player, JumpToLocation(Location(area, end, GetFacing(player))));
    return TRUE;
}

void HVD_Strike(object target, object source, int amount, int damageType, int dc = 29, int push = 0)
{
    int save = ReflexSave(target, dc, SAVING_THROW_TYPE_NONE, source);
    if (save) amount /= 2;
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(amount, damageType), target);
    if (push && !save && !GetIsDead(target))
        HVD_SafeStep(target, GetPosition(source), 1.8, FALSE);
}

void HVD_ThrowBolt(object source, object target)
{
    if (!GetIsObjectValid(source) || GetIsDead(source) || !HVD_PlayerIn(target, GetArea(source)) ||
        GetDistanceBetween(source, target) > 24.0 || !LineOfSightObject(source, target)) return;

    effect bolt = EffectBeam(VFX_BEAM_LIGHTNING, source, BODY_NODE_HAND);
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, bolt, target, 1.0);
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_LIGHTNING_S), target);
    int elite = GetLocalInt(source, "elite");
    int hard = GetLocalInt(source, "hvd_hard");
    HVD_Strike(target, source, d10((elite ? 8 : 6) + 2 * hard), DAMAGE_TYPE_ELECTRICAL,
                (elite ? 38 : 33) + 3 * hard);
}

void HVD_HitLine(object source, vector start, vector end, float width, int amount, int damageType)
{
    if (!GetIsObjectValid(source) || GetIsDead(source) || GetLocalInt(source, "hvd_yield")) return;
    object area = GetArea(source);
    HVD_MarkLine(area, start, end, VFX_IMP_PULSE_COLD);
    object player = GetFirstPC();
    while (GetIsObjectValid(player))
    {
        vector position = GetPosition(player);
        if (HVD_PlayerIn(player, area) && HVD_LineDistance(position, start, end) < width &&
            !HVD_Covered(area, start, position))
            HVD_Strike(player, source, amount, damageType, 35 + 4 * GetLocalInt(source, "hvd_hard"));
        player = GetNextPC();
    }
}

void HVD_Whirlwind(object source)
{
    if (!GetIsObjectValid(source) || GetIsDead(source)) return;
    int dc = GetLocalInt(source, "whirlwind_dc");
    int dice = GetLocalInt(source, "whirlwind_dice");
    if (!dc || !dice) return;
    int role = GetLocalInt(source, "role");
    int hard = GetLocalInt(source, "hvd_hard");
    float fall = 6.0;
    if (hard && (role == 4 || GetLocalInt(source, "elite"))) fall = 9.0;
    if (!hard && role == 1)
    {
        fall = GetLocalInt(source, "elite") ? 4.0 : 3.0;
        effect exposed = ExtraordinaryEffect(EffectACDecrease(5));
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, exposed, source, 6.0);
    }

    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_PULSE_WIND), source);
    location center = GetLocation(source);
    effect damage = EffectDamage(d3(dice), DAMAGE_TYPE_SLASHING);
    object target = GetFirstObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_LARGE, center, TRUE, OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(target))
    {
        if (!GetIsDead(target) && !GetIsDM(target) && GetIsEnemy(target, source) &&
            !ReflexSave(target, dc, SAVING_THROW_TYPE_NONE, source))
        {
            ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectKnockdown(), target, fall);
            DelayCommand(0.01, ApplyEffectToObject(DURATION_TYPE_INSTANT, damage, target));
        }
        target = GetNextObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_LARGE, center, TRUE, OBJECT_TYPE_CREATURE);
    }
}

int HVD_WindAlly(object source, object ally)
{
    int role = GetLocalInt(ally, "role");
    return role >= 1 && role <= 4 && !GetIsDead(ally) &&
           GetLocalString(ally, "hvd_group") == GetLocalString(source, "hvd_group") &&
           GetIsFriend(ally, source);
}

void HVD_RemoveWindWard(object ally)
{
    effect ward = GetFirstEffect(ally);
    while (GetIsEffectValid(ward))
    {
        if (GetEffectTag(ward) == "hvd_wind_ward")
        {
            RemoveEffect(ally, ward);
            return;
        }
        ward = GetNextEffect(ally);
    }
}

void HVD_FrostAura(object source)
{
    location center = GetLocation(source);
    int dice = 5 + GetLocalInt(source, "elite") + 2 * GetLocalInt(source, "hvd_hard");
    object target = GetFirstObjectInShape(SHAPE_SPHERE, 4.0, center, TRUE, OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(target))
    {
        if (!GetIsDead(target) && !GetIsDM(target) && GetIsEnemy(target, source))
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(d6(dice), DAMAGE_TYPE_COLD), target);
        target = GetNextObjectInShape(SHAPE_SPHERE, 4.0, center, TRUE, OBJECT_TYPE_CREATURE);
    }
}

void HVD_WindAura(object source)
{
    effect ward = EffectAttackIncrease(3);
    ward = EffectLinkEffects(ward, EffectDamageImmunityIncrease(DAMAGE_TYPE_BLUDGEONING, 30));
    ward = EffectLinkEffects(ward, EffectDamageImmunityIncrease(DAMAGE_TYPE_PIERCING, 30));
    ward = EffectLinkEffects(ward, EffectDamageImmunityIncrease(DAMAGE_TYPE_SLASHING, 30));
    ward = TagEffect(ExtraordinaryEffect(ward), "hvd_wind_ward");

    location center = GetLocation(source);
    object ally = GetFirstObjectInShape(SHAPE_SPHERE, 7.0, center, TRUE, OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(ally))
    {
        if (ally != source && HVD_WindAlly(source, ally))
        {
            HVD_RemoveWindWard(ally);
            ApplyEffectToObject(DURATION_TYPE_TEMPORARY, ward, ally, 6.3);
        }
        ally = GetNextObjectInShape(SHAPE_SPHERE, 7.0, center, TRUE, OBJECT_TYPE_CREATURE);
    }
}

void HVD_PulseAura(object source)
{
    if (!GetIsObjectValid(source) || GetIsDead(source)) return;
    if (HVD_AreaCount(GetArea(source)))
    {
        if (GetLocalInt(source, "role") == 2) HVD_FrostAura(source);
        else HVD_WindAura(source);
    }
    DelayCommand(RoundsToSeconds(1), HVD_PulseAura(source));
}

object HVD_WoundedAlly(object source, float range, int threshold)
{
    location center = GetLocation(source);
    object ally = GetFirstObjectInShape(SHAPE_SPHERE, range, center, TRUE, OBJECT_TYPE_CREATURE);
    object worst = OBJECT_INVALID;
    while (GetIsObjectValid(ally))
    {
        if (HVD_WindAlly(source, ally))
        {
            int vitality = 100 * GetCurrentHitPoints(ally) / GetMaxHitPoints(ally);
            if (vitality < threshold)
            {
                worst = ally;
                threshold = vitality;
            }
        }
        ally = GetNextObjectInShape(SHAPE_SPHERE, range, center, TRUE, OBJECT_TYPE_CREATURE);
    }
    return worst;
}

void HVD_VirPull(object source, vector center)
{
    if (!GetIsObjectValid(source) || GetIsDead(source)) return;
    object area = GetArea(source);
    HVD_MarkRing(area, center, 7.0, VFX_IMP_SONIC);
    object player = GetFirstPC();
    while (GetIsObjectValid(player))
    {
        vector position = GetPosition(player);
        float distance = HVD_Distance(position, center);
        if (HVD_PlayerIn(player, area) && distance > 2.4 && distance < 9.0 &&
            !HVD_Covered(area, center, position) && !ReflexSave(player, 31, SAVING_THROW_TYPE_NONE, source))
            HVD_SafeStep(player, center, 2.0, TRUE);
        player = GetNextPC();
    }
}

const int HVD_VIR_STORM_USES = 3;

void HVD_VirStorm(object source)
{
    if (!GetIsObjectValid(source) || GetIsDead(source)) return;
    int cast = GetLocalInt(source, "hvd_storm_cast");
    if (cast >= HVD_VIR_STORM_USES) return;
    SetLocalInt(source, "hvd_storm_cast", cast + 1);
    SetLocalInt(source, "hvd_storm_recover", TRUE);
    DelayCommand(8.0, DeleteLocalInt(source, "hvd_storm_recover"));
    AssignCommand(source, ClearAllActions());
    AssignCommand(source, ActionCastSpellAtLocation(SPELL_STORM_OF_VENGEANCE, GetLocation(source),
                                                   METAMAGIC_ANY, TRUE, PROJECTILE_PATH_TYPE_DEFAULT, TRUE));
}

void HVD_Cooldown(object mob, float seconds, float windup = 3.1)
{
    SetLocalInt(mob, "hvd_cast", TRUE);
    SetLocalInt(mob, "hvd_aim", TRUE);
    DelayCommand(windup, DeleteLocalInt(mob, "hvd_aim"));
    DelayCommand(seconds, DeleteLocalInt(mob, "hvd_cast"));
}

void HVD_NatureBalance(object source)
{
    if (!GetIsObjectValid(source) || GetIsDead(source)) return;
    int casterLevel = GetLocalInt(source, "nature_caster_level");
    int dc = 18 + GetAbilityModifier(ABILITY_CHARISMA, source);
    location center = GetLocation(source);
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_NATURES_BALANCE), center);
    object target = GetFirstObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_LARGE, center, FALSE, OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(target))
    {
        if (!GetIsDead(target) && !GetIsDM(target))
        {
            if (GetIsFriend(target, source))
            {
                SignalEvent(target, EventSpellCastAt(source, SPELL_NATURES_BALANCE, FALSE));
                ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(d8(3) + casterLevel), target);
                ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_HEALING_L), target);
            }
            else if (GetIsEnemy(target, source))
            {
                SignalEvent(target, EventSpellCastAt(source, SPELL_NATURES_BALANCE));
                if (!WillSave(target, dc, SAVING_THROW_TYPE_SPELL, source))
                {
                    effect breach = EffectLinkEffects(EffectSpellResistanceDecrease(d4(casterLevel / 5)),
                                                       EffectVisualEffect(VFX_DUR_CESSATE_NEGATIVE));
                    breach = SetEffectCasterLevel(SetEffectSpellId(breach, SPELL_NATURES_BALANCE), casterLevel);
                    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, breach, target, RoundsToSeconds(casterLevel / 3));
                    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_BREACH), target);
                }
            }
        }
        target = GetNextObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_LARGE, center, FALSE, OBJECT_TYPE_CREATURE);
    }
}

int HVD_SpinnerCast(object mob, float distance)
{
    int spell = -1;
    object healTarget = OBJECT_INVALID;
    if (!GetLocalInt(mob, "hvd_mantle_cast"))
    {
        SetLocalInt(mob, "hvd_mantle_cast", TRUE);
        spell = SPELL_SPELL_MANTLE;
    }
    else
    {
        if (!GetLocalInt(mob, "hvd_heal_cast")) healTarget = HVD_WoundedAlly(mob, 7.0, 45);
        if (GetIsObjectValid(healTarget))
        {
            SetLocalInt(mob, "hvd_heal_cast", TRUE);
            spell = SPELL_MASS_HEAL;
        }
        else if (!GetLocalInt(mob, "hvd_balance_cast") &&
                 (distance <= RADIUS_SIZE_LARGE || GetIsObjectValid(HVD_WoundedAlly(mob, RADIUS_SIZE_LARGE, 80))))
        {
            SetLocalInt(mob, "hvd_balance_cast", TRUE);
            spell = SPELL_NATURES_BALANCE;
        }
    }
    if (spell < 0) return FALSE;

    HVD_Cooldown(mob, 7.0, 3.4);
    AssignCommand(mob, ClearAllActions());
    if (spell == SPELL_MASS_HEAL)
        AssignCommand(mob, ActionCastSpellAtLocation(spell, GetLocation(healTarget), METAMAGIC_ANY,
                                                     FALSE, PROJECTILE_PATH_TYPE_DEFAULT, TRUE));
    else if (spell == SPELL_NATURES_BALANCE)
    {
        // The creature ability list caps caster level at 15 in the game.
        AssignCommand(mob, ActionPlayAnimation(ANIMATION_LOOPING_CONJURE1, 1.0, 2.5));
        DelayCommand(2.5, HVD_NatureBalance(mob));
    }
    else AssignCommand(mob, ActionCastSpellAtObject(spell, mob));
    return TRUE;
}

void HVD_ReleasePush(object area, int reservation)
{
    if (GetLocalInt(area, "hvd_push") == reservation) DeleteLocalInt(area, "hvd_push");
}

void HVD_ReservePush(object area, float duration)
{
    int reservation = GetLocalInt(area, "hvd_push_count") + 1;
    SetLocalInt(area, "hvd_push_count", reservation);
    SetLocalInt(area, "hvd_push", reservation);
    AssignCommand(area, DelayCommand(duration, HVD_ReleasePush(area, reservation)));
}

void HVD_NormalAttack(object mob, object target)
{
    object current = GetAttackTarget(mob);
    if (GetCurrentAction(mob) == ACTION_ATTACKOBJECT &&
        (!GetIsObjectValid(current) || current == target)) return;
    AssignCommand(mob, ClearAllActions());
    AssignCommand(mob, ActionAttack(target));
}

void HVD_MobThink(object mob);

void HVD_StopPursuit(object mob)
{
    int current = GetCurrentAction(mob);
    if (current == ACTION_ATTACKOBJECT || current == ACTION_MOVETOPOINT)
        AssignCommand(mob, ClearAllActions());
    DeleteLocalObject(mob, "hvd_pursuit");
    DeleteLocalLocation(mob, "hvd_pursuit_goal");
}

void HVD_RefreshPursuit(object mob)
{
    if (GetIsDead(mob)) return;
    int role = GetLocalInt(mob, "role");
    object target = GetLocalObject(mob, "hvd_pursuit");
    if (!HVD_PlayerIn(target, GetArea(mob)) || (role == 7 &&
        HVD_GuardState() != HVD_GUARD_DUEL && HVD_GuardState() != HVD_GUARD_COMBAT))
    {
        HVD_StopPursuit(mob);
        DeleteLocalInt(mob, "hvd_pursuit_running");
        return;
    }

    float reach = role == 2 || role == 6 ? 21.0 : role == 9 ? 15.0 : RADIUS_SIZE_LARGE;
    if (!GetLocalInt(mob, "hvd_aim") && !GetLocalInt(mob, "hvd_change_weapon") &&
        GetCurrentAction(mob) != ACTION_CASTSPELL)
    {
        if (!LineOfSightObject(mob, target) || GetDistanceBetween(mob, target) > reach)
        {
            location goal = GetLocation(target);
            location previous = GetLocalLocation(mob, "hvd_pursuit_goal");
            if (GetCurrentAction(mob) != ACTION_MOVETOPOINT || GetAreaFromLocation(previous) != GetArea(target) ||
                HVD_Distance(GetPositionFromLocation(previous), GetPositionFromLocation(goal)) >= 2.0)
            {
                SetLocalLocation(mob, "hvd_pursuit_goal", goal);
                AssignCommand(mob, ClearAllActions());
                AssignCommand(mob, ActionMoveToObject(target, TRUE, 2.5));
            }
        }
        else if (role != 7) HVD_MobThink(mob);
    }
    DelayCommand(1.2, HVD_RefreshPursuit(mob));
}

object HVD_PursuePlayer(object mob)
{
    object area = GetArea(mob);
    object target = GetLocalObject(mob, "hvd_pursuit");
    if (!HVD_PlayerIn(target, area))
    {
        int role = GetLocalInt(mob, "role");
        target = HVD_NearPlayer(mob, role == 7 ? 40.0 : 28.0, role == 6);
        if (!GetIsObjectValid(target)) return OBJECT_INVALID;
        SetLocalObject(mob, "hvd_pursuit", target);
    }
    if (!GetLocalInt(mob, "hvd_pursuit_running"))
    {
        SetLocalInt(mob, "hvd_pursuit_running", TRUE);
        DelayCommand(0.01, HVD_RefreshPursuit(mob));
    }
    if (!LineOfSightObject(mob, target)) return OBJECT_INVALID;
    return target;
}

void HVD_ChangeThrowerWeapon(object mob, object dart, object target, int ready)
{
    SetLocalInt(mob, "hvd_change_weapon", TRUE);
    DelayCommand(1.0, DeleteLocalInt(mob, "hvd_change_weapon"));
    AssignCommand(mob, ClearAllActions());
    if (ready) AssignCommand(mob, ActionEquipItem(dart, INVENTORY_SLOT_RIGHTHAND));
    else AssignCommand(mob, ActionUnequipItem(dart));
    AssignCommand(mob, ActionAttack(target));
}

void HVD_ThrowerAttack(object mob, object target, float distance)
{
    if (GetLocalInt(mob, "hvd_change_weapon")) return;
    object held = GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, mob);
    if (distance <= 4.0)
    {
        if (GetResRef(held) == "hvd_winddart")
            HVD_ChangeThrowerWeapon(mob, held, target, FALSE);
        else HVD_NormalAttack(mob, target);
        return;
    }

    object dart = GetItemPossessedBy(mob, "hvd_winddart");
    if (!GetIsObjectValid(dart))
    {
        dart = CreateItemOnObject("hvd_winddart", mob, 50);
        if (!GetIsObjectValid(dart)) return;
        SetDroppableFlag(dart, FALSE);
    }
    else if (GetItemStackSize(dart) < 10) SetItemStackSize(dart, 50);

    if (dart != held)
        HVD_ChangeThrowerWeapon(mob, dart, target, TRUE);
    else HVD_NormalAttack(mob, target);
}

const int HVD_EPIC_WARDING = 695;

void HVD_LightMantle(object source)
{
    effect mantle = EffectLinkEffects(EffectSpellLevelAbsorption(9, 10), EffectVisualEffect(VFX_DUR_SPELLTURNING));
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, SetEffectSpellId(mantle, SPELL_LESSER_SPELL_MANTLE),
                        source, RoundsToSeconds(4));
}

int HVD_PrepareLightSpell(object source, int spell)
{
    int circle;
    int index;
    for (circle = 0; circle <= 9; ++circle)
    {
        for (index = 0; index < GetMemorizedSpellCountByLevel(source, CLASS_TYPE_WIZARD, circle); ++index)
        {
            if (GetMemorizedSpellId(source, CLASS_TYPE_WIZARD, circle, index) == spell)
            {
                SetMemorizedSpellReady(source, CLASS_TYPE_WIZARD, circle, index, TRUE);
                return GetMemorizedSpellMetaMagic(source, CLASS_TYPE_WIZARD, circle, index);
            }
        }
    }
    for (index = 0; index < GetSpellAbilityCount(source); ++index)
    {
        if (GetSpellAbilitySpell(source, index) != spell) continue;
        SetSpellAbilityReady(source, index);
        return METAMAGIC_ANY;
    }
    return -1;
}

void HVD_LightCast(object source, object target, int spell, int metamagic, int instant = FALSE)
{
    int casterClass = metamagic == METAMAGIC_ANY ? -1 : CLASS_TYPE_WIZARD;
    if (spell == SPELL_EPIC_HELLBALL || spell == SPELL_SUNBURST ||
        spell == SPELL_ISAACS_GREATER_MISSILE_STORM || spell == SPELL_PRISMATIC_SPRAY || spell == SPELL_FIREBRAND)
        AssignCommand(source, ActionCastSpellAtLocation(spell, GetLocation(target), metamagic, FALSE,
            PROJECTILE_PATH_TYPE_DEFAULT, instant, casterClass));
    else
        AssignCommand(source, ActionCastSpellAtObject(spell, spell == HVD_EPIC_WARDING ? source : target,
            metamagic, FALSE, 0,
            PROJECTILE_PATH_TYPE_DEFAULT, instant, casterClass));
}

int HVD_LightNeedsBreach(object target)
{
    if (GetHasSpellEffect(SPELL_SPELL_MANTLE, target) ||
        GetHasSpellEffect(SPELL_GREATER_SPELL_MANTLE, target) ||
        GetHasSpellEffect(SPELL_LESSER_SPELL_MANTLE, target) ||
        GetHasSpellEffect(SPELL_GLOBE_OF_INVULNERABILITY, target)) return TRUE;

    effect shield = GetFirstEffect(target);
    while (GetIsEffectValid(shield))
    {
        int type = GetEffectType(shield);
        if (type == EFFECT_TYPE_SPELL_RESISTANCE_INCREASE || type == EFFECT_TYPE_SPELL_IMMUNITY) return TRUE;
        shield = GetNextEffect(target);
    }
    return FALSE;
}

int HVD_LightSpell(int casts, object source, object target)
{
    switch (casts)
    {
        case 0: return HVD_EPIC_WARDING;
        case 1: return SPELL_MORDENKAINENS_DISJUNCTION;
        case 2: return SPELL_EPIC_RUIN;
        case 3: return SPELL_EPIC_HELLBALL;
    }
    switch ((casts - 4) % 5)
    {
        case 0: return SPELL_SUNBURST;
        case 1: return SPELL_ISAACS_GREATER_MISSILE_STORM;
        case 2: return SPELL_CHAIN_LIGHTNING;
        case 3:
            if (HVD_LightNeedsBreach(target)) return SPELL_GREATER_SPELL_BREACH;
            if (GetDistanceBetween(source, target) <= 8.0) return SPELL_PRISMATIC_SPRAY;
            return SPELL_CHAIN_LIGHTNING;
    }
    return SPELL_FIREBRAND;
}

void HVD_LightThink(object source, object target)
{
    if (GetLocalInt(source, "hvd_cast") || GetCurrentAction(source) == ACTION_CASTSPELL) return;
    int casts = GetLocalInt(source, "hvd_light_casts");
    int spell = HVD_LightSpell(casts, source, target);
    int metamagic = HVD_PrepareLightSpell(source, spell);
    if (metamagic < 0)
    {
        // Earlier blueprints had a second unmodified Missile Storm in the rotation.
        spell = SPELL_ISAACS_GREATER_MISSILE_STORM;
        metamagic = HVD_PrepareLightSpell(source, spell);
        if (metamagic < 0)
        {
            SetLocalInt(source, "hvd_light_casts", casts + 1);
            HVD_NormalAttack(source, target);
            return;
        }
    }
    if (!casts) HVD_LightMantle(source);
    else if (GetLocalInt(source, "hvd_hard") && !GetLocalInt(source, "hvd_light_last_mantle") &&
             100 * GetCurrentHitPoints(source) <= 35 * GetMaxHitPoints(source))
    {
        SetLocalInt(source, "hvd_light_last_mantle", TRUE);
        HVD_LightMantle(source);
    }
    SetLocalInt(source, "hvd_light_casts", casts + 1);
    AssignCommand(source, ClearAllActions());
    // Pursuit must leave the casting queue alone through the longest cast animation.
    HVD_Cooldown(source, 7.0, 6.0);
    if (spell == SPELL_EPIC_HELLBALL || spell == SPELL_SUNBURST)
        HVD_MarkRing(GetArea(source), GetPosition(target), RADIUS_SIZE_HUGE, VFX_IMP_PULSE_COLD);
    HVD_LightCast(source, target, spell, metamagic);
}

void HVD_StudyGuardThink(object mob, object target, float distance)
{
    if (GetLocalInt(mob, "hvd_aim") || GetCurrentAction(mob) == ACTION_CASTSPELL) return;
    int casts = GetLocalInt(mob, "hvd_study_casts");
    if (distance <= 15.0 && casts < 3 && !GetLocalInt(mob, "hvd_cast"))
    {
        int spell = SPELL_CHAIN_LIGHTNING;
        if (casts == 1) spell = SPELL_BIGBYS_CLENCHED_FIST;
        if (casts == 2) spell = SPELL_GREATER_SPELL_BREACH;
        SetLocalInt(mob, "hvd_study_casts", casts + 1);
        AssignCommand(mob, ClearAllActions());
        HVD_Cooldown(mob, 12.0, 6.0);
        HVD_LightCast(mob, target, spell, METAMAGIC_ANY);
        return;
    }
    HVD_NormalAttack(mob, target);
}

void HVD_SpearPrayer(object mob)
{
    SetLocalInt(mob, "hvd_spear_prayed", TRUE);
    effect blessing = EffectLinkEffects(EffectAttackIncrease(3), EffectSavingThrowIncrease(SAVING_THROW_ALL, 3));
    blessing = EffectLinkEffects(blessing, EffectDamageIncrease(DAMAGE_BONUS_3, DAMAGE_TYPE_SLASHING));
    blessing = EffectLinkEffects(blessing, EffectSkillIncrease(SKILL_ALL_SKILLS, 3));
    blessing = EffectLinkEffects(blessing, EffectVisualEffect(VFX_DUR_CESSATE_POSITIVE));
    effect bane = EffectLinkEffects(EffectAttackDecrease(3), EffectSavingThrowDecrease(SAVING_THROW_ALL, 3));
    bane = EffectLinkEffects(bane, EffectDamageDecrease(3, DAMAGE_TYPE_SLASHING));
    bane = EffectLinkEffects(bane, EffectSkillDecrease(SKILL_ALL_SKILLS, 3));
    bane = EffectLinkEffects(bane, EffectVisualEffect(VFX_DUR_CESSATE_NEGATIVE));

    int level = GetHitDice(mob);
    float duration = RoundsToSeconds(level);
    blessing = SetEffectCasterLevel(SetEffectSpellId(blessing, SPELL_PRAYER), level);
    bane = SetEffectCasterLevel(SetEffectSpellId(bane, SPELL_PRAYER), level);
    location center = GetLocation(mob);
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_LOS_HOLY_30), center);
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, blessing, mob, duration);
    object target = GetFirstObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_COLOSSAL, center, FALSE, OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(target))
    {
        if (target != mob && !GetIsDead(target))
        {
            if (GetIsFriend(target, mob))
                ApplyEffectToObject(DURATION_TYPE_TEMPORARY, blessing, target, duration);
            else if (GetIsEnemy(target, mob) && !ResistSpell(mob, target))
                ApplyEffectToObject(DURATION_TYPE_TEMPORARY, bane, target, duration);
        }
        target = GetNextObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_COLOSSAL, center, FALSE, OBJECT_TYPE_CREATURE);
    }
}

void HVD_SpearMelee(object mob, object target)
{
    if (GetCurrentAction(mob) == ACTION_ATTACKOBJECT && GetAttackTarget(mob) == target &&
        GetDistanceBetween(mob, target) < 3.0 && !GetLocalInt(mob, "hvd_spear_recovery"))
    {
        int disarm = !GetLocalInt(mob, "hvd_spear_next_knockdown") &&
                     GetIsObjectValid(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND, target));
        SetLocalInt(mob, "hvd_spear_next_knockdown", disarm);
        SetLocalInt(mob, "hvd_spear_recovery", TRUE);
        // A combat feat targets the next strike in the existing NWN attack.
        AssignCommand(mob, ActionUseFeat(disarm ? FEAT_IMPROVED_DISARM : FEAT_IMPROVED_KNOCKDOWN, OBJECT_INVALID));
        DelayCommand(15.0, DeleteLocalInt(mob, "hvd_spear_recovery"));
    }
    HVD_NormalAttack(mob, target);
}

void HVD_SpearLine(object mob, vector start, vector aimed)
{
    if (GetLocalInt(mob, "hvd_spear_line")) return;
    vector direction = aimed - start;
    direction.z = 0.0;
    if (HVD_Dot(direction, direction) < 0.01) return;
    direction = VectorNormalize(direction);
    vector end = start + 10.0 * direction;
    vector edge = 1.8 * Vector(-direction.y, direction.x, 0.0);
    SetLocalInt(mob, "hvd_spear_line", TRUE);
    DelayCommand(8.5, DeleteLocalInt(mob, "hvd_spear_line"));
    HVD_MarkLine(GetArea(mob), start + edge, end + edge, VFX_IMP_SONIC);
    HVD_MarkLine(GetArea(mob), start - edge, end - edge, VFX_IMP_SONIC);
    int damage = GetLocalInt(mob, "hvd_hard") ? 76 : 54;
    DelayCommand(3.4, HVD_HitLine(mob, start, end, 1.8, damage, DAMAGE_TYPE_PIERCING));
}

void HVD_MobThink(object mob)
{
    int role = GetLocalInt(mob, "role");
    if (!role || role == 7 || GetIsDead(mob)) return;
    object area = GetArea(mob);
    object target = HVD_PursuePlayer(mob);
    if (!GetIsObjectValid(target)) return;
    vector start = GetPosition(mob);
    vector aimed = GetPosition(target);
    float distance = HVD_Distance(start, aimed);
    if (role == 5)
    {
        if (distance <= RADIUS_SIZE_COLOSSAL && !GetLocalInt(mob, "hvd_spear_prayed")) HVD_SpearPrayer(mob);
        if (distance < 9.5) HVD_SpearLine(mob, start, aimed);
        HVD_SpearMelee(mob, target);
        return;
    }
    if (role == 6)
    {
        if (distance <= 21.0) HVD_LightThink(mob, target);
        return;
    }
    if (role == 9)
    {
        HVD_StudyGuardThink(mob, target, distance);
        return;
    }
    if (role == 2)
    {
        HVD_ThrowerAttack(mob, target, distance);
        if (!GetLocalInt(mob, "hvd_cast") && distance > 4.0 && distance < 24.0)
        {
            HVD_Cooldown(mob, 7.5, 1.2);
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_SONIC), mob);
            DelayCommand(1.1, HVD_ThrowBolt(mob, target));
        }
        return;
    }
    if (GetLocalInt(mob, "hvd_cast"))
    {
        if (!GetLocalInt(mob, "hvd_aim")) HVD_NormalAttack(mob, target);
        return;
    }
    if (role == 3 && HVD_SpinnerCast(mob, distance)) return;
    if (role == 1 && distance < RADIUS_SIZE_LARGE && !GetLocalInt(area, "hvd_push"))
    {
        float windup = GetLocalInt(mob, "hvd_hard") ? 2.1 : 3.0;
        AssignCommand(mob, ClearAllActions());
        HVD_Cooldown(mob, 10.0, windup + 0.1);
        HVD_ReservePush(area, 13.0);
        HVD_MarkRing(area, start, RADIUS_SIZE_LARGE, VFX_IMP_SONIC);
        DelayCommand(windup, HVD_Whirlwind(mob));
        return;
    }
    if (role == 4 && distance < 17.0 && GetLocalInt(mob, "hvd_storm_cast") < HVD_VIR_STORM_USES)
    {
        if (GetLocalInt(mob, "hvd_storm_recover"))
        {
            HVD_NormalAttack(mob, target);
            return;
        }
        AssignCommand(mob, ClearAllActions());
        HVD_Cooldown(mob, 5.0, 3.3);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_PULSE_WIND), mob);
        DelayCommand(1.6, HVD_VirStorm(mob));
        return;
    }
    if (role == 4 && distance < 10.5 && !GetLocalInt(area, "hvd_push"))
    {
        AssignCommand(mob, ClearAllActions());
        HVD_Cooldown(mob, 11.0, 5.2);
        HVD_ReservePush(area, 17.0);
        HVD_MarkRing(area, start, RADIUS_SIZE_LARGE, VFX_IMP_PULSE_COLD);
        DelayCommand(2.7, HVD_VirPull(mob, start));
        DelayCommand(4.9, HVD_Whirlwind(mob));
        return;
    }
    HVD_NormalAttack(mob, target);
}

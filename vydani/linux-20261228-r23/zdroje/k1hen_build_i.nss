#include "k1hen_inc"

json K1HenField(json record, string name, int value)
{
    return JsonObjectSet(record, name,
        JsonObjectSet(JsonObjectGet(record, name), "value", JsonInt(value)));
}

int K1HenTrainingClass(object hen)
{
    int current = GetClassByPosition(1, hen);
    if (current == CLASS_TYPE_COMMONER) return CLASS_TYPE_FIGHTER;
    if (GetResRef(hen) == "hench_straze_02") return CLASS_TYPE_ROGUE;
    return current;
}

int K1HenClassStat(string table, string column, int level)
{
    return level > 0 ? StringToInt(Get2DAString(table, column, level - 1)) : 0;
}

int K1HenStatGain(string table, string column, int oldClassLevel, int newClassLevel)
{
    return K1HenClassStat(table, column, newClassLevel) - K1HenClassStat(table, column, oldClassLevel);
}

int K1HenGffInt(json record, string name)
{
    return JsonGetInt(JsonObjectGet(JsonObjectGet(record, name), "value"));
}

json K1HenSkill(json list, int skill, int gain, int level)
{
    if (skill >= JsonGetLength(list)) return list;
    json value = JsonArrayGet(list, skill);
    int current = K1HenGffInt(value, "Rank");
    if (current >= level + 3) return list;
    int rank = current + gain;
    if (rank > level + 3) rank = level + 3;
    return JsonArraySet(list, skill, K1HenField(value, "Rank", rank));
}

json K1HenFeat(json list, int feat)
{
    int i;
    for (i = 0; i < JsonGetLength(list); ++i)
        if (K1HenGffInt(JsonArrayGet(list, i), "Feat") == feat) return list;
    json added = JsonParse("{\"Feat\":{\"type\":\"word\",\"value\":0},\"__struct_id\":1}");
    return JsonArrayInsert(list, K1HenField(added, "Feat", feat));
}

json K1HenBuild(json saved, int role, int oldLevel, int level)
{
    int gain = level - oldLevel;
    json skillField = JsonObjectGet(saved, "SkillList");
    json skills = JsonObjectGet(skillField, "value");
    if (role < 2)
    {
        skills = K1HenSkill(skills, SKILL_DISCIPLINE, gain, level);
        skills = K1HenSkill(skills, SKILL_SPOT, (gain + 1) / 2, level);
    }
    else if (role == 2)
    {
        skills = K1HenSkill(skills, SKILL_OPEN_LOCK, gain, level);
        skills = K1HenSkill(skills, SKILL_DISABLE_TRAP, gain, level);
        skills = K1HenSkill(skills, SKILL_SEARCH, gain, level);
        skills = K1HenSkill(skills, SKILL_HIDE, gain, level);
        skills = K1HenSkill(skills, SKILL_MOVE_SILENTLY, gain, level);
        skills = K1HenSkill(skills, SKILL_SPOT, gain, level);
    }
    else
    {
        skills = K1HenSkill(skills, SKILL_CONCENTRATION, gain, level);
        skills = K1HenSkill(skills, SKILL_SPELLCRAFT, gain, level);
    }
    saved = JsonObjectSet(saved, "SkillList", JsonObjectSet(skillField, "value", skills));

    json featField = JsonObjectGet(saved, "FeatList");
    json feats = JsonObjectGet(featField, "value");
    if (role==3) feats=K1HenFeat(feats,FEAT_EXTEND_SPELL);
    if (oldLevel < 12 && level >= 12)
        feats = K1HenFeat(feats, role < 2 ? FEAT_TOUGHNESS : role == 2 ? FEAT_SKILL_FOCUS_OPEN_LOCK : FEAT_COMBAT_CASTING);
    if (oldLevel < 18 && level >= 18)
        feats = K1HenFeat(feats, role < 2 ? FEAT_SKILL_FOCUS_DISCIPLINE :
            role == 2 ? FEAT_LIGHTNING_REFLEXES : FEAT_SPELL_PENETRATION);
    if (oldLevel < 21 && level >= 21)
        feats = K1HenFeat(feats, role < 2 ? FEAT_EPIC_PROWESS :
            role == 2 ? FEAT_DODGE : FEAT_GREATER_SPELL_PENETRATION);
    if (oldLevel < 24 && level >= 24)
        feats = K1HenFeat(feats, role < 2 ? FEAT_GREAT_FORTITUDE :
            role == 2 ? FEAT_IRON_WILL : FEAT_EPIC_SKILL_FOCUS_CONCENTRATION);
    if (oldLevel < 27 && level >= 27)
        feats = K1HenFeat(feats, role < 2 ? FEAT_EPIC_ARMOR_SKIN :
            role == 2 ? FEAT_IMPROVED_INITIATIVE : FEAT_EPIC_SPELL_PENETRATION);
    if (oldLevel < 30 && level >= 30)
        feats = K1HenFeat(feats, role < 3 ? FEAT_EPIC_TOUGHNESS_1 : FEAT_SPELL_FOCUS_EVOCATION);
    return JsonObjectSet(saved, "FeatList", JsonObjectSet(featField, "value", feats));
}

void K1HenMemorize(object hen, int circle, int spell)
{
    int count = GetMemorizedSpellCountByLevel(hen, CLASS_TYPE_WIZARD, circle);
    int i;
    int vacant = -1;
    for (i = 0; i < count; ++i)
    {
        int known = GetMemorizedSpellId(hen, CLASS_TYPE_WIZARD, circle, i);
        if (known == spell) return;
        if (known < 0 && vacant < 0) vacant = i;
    }
    if (vacant >= 0) SetMemorizedSpell(hen, CLASS_TYPE_WIZARD, circle, vacant, spell);
}

json K1HenFeyMagic(json saved, int level, int lowering = FALSE)
{
    json field = JsonObjectGet(saved, "SpecAbilityList");
    json spells = JsonObjectGet(field, "value");
    int i;
    for (i = 0; i < JsonGetLength(spells); ++i)
    {
        json ability = JsonArrayGet(spells, i);
        int cl = K1HenGffInt(ability, "SpellCasterLevel");
        if (cl < level || lowering) spells = JsonArraySet(spells, i, K1HenField(ability, "SpellCasterLevel", level));
    }
    return JsonObjectSet(saved, "SpecAbilityList", JsonObjectSet(field, "value", spells));
}

object K1HenGuildAdvance(object hen, int gain)
{
    int training = K1HenTrainingClass(hen);
    int oldClassLevel = GetLevelByClass(training, hen);
    int newClassLevel = oldClassLevel + gain;
    json saved = ObjectToJson(hen, TRUE);
    json list = JsonObjectGet(saved, "ClassList");
    json classes = JsonObjectGet(list, "value");
    if (!JsonGetLength(classes)) return OBJECT_INVALID;

    int slot;
    for (slot = 0; slot < JsonGetLength(classes); ++slot)
        if (K1HenGffInt(JsonArrayGet(classes, slot), "Class") == training) break;
    if (slot < JsonGetLength(classes))
        classes = JsonArraySet(classes, slot, K1HenField(JsonArrayGet(classes, slot), "ClassLevel", newClassLevel));
    else
    {
        json added = JsonParse("{\"Class\":{\"type\":\"int\",\"value\":0},"
                             + "\"ClassLevel\":{\"type\":\"short\",\"value\":0},\"__struct_id\":2}");
        added = K1HenField(K1HenField(added, "Class", training), "ClassLevel", newClassLevel);
        classes = JsonArrayInsert(classes, added);
    }
    saved = JsonObjectSet(saved, "ClassList", JsonObjectSet(list, "value", classes));

    string bab = Get2DAString("classes", "AttackBonusTable", training);
    string saves = Get2DAString("classes", "SavingThrowTable", training);
    int hpLevel = StringToInt(Get2DAString("classes", "HitDie", training)) / 2 + 1
        + GetAbilityModifier(ABILITY_CONSTITUTION, hen);
    if (hpLevel < 1) hpLevel = 1;
    int hp = hpLevel * gain;
    saved = K1HenField(saved, "HitPoints", K1HenGffInt(saved, "HitPoints") + hp);
    saved = K1HenField(saved, "MaxHitPoints", GetMaxHitPoints(hen) + hp);
    saved = K1HenField(saved, "CurrentHitPoints", GetCurrentHitPoints(hen) + hp);
    saved = K1HenField(saved, "BaseAttackBonus", GetBaseAttackBonus(hen) + K1HenStatGain(bab, "BAB", oldClassLevel, newClassLevel));
    saved = K1HenField(saved, "FortSaveThrow", K1HenGffInt(saved, "FortSaveThrow") + K1HenStatGain(saves, "FortSave", oldClassLevel, newClassLevel));
    saved = K1HenField(saved, "RefSaveThrow", K1HenGffInt(saved, "RefSaveThrow") + K1HenStatGain(saves, "RefSave", oldClassLevel, newClassLevel));
    saved = K1HenField(saved, "WillSaveThrow", K1HenGffInt(saved, "WillSaveThrow") + K1HenStatGain(saves, "WillSave", oldClassLevel, newClassLevel));

    int oldLevel = GetHitDice(hen);
    int goal = oldLevel + gain;
    int role = K1HenRole(hen);
    saved = K1HenBuild(saved, role, oldLevel, goal);
    if (role == 4) saved = K1HenFeyMagic(saved, goal);
    if (role == 3)
    {
        object pattern=CreateObject(OBJECT_TYPE_CREATURE,K1TavernBlueprint("w",goal),GetLocation(hen));
        if (!GetIsObjectValid(pattern)) return OBJECT_INVALID;
        saved=JsonObjectSet(saved,"ClassList",JsonObjectGet(ObjectToJson(pattern),"ClassList"));
        DestroyObject(pattern);
    }
    object promoted = JsonToObject(saved, GetLocation(hen), OBJECT_INVALID, TRUE);
    if (!GetIsObjectValid(promoted)) return OBJECT_INVALID;
    if (GetHitDice(promoted) != goal || GetResRef(promoted) != GetResRef(hen))
    {
        DestroyObject(promoted);
        return OBJECT_INVALID;
    }
    if (role == 3)
    {
        SetLocalInt(promoted,"k23_book",TRUE);
        if (goal >= 16) K1HenMemorize(promoted, 6, SPELL_ISAACS_GREATER_MISSILE_STORM);
        if (goal >= 17) K1HenMemorize(promoted, 9, SPELL_METEOR_SWARM);
        if (goal >= 20) K1HenMemorize(promoted, 8, SPELL_SUNBURST);
    }
    return promoted;
}

object K1HenGuildReduce(object hen, int level)
{
    int previous = GetHitDice(hen);
    json saved = ObjectToJson(hen, TRUE);
    json classField = JsonObjectGet(saved, "ClassList");
    json original = JsonObjectGet(classField, "value");
    json classes = JsonArray();
    int remaining = level;
    int i;
    for (i = 0; i < JsonGetLength(original) && remaining > 0; ++i)
    {
        json row = JsonArrayGet(original, i);
        int oldLevel = K1HenGffInt(row, "ClassLevel");
        int take = oldLevel > remaining ? remaining : oldLevel;
        classes = JsonArrayInsert(classes, K1HenField(row, "ClassLevel", take));
        remaining -= take;
    }
    if (remaining > 0) return OBJECT_INVALID;

    int role = K1HenRole(hen);
    if (role == 3)
    {
        object pattern = CreateObject(OBJECT_TYPE_CREATURE, K1TavernBlueprint("w", level), GetLocation(hen));
        if (!GetIsObjectValid(pattern)) return OBJECT_INVALID;
        classField = JsonObjectGet(ObjectToJson(pattern), "ClassList");
        classes = JsonObjectGet(classField, "value");
        DestroyObject(pattern);
    }
    saved = JsonObjectSet(saved, "ClassList", JsonObjectSet(classField, "value", classes));

    json skillField = JsonObjectGet(saved, "SkillList");
    json skills = JsonObjectGet(skillField, "value");
    for (i = 0; i < JsonGetLength(skills); ++i)
    {
        json skill = JsonArrayGet(skills, i);
        if (K1HenGffInt(skill, "Rank") > level + 3)
            skills = JsonArraySet(skills, i, K1HenField(skill, "Rank", level + 3));
    }
    saved = JsonObjectSet(saved, "SkillList", JsonObjectSet(skillField, "value", skills));

    int hp = (GetMaxHitPoints(hen) * level) / previous;
    if (hp < 1) hp = 1;
    saved = K1HenField(saved, "HitPoints", hp);
    saved = K1HenField(saved, "MaxHitPoints", hp);
    saved = K1HenField(saved, "CurrentHitPoints", hp);
    saved = K1HenField(saved, "BaseAttackBonus", (GetBaseAttackBonus(hen) * level) / previous);
    saved = K1HenField(saved, "FortSaveThrow", (K1HenGffInt(saved, "FortSaveThrow") * level) / previous);
    saved = K1HenField(saved, "RefSaveThrow", (K1HenGffInt(saved, "RefSaveThrow") * level) / previous);
    saved = K1HenField(saved, "WillSaveThrow", (K1HenGffInt(saved, "WillSaveThrow") * level) / previous);
    if (role == 4) saved = K1HenFeyMagic(saved, level, TRUE);
    object newcomer = JsonToObject(saved, GetLocation(hen), OBJECT_INVALID, TRUE);
    if (!GetIsObjectValid(newcomer)) return OBJECT_INVALID;
    if (GetHitDice(newcomer) == level && GetResRef(newcomer) == GetResRef(hen)) return newcomer;
    DestroyObject(newcomer);
    return OBJECT_INVALID;
}

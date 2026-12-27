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

json K1HenFeyMagic(json saved, int level)
{
    json field = JsonObjectGet(saved, "SpecAbilityList");
    json spells = JsonObjectGet(field, "value");
    int i;
    for (i = 0; i < JsonGetLength(spells); ++i)
    {
        json ability = JsonArrayGet(spells, i);
        int cl = K1HenGffInt(ability, "SpellCasterLevel");
        if (cl < level) spells = JsonArraySet(spells, i, K1HenField(ability, "SpellCasterLevel", level));
    }
    return JsonObjectSet(saved, "SpecAbilityList", JsonObjectSet(field, "value", spells));
}

void K1HenPromote(object pc, object hen, int gain, int experience)
{
    int training = K1HenTrainingClass(hen);
    int oldClassLevel = GetLevelByClass(training, hen);
    int newClassLevel = oldClassLevel + gain;
    json saved = ObjectToJson(hen, TRUE);
    json list = JsonObjectGet(saved, "ClassList");
    json classes = JsonObjectGet(list, "value");
    if (!JsonGetLength(classes)) return;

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
    object promoted = JsonToObject(saved, GetLocation(hen), OBJECT_INVALID, TRUE);
    if (!GetIsObjectValid(promoted)) return;
    if (GetHitDice(promoted) != goal || GetResRef(promoted) != GetResRef(hen))
    {
        DestroyObject(promoted);
        return;
    }

    SetXP(promoted, experience);
    if (role == 3)
    {
        if (goal >= 16) K1HenMemorize(promoted, 6, SPELL_ISAACS_GREATER_MISSILE_STORM);
        if (goal >= 17) K1HenMemorize(promoted, 9, SPELL_METEOR_SWARM);
        if (goal >= 20) K1HenMemorize(promoted, 8, SPELL_SUNBURST);
    }
    int promoteHP = GetCurrentHitPoints(hen) + hp;
    int maximum = GetMaxHitPoints(promoted);
    SetCurrentHitPoints(promoted, promoteHP < maximum ? promoteHP : maximum);
    K1HenResetFollow(promoted);
    DeleteLocalInt(promoted, "k1hen_rank_due");
    RemoveHenchman(pc, hen);
    AddHenchman(pc, promoted);
    if (GetMaster(promoted) != pc || !K1HenSave(pc, promoted))
    {
        if (GetMaster(promoted) == pc) RemoveHenchman(pc, promoted);
        DestroyObject(promoted);
        AddHenchman(pc, hen);
        K1HenTrack(pc, hen);
        return;
    }
    AssignCommand(hen, SetIsDestroyable(TRUE, FALSE, FALSE));
    DestroyObject(hen);
    ExecuteScript("k1hen_gear", promoted);
    SendMessageToPC(pc, "Žoldák má nyní " + IntToString(goal) + ". úroveò.");
}

void main()
{
    object hen = OBJECT_SELF;
    object pc = GetMaster(hen);
    if (!K1HenOwner(pc) || K1HenActive(pc) != hen || GetLocalInt(hen, "k1hen_hold")) return;
    if (GetIsInCombat(hen) || GetIsInCombat(pc))
    {
        SetLocalInt(hen, "k1hen_rank_due", TRUE);
        return;
    }
    DeleteLocalInt(hen, "k1hen_rank_due");
    string blueprint = GetResRef(hen);
    int base = K1HenBaseLevel(blueprint);
    int current = GetHitDice(hen);
    if (!base || current >= K1_HEN_LEVEL_CAP) return;
    sqlquery query = K1HenQuery(pc, "SELECT xp FROM progress WHERE owner = @owner AND blueprint = @blueprint");
    SqlBindString(query, "@blueprint", blueprint);
    if (!SqlStep(query)) return;

    int experience = SqlGetInt(query, 0);
    int total = base * (base - 1) * 500 + experience;
    int goal = base;
    while (goal < K1_HEN_LEVEL_CAP && experience >= goal * 1000)
    {
        experience -= goal * 1000;
        ++goal;
    }
    if (goal > current) K1HenPromote(pc, hen, goal - current, total);
}

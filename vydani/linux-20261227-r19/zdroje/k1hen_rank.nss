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

void K1HenPromote(object pc, object hen, int gain)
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

    int goal = GetHitDice(hen) + gain;
    object promoted = JsonToObject(saved, GetLocation(hen), OBJECT_INVALID, TRUE);
    if (!GetIsObjectValid(promoted)) return;
    if (GetHitDice(promoted) != goal || GetResRef(promoted) != GetResRef(hen))
    {
        DestroyObject(promoted);
        return;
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
    SendMessageToPC(pc, "Žoldák má nyní " + IntToString(goal) + ". úroveň.");
}

void main()
{
    object hen = OBJECT_SELF;
    object pc = GetMaster(hen);
    if (!K1HenOwner(pc) || K1HenActive(pc) != hen) return;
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
    int goal = base;
    while (goal < K1_HEN_LEVEL_CAP && experience >= goal * 100)
    {
        experience -= goal * 100;
        ++goal;
    }
    if (goal > current) K1HenPromote(pc, hen, goal - current);
}

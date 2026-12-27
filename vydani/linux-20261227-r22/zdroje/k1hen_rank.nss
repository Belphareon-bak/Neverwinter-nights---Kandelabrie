#include "k1hen_build_i"

void K1HenFinishPromotion(object pc, object hen, object promoted, int goal, int promoteHP)
{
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
    if (GetLocalInt(promoted, "k1hen_hold")) K1HenHold(promoted, TRUE);
    else ExecuteScript("k1hen_gear", promoted);
    SendMessageToPC(pc, "Žoldák má nyní " + IntToString(goal) + ". úroveò.");
}
void K1TavernPromote(object pc, object hen, string role, int goal, int total)
{
    object pattern = CreateObject(OBJECT_TYPE_CREATURE, K1TavernBlueprint(role, goal), GetLocation(hen));
    if (!GetIsObjectValid(pattern)) return;
    json fresh = ObjectToJson(pattern);
    int hp = GetMaxHitPoints(pattern);
    DestroyObject(pattern);
    json saved = ObjectToJson(hen, TRUE);
    int promoteHP = GetCurrentHitPoints(hen) + hp - K1HenGffInt(saved, "MaxHitPoints");
    saved = JsonObjectSet(saved, "Str", JsonObjectGet(fresh, "Str"));
    saved = JsonObjectSet(saved, "Dex", JsonObjectGet(fresh, "Dex"));
    saved = JsonObjectSet(saved, "Con", JsonObjectGet(fresh, "Con"));
    saved = JsonObjectSet(saved, "Int", JsonObjectGet(fresh, "Int"));
    saved = JsonObjectSet(saved, "Wis", JsonObjectGet(fresh, "Wis"));
    saved = JsonObjectSet(saved, "Cha", JsonObjectGet(fresh, "Cha"));
    saved = JsonObjectSet(saved, "FeatList", JsonObjectGet(fresh, "FeatList"));
    saved = JsonObjectSet(saved, "SkillList", JsonObjectGet(fresh, "SkillList"));
    saved = JsonObjectSet(saved, "ClassList", JsonObjectGet(fresh, "ClassList"));
    saved = JsonObjectSet(saved, "BaseAttackBonus", JsonObjectGet(fresh, "BaseAttackBonus"));
    saved = JsonObjectSet(saved, "FortSaveThrow", JsonObjectGet(fresh, "FortSaveThrow"));
    saved = JsonObjectSet(saved, "RefSaveThrow", JsonObjectGet(fresh, "RefSaveThrow"));
    saved = JsonObjectSet(saved, "WillSaveThrow", JsonObjectGet(fresh, "WillSaveThrow"));
    saved = K1HenField(saved, "MaxHitPoints", hp);
    saved = K1HenField(saved, "HitPoints", hp);
    saved = K1HenField(saved, "CurrentHitPoints", promoteHP > 0 ? promoteHP : 1);
    object promoted = JsonToObject(saved, GetLocation(hen), OBJECT_INVALID, TRUE);
    if (!GetIsObjectValid(promoted)) return;
    if (GetHitDice(promoted) != goal || GetResRef(promoted) != GetResRef(hen))
    {
        DestroyObject(promoted);
        return;
    }
    K1HenSetContractXP(promoted, total);
    K1HenFinishPromotion(pc, hen, promoted, goal, promoteHP > 0 ? promoteHP : 1);
}

void K1HenPromote(object pc, object hen, int gain, int experience)
{
    object promoted = K1HenGuildAdvance(hen, gain);
    if (!GetIsObjectValid(promoted)) return;
    if (K1HenUsesSharedXP(hen)) K1HenSetContractXP(promoted, experience);
    else SetXP(promoted, experience);
    int hp = GetCurrentHitPoints(hen) + GetMaxHitPoints(promoted) - GetMaxHitPoints(hen);
    K1HenFinishPromotion(pc, hen, promoted, GetHitDice(promoted), hp);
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
    if (!base) return;
    int tavern = K1TavernRole(blueprint) >= 0;
    if (tavern && current > K1_HEN_LEVEL_CAP)
    {
        K1TavernPromote(pc, hen, GetSubString(blueprint, 6, 1), K1_HEN_LEVEL_CAP,
            K1TavernXPForLevel(K1_HEN_LEVEL_CAP));
        return;
    }
    if (GetLocalInt(hen, "k1hen_hold")) return;
    if (K1HenUsesSharedXP(hen))
    {
        int experience = K1HenContractXP(hen);
        int rank = current;
        while (rank < K1_HEN_LEVEL_CAP && experience >= K1TavernXPForLevel(rank + 1)) ++rank;
        if (rank > current)
        {
            if (tavern) K1TavernPromote(pc, hen, GetSubString(blueprint, 6, 1), rank, experience);
            else K1HenPromote(pc, hen, rank - current, experience);
        }
        return;
    }
    if (current >= K1_HEN_LEVEL_CAP) return;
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

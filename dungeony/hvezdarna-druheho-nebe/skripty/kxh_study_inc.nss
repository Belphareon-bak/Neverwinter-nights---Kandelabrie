#include "hvd_core"

const int KXH_STUDY_SEARCH_DC = 45;

int KXH_StudyHasKey(object pc)
{
    object key = GetItemPossessedBy(pc, "hvd_workkey");
    return GetIsObjectValid(key) && GetResRef(key) == "hvd_workkey";
}

void KXH_OpenStudy(object lock, object pc, string message)
{
    if (GetLocalInt(HVD_Module(), "hvd_secret_rim")) return;
    HVD_OpenPassage("hvd_secret_rim");
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_SMOKE_PUFF), GetLocation(lock));
    SendMessageToPC(pc, message);
}

int KXH_TryFindStudy(object pc, object lock)
{
    if (GetDistanceBetween(pc, lock) > 3.6 || !GetActionMode(pc, ACTION_MODE_DETECT)
        || GetSkillRank(SKILL_SEARCH, pc) + 20 < KXH_STUDY_SEARCH_DC) return FALSE;
    if (!GetIsSkillSuccessful(pc, SKILL_SEARCH, KXH_STUDY_SEARCH_DC)) return FALSE;
    KXH_OpenStudy(lock, pc, "Ve spáře objevíš západku. Kámen se odsune a odkryje chodbu.");
    return TRUE;
}

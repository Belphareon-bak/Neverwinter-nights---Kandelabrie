#include "kxh_study_inc"

void main()
{
    object pc = GetLastUsedBy();
    if (!HVD_IsPlayer(pc) || GetDistanceBetween(pc, OBJECT_SELF) > 3.3) return;
    if (KXH_StudyHasKey(pc))
    {
        KXH_BypassStudyTraps(GetObjectByTag("kxh_study_door"));
        KXH_OpenStudy(OBJECT_SELF, pc, "Klíč správkyně zapadl do spáry. Část skalní stěny se zasunula.");
        return;
    }
    if (!GetLocalInt(HVD_Module(), "hvd_secret_rim") && !KXH_TryFindStudy(pc, OBJECT_SELF))
        SendMessageToPC(pc, "V úzké spáře je vryp, velký sotva na zub klíče.");
}

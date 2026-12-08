#include "kf_affil"

const string KF_DATABASE = "k1_war_v1";
const int KF_PERLA = 1;
const int KF_SAFIR = 2;
const int KF_OPAL = 3;
const int KF_TOPAZ = 4;
const int KF_KORPUS = 5;

int KfHasPower(object pc, int relic)
{
    if (!GetLocalInt(GetModule(), "kf_enabled")) return FALSE;
    int side = KfMember(pc);
    if (!side) return FALSE;
    sqlquery query = SqlPrepareQueryCampaign(KF_DATABASE, "SELECT 1 FROM relic WHERE id=@relic AND owner=@side");
    SqlBindInt(query, "@relic", relic);
    SqlBindInt(query, "@side", side);
    return SqlStep(query);
}

int KfMetaMagic()
{
    int selected = GetMetaMagicFeat();
    if (selected == METAMAGIC_NONE && !GetIsObjectValid(GetSpellCastItem())
        && KfHasPower(OBJECT_SELF, KF_OPAL)) return METAMAGIC_EXTEND;
    return selected;
}

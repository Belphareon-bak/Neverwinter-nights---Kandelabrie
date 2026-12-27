int K1HenRaise(object target, int stronger)
{
    if (!GetIsDead(target) || !GetLocalInt(target, "k1hen_on_ground")) return FALSE;

    string owner = GetLocalString(target, "k1hen_owner");
    sqlquery query = SqlPrepareQueryCampaign("k1_hench_v1",
        "SELECT 1 FROM rental WHERE owner = @owner AND fallen = 2 AND ready_at > CAST(strftime('%s','now') AS INTEGER)");
    SqlBindString(query, "@owner", owner);
    if (SqlStep(query))
    {
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_RAISE_DEAD), GetLocation(target));
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectResurrection(), target);
        SetCurrentHitPoints(target, stronger ? GetMaxHitPoints(target) : 1);
        DelayCommand(0.1, ExecuteScript("k1hen_wake", target));
    }
    return TRUE;
}

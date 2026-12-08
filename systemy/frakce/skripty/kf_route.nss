const int KF_CITY_GUARDS = 2;

int KfGateAt(object pc, int side, string point, float reach)
{
    int gate;
    for (gate = 1; gate <= KF_GATE_COUNT; gate++)
    {
        object arrival = KfSite("gin", gate);
        if (GetLocalInt(arrival, "kf_gate_side") == side && KfNear(pc, KfSite(point, gate), reach))
            return gate;
    }
    return 0;
}

int KfEnterCity(object leader, struct KfWar war)
{
    int gate = KfGateAt(leader, war.defender, "gin", 8.0);
    if (!gate) gate = KfGateAt(leader, war.defender, "gnat", 2.4);
    if (!gate || war.deadline <= KfNow()) return FALSE;
    // V přístavu a v Hájku leží původní přechod vedle nástupní plochy.
    if (KfNear(leader, KfSite("gnat", gate), 2.4))
    {
        KfGo(leader, KfSite("gin", gate));
        return TRUE;
    }
    if (!KfAdvanceStage(war, KF_CITY_FIGHT, gate, KF_CITY_SECONDS)) return FALSE;
    KfMessage("Výprava dorazila do města. Vstup · " + KfGateLabel(gate) + ". Porazte místní stráž.");
    PrintString("KFWAR|GATE|" + KfNum(war.id) + "|" + KfNum(gate));
    return TRUE;
}

void KfRaidAreaEnter(object pc)
{
    if (!GetIsPC(pc) || !GetLocalInt(GetModule(), "kf_enabled")) return;
    struct KfWar war = KfReadWar();
    if (!war.stage || KfRaidLeader(war) != pc) return;
    if (war.stage == KF_MARCHING) KfEnterCity(pc, war);
    else if (war.stage == KF_TO_STRONGHOLD && GetArea(pc) == GetArea(KfSite("entry", war.defender))
        && KfAdvanceStage(war, KF_STRONGHOLD_FIGHT, war.gate, KF_BATTLE_SECONDS))
    {
        KfMessage("U schrány nastoupili obránci. Po jejich porážce použijte schránu otisků.");
        PrintString("KFWAR|STRONGHOLD|" + KfNum(war.id));
    }
}

void KfCreateCityBattle(struct KfWar war)
{
    string tag = "kf_gg" + KfNum(war.gate) + "_";
    int slot;
    for (slot = 1; slot <= KF_CITY_GUARDS; slot++)
        if (!KfPlaced(KF_CITY_GUARD, war.id, slot, war.defender, 1, KfMin(20, war.level),
            GetObjectByTag(tag + KfNum(slot)), 0)) return;
    SetLocalInt(GetModule(), KfRuntime(KF_CITY_GUARD, 0), war.id);
    PrintString("KFWAR|CITY_FIELD|" + KfNum(war.id) + "|" + KfNum(war.gate));
}

void KfAdvanceRoute(struct KfWar war, int now)
{
    if (now >= war.deadline)
    {
        int result = 0;
        if (war.stage == KF_CITY_FIGHT && KfScene(KF_CITY_GUARD) != war.id) result = -2;
        KfSettle(war, result);
        return;
    }
    object leader = KfRaidLeader(war);
    if (GetIsObjectValid(leader)) SetLocalInt(leader, "kf_front", war.id);
    KfTickRoster(war, TRUE);
    if (war.stage == KF_MARCHING && GetIsObjectValid(leader) && !IsInConversation(leader))
    {
        if (KfEnterCity(leader, war)) return;
        int gate = KfGateAt(leader, war.defender, "gout", 3.2);
        if (gate) KfGo(leader, KfSite("gin", gate));
    }
    if (war.stage != KF_CITY_FIGHT) return;
    if (KfScene(KF_CITY_GUARD) != war.id) KfCreateCityBattle(war);
    if (KfScene(KF_CITY_GUARD) != war.id) return;
    if (KfCountAlive(KF_CITY_GUARD, 1, KF_CITY_GUARDS))
    {
        struct KfCaptive captive;
        struct KfPatrol patrol;
        KfFight(KF_CITY_GUARD, war, captive, patrol);
        return;
    }
    if (KfAdvanceStage(war, KF_TO_STRONGHOLD, war.gate, KF_APPROACH_SECONDS))
    {
        KfClean(KF_CITY_GUARD);
        KfMessage("Městská stráž padla. Cílem výpravy je teď " + KfStronghold(war.defender) + ".");
        PrintString("KFWAR|CITY_CLEAR|" + KfNum(war.id));
    }
}

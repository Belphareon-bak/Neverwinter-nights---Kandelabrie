#include "nw_inc_nui"
#include "kf_world"

const string KF_WINDOW = "kfwar";

json KfLabel(string text)
{
    json label = NuiLabel(JsonString(text), JsonInt(NUI_HALIGN_LEFT), JsonInt(NUI_VALIGN_MIDDLE));
    return NuiWidth(NuiHeight(label, 24.0), 532.0);
}

json KfButton(string id, string title, float width = 532.0)
{
    return NuiWidth(NuiHeight(NuiId(NuiButton(JsonString(title)), id), 33.0), width);
}

json KfPair(string key, string name, string second, string label)
{
    json row = JsonArrayInsert(JsonArray(), KfButton(key, name, 262.0));
    return NuiRow(JsonArrayInsert(row, KfButton(second, label, 262.0)));
}

string KfGoldLabel(int gold)
{
    if (gold < 1000) return KfNum(gold) + " zl.";
    int tail = gold % 1000;
    string end = KfNum(tail);
    if (tail < 100) end = "0" + end;
    if (tail < 10) end = "0" + end;
    return KfNum(gold / 1000) + " " + end + " zl.";
}

json KfStatus(object pc, int station, struct KfWar war)
{
    json rows = JsonArray();
    int side = KfMember(pc);
    if (station) rows = JsonArrayInsert(rows, KfLabel("Místní gilda · " + KfName(station)));
    if (side) rows = JsonArrayInsert(rows, KfLabel("Tvůj spolek · " + KfName(side)
        + " · " + KfNum(KfHoldings(side)) + "/" + KfNum(KF_RELIC_CAP) + " otisků"));
    int relic;
    for (relic = 1; relic <= KF_RELIC_COUNT; relic++)
        rows = JsonArrayInsert(rows, KfLabel(KfRelic(relic) + " · " + KfName(KfOwner(relic))
            + " · " + KfRelicBonus(relic)));
    if (war.phase)
    {
        string goal = "Přepad komisaře";
        if (war.relic > 0) goal = KfRelic(war.relic);
        string phase = "Svolání";
        if (war.phase == KF_BATTLE) phase = "Probíhá boj";
        if (war.stage == KF_MARCHING) phase = "Pochod k bráně";
        if (war.stage == KF_CITY_FIGHT) phase = "Boj s městskou stráží";
        if (war.stage == KF_TO_STRONGHOLD) phase = "Pochod ke schráně";
        if (war.stage == KF_STRONGHOLD_FIGHT) phase = "Boj o otisk";
        rows = JsonArrayInsert(rows, KfLabel(phase + " · " + KfName(war.attacker) + " proti " + KfName(war.defender)));
        rows = JsonArrayInsert(rows, KfLabel(goal + " · " + KfNum(KfMax(0, war.deadline - KfNow())) + " s"));
        if (war.stage == KF_MARCHING) rows = JsonArrayInsert(rows, KfLabel("Vstup · " + KfGateHint(war.defender)));
        if (war.stage == KF_TO_STRONGHOLD) rows = JsonArrayInsert(rows, KfLabel("Sídlo · " + KfStronghold(war.defender)));
    }
    else rows = JsonArrayInsert(rows, KfLabel("Posádky jsou v pohotovosti."));
    int reporting;
    for (reporting = 1; reporting <= KF_FACTION_COUNT; reporting++)
    {
        struct KfExpedition trip = KfReadExpedition(reporting);
        if (trip.phase)
        {
            string direction = "hledá kořist";
            if (trip.phase == KF_RETURNING) direction = "se vrací";
            rows = JsonArrayInsert(rows, KfLabel(KfName(reporting) + " · " + direction + " · "
                + KfExpeditionRegion(reporting)));
        }
    }
    if (station && !GetLocalInt(pc, "Player_Guild_Number"))
    {
        string oath = KfOath(station);
        if (oath != "") rows = JsonArrayInsert(rows, KfLabel(oath));
        if (KfMayJoin(pc, station)) rows = JsonArrayInsert(rows, KfButton("join", "Vstoupit · " + KfName(station)));
    }
    if (side && side != station)
        return JsonArrayInsert(rows, KfButton("home", "Návrat k vlastnímu gildmistrovi"));
    if (!side || side != station) return rows;
    if (war.phase && (side == war.attacker || side == war.defender))
    {
        string join = "Přidat se k boji na stanovišti";
        if (war.stage && side == war.attacker) join = "Připojit se k pochodující výpravě";
        if (war.stage && side == war.defender) join = "Připravit se k obraně";
        rows = JsonArrayInsert(rows, KfButton("front", join));
    }
    struct KfCaptive captive = KfReadCaptive();
    if (captive.id && side != captive.captor)
        rows = JsonArrayInsert(rows, KfButton("rescue", "Vysvobodit komisaře · " + KfName(captive.faction)));
    struct KfPatrol patrol = KfReadPatrol();
    if (patrol.faction && side != patrol.faction)
        rows = JsonArrayInsert(rows, KfButton("patrol", "Vyrazit na hlídku · " + KfName(patrol.faction)));
    if (KfCommander(pc))
    {
        rows = JsonArrayInsert(rows, KfPair("guard", "Najmout obrannou stráž", "merc", "Najmout žoldnéře"));
        rows = JsonArrayInsert(rows, KfButton("command", "Velení výpravě"));
    }
    return JsonArrayInsert(rows, KfButton("roster", "Soupis najatých oddílů"));
}

json KfCommandPage(object pc, int side, struct KfWar war)
{
    json rows = JsonArray();
    if (war.phase) return JsonArrayInsert(rows, KfLabel("Další výpad lze svolat po skončení nynějšího."));
    if (KfHoldings(side) >= KF_RELIC_CAP)
        return JsonArrayInsert(rows, KfLabel("Ve tvé schráně už jsou tři otisky."));
    int selected = GetLocalInt(pc, "kf_relic_choice");
    int relic;
    for (relic = 1; relic <= KF_RELIC_COUNT; relic++)
        if (KfOwner(relic) != side)
            rows = JsonArrayInsert(rows, KfButton("relic" + KfNum(relic), KfRelic(relic) + " · " + KfName(KfOwner(relic))));
    if (selected && KfOwner(selected) != side)
    {
        rows = JsonArrayInsert(rows, KfLabel("Cíl · " + KfRelic(selected)));
        rows = JsonArrayInsert(rows, KfButton("march", "Vyrazit od gildy se všemi žoldnéři"));
    }
    return rows;
}

string KfTierLabel(int level)
{
    return KfPaidTier(level) + " · lvl " + KfNum(level) + " · " + KfGoldLabel(KfPaidPrice(level));
}

json KfContractPage(object pc, int side, int kind)
{
    json rows = JsonArrayInsert(JsonArray(), KfLabel("Tvoje zlato · " + KfGoldLabel(GetGold(pc))));
    if (KfReadCaptive().faction == side)
        return JsonArrayInsert(rows, KfLabel("Nábor se obnoví po návratu komisaře."));
    if (kind == KF_MERC)
        rows = JsonArrayInsert(rows, KfLabel("Smlouva zahrnuje dvě ostrá nasazení."));
    int i;
    for (i = 1; i <= 5; i++)
        if (KfPaidRoleAllowed(side, i))
            rows = JsonArrayInsert(rows, KfButton("role" + KfNum(i), KfPaidName(i)));
    int role = GetLocalInt(pc, "kf_paid_choice");
    int level = GetLocalInt(pc, "kf_level_choice");
    if (role)
    {
        rows = JsonArrayInsert(rows, KfLabel("Vybraný build · " + KfPaidName(role)));
        rows = JsonArrayInsert(rows, KfPair("level15", KfTierLabel(15), "level20", KfTierLabel(20)));
        rows = JsonArrayInsert(rows, KfPair("level25", KfTierLabel(25), "level30", KfTierLabel(30)));
    }
    if (role && KfPaidPrice(level))
        rows = JsonArrayInsert(rows, KfButton("hire", "Zaplatit · " + KfGoldLabel(KfPaidPrice(level))
            + " · " + KfPaidName(role) + " " + KfNum(level)));
    return rows;
}

json KfRosterPage(int side)
{
    json rows = JsonArray();
    sqlquery query = KfQuery(KfPaidColumns() + " WHERE dead=0 AND tries!=0 AND faction=" + KfNum(side) + " ORDER BY kind,id");
    while (SqlStep(query))
    {
        struct KfRecruit row = KfPaidRow(query);
        string title = "Stráž";
        if (row.kind == KF_MERC) title = "Žoldnéř · pokusy " + KfNum(row.tries);
        rows = JsonArrayInsert(rows, KfLabel("#" + KfNum(row.id) + " · " + KfPaidName(row.role) + " "
            + KfNum(KfPaidLevel(row.xp)) + ". úroveň · " + title));
    }
    if (!JsonGetLength(rows)) rows = JsonArrayInsert(rows, KfLabel("Spolek zatím nikoho nenajal."));
    return rows;
}

void KfPanel(object pc, int page)
{
    object station = GetLocalObject(pc, "kf_console");
    int side = KfMember(pc);
    int local = GetLocalInt(station, "kf_guildmaster");
    struct KfWar war = KfReadWar();
    if (side != local || !side || (page && page != 4 && !KfCommander(pc))) page = 0;
    json rows;
    if (page == 1) rows = KfCommandPage(pc, side, war);
    else if (page == 2 || page == 3) rows = KfContractPage(pc, side, page - 1);
    else if (page == 4) rows = KfRosterPage(side);
    else rows = KfStatus(pc, local, war);
    if (page) rows = JsonArrayInsert(rows, KfButton("status", "Zpět k přehledu"));
    int token = NuiFindWindow(pc, KF_WINDOW);
    if (token > 0) NuiSetGroupLayout(pc, token, "kf_body", NuiCol(rows));
    else
    {
        json layout = NuiId(NuiGroup(NuiCol(rows), FALSE), "kf_body");
        json window = NuiWindow(layout, NuiBind("title"), NuiRect(-1.0, -1.0, 575.0, 490.0),
            JSON_TRUE, JSON_FALSE, JSON_TRUE, JSON_FALSE, JSON_TRUE);
        token = NuiCreate(pc, window, KF_WINDOW, "kf_ui_evt");
    }
    if (token > 0) NuiSetBind(pc, token, "title", JsonString(GetName(station)));
}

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
    row = JsonArrayInsert(row, KfButton(second, label, 262.0));
    return NuiRow(row);
}

string KfContracts(int side)
{
    sqlquery query = KfQuery("SELECT role,level,tries FROM contract WHERE tries>0 AND faction=" + KfNum(side) + " ORDER BY role");
    string text = "";
    while (SqlStep(query))
    {
        if (text != "") text += "   |   ";
        text += KfRole(SqlGetInt(query, 0)) + " " + KfNum(SqlGetInt(query, 1))
            + ". úroveň · pokusy " + KfNum(SqlGetInt(query, 2));
    }
    if (text == "") return "Bez smluv";
    return text;
}

json KfHeadline(json rows, object pc, struct KfWar war)
{
    int side = KfMember(pc);
    if (side) rows = JsonArrayInsert(rows, KfLabel("Tvůj spolek  ·  " + KfName(side)));
    else rows = JsonArrayInsert(rows, KfLabel("Zápis do spolku je od 5. úrovně."));
    int relic;
    for (relic = 1; relic <= KF_RELIC_COUNT; relic++)
        rows = JsonArrayInsert(rows, KfLabel(KfRelic(relic) + "  ·  " + KfName(KfOwner(relic))));
    if (!war.phase) return JsonArrayInsert(rows, KfLabel("Posádky jsou v pohotovosti."));
    string goal = "Přepad komisaře";
    if (war.relic > 0) goal = KfRelic(war.relic);
    string phase = "Svolání";
    if (war.phase == KF_BATTLE) phase = "Probíhá boj";
    rows = JsonArrayInsert(rows, KfLabel(phase + "  ·  " + KfName(war.attacker) + " proti " + KfName(war.defender)));
    return JsonArrayInsert(rows, KfLabel(goal + "  ·  " + KfNum(KfMax(0, war.deadline - KfNow())) + " s"));
}

json KfStatus(object pc, struct KfWar war)
{
    json rows = KfHeadline(JsonArray(), pc, war);
    int side = KfMember(pc);
    if (!side && !GetLocalInt(pc, "Player_Guild_Number"))
        rows = JsonArrayInsert(rows, KfPair("join1", "Zapsat se ke Strážcům", "join2", "Zapsat se k Žoldákům"));
    if (war.phase && side && (side == war.attacker || side == war.defender))
        rows = JsonArrayInsert(rows, KfButton("front", "Přidat se k boji na stanovišti"));
    struct KfCaptive captive = KfReadCaptive();
    if (captive.id)
    {
        rows = JsonArrayInsert(rows, KfLabel("V zajetí  ·  komisař spolku " + KfName(captive.faction)
            + " u frakce " + KfName(captive.captor)));
        if (side && side != captive.captor)
            rows = JsonArrayInsert(rows, KfButton("rescue", "Vyrazit osvobodit komisaře"));
    }
    struct KfPatrol patrol = KfReadPatrol();
    if (side && patrol.faction && side != patrol.faction)
        rows = JsonArrayInsert(rows, KfButton("patrol", "Vyrazit na hlídku · " + KfName(patrol.faction)));
    if (KfCommander(pc))
        rows = JsonArrayInsert(rows, KfButton("command", "Velení a smlouvy"));
    rows = JsonArrayInsert(rows, KfPair("home1", "Síň slávy v Kandaháru", "home2", "Větrovský hrad"));
    return JsonArrayInsert(rows, KfPair("city1", "Náměstí Kandaháru", "city2", "Větrov"));
}

json KfCommandPage(object pc, struct KfWar war)
{
    int side = KfMember(pc);
    json rows = JsonArrayInsert(JsonArray(), KfLabel(KfName(side) + "  ·  zásoby " + KfNum(KfSupplies(side))
        + "  ·  přidaná stráž " + KfNum(KfWatch(side)) + "/" + KfNum(KF_MAX_WATCH)));
    rows = JsonArrayInsert(rows, KfLabel(KfContracts(side)));
    if (KfReadCaptive().faction == side)
        rows = JsonArrayInsert(rows, KfLabel("Nábor se obnoví po návratu komisaře."));
    else
        rows = JsonArrayInsert(rows, KfPair("watch", "Najmout stráž · " + KfNum(KF_WATCH_COST) + " zásob",
            "contracts", "Najmout žoldnéře"));
    if (war.phase) return JsonArrayInsert(rows, KfLabel("Další výpad lze vypsat po skončení nynějšího."));
    int selected = GetLocalInt(pc, "kf_relic_choice");
    int isEnemy = selected && KfOwner(selected) != side;
    int relic;
    for (relic = 1; relic <= KF_RELIC_COUNT; relic++)
        if (KfOwner(relic) != side)
            rows = JsonArrayInsert(rows, KfButton("relic" + KfNum(relic), KfRelic(relic) + "  ·  " + KfName(KfOwner(relic))));
    if (isEnemy)
    {
        rows = JsonArrayInsert(rows, KfLabel("Vybraný cíl  ·  " + KfRelic(selected)));
        rows = JsonArrayInsert(rows, KfPair("march0", "Svolat hráčskou výpravu",
            "march1", "Svolat výpravu se smlouvami"));
    }
    else rows = JsonArrayInsert(rows, KfLabel("Vyber cizí otisk pro výpad."));
    return rows;
}

json KfContractPage(object pc)
{
    int side = KfMember(pc);
    int role = GetLocalInt(pc, "kf_role_choice");
    int level = GetLocalInt(pc, "kf_level_choice");
    json rows = JsonArrayInsert(JsonArray(), KfLabel("Zásoby " + KfNum(KfSupplies(side))
        + "  ·  až dvě různé role  ·  dva výpady na smlouvu"));
    rows = JsonArrayInsert(rows, KfLabel(KfContracts(side)));
    int i;
    for (i = 1; i <= 3; i++)
        rows = JsonArrayInsert(rows, KfButton("role" + KfNum(i), KfRole(i)));
    rows = JsonArrayInsert(rows, KfPair("level5", "5. úroveň", "level10", "10. úroveň"));
    rows = JsonArrayInsert(rows, KfPair("level15", "15. úroveň", "level20", "20. úroveň"));
    rows = JsonArrayInsert(rows, KfPair("level25", "25. úroveň", "level30", "30. úroveň"));
    if (role && level)
        rows = JsonArrayInsert(rows, KfButton("hire", "Podepsat smlouvu  ·  " + KfRole(role)
            + " " + KfNum(level) + ". úroveň  ·  " + KfNum(KfCost(level)) + " zásob"));
    else if (role)
        rows = JsonArrayInsert(rows, KfLabel(KfRole(role) + " · vyber úroveň."));
    else if (level)
        rows = JsonArrayInsert(rows, KfLabel(KfNum(level) + ". úroveň · vyber roli."));
    else rows = JsonArrayInsert(rows, KfLabel("Vyber roli a úroveň."));
    return JsonArrayInsert(rows, KfButton("command", "Zpět k velení"));
}

void KfPanel(object pc, int page)
{
    if (page && !KfCommander(pc)) page = 0;
    struct KfWar war = KfReadWar();
    json rows = KfStatus(pc, war);
    if (page == 1) rows = KfCommandPage(pc, war);
    if (page == 2) rows = KfContractPage(pc);
    rows = JsonArrayInsert(rows, KfPair("status", "Stav a přesuny", "return", "Vstupní síň Kandelábrie"));
    string title = "Válečný registr";
    if (page == 1) title = "Velení · " + KfName(KfMember(pc));
    if (page == 2) title = "Smluvní žoldnéři";
    int token = NuiFindWindow(pc, KF_WINDOW);
    if (token > 0)
        NuiSetGroupLayout(pc, token, "kf_body", NuiCol(rows));
    else
    {
        json layout = NuiId(NuiGroup(NuiCol(rows), FALSE), "kf_body");
        json window = NuiWindow(layout, NuiBind("title"), NuiRect(-1.0, -1.0, 575.0, 465.0),
            JSON_TRUE, JSON_FALSE, JSON_TRUE, JSON_FALSE, JSON_TRUE);
        token = NuiCreate(pc, window, KF_WINDOW, "kf_ui_evt");
    }
    if (token > 0) NuiSetBind(pc, token, "title", JsonString(title));
}

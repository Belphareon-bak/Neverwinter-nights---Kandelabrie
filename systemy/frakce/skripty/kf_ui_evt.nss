#include "kf_panel"

void KfMarch(object pc, struct KfWar war, int hired)
{
    int side = KfMember(pc);
    int relic = GetLocalInt(pc, "kf_relic_choice");
    int defender = KfOwner(relic);
    if (!relic || !defender || side == defender || war.phase)
    {
        SendMessageToPC(pc, "Zvol volný výpad a otisk v cizí schráně.");
        return;
    }
    if (war.id && KfNow() < war.nextRaid - KF_RAID_PAUSE_SECONDS + 45)
    {
        SendMessageToPC(pc, "Obě posádky po posledním boji sbírají síly. Zkus to za chvíli.");
        return;
    }
    if (hired && KfContracts(side) == "Bez smluv")
    {
        SendMessageToPC(pc, "Nejdřív najmi žoldnéře.");
        return;
    }
    if (!KfDeclare(side, defender, relic, KfPlayerKey(pc), hired, KfLevel(pc))) return;
    KfRaiseBanner(side, defender, relic);
    SendMessageToPC(pc, "Přesuň se přes registr na stanoviště. Svolání potrvá "
        + KfNum(KF_MUSTER_SECONDS) + " sekund.");
}

int KfTravel(object pc, string button, int token)
{
    object destination = OBJECT_INVALID;
    int side = KfMember(pc);
    if (button == "front" && side)
    {
        struct KfWar war = KfReadWar();
        if (war.phase && (side == war.attacker || side == war.defender))
        {
            SetLocalInt(pc, "kf_front", war.id);
            destination = KfSite("entry", war.defender);
            PrintString("KFWAR|FRONT|" + KfNum(war.id) + "|" + KfNum(side));
        }
    }
    else if (button == "rescue" && side)
    {
        struct KfCaptive captive = KfReadCaptive();
        if (captive.id && side != captive.captor && KfNow() < captive.deadline)
        {
            SetLocalInt(pc, "kf_prison", captive.id);
            destination = KfSite("entry", captive.captor);
        }
    }
    else if (button == "patrol" && side)
    {
        struct KfPatrol patrol = KfReadPatrol();
        if (patrol.faction && side != patrol.faction && KfNow() < patrol.deadline)
        {
            SetLocalInt(pc, "kf_patrol", patrol.id);
            destination = GetObjectByTag("kf_patentry");
        }
    }
    else if (button == "home1" || button == "home2")
        destination = KfSite("entry", StringToInt(GetStringRight(button, 1)));
    else if (button == "city1" || button == "city2")
        destination = KfSite("city", StringToInt(GetStringRight(button, 1)));
    else if (button == "return")
        destination = GetObjectByTag("kf_return");
    if (!GetIsObjectValid(destination)) return FALSE;
    if (GetIsInCombat(pc))
    {
        SendMessageToPC(pc, "Přesun je dostupný po opuštění boje.");
        return TRUE;
    }
    NuiDestroy(pc, token);
    KfGo(pc, destination);
    return TRUE;
}

void main()
{
    if (NuiGetEventType() != "click") return;
    object pc = NuiGetEventPlayer();
    int token = NuiGetEventWindow();
    if (token <= 0 || token != NuiFindWindow(pc, KF_WINDOW) || !KfLiving(pc)
        || !KfNear(pc, GetLocalObject(pc, "kf_console"), 5.0)
        || !GetLocalInt(GetModule(), "kf_enabled")) return;
    string button = NuiGetEventElement();
    if (KfTravel(pc, button, token)) return;
    if (button == "join1" || button == "join2")
    {
        SetLocalInt(pc, "kf_enlist", StringToInt(GetStringRight(button, 1)));
        ExecuteScript("kf_pgs", pc);
        KfBonuses();
    }
    if (!KfCommander(pc))
    {
        KfPanel(pc, 0);
        return;
    }
    int side = KfMember(pc);
    int page = 1;
    struct KfWar war = KfReadWar();
    if (button == "status" || button == "join1" || button == "join2") page = 0;
    else if (button == "watch")
    {
        if (war.phase == KF_BATTLE && war.defender == side)
            SendMessageToPC(pc, "Stráž se najímá před bojem.");
        else if (!KfReinforce(side))
            SendMessageToPC(pc, "Chybí zásoby nebo už máš oba obranné oddíly.");
    }
    else if (GetStringLeft(button, 5) == "relic")
        SetLocalInt(pc, "kf_relic_choice", StringToInt(GetStringRight(button, 1)));
    else if (button == "march0" || button == "march1")
    {
        KfMarch(pc, war, button == "march1");
        page = 0;
    }
    else if (button == "contracts") page = 2;
    else if (GetStringLeft(button, 4) == "role")
    {
        SetLocalInt(pc, "kf_role_choice", StringToInt(GetStringRight(button, 1)));
        page = 2;
    }
    else if (GetStringLeft(button, 5) == "level")
    {
        SetLocalInt(pc, "kf_level_choice", StringToInt(GetSubString(button, 5, 2)));
        page = 2;
    }
    else if (button == "hire")
    {
        int level = GetLocalInt(pc, "kf_level_choice");
        if (level > KfLevel(pc))
            SendMessageToPC(pc, "Pro tento nábor potřebuješ vyšší vlastní úroveň.");
        else if (!KfHire(side, GetLocalInt(pc, "kf_role_choice"), level))
            SendMessageToPC(pc, "Chybí zásoby, místo v oddílu nebo už máš smlouvu s touto rolí.");
        else SendMessageToPC(pc, "Smlouva platí na dva výpady.");
        page = 2;
    }
    KfPanel(pc, page);
}

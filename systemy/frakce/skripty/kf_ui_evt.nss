#include "kf_panel"

void KfMarch(object pc, struct KfWar war)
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
        SendMessageToPC(pc, "Obě posádky po boji sbírají síly. Výpad půjde svolat za chvíli.");
        return;
    }
    if (!KfDeclare(side, defender, relic, KfPlayerKey(pc), KF_ROSTER_RAID, KfLevel(pc))) return;
    KfRaiseBanner(side, defender, relic);
    SendMessageToPC(pc, "Přesuň se přes gildmistra na stanoviště. Svolání potrvá "
        + KfNum(KF_MUSTER_SECONDS) + " sekund.");
}

int KfTravel(object pc, string button, int token, int local)
{
    int side = KfMember(pc);
    if (!side) return FALSE;
    object destination = OBJECT_INVALID;
    string participation = "";
    int recordId = 0;
    if (button == "home" && side != local) destination = KfSite("entry", side);
    if (side == local && button == "front")
    {
        struct KfWar war = KfReadWar();
        if (war.phase && (side == war.attacker || side == war.defender))
        {
            participation = "kf_front";
            recordId = war.id;
            destination = KfSite("entry", war.defender);
        }
    }
    if (side == local && button == "rescue")
    {
        struct KfCaptive captive = KfReadCaptive();
        if (captive.id && side != captive.captor && KfNow() < captive.deadline)
        {
            participation = "kf_prison";
            recordId = captive.id;
            destination = KfSite("entry", captive.captor);
        }
    }
    if (side == local && button == "patrol")
    {
        struct KfPatrol patrol = KfReadPatrol();
        if (patrol.faction && side != patrol.faction && KfNow() < patrol.deadline)
        {
            participation = "kf_patrol";
            recordId = patrol.id;
            destination = GetObjectByTag("kf_patentry");
        }
    }
    if (!GetIsObjectValid(destination)) return FALSE;
    if (GetIsInCombat(pc))
    {
        SendMessageToPC(pc, "Přesun je dostupný po opuštění boje.");
        return TRUE;
    }
    if (participation != "") SetLocalInt(pc, participation, recordId);
    if (participation == "kf_front") PrintString("KFWAR|FRONT|" + KfNum(recordId) + "|" + KfNum(side));
    NuiDestroy(pc, token);
    KfGo(pc, destination);
    return TRUE;
}

void KfPaidDialogue(object pc, object unit, string button)
{
    if (!KfPaidControl(pc, unit)) return;
    if (button == "buff")
    {
        if (GetMaster(unit) == pc) KfPaidBuff(unit, pc);
        return;
    }
    if (GetLocalInt(unit, "kf_paid_front") || GetIsInCombat(unit)) return;
    if (button == "follow" || button == "stay")
    {
        KfTakePaidXP(pc, 0);
        SetLocalObject(unit, "kf_handler", pc);
        SetLocalInt(unit, "kf_stay", button == "stay");
        SetLocalLocation(unit, "kf_hold_post", GetLocation(unit));
        SetCommandable(TRUE, unit);
        KfAttach(unit, pc);
        AssignCommand(unit, ClearAllActions(TRUE));
        if (button == "stay") SetCommandable(FALSE, unit);
        PrintString("KFWAR|ORDER|" + KfNum(GetLocalInt(unit, "kf_paid_id")) + "|" + button);
    }
    else if (button == "post" && GetMaster(unit) == pc)
    {
        KfTakePaidXP(pc, 0);
        DeleteLocalObject(unit, "kf_handler");
        DeleteLocalInt(unit, "kf_stay");
        SetCommandable(TRUE, unit);
        KfAttach(unit, OBJECT_INVALID);
        AssignCommand(unit, ClearAllActions(TRUE));
    }
}

void KfEndSale(object master)
{
    DeleteLocalInt(master, "kf_sale");
}

void KfCompleteHire(object pc, object master, int side, int kind, int role, int level, int before, int page)
{
    int paid = GetGold(master) - before;
    int id = 0;
    if (paid == KfPaidPrice(level) && KfExec("BEGIN IMMEDIATE"))
    {
        id = KfRecordRecruit(side, kind, role, level);
        if (!KfCommit(id != 0)) id = 0;
    }
    if (paid > 0)
    {
        AssignCommand(master, TakeGoldFromCreature(paid, master, TRUE));
        if (!id && GetIsObjectValid(pc)) GiveGoldToCreature(pc, paid);
    }
    AssignCommand(master, ActionDoCommand(KfEndSale(master)));
    if (id)
    {
        SendMessageToPC(pc, "Najatý společník #" + KfNum(id) + " čeká na stanovišti.");
        PrintString("KFWAR|HIRED|" + KfNum(id) + "|" + KfNum(side) + "|" + KfNum(paid));
        KfTickRoster(KfReadWar());
    }
    else SendMessageToPC(pc, "Gildmistr nábor neuzavřel.");
    if (GetLocalObject(pc, "kf_console") == master && NuiFindWindow(pc, KF_WINDOW) > 0) KfPanel(pc, page);
}

int KfQueueHire(object pc, object master, int side, int page)
{
    int role = GetLocalInt(pc, "kf_paid_choice");
    int level = GetLocalInt(pc, "kf_level_choice");
    int price = KfPaidPrice(level);
    if (!price || GetGold(pc) < price || !KfPaidRoleAllowed(side, role)
        || KfReadCaptive().faction == side || GetLocalInt(master, "kf_sale")) return FALSE;
    int before = GetGold(master);
    SetLocalInt(master, "kf_sale", TRUE);
    // Převod zlata je akcí enginu. Dokončení běží až za akcí v téže frontě.
    AssignCommand(master, TakeGoldFromCreature(price, pc, FALSE));
    AssignCommand(master, ActionDoCommand(KfCompleteHire(pc, master, side, page - 1, role, level, before, page)));
    return TRUE;
}

void main()
{
    if (NuiGetEventType() != "click") return;
    object pc = NuiGetEventPlayer();
    object station = GetLocalObject(pc, "kf_console");
    int token = NuiGetEventWindow();
    if (token <= 0 || token != NuiFindWindow(pc, KF_WINDOW) || !KfLiving(pc)
        || !KfNear(pc, station, 5.0) || !GetLocalInt(GetModule(), "kf_enabled")) return;
    string button = NuiGetEventElement();
    if (GetLocalInt(station, "kf_paid_id"))
    {
        KfPaidDialogue(pc, station, button);
        KfPanel(pc, 0);
        return;
    }
    int local = GetLocalInt(station, "kf_guildmaster");
    if (KfTravel(pc, button, token, local)) return;
    if (local && button == "join")
    {
        SetLocalInt(pc, "kf_enlist", local);
        ExecuteScript("kf_pgs", pc);
        KfBonuses();
    }
    int page = 0;
    int side = KfMember(pc);
    if (side && side == local && button == "roster") page = 4;
    if (side && side == local && KfCommander(pc))
    {
        if (button == "command") page = 1;
        if (GetStringLeft(button, 5) == "relic")
        {
            SetLocalInt(pc, "kf_relic_choice", StringToInt(GetStringRight(button, 1)));
            page = 1;
        }
        if (button == "march") KfMarch(pc, KfReadWar());
        if (button == "guard" || button == "merc")
        {
            page = 2;
            if (button == "merc") page = 3;
            SetLocalInt(pc, "kf_recruit_page", page);
            DeleteLocalInt(pc, "kf_paid_choice");
            DeleteLocalInt(pc, "kf_level_choice");
        }
        int choice = GetLocalInt(pc, "kf_recruit_page");
        if (choice == 2 || choice == 3)
        {
            if (GetStringLeft(button, 4) == "role")
            {
                SetLocalInt(pc, "kf_paid_choice", StringToInt(GetStringRight(button, 1)));
                page = choice;
            }
            if (GetStringLeft(button, 5) == "level")
            {
                SetLocalInt(pc, "kf_level_choice", StringToInt(GetStringRight(button, 2)));
                page = choice;
            }
            if (button == "hire")
            {
                if (!KfQueueHire(pc, station, side, choice))
                    SendMessageToPC(pc, "Nábor je zaneprázdněný nebo chybí zlato či výběr.");
                page = choice;
            }
        }
    }
    KfPanel(pc, page);
}

#include "kf_panel"

void KfClaim(object pc, object station)
{
    struct KfWar war = KfReadWar();
    if (!KfStrongholdBattle(war) || war.leader == "" || war.relic == 0
        || KfNow() >= war.deadline || war.defender != GetLocalInt(station, "kf_station")
        || KfScene(KF_SIEGE) != war.id || KfMember(pc) != war.attacker
        || GetLocalInt(pc, "kf_front") != war.id)
    {
        SendMessageToPC(pc, GetDescription(station));
        return;
    }
    if (KfCountAlive(KF_SIEGE, 1, 4) || KfLivingPaidGuard(war))
    {
        SendMessageToPC(pc, "Schránu stále brání živá posádka.");
        return;
    }
    KfSettle(war, 1);
    KfBonuses();
}

void KfRescue(object pc, object station)
{
    struct KfCaptive captive = KfReadCaptive();
    if (!captive.id || captive.captor != GetLocalInt(station, "kf_station")
        || KfNow() >= captive.deadline)
    {
        SendMessageToPC(pc, "Klec je prázdná.");
        return;
    }
    if (!KfMember(pc) || KfMember(pc) == captive.captor || GetLocalInt(pc, "kf_prison") != captive.id
        || KfScene(KF_PRISON) != captive.id || KfCountAlive(KF_PRISON, 1, 2))
    {
        SendMessageToPC(pc, "V registru se přidej k záchraně a nejdřív zneškodni stráže.");
        return;
    }
    if (!KfLiberate(captive, TRUE)) return;
    AssignCommand(station, PlayAnimation(ANIMATION_PLACEABLE_OPEN));
    KfClean(KF_PRISON);
    KfScribes(KfReadCaptive());
    KfMessage("Komisař spolku " + KfName(captive.faction) + " byl vysvobozen.");
    PrintString("KFWAR|RESCUE|" + KfNum(captive.id));
}

void KfInteract(object pc, object station)
{
    if (!GetIsPC(pc) || !KfLiving(pc) || !KfNear(pc, station, 4.5)) return;
    if (!GetLocalInt(GetModule(), "kf_enabled"))
    {
        SendMessageToPC(pc, "Válečný registr je mimo provoz.");
        return;
    }
    int operation = GetLocalInt(station, "kf_action");
    if (operation == 1)
    {
        SetLocalObject(pc, "kf_console", station);
        KfPanel(pc, 0);
    }
    else if (operation == 2) KfClaim(pc, station);
    else if (operation == 3) KfRescue(pc, station);
    else if (operation == 4) KfSearchCache(pc, station, GetLocalInt(station, "kf_station"));
}

#include "kf_store"

const int KF_SLOTS = 8;
const int KF_EXPEDITION_FIRST = 11;

int KfCommander(object pc)
{
    return KfMember(pc) != 0 && GetLocalInt(pc, "Player_Guild_Rank") >= 5;
}

int KfLiving(object actor)
{
    return GetIsObjectValid(actor) && !GetIsDead(actor) && GetCurrentHitPoints(actor) > 0;
}

string KfPlayerKey(object pc)
{
    return GetPCPublicCDKey(pc, TRUE) + "|" + GetPCPlayerName(pc) + "|" + GetName(pc, TRUE);
}

int KfLevel(object pc)
{
    return KfMin(KfMaxLevel(), KfMax(5, (GetHitDice(pc) + 2) / 5 * 5));
}

object KfSite(string label, int side)
{
    return GetObjectByTag("kf_" + label + KfNum(side));
}

int KfNear(object source, object destination, float distance)
{
    return GetIsObjectValid(source) && GetIsObjectValid(destination)
        && GetArea(source) == GetArea(destination)
        && GetDistanceBetween(source, destination) <= distance;
}

void KfMessage(string message)
{
    object pc;
    for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
        if (KfMember(pc)) SendMessageToPC(pc, "[Frakce] " + message);
}

void KfGo(object pc, object destination)
{
    if (!GetIsObjectValid(destination) || !KfLiving(pc)) return;
    AssignCommand(pc, ClearAllActions(TRUE));
    AssignCommand(pc, ActionJumpToLocation(GetLocation(destination)));
}

string KfRuntime(int kind, int slot)
{
    return "kf_scene_" + KfNum(kind) + "_" + KfNum(slot);
}

object KfUnit(int kind, int slot)
{
    return GetLocalObject(GetModule(), KfRuntime(kind, slot));
}

int KfScene(int kind)
{
    return GetLocalInt(GetModule(), KfRuntime(kind, 0));
}

void KfClean(int kind)
{
    object module = GetModule();
    int slot;
    for (slot = 1; slot <= KF_SLOTS; slot++)
    {
        object unit = KfUnit(kind, slot);
        if (GetIsObjectValid(unit)) DestroyObject(unit);
        DeleteLocalObject(module, KfRuntime(kind, slot));
    }
    DeleteLocalInt(module, KfRuntime(kind, 0));
}

object KfSpawn(int kind, int id, int slot, int side, int role, int level, object anchor, int offset)
{
    if (KfIsLoss(kind, id, slot)) return OBJECT_INVALID;
    object unit = KfUnit(kind, slot);
    if (GetIsObjectValid(unit)) return unit;
    if (!GetIsObjectValid(anchor)) return OBJECT_INVALID;
    vector point = GetPosition(anchor);
    point.x += IntToFloat(offset / 2) * 1.7;
    point.y += IntToFloat(offset % 2) * 1.7;
    location position = Location(GetArea(anchor), point, GetFacing(anchor));
    point.z = GetGroundHeight(position);
    position = Location(GetArea(anchor), point, GetFacing(anchor));
    int attacking = kind == KF_SIEGE && slot >= 5;
    string template = "kf_unit";
    if (side == KF_OLATH)
    {
        template = "kf_ddef";
        if (attacking) template = "kf_datk";
    }
    else if (side == KF_DRUIDS)
    {
        template = "kf_gdef";
        if (attacking) template = "kf_gatk";
    }
    else if (attacking) template = "kf_raid";
    template += KfNum(role);
    if (kind == KF_CITY_GUARD) template = "kf_city" + KfNum(side);
    unit = CreateObject(OBJECT_TYPE_CREATURE, template + "_" + KfNum(level), position);
    if (!GetIsObjectValid(unit))
    {
        PrintString("KFWAR|SPAWN_ERROR|" + KfNum(kind) + "|" + KfNum(slot));
        return unit;
    }
    SetLocalInt(unit, "kf_kind", kind);
    SetLocalInt(unit, "kf_event", id);
    SetLocalInt(unit, "kf_slot", slot);
    SetLocalInt(unit, "kf_side", side);
    SetLocalInt(unit, "kf_role", role);
    SetLocalObject(unit, "kf_anchor", anchor);
    SetLocalObject(GetModule(), KfRuntime(kind, slot), unit);
    if (kind >= KF_EXPEDITION_FIRST)
    {
        SetEventScript(unit, EVENT_SCRIPT_CREATURE_ON_MELEE_ATTACKED, "kf_exp_attk");
        SetEventScript(unit, EVENT_SCRIPT_CREATURE_ON_DAMAGED, "kf_exp_attk");
    }
    SetAILevel(unit, AI_LEVEL_NORMAL);
    string title = KfRole(role);
    if (side == KF_OLATH && role == 3) title = "Kněžka";
    if (side == KF_DRUIDS) title = "Hraničář";
    if (side == KF_DRUIDS && role == 3) title = "Druid";
    if (kind != KF_CITY_GUARD) SetName(unit, title + " • " + KfName(side));
    object arrows = GetItemInSlot(INVENTORY_SLOT_ARROWS, unit);
    if (GetIsObjectValid(arrows)) SetItemStackSize(arrows, 99);
    int itemSlot;
    for (itemSlot = 0; itemSlot < NUM_INVENTORY_SLOTS; itemSlot++)
    {
        object item = GetItemInSlot(itemSlot, unit);
        if (GetIsObjectValid(item)) SetDroppableFlag(item, FALSE);
    }
    return unit;
}

int KfPlaced(int kind, int id, int slot, int side, int role, int level, object anchor, int offset)
{
    if (KfIsLoss(kind, id, slot)) return TRUE;
    return GetIsObjectValid(KfSpawn(kind, id, slot, side, role, level, anchor, offset));
}

int KfCountAlive(int kind, int first, int last)
{
    int total = 0;
    int slot;
    for (slot = first; slot <= last; slot++)
        if (KfLiving(KfUnit(kind, slot))) total++;
    return total;
}

#include "kf_roster"

void KfMasters()
{
    int side;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
    {
        string key = "kf_master_" + KfNum(side);
        if (GetIsObjectValid(GetLocalObject(GetModule(), key))) continue;
        object mark = KfSite("desk", side);
        if (!GetIsObjectValid(mark)) continue;
        string template = "kf_master";
        if (side == KF_OLATH) template = "kf_dmaster";
        if (side == KF_DRUIDS) template = "kf_gmaster";
        object master = CreateObject(OBJECT_TYPE_CREATURE, template, GetLocation(mark));
        if (!GetIsObjectValid(master)) continue;
        SetLocalInt(master, "kf_guildmaster", side);
        SetLocalObject(GetModule(), key, master);
        SetName(master, "Gildmistr • " + KfName(side));
    }
}

void KfCreateBattle(struct KfWar war)
{
    object attack = KfSite("attack", war.defender);
    object guard = KfSite("defend", war.defender);
    int okay = TRUE;
    int watch = 0;
    if (war.hired == 1) watch = KfWatch(war.defender);
    if (war.leader == "" && KfHoldings(war.defender) >= 2 && watch == 0) watch = 1;
    int n;
    for (n = 0; n < 2 + watch; n++)
    {
        int role = 1;
        if (n == 1) role = 2;
        if (n == 1 && war.defender == KF_DRUIDS) role = 3;
        if (n == 3) role = 3;
        if (!KfPlaced(KF_SIEGE, war.id, n + 1, war.defender, role, war.level, guard, n)) okay = FALSE;
    }
    if (war.leader == "")
    {
        int count = 3;
        if (KfHoldings(war.defender) - KfHoldings(war.attacker) > 1 || war.relic == 0) count = 4;
        int a;
        for (a = 0; a < count; a++)
        {
            int kind = 1;
            if (a == 2 || (a == 1 && war.attacker == KF_OLATH)) kind = 2;
            if (a == 3 || (a == 1 && war.attacker == KF_DRUIDS)) kind = 3;
            if (!KfPlaced(KF_SIEGE, war.id, a + 5, war.attacker, kind, war.level, attack, a)) okay = FALSE;
        }
    }
    else if (war.hired == 1)
    {
        sqlquery query = KfQuery("SELECT role,level FROM deployment ORDER BY role");
        while (SqlStep(query))
        {
            int roleInContract = SqlGetInt(query, 0);
            if (!KfPlaced(KF_SIEGE, war.id, 4 + roleInContract, war.attacker,
                roleInContract, SqlGetInt(query, 1), attack, roleInContract - 1)) okay = FALSE;
        }
    }
    if (okay)
    {
        SetLocalInt(GetModule(), KfRuntime(KF_SIEGE, 0), war.id);
        PrintString("KFWAR|FIELD|" + KfNum(war.id) + "|" + KfNum(war.attacker) + "|" + KfNum(war.defender));
    }
}

int KfOpposes(object pc, object unit, struct KfWar war, struct KfCaptive captive, struct KfPatrol patrol)
{
    int faction = KfMember(pc);
    if (!faction || !KfLiving(pc) || !KfNear(pc, unit, 23.0)
        || !KfNear(pc, GetLocalObject(unit, "kf_anchor"), 27.0)) return FALSE;
    int side = GetLocalInt(unit, "kf_side");
    int kind = GetLocalInt(unit, "kf_kind");
    if (kind == KF_SIEGE || kind == KF_CITY_GUARD)
        return GetLocalInt(pc, "kf_front") == war.id && faction != side
            && (faction == war.attacker || faction == war.defender);
    if (kind == KF_PRISON)
        return GetLocalInt(pc, "kf_prison") == captive.id && faction != side;
    return GetLocalInt(pc, "kf_patrol") == patrol.id && faction != side;
}

int KfDruidCast(object unit, object target)
{
    if (GetCurrentAction(unit) == ACTION_CASTSPELL) return TRUE;
    if (GetLocalInt(unit, "kf_side") != KF_DRUIDS || GetLocalInt(unit, "kf_role") != 3
        || GetLocalInt(unit, "kf_flame") || !KfNear(unit, target, 15.0)) return FALSE;
    SetLocalInt(unit, "kf_flame", TRUE);
    AssignCommand(unit, ClearAllActions());
    AssignCommand(unit, ActionCastSpellAtObject(SPELL_FLAME_LASH, target, METAMAGIC_NONE, TRUE));
    return TRUE;
}

void KfFight(int kind, struct KfWar war, struct KfCaptive captive, struct KfPatrol patrol)
{
    int slot;
    for (slot = 1; slot <= KF_SLOTS; slot++)
    {
        object unit = KfUnit(kind, slot);
        if (!KfLiving(unit)) continue;
        int side = GetLocalInt(unit, "kf_side");
        object target = OBJECT_INVALID;
        float distance = 25.0;
        int rival;
        for (rival = 1; rival <= KF_SLOTS; rival++)
        {
            object other = KfUnit(kind, rival);
            if (!KfLiving(other) || other == unit) continue;
            if (side == GetLocalInt(other, "kf_side"))
            {
                if (GetLocalInt(unit, "kf_role") == 3 && !GetLocalInt(unit, "kf_heal")
                    && KfNear(unit, other, 11.0) && GetCurrentHitPoints(other) * 2 < GetMaxHitPoints(other))
                {
                    SetLocalInt(unit, "kf_heal", TRUE);
                    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(5 + GetHitDice(unit)), other);
                    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_HEALING_S), other);
                }
                continue;
            }
            if (KfNear(unit, other, distance))
            {
                target = other;
                distance = GetDistanceBetween(unit, other);
            }
        }
        object pc;
        for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
        {
            if (!KfOpposes(pc, unit, war, captive, patrol)) continue;
            SetIsTemporaryEnemy(pc, unit, TRUE, 60.0);
            SetIsTemporaryEnemy(unit, pc, TRUE, 60.0);
            if (KfNear(unit, pc, distance))
            {
                target = pc;
                distance = GetDistanceBetween(unit, pc);
            }
        }
        object hired = KfPaidRival(unit, distance);
        if (GetIsObjectValid(hired))
        {
            SetIsTemporaryEnemy(hired, unit, TRUE, 12.0);
            SetIsTemporaryEnemy(unit, hired, TRUE, 12.0);
            target = hired;
        }
        if (GetIsObjectValid(target))
        {
            if (KfDruidCast(unit, target)) continue;
            if (GetLocalObject(unit, "kf_target") != target || GetCurrentAction(unit) != ACTION_ATTACKOBJECT)
            {
                SetLocalObject(unit, "kf_target", target);
                AssignCommand(unit, ClearAllActions());
                AssignCommand(unit, ActionAttack(target));
            }
            continue;
        }
        if (GetIsObjectValid(GetLocalObject(unit, "kf_target")))
            AssignCommand(unit, ClearAllActions());
        DeleteLocalObject(unit, "kf_target");
        object goal = GetLocalObject(unit, "kf_anchor");
        if (kind == KF_SIEGE && side == war.attacker && war.leader == "")
        {
            if (war.relic == 0) goal = KfSite("scribe", war.defender);
            else goal = KfSite("goal", war.defender);
        }
        else if (kind == KF_SIEGE && side == war.attacker)
        {
            object caller;
            for (caller = GetFirstPC(); GetIsObjectValid(caller); caller = GetNextPC())
                if (KfLiving(caller) && GetArea(caller) == GetArea(unit) && KfPlayerKey(caller) == war.leader)
                    goal = caller;
        }
        if (!KfNear(unit, goal, 2.5) && GetIsObjectValid(goal)
            && GetCurrentAction(unit) != ACTION_MOVETOPOINT)
        {
            AssignCommand(unit, ClearAllActions());
            AssignCommand(unit, ActionMoveToLocation(GetLocation(goal), TRUE));
        }
    }
}

void KfShowHoldings()
{
    int side;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
    {
        object claim = KfSite("claim", side);
        string title = "Schrána otisků";
        string description = "";
        int relic;
        for (relic = 1; relic <= KF_RELIC_COUNT; relic++)
            if (KfOwner(relic) == side) description += "\n" + KfRelic(relic);
        if (description == "") description = "\nSchrána je prázdná.";
        SetName(claim, title + " • " + KfName(side));
        SetDescription(claim, title + " drží " + KfName(side) + "." + description);
    }
}

void KfSettle(struct KfWar war, int result)
{
    if (result == 1 && war.relic && KfHoldings(war.attacker) >= KF_RELIC_CAP)
        result = 0;
    if (!KfFinish(war, result)) return;
    KfClean(KF_SIEGE);
    if (war.stage)
    {
        KfClean(KF_CITY_GUARD);
        KfTickRoster(KfReadWar());
    }
    KfShowHoldings();
    PrintString("KFWAR|RESULT|" + KfNum(war.id) + "|" + KfNum(result) + "|" + KfNum(war.relic));
    if (result == 1 && war.relic > 0)
        KfMessage(KfName(war.attacker) + " drží " + KfRelic(war.relic) + ".");
    else if (result == 1)
        KfMessage(KfName(war.attacker) + " zajali komisaře " + KfName(war.defender) + ".");
    else if (result == 0 && (war.stage == KF_MARCHING || war.stage == KF_TO_STRONGHOLD))
        KfMessage("Výprava nedorazila k cíli včas.");
    else if (result == 0)
        KfMessage(KfName(war.defender) + " uhájili stanoviště.");
    else if (result == -2)
        KfMessage("Výpad přerušila chyba při nástupu. Smluvní oddíl má pokus vrácený.");
    else
        KfMessage("Výpad skončil před nástupem výpravy.");
}

int KfLeaderReady(struct KfWar war)
{
    object pc;
    for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
        if (KfCommander(pc) && KfMember(pc) == war.attacker && KfLiving(pc)
            && KfPlayerKey(pc) == war.leader && GetLocalInt(pc, "kf_front") == war.id
            && GetArea(pc) == GetArea(KfSite("entry", war.defender))) return TRUE;
    return FALSE;
}

void KfStartRaidClock()
{
    object module = GetModule();
    if (GetLocalInt(module, "kf_raid_clock")) return;
    SetLocalInt(module, "kf_raid_clock", TRUE);
    AssignCommand(module, DelayCommand(0.1, ExecuteScript("kf_raid_tick", module)));
}

void KfRaiseBanner(int from, int to, int relic)
{
    string objective = "přepad komisaře";
    if (relic) objective = KfRelic(relic);
    KfMessage(KfName(from) + " svolávají výpad. Cíl je " + KfName(to) + " / " + objective + ".");
    KfStartRaidClock();
}

int KfPresence()
{
    int presence;
    object pc;
    for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
    {
        int side = KfMember(pc);
        if (!side) continue;
        presence = presence | (1 << (side - 1));
    }
    return presence;
}

void KfAuto(struct KfWar previous, int presence)
{
    struct KfCaptive captive = KfReadCaptive();
    int best = -999;
    int attacker = 0;
    int defender = 0;
    int from;
    for (from = 1; from <= KF_FACTION_COUNT; from++)
    {
        if (presence & (1 << (from - 1))) continue;
        int to;
        for (to = 1; to <= KF_FACTION_COUNT; to++)
        {
            if (from == to) continue;
            int holdings = KfHoldings(to);
            int owned = KfHoldings(from);
            if ((!holdings || owned >= KF_RELIC_CAP) && captive.id) continue;
            int score = 5 * holdings - 5 * owned + Random(13);
            if (from == previous.attacker) score -= 5;
            if (to == previous.defender) score -= 3;
            if (from >= 3 && Random(3) == 0) score += 4;
            if (score <= best) continue;
            attacker = from;
            defender = to;
            best = score;
        }
    }
    if (!attacker) return;
    int relic = KfFirstRelic(defender);
    if (KfHoldings(attacker) >= KF_RELIC_CAP
        || (!captive.id && ((attacker >= 3 && Random(2) == 0) || Random(4) == 0))) relic = 0;
    int total = 0;
    int players = 0;
    object pc;
    for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
    {
        if (!KfMember(pc)) continue;
        total += KfLevel(pc);
        players++;
    }
    int level = 10;
    if (players) level = KfMin(20, KfMax(5, ((total / players + 2) / 5) * 5));
    if (KfDeclare(attacker, defender, relic, "", FALSE, level)) KfRaiseBanner(attacker, defender, relic);
}

void KfScribes(struct KfCaptive captive)
{
    object module = GetModule();
    int side;
    for (side = 1; side <= KF_FACTION_COUNT; side++)
    {
        string key = "kf_commissioner" + KfNum(side);
        object npc = GetLocalObject(module, key);
        int inJail = captive.id != 0 && captive.faction == side;
        object anchor = KfSite("scribe", side);
        if (inJail) anchor = KfSite("cage", captive.captor);
        if (GetIsObjectValid(npc) && GetLocalInt(npc, "kf_jailed") != inJail)
        {
            DestroyObject(npc);
            npc = OBJECT_INVALID;
        }
        if (!GetIsObjectValid(npc) && GetIsObjectValid(anchor))
        {
            vector point = GetPosition(anchor);
            if (inJail) point.z += 0.1;
            string template = "kf_scribe";
            if (side == KF_OLATH) template = "kf_dscribe";
            if (side == KF_DRUIDS) template = "kf_gscribe";
            npc = CreateObject(OBJECT_TYPE_CREATURE, template, Location(GetArea(anchor), point, GetFacing(anchor)));
            if (!GetIsObjectValid(npc)) continue;
            SetPlotFlag(npc, TRUE);
            SetLocalInt(npc, "kf_jailed", inJail);
            SetLocalObject(module, key, npc);
            string title = "Válečný komisař";
            if (inJail) title = "Zajatý komisař";
            SetName(npc, title + " • " + KfName(side));
        }
    }
}

void KfPrison(struct KfCaptive captive, int now)
{
    if (captive.id && now >= captive.deadline && KfLiberate(captive, FALSE))
    {
        KfMessage("Zajatý komisař unikl při střídání stráží.");
        captive = KfReadCaptive();
    }
    if (!captive.id && KfScene(KF_PRISON)) KfClean(KF_PRISON);
    if (captive.id && KfScene(KF_PRISON) != captive.id)
    {
        if (KfScene(KF_PRISON)) KfClean(KF_PRISON);
        object marker = KfSite("prison", captive.captor);
        object cage = KfSite("cage", captive.captor);
        AssignCommand(cage, PlayAnimation(ANIMATION_PLACEABLE_CLOSE));
        if (KfPlaced(KF_PRISON, captive.id, 1, captive.captor, 1, 10, marker, 0)
            && KfPlaced(KF_PRISON, captive.id, 2, captive.captor, 2, 10, marker, 1))
            SetLocalInt(GetModule(), KfRuntime(KF_PRISON, 0), captive.id);
    }
    KfScribes(captive);
}

void KfPatrolScene(struct KfPatrol patrol, int now)
{
    object cache = GetObjectByTag("kf_cache");
    if (!patrol.faction) return;
    if (now >= patrol.deadline)
    {
        if (!KfExec("UPDATE patrol SET faction=0,next_patrol="
            + KfNum(now + KF_PATROL_PAUSE_SECONDS + Random(80)) + " WHERE id=" + KfNum(patrol.id))) return;
        KfClean(KF_PATROL);
        object item;
        for (item = GetFirstItemInInventory(cache); GetIsObjectValid(item); item = GetNextItemInInventory(cache))
            DestroyObject(item);
        AssignCommand(cache, PlayAnimation(ANIMATION_PLACEABLE_CLOSE));
        SetLocked(cache, TRUE);
        KfExec("DELETE FROM casualty WHERE kind=3 AND id=" + KfNum(patrol.id));
        return;
    }
    if (KfScene(KF_PATROL) != patrol.id)
    {
        object point = GetObjectByTag("kf_patattack");
        if (KfPlaced(KF_PATROL, patrol.id, 1, patrol.faction, 1, 10, point, 0)
            && KfPlaced(KF_PATROL, patrol.id, 2, patrol.faction, 2, 10, point, 1))
            SetLocalInt(GetModule(), KfRuntime(KF_PATROL, 0), patrol.id);
    }
    if (KfScene(KF_PATROL) == patrol.id && KfCountAlive(KF_PATROL, 1, 2) == 0)
        SetLocked(cache, FALSE);
}

void KfBonus(object pc, int relic, int side)
{
    string tag = "kf_relic_" + KfNum(relic);
    int active = side && KfOwner(relic) == side;
    int current = FALSE;
    effect item;
    for (item = GetFirstEffect(pc); GetIsEffectValid(item); item = GetNextEffect(pc))
    {
        string found = GetEffectTag(item);
        if (found == "kf_relic") RemoveEffect(pc, item);
        if (found != tag) continue;
        if (active && GetEffectDurationRemaining(item) >= 7 && !current) current = TRUE;
        else RemoveEffect(pc, item);
    }
    if (!active || current) return;
    effect blessing;
    if (relic == KF_PERLA) blessing = EffectAttackIncrease(2);
    if (relic == KF_SAFIR) blessing = EffectSavingThrowIncrease(SAVING_THROW_ALL, 2);
    if (relic == KF_KORPUS) blessing = EffectACIncrease(2, AC_DODGE_BONUS);
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, TagEffect(SupernaturalEffect(blessing), tag), pc, 16.0);
}

void KfBonuses()
{
    object pc;
    for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
    {
        int side = KfMember(pc);
        KfBonus(pc, KF_PERLA, side);
        KfBonus(pc, KF_SAFIR, side);
        KfBonus(pc, KF_KORPUS, side);
    }
}

#include "kf_expedition"

void KfUpdate()
{
    if (!GetLocalInt(GetModule(), "kf_enabled")) return;
    int now = KfNow();
    if (now <= 0) return;
    struct KfWar war = KfReadWar();
    object trainee;
    for (trainee = GetFirstPC(); GetIsObjectValid(trainee); trainee = GetNextPC()) KfTakePaidXP(trainee, 0);
    KfTickRoster(war);
    struct KfCaptive captive = KfReadCaptive();
    struct KfPatrol patrol = KfReadPatrol();
    KfPrison(captive, now);
    KfPatrolScene(patrol, now);
    if (KfScene(KF_PRISON)) KfFight(KF_PRISON, war, captive, patrol);
    if (KfScene(KF_PATROL)) KfFight(KF_PATROL, war, captive, patrol);
    KfBonuses();
    int presence = KfPresence();
    if (war.phase) KfStartRaidClock();
    else if (now >= war.nextRaid) KfAuto(war, presence);
}

#include "kf_route"

void KfAdvanceRaid(struct KfWar war, int now)
{
    if (war.stage && war.stage != KF_STRONGHOLD_FIGHT)
    {
        KfAdvanceRoute(war, now);
        return;
    }
    if (war.phase == KF_MUSTER)
    {
        if (now < war.deadline) return;
        if (war.leader != "" && !KfLeaderReady(war))
        {
            if (now >= war.deadline + 60) KfSettle(war, -1);
            return;
        }
        if (!KfArm(war)) return;
        war = KfReadWar();
        KfMessage("Výpad začal. O výsledku rozhodne boj na stanovišti.");
    }
    if (now >= war.deadline)
    {
        if (KfScene(KF_SIEGE) != war.id)
            KfSettle(war, -2);
        else KfSettle(war, 0);
        return;
    }
    if (KfScene(KF_SIEGE) != war.id) KfCreateBattle(war);
    if (KfScene(KF_SIEGE) != war.id) return;
    KfTickRoster(war, TRUE);
    struct KfCaptive captive;
    struct KfPatrol patrol;
    KfFight(KF_SIEGE, war, captive, patrol);
    if (war.leader != "") return;
    if (KfCountAlive(KF_SIEGE, 5, 8) == 0)
    {
        KfSettle(war, 0);
        return;
    }
    if (KfCountAlive(KF_SIEGE, 1, 4) != 0 || KfLivingPaidGuard(war)) return;
    object goal = KfSite("goal", war.defender);
    if (war.relic == 0) goal = KfSite("scribe", war.defender);
    int i;
    for (i = 5; i <= 8; i++)
        if (KfLiving(KfUnit(KF_SIEGE, i)) && KfNear(KfUnit(KF_SIEGE, i), goal, 4.0))
        {
            KfSettle(war, 1);
            return;
        }
}

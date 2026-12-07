// Najaté jednotky drží platnou databázovou totožnost i při změně úrovně.
string KfPaidKey(int id) { return "kf_paid_" + KfNum(id); }
object KfPaidObject(int id) { return GetLocalObject(GetModule(), KfPaidKey(id)); }

void KfAttach(object unit, object pc)
{
    object previous = GetMaster(unit);
    if (previous == pc) return;
    if (GetIsObjectValid(previous)) RemoveHenchman(previous, unit);
    if (!GetIsObjectValid(pc)) return;
    int count = 0;
    while (GetIsObjectValid(GetHenchman(pc, count + 1))) count++;
    int limit = GetMaxHenchmen();
    if (count >= limit) SetMaxHenchmen(count + 1);
    AddHenchman(pc, unit);
    if (count >= limit) SetMaxHenchmen(limit);
}

void KfPaidRemove(object unit)
{
    if (!GetIsObjectValid(unit)) return;
    KfAttach(unit, OBJECT_INVALID);
    DeleteLocalObject(GetModule(), KfPaidKey(GetLocalInt(unit, "kf_paid_id")));
    DestroyObject(unit);
}

location KfRosterSpot(object anchor, int index, int line)
{
    vector point = GetPosition(anchor);
    if (line)
    {
        point.x += IntToFloat(index % 2) * 1.4;
        point.y += IntToFloat(index % 5 - 2) * 1.3;
    }
    else
    {
        point.x += IntToFloat(index % 3) * 1.5;
        point.y -= IntToFloat(index % 4) * 1.3;
    }
    location spot = Location(GetArea(anchor), point, GetFacing(anchor));
    point.z = GetGroundHeight(spot);
    return Location(GetArea(anchor), point, GetFacing(anchor));
}

void KfPaidArmor(object unit, int role, int level)
{
    object armor = GetItemInSlot(INVENTORY_SLOT_CHEST, unit);
    if (!GetIsObjectValid(armor))
    {
        for (armor = GetFirstItemInInventory(unit); GetIsObjectValid(armor); armor = GetNextItemInInventory(unit))
        {
            if (GetBaseItemType(armor) != BASE_ITEM_ARMOR) continue;
            SetDroppableFlag(armor, FALSE);
            AssignCommand(unit, ActionEquipItem(armor, INVENTORY_SLOT_CHEST));
            break;
        }
    }
    if (GetIsObjectValid(armor) && role != 1)
        AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyACBonus(KfMin(5, level / 8)), armor);
}

object KfPaidSpawn(struct KfRecruit row, location spot)
{
    int level = KfPaidLevel(row.xp);
    string template = "kf_p";
    if (row.side == KF_OLATH) template += "d";
    object unit = CreateObject(OBJECT_TYPE_CREATURE, template + KfNum(row.role) + "_" + KfNum(level), spot);
    if (!GetIsObjectValid(unit)) return unit;
    SetLocalObject(GetModule(), KfPaidKey(row.id), unit);
    SetLocalInt(unit, "kf_paid_id", row.id);
    SetLocalInt(unit, "kf_side", row.side);
    SetLocalInt(unit, "kf_paid_kind", row.kind);
    SetLocalInt(unit, "kf_paid_role", row.role);
    SetAILevel(unit, AI_LEVEL_NORMAL);
    SetCommandable(TRUE, unit);
    string title = "Žoldnéř";
    if (row.kind == KF_GUARD) title = "Posílená stráž";
    SetName(unit, KfPaidName(row.role) + " • " + title + " • " + KfName(row.side) + " #" + KfNum(row.id));
    int slot;
    for (slot = 0; slot < NUM_INVENTORY_SLOTS; slot++)
    {
        object item = GetItemInSlot(slot, unit);
        if (!GetIsObjectValid(item)) continue;
        SetDroppableFlag(item, FALSE);
        if (slot == INVENTORY_SLOT_ARROWS) SetItemStackSize(item, 99);
        if (slot == INVENTORY_SLOT_RIGHTHAND)
            AddItemProperty(DURATION_TYPE_PERMANENT, ItemPropertyEnhancementBonus(KfMin(5, level / 7)), item);
    }
    KfPaidArmor(unit, row.role, level);
    if (row.role == 2) SetActionMode(unit, ACTION_MODE_RAPID_SHOT, TRUE);
    return unit;
}

object KfPaidLevelUp(struct KfRecruit row, object unit)
{
    int level = KfPaidLevel(row.xp);
    if (GetHitDice(unit) >= level || GetIsInCombat(unit) || IsInConversation(unit) || GetLocalInt(unit, "kf_sleep")
        || GetCurrentAction(unit) == ACTION_CASTSPELL || GetLocalInt(unit, "kf_buff_until") > KfNow()) return unit;
    object master = GetMaster(unit);
    object handler = GetLocalObject(unit, "kf_handler");
    int stay = GetLocalInt(unit, "kf_stay");
    int warId = GetLocalInt(unit, "kf_paid_front");
    int line = GetLocalInt(unit, "kf_paid_line");
    location post = GetLocalLocation(unit, "kf_paid_post");
    float health = IntToFloat(GetCurrentHitPoints(unit)) / IntToFloat(KfMax(1, GetMaxHitPoints(unit)));
    object promoted = KfPaidSpawn(row, GetLocation(unit));
    if (!GetIsObjectValid(promoted)) return unit;
    KfPaidRemove(unit);
    SetLocalObject(GetModule(), KfPaidKey(row.id), promoted);
    SetLocalObject(promoted, "kf_handler", handler);
    SetLocalInt(promoted, "kf_stay", stay);
    SetLocalInt(promoted, "kf_paid_front", warId);
    SetLocalInt(promoted, "kf_paid_line", line);
    SetLocalLocation(promoted, "kf_paid_post", post);
    SetCurrentHitPoints(promoted, KfMax(1, FloatToInt(GetMaxHitPoints(promoted) * health)));
    KfAttach(promoted, master);
    if (GetIsObjectValid(master))
        SendMessageToPC(master, GetName(promoted) + " získal úroveň " + KfNum(level) + ".");
    PrintString("KFWAR|LEVEL|" + KfNum(row.id) + "|" + KfNum(level));
    return promoted;
}

void KfPaidJump(object unit, location spot)
{
    if (!GetIsObjectValid(GetAreaFromLocation(spot))) return;
    AssignCommand(unit, ClearAllActions(TRUE));
    AssignCommand(unit, JumpToLocation(spot));
}

object KfRaidLeader(struct KfWar war)
{
    if (war.leader == "") return OBJECT_INVALID;
    object pc;
    for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
        if (KfLiving(pc) && KfCommander(pc) && KfMember(pc) == war.attacker
            && KfPlayerKey(pc) == war.leader) return pc;
    return OBJECT_INVALID;
}

object KfFrontPC(struct KfWar war, int side)
{
    if (war.stage && side == war.attacker) return KfRaidLeader(war);
    object pc;
    object member = OBJECT_INVALID;
    for (pc = GetFirstPC(); GetIsObjectValid(pc); pc = GetNextPC())
    {
        if (KfMember(pc) != side || !KfLiving(pc) || GetLocalInt(pc, "kf_front") != war.id
            || GetArea(pc) != GetArea(KfSite("entry", war.defender))) continue;
        if (side == war.attacker)
        {
            if (KfPlayerKey(pc) == war.leader) return pc;
            continue;
        }
        if (KfCommander(pc)) return pc;
        if (!GetIsObjectValid(member)) member = pc;
    }
    return member;
}

void KfPaidOrderAtFront(object unit, int warId, int line, object leader, location post)
{
    if (GetLocalInt(unit, "kf_paid_front") == warId && GetLocalInt(unit, "kf_paid_line") == line
        && GetMaster(unit) == leader) return;
    SetLocalInt(unit, "kf_paid_front", warId);
    SetLocalInt(unit, "kf_paid_line", line);
    SetLocalLocation(unit, "kf_paid_post", post);
    SetCommandable(TRUE, unit);
    KfAttach(unit, leader);
    KfPaidJump(unit, post);
}

int KfPaidHostile(object unit, object candidate)
{
    if (!KfLiving(candidate) || !KfNear(unit, candidate, 24.0) || GetPlotFlag(candidate)
        || GetFactionEqual(unit, candidate) || GetIsDM(candidate) || !GetObjectSeen(candidate, unit)) return FALSE;
    int side = GetLocalInt(unit, "kf_side");
    int enemy = GetLocalInt(candidate, "kf_side");
    if (enemy)
    {
        int warId = GetLocalInt(unit, "kf_paid_front");
        int kind = GetLocalInt(candidate, "kf_kind");
        if (warId && enemy != side && (GetLocalInt(candidate, "kf_paid_front") == warId
            || ((kind == KF_SIEGE || kind == KF_CITY_GUARD) && GetLocalInt(candidate, "kf_event") == warId)))
            return TRUE;
        if (enemy == side) return FALSE;
    }
    if (GetIsPC(candidate))
    {
        int war = GetLocalInt(unit, "kf_paid_front");
        return war && GetLocalInt(candidate, "kf_front") == war && KfMember(candidate) && KfMember(candidate) != side;
    }
    object master = GetMaster(unit);
    return GetIsReactionTypeHostile(candidate, unit)
        || (GetIsObjectValid(master) && GetIsReactionTypeHostile(candidate, master));
}

object KfPaidTarget(object unit)
{
    object threat = GetLocalObject(unit, "kf_paid_threat");
    if (KfPaidHostile(unit, threat)) return threat;
    object area = GetArea(unit);
    object target = OBJECT_INVALID;
    float distance = 24.0;
    object candidate;
    for (candidate = GetFirstObjectInArea(area); GetIsObjectValid(candidate); candidate = GetNextObjectInArea(area))
    {
        if (GetObjectType(candidate) != OBJECT_TYPE_CREATURE || !KfNear(unit, candidate, distance)
            || !KfPaidHostile(unit, candidate)) continue;
        distance = GetDistanceBetween(unit, candidate);
        target = candidate;
    }
    return target;
}

int KfFirstReady(object unit, json spells)
{
    int i;
    for (i = 0; i < JsonGetLength(spells); i++)
    {
        int spell = JsonGetInt(JsonArrayGet(spells, i));
        if (GetHasSpell(spell, unit)) return spell;
    }
    return -1;
}

void KfPaidCombat(object unit, object target)
{
    SetCommandable(TRUE, unit);
    SetIsTemporaryEnemy(target, unit, TRUE, 12.0);
    SetIsTemporaryEnemy(unit, target, TRUE, 12.0);
    int currentAction = GetCurrentAction(unit);
    if (currentAction == ACTION_CASTSPELL) return;
    int role = GetLocalInt(unit, "kf_paid_role");
    if (role == 2)
    {
        object quiver = GetItemInSlot(INVENTORY_SLOT_ARROWS, unit);
        if (GetIsObjectValid(quiver) && GetItemStackSize(quiver) < 10) SetItemStackSize(quiver, 99);
    }
    object master = GetMaster(unit);
    int spell = -1;
    if (role == 3 && KfNear(unit, master, 15.0) && KfLiving(master)
        && 2 * GetCurrentHitPoints(master) < GetMaxHitPoints(master))
    {
        spell = KfFirstReady(unit, KfClericHeal());
        if (spell >= 0)
        {
            AssignCommand(unit, ClearAllActions());
            AssignCommand(unit, ActionCastSpellAtObject(spell, master));
            return;
        }
    }
    if (role == 1) spell = KfFirstReady(unit, KfMageAttack());
    if (role == 3) spell = KfFirstReady(unit, KfClericAttack());
    if (spell >= 0)
    {
        AssignCommand(unit, ClearAllActions());
        AssignCommand(unit, ActionCastSpellAtObject(spell, target));
        return;
    }
    if (currentAction == ACTION_ATTACKOBJECT && GetLocalObject(unit, "kf_paid_target") == target) return;
    AssignCommand(unit, ClearAllActions());
    if (role == 5 && !GetIsInCombat(unit)) SetActionMode(unit, ACTION_MODE_STEALTH, TRUE);
    if (role == 2 && GetHasFeat(FEAT_PRESTIGE_SEEKER_ARROW_1, unit))
        AssignCommand(unit, ActionUseFeat(FEAT_PRESTIGE_SEEKER_ARROW_1, target));
    SetLocalObject(unit, "kf_paid_target", target);
    AssignCommand(unit, ActionAttack(target));
}

void KfPaidThink(object unit, object follow, location home)
{
    if (!KfLiving(unit) || GetLocalInt(unit, "kf_sleep")) return;
    object target = KfPaidTarget(unit);
    if (GetIsObjectValid(target))
    {
        KfPaidCombat(unit, target);
        return;
    }
    int currentAction = GetCurrentAction(unit);
    if (IsInConversation(unit) || currentAction == ACTION_CASTSPELL || GetLocalInt(unit, "kf_buff_until") > KfNow()) return;
    int holding = GetLocalInt(unit, "kf_stay") && !GetLocalInt(unit, "kf_paid_front");
    if (!holding && !GetCommandable(unit)) SetCommandable(TRUE, unit);
    if (GetIsObjectValid(follow))
    {
        if (GetArea(unit) != GetArea(follow)) KfPaidJump(unit, GetLocation(follow));
        else if (!KfNear(unit, follow, 3.8) && currentAction != ACTION_MOVETOPOINT)
        {
            AssignCommand(unit, ClearAllActions());
            AssignCommand(unit, ActionMoveToObject(follow, TRUE, 2.8));
        }
        return;
    }
    if (!GetIsObjectValid(GetAreaFromLocation(home))) return;
    if (holding && GetArea(unit) == GetAreaFromLocation(home)
        && GetDistanceBetweenLocations(GetLocation(unit), home) <= 1.0)
    {
        if (GetCommandable(unit))
        {
            AssignCommand(unit, ClearAllActions(TRUE));
            SetCommandable(FALSE, unit);
        }
        return;
    }
    if (!GetCommandable(unit)) SetCommandable(TRUE, unit);
    if (GetArea(unit) != GetAreaFromLocation(home)) KfPaidJump(unit, home);
    else if (currentAction != ACTION_MOVETOPOINT)
    {
        float tolerance = 2.2;
        if (holding) tolerance = 1.0;
        if (GetDistanceBetweenLocations(GetLocation(unit), home) > tolerance)
        {
            AssignCommand(unit, ClearAllActions());
            AssignCommand(unit, ActionMoveToLocation(home, TRUE));
        }
    }
}

void KfTickRoster(struct KfWar war, int frontOnly = FALSE)
{
    int battle = war.phase == KF_BATTLE;
    int defense = KfStrongholdBattle(war);
    object defender = OBJECT_INVALID;
    object attacker = OBJECT_INVALID;
    int lineCount = 0;
    if (battle) attacker = KfFrontPC(war, war.attacker);
    if (defense)
    {
        defender = KfFrontPC(war, war.defender);
        string filter = "";
        if (war.hired == 1) filter = " AND legacy_role>=0";
        lineCount = (KfScalar(KfQuery("SELECT COUNT(*) FROM recruit WHERE dead=0 AND kind=1 AND faction="
            + KfNum(war.defender) + filter)) + 1) / 2;
    }
    int i = 1;
    int assigned = 0;
    string filter = "";
    if (frontOnly)
    {
        string deployed = "(kind=2 AND id IN (SELECT id FROM recruit_deployment WHERE war=" + KfNum(war.id) + "))";
        if (defense) deployed += " OR (kind=1 AND faction=" + KfNum(war.defender) + ")";
        filter = " AND (" + deployed + ")";
    }
    sqlquery records = KfQuery(KfPaidColumns() + " WHERE dead=0" + filter + " ORDER BY faction,kind,id");
    while (SqlStep(records))
    {
        struct KfRecruit row = KfPaidRow(records);
        object unit = KfPaidObject(row.id);
        int march = battle && row.kind == KF_MERC && row.side == war.attacker && war.hired == KF_ROSTER_RAID
            && KfScalar(KfQuery("SELECT 1 FROM recruit_deployment WHERE id=" + KfNum(row.id) + " AND war=" + KfNum(war.id)));
        int guard = defense && row.kind == KF_GUARD && row.side == war.defender;
        if ((guard && war.hired == 1 && row.legacyRole < 0)
            || (row.kind == KF_MERC && row.tries == 0 && !march) || (row.fell == war.id && row.fell != 0 && march))
        {
            KfPaidRemove(unit);
            continue;
        }
        object anchor = KfSite("attack", row.side);
        if (row.kind == KF_GUARD) anchor = KfSite("defend", row.side);
        location home = KfRosterSpot(anchor, i++, FALSE);
        if (!KfLiving(unit)) unit = KfPaidSpawn(row, home);
        if (!KfLiving(unit)) continue;
        unit = KfPaidLevelUp(row, unit);
        if (march)
        {
            if (war.stage && !GetIsObjectValid(attacker))
            {
                KfAttach(unit, OBJECT_INVALID);
                continue;
            }
            object start = KfSite("attack", war.defender);
            if (GetIsObjectValid(attacker)) start = attacker;
            KfPaidOrderAtFront(unit, war.id, FALSE, attacker, KfRosterSpot(start, i, FALSE));
            KfPaidThink(unit, attacker, GetLocalLocation(unit, "kf_paid_post"));
            continue;
        }
        if (guard)
        {
            int line = assigned++ < lineCount || !GetIsObjectValid(defender);
            object follow = defender;
            if (line) follow = OBJECT_INVALID;
            object anchor = KfSite("defend", war.defender);
            if (!line) anchor = defender;
            KfPaidOrderAtFront(unit, war.id, line, follow, KfRosterSpot(anchor, assigned, line));
            KfPaidThink(unit, follow, GetLocalLocation(unit, "kf_paid_post"));
            continue;
        }
        DeleteLocalInt(unit, "kf_paid_front");
        DeleteLocalInt(unit, "kf_paid_line");
        object handler = GetLocalObject(unit, "kf_handler");
        if (KfMember(handler) != row.side) handler = OBJECT_INVALID;
        KfAttach(unit, handler);
        if (GetIsObjectValid(handler) && GetLocalInt(unit, "kf_stay"))
            KfPaidThink(unit, OBJECT_INVALID, GetLocalLocation(unit, "kf_hold_post"));
        else KfPaidThink(unit, handler, home);
    }
}

int KfLivingPaidGuard(struct KfWar war)
{
    sqlquery rows = KfQuery("SELECT id FROM recruit WHERE dead=0 AND kind=1 AND faction=" + KfNum(war.defender));
    while (SqlStep(rows))
        if (KfLiving(KfPaidObject(SqlGetInt(rows, 0)))) return TRUE;
    return FALSE;
}

object KfPaidRival(object enemy, float limit)
{
    int kind = GetLocalInt(enemy, "kf_kind");
    if (kind != KF_SIEGE && kind != KF_CITY_GUARD) return OBJECT_INVALID;
    int warId = GetLocalInt(enemy, "kf_event");
    int side = GetLocalInt(enemy, "kf_side");
    object area = GetArea(enemy);
    object rival;
    for (rival = GetFirstObjectInArea(area); GetIsObjectValid(rival); rival = GetNextObjectInArea(area))
        if (GetLocalInt(rival, "kf_paid_front") == warId && GetLocalInt(rival, "kf_side") != side
            && KfLiving(rival) && KfNear(rival, enemy, limit)) return rival;
    return OBJECT_INVALID;
}

void KfTakePaidXP(object pc, int awarded)
{
    int current = GetXP(pc);
    int amount = awarded;
    if (GetLocalInt(pc, "kf_xp_ready"))
        amount = KfMax(awarded, current - GetLocalInt(pc, "kf_xp_seen"));
    SetLocalInt(pc, "kf_xp_ready", TRUE);
    SetLocalInt(pc, "kf_xp_seen", current);
    if (amount <= 0 || !KfMember(pc)) return;
    int n = 1;
    object unit = GetHenchman(pc, n);
    while (GetIsObjectValid(unit))
    {
        int id = GetLocalInt(unit, "kf_paid_id");
        if (id && GetMaster(unit) == pc && KfLiving(unit) && KfNear(pc, unit, 25.0)) KfTrainRecruit(id, amount);
        unit = GetHenchman(pc, ++n);
    }
}

void KfPaidBuff(object unit, object pc)
{
    int role = GetLocalInt(unit, "kf_paid_role");
    if ((role != 1 && role != 3) || GetIsInCombat(unit) || GetIsInCombat(pc)
        || GetLocalInt(unit, "kf_buff_until") > KfNow()) return;
    json spells = KfMageBuff();
    if (role == 3) spells = KfClericBuff();
    SetCommandable(TRUE, unit);
    AssignCommand(unit, ClearAllActions(TRUE));
    int queued = 0;
    object ally;
    for (ally = GetFirstFactionMember(pc, FALSE); GetIsObjectValid(ally); ally = GetNextFactionMember(pc, FALSE))
    {
        if (ally == unit || !KfLiving(ally) || !KfNear(ally, unit, 16.0)) continue;
        int i;
        for (i = 0; i < JsonGetLength(spells); i++)
        {
            int spell = JsonGetInt(JsonArrayGet(spells, i));
            if (!GetHasSpell(spell, unit) || GetHasSpellEffect(spell, ally)) continue;
            AssignCommand(unit, ActionCastSpellAtObject(spell, ally));
            queued++;
        }
    }
    if (!queued) return;
    SetLocalInt(unit, "kf_buff_until", KfNow() + queued * 4);
    PrintString("KFWAR|BUFF|" + KfNum(GetLocalInt(unit, "kf_paid_id")) + "|" + KfNum(queued));
}

#include "_inc_db_char"
#include "x0_i0_henchman"
#include "hench_include"

const string K1_HEN_DB = "k1_hench_v1";
const string K1_HEN_OWNER = "k1hen_owner";
const string K1_HEN_MASTER = "k1hen_master";
const string K1_HEN_PENDING = "k1hen_pending";
const int K1_HEN_LEVEL_CAP = 30;
// Older saves can still carry the original tavern resource names.
const int K1_TAVERN_LEGACY_CAP = 40;
const string K1_HEN_HIRE_SITE = "k1hen_hire_site";
const string K1_HEN_HIRE_CONTACT = "k1hen_hire_contact";
const string K1_HEN_XP = "k1hen_xp_total";
const int K1_HEN_DAY = 86400;
const int K1_HEN_PREVIOUS_DAY = 2880;
const string K1_HEN_WAGE_PERIOD = "k1hen_wage_period";
const string K1_HEN_ATTACHED = "k1hen_attached";

int K1HenOwner(object pc)
{
    return GetIsPC(pc) && !GetIsDM(pc) && !GetIsDMPossessed(pc);
}

string K1HenLiveKey(object pc)
{
    return "k1hen_live_" + GetCharacterGUID(pc);
}

int K1TavernRole(string blueprint)
{
    if (GetStringLength(blueprint) != 9 || GetStringLeft(blueprint, 6) != "k1tav_") return -1;
    string role = GetSubString(blueprint, 6, 1);
    if (role == "f") return 0;
    if (role == "r") return 2;
    if (role == "w") return 3;
    if (role == "s") return 4;
    return -1;
}

int K1HenHireLevel(object pc)
{
    int level = GetHitDice(pc);
    return level > K1_HEN_LEVEL_CAP ? K1_HEN_LEVEL_CAP : level;
}

int K1HenUsesSharedXP(object hen)
{
    return K1TavernRole(GetResRef(hen)) >= 0 || GetLocalInt(hen, "k1hen_shared_xp");
}

int K1HenContractXP(object hen)
{
    if (GetLocalInt(hen, "k1hen_shared_xp")) return GetLocalInt(hen, K1_HEN_XP);
    return GetLocalInt(hen, "k1tavern_xp");
}

void K1HenSetContractXP(object hen, int xp)
{
    SetLocalInt(hen, "k1hen_shared_xp", TRUE);
    SetLocalInt(hen, K1_HEN_XP, xp);
    SetXP(hen, xp);
}

string K1HenHireSite(object recruiter)
{
    object area = GetArea(recruiter);
    if (!GetIsObjectValid(area) || GetTag(recruiter) == "") return "";
    return GetResRef(area) + ":" + GetTag(recruiter);
}

int K1HenIsRecruiter(object recruiter)
{
    if (K1HenHireSite(recruiter) == "") return FALSE;
    if (GetStringLeft(GetLocalString(recruiter, "hench_select"), 6) == "hench_") return TRUE;
    string tag = GetTag(recruiter);
    return tag == "K1HostVetr" || tag == "Palivec" || tag == "Bernard" ||
        tag == "Renswaealenn" || tag == "Istolggos";
}

void K1HenSetHireSite(object hen, object recruiter)
{
    SetLocalString(hen, K1_HEN_HIRE_SITE, K1HenHireSite(recruiter));
    SetLocalString(hen, K1_HEN_HIRE_CONTACT, GetName(recruiter) + " · " + GetName(GetArea(recruiter)));
}

string K1TavernBlueprint(string role, int level)
{
    return "k1tav_" + role + (level < 10 ? "0" : "") + IntToString(level);
}

int K1TavernXPForLevel(int level)
{
    return level * (level - 1) * 500;
}

int K1HenBaseLevel(string resref)
{
    if (K1TavernRole(resref) >= 0)
    {
        int level = StringToInt(GetStringRight(resref, 2));
        if (level >= 1 && level <= K1_TAVERN_LEGACY_CAP) return level;
        return 0;
    }
    if (GetStringLength(resref) != 15) return 0;
    string family = GetStringLeft(resref, 13);
    if (family != "hench_straze_" && family != "hench_zoldak_" &&
        family != "hench_odpady_" && family != "hench_druidy_" &&
        family != "hench_drowak_" && family != "hench_undead_") return 0;
    string rank = GetStringRight(resref, 2);
    if (rank == "01") return 5;
    if (rank == "02") return 10;
    if (rank == "03") return 15;
    if (rank == "04") return 20;
    return 0;
}

int K1HenLegacyDaily(string resref)
{
    int level = K1HenBaseLevel(resref);
    if (level == 5) return HENCH_RENT_01;
    if (level == 10) return HENCH_RENT_02;
    if (level == 15) return HENCH_RENT_03;
    if (level == 20) return HENCH_RENT_04;
    return 0;
}

int K1HenRole(object hen)
{
    string name = GetResRef(hen);
    int tavernRole = K1TavernRole(name);
    if (tavernRole >= 0) return tavernRole;
    if (name == "hench_straze_01") return 0;
    if (name == "hench_straze_02" || name == "hench_odpady_01" || name == "hench_odpady_02") return 2;
    int primary = GetClassByPosition(1, hen);
    if (primary == CLASS_TYPE_WIZARD) return 3;
    if (primary == CLASS_TYPE_FEY) return 4;
    return 1;
}

int K1HenWage(object hen)
{
    return 100 * K1HenHireLevel(hen);
}

object K1HenActive(object pc)
{
    int index = 1;
    object hen = GetHenchman(pc, index);
    while (GetIsObjectValid(hen))
    {
        if (!GetIsDead(hen) && GetLocalInt(hen, "hench_rent") > 0 && K1HenBaseLevel(GetResRef(hen)) > 0)
            return hen;
        hen = GetHenchman(pc, ++index);
    }
    return OBJECT_INVALID;
}

sqlquery K1HenOwnerQuery(string owner, string statement)
{
    object mod = GetModule();
    if (!GetLocalInt(mod, "k1hen_schema_v3"))
    {
        SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "CREATE TABLE IF NOT EXISTS rental (owner TEXT PRIMARY KEY NOT NULL, actor BLOB NOT NULL, fallen INTEGER NOT NULL DEFAULT 0)"));
        sqlquery column = SqlPrepareQueryCampaign(K1_HEN_DB,
            "SELECT name FROM pragma_table_info('rental') WHERE name = 'fallen'");
        if (!SqlStep(column)) SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "ALTER TABLE rental ADD COLUMN fallen INTEGER NOT NULL DEFAULT 0"));
        SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "CREATE TABLE IF NOT EXISTS progress (owner TEXT NOT NULL, blueprint TEXT NOT NULL, xp INTEGER NOT NULL, PRIMARY KEY(owner, blueprint))"));
        column = SqlPrepareQueryCampaign(K1_HEN_DB,
            "SELECT name FROM pragma_table_info('rental') WHERE name = 'ready_at'");
        if (!SqlStep(column)) SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "ALTER TABLE rental ADD COLUMN ready_at INTEGER NOT NULL DEFAULT 0"));
        column = SqlPrepareQueryCampaign(K1_HEN_DB,
            "SELECT name FROM pragma_table_info('rental') WHERE name = 'hire_site'");
        if (!SqlStep(column)) SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "ALTER TABLE rental ADD COLUMN hire_site TEXT NOT NULL DEFAULT ''"));
        SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "CREATE TABLE IF NOT EXISTS k1hen_migration_log (name TEXT PRIMARY KEY NOT NULL)"));
        if (!SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB, "SELECT 1 FROM k1hen_migration_log WHERE name = 'standard_xp'")))
        {
            SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB, "BEGIN IMMEDIATE"));
            SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB, "UPDATE progress SET xp = xp * 10"));
            SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB, "INSERT INTO k1hen_migration_log(name) VALUES('standard_xp')"));
            SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB, "COMMIT"));
        }
        SetLocalInt(mod, "k1hen_schema_v3", TRUE);
    }
    sqlquery query = SqlPrepareQueryCampaign(K1_HEN_DB, statement);
    SqlBindString(query, "@owner", owner);
    return query;
}

sqlquery K1HenQuery(object pc, string statement)
{
    return K1HenOwnerQuery(GetCharacterGUID(pc), statement);
}

int K1HenHasSaved(object pc)
{
    return SqlStep(K1HenQuery(pc, "SELECT 1 FROM rental WHERE owner = @owner"));
}

int K1HenIsFallen(object pc)
{
    SqlStep(K1HenQuery(pc, "UPDATE rental SET fallen = 1 WHERE owner = @owner"
        + " AND fallen = 2 AND ready_at <= CAST(strftime('%s','now') AS INTEGER)"));
    return SqlStep(K1HenQuery(pc, "SELECT 1 FROM rental WHERE owner = @owner AND fallen = 1"));
}

int K1HenCanClaimAt(object pc, object recruiter)
{
    if (!K1HenOwner(pc) || !K1HenIsRecruiter(recruiter) || GetIsObjectValid(K1HenActive(pc))) return FALSE;
    if (!K1HenIsFallen(pc))
    {
        object live=GetLocalObject(GetModule(),K1HenLiveKey(pc));
        if (GetIsObjectValid(live) && (GetIsDead(live) || GetIsObjectValid(GetMaster(live)))) return FALSE;
        return SqlStep(K1HenQuery(pc,"SELECT 1 FROM rental WHERE owner=@owner AND fallen=0"));
    }
    sqlquery query = K1HenQuery(pc, "SELECT hire_site FROM rental WHERE owner = @owner AND fallen = 1");
    if (!SqlStep(query)) return FALSE;
    string site = SqlGetString(query, 0);
    // The old rows did not record the recruiter and are assigned a site when claimed.
    return site == "" || site == K1HenHireSite(recruiter);
}

void K1HenUntrack(object pc)
{
    DeleteLocalObject(GetModule(), K1HenLiveKey(pc));
    DeleteLocalInt(pc, K1_HEN_ATTACHED);
}

int K1HenEnd(object pc)
{
    if (!SqlStep(K1HenQuery(pc, "DELETE FROM rental WHERE owner = @owner RETURNING 1"))) return FALSE;
    K1HenUntrack(pc);
    DeleteLocalInt(pc, K1_HEN_PENDING);
    return TRUE;
}

int K1HenWageClock()
{
    sqlquery clock = SqlPrepareQueryCampaign(K1_HEN_DB, "SELECT CAST(strftime('%s','now') AS INTEGER)");
    return SqlStep(clock) ? SqlGetInt(clock, 0) : 0;
}

void K1HenMarkWage(object hen)
{
    SetLocalInt(hen, "k1hen_wage_v2", TRUE);
    SetLocalInt(hen, K1_HEN_WAGE_PERIOD, K1_HEN_DAY);
    SetLocalInt(hen, "k1hen_clock_v2", K1HenWageClock());
    SetLocalInt(hen, "k1hen_day_left", K1_HEN_DAY);
}

int K1HenPrepareWage(object hen)
{
    if (GetLocalInt(hen, "k1hen_wage_v2"))
    {
        if (!GetLocalInt(hen, K1_HEN_WAGE_PERIOD))
        {
            // Credit the longer day while counting seconds already served.
            if (!GetLocalInt(hen, "k1hen_hold"))
            {
                int remaining = GetLocalInt(hen, "k1hen_day_left");
                SetLocalInt(hen, "k1hen_day_left", remaining + K1_HEN_DAY - K1_HEN_PREVIOUS_DAY);
            }
            SetLocalInt(hen, K1_HEN_WAGE_PERIOD, K1_HEN_DAY);
        }
        return 0;
    }
    int deposit = GetLocalInt(hen, "hench_rent");
    int hours = GetLocalInt(hen, "k1hen_hours");
    if (hours < 24) hours = 24;
    if (hours > 240) hours = 240;
    K1HenMarkWage(hen);
    return deposit - deposit * hours / 240;
}

void K1HenHook(object hen, int handler, string replacement, string stored)
{
    string previous = GetEventScript(hen, handler);
    if (previous == replacement) return;
    SetLocalString(hen, stored, previous);
    SetEventScript(hen, handler, replacement);
}

void K1HenSecureItem(object item)
{
    if (GetIsObjectValid(item) && GetDroppableFlag(item))
    {
        SetLocalInt(item, "k1hen_drop_original", TRUE);
        SetDroppableFlag(item, FALSE);
    }
}

void K1HenTrack(object pc, object hen)
{
    SetLocalString(hen, K1_HEN_OWNER, GetCharacterGUID(pc));
    SetLocalObject(hen, K1_HEN_MASTER, pc);
    SetLastMaster(pc, hen);
    SetLocalObject(GetModule(), K1HenLiveKey(pc), hen);
    SetLocalInt(pc, K1_HEN_ATTACHED, TRUE);
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_HEARTBEAT, "k23_heart", "k23_old_heart");
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_NOTICE, "k23_notice", "k23_old_notice");
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_END_COMBATROUND, "k23_round", "k23_old_round");
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_DEATH, "k1hen_death", "k1hen_prev_death");
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_DISTURBED, "k1hen_inv", "k1hen_prev_inv");
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_DIALOGUE, "k1hen_dialogue", "k1hen_prev_dialogue");
}

int K1HenStore(string owner, object hen, int fallen)
{
    SetLocalInt(hen, "k1hen_hp", GetCurrentHitPoints(hen));
    sqlquery query = K1HenOwnerQuery(owner,
        "INSERT INTO rental(owner, actor, fallen, ready_at, hire_site) VALUES(@owner, @actor, @fallen, "
        + "CASE WHEN @fallen = 2 THEN CAST(strftime('%s','now') AS INTEGER) + 60 ELSE 0 END, @site)"
        + " ON CONFLICT(owner) DO UPDATE SET actor = excluded.actor, fallen = excluded.fallen,"
        + " ready_at = excluded.ready_at, hire_site = excluded.hire_site RETURNING 1");
    SqlBindObject(query, "@actor", hen, TRUE);
    SqlBindInt(query, "@fallen", fallen);
    SqlBindString(query, "@site", GetLocalString(hen, K1_HEN_HIRE_SITE));
    return SqlStep(query);
}

int K1HenSave(object pc, object hen)
{
    if (!K1HenOwner(pc) || !GetIsObjectValid(hen) || !K1HenBaseLevel(GetResRef(hen)) ||
        GetLocalInt(hen, "hench_rent") <= 0 || GetIsDead(hen) || GetCurrentHitPoints(hen) <= 0) return FALSE;
    string owner = GetLocalString(hen, K1_HEN_OWNER);
    if (owner != "" && owner != GetCharacterGUID(pc)) return FALSE;
    K1HenTrack(pc, hen);
    object item = GetFirstItemInInventory(hen);
    while (GetIsObjectValid(item))
    {
        K1HenSecureItem(item);
        item = GetNextItemInInventory(hen);
    }
    int slot;
    for (slot = 0; slot < NUM_INVENTORY_SLOTS; ++slot) K1HenSecureItem(GetItemInSlot(slot, hen));
    int hadWage = GetLocalInt(hen, "k1hen_wage_v2");
    int previousPeriod = GetLocalInt(hen, K1_HEN_WAGE_PERIOD);
    int previousRemaining = GetLocalInt(hen, "k1hen_day_left");
    int refund = K1HenPrepareWage(hen);
    if (!K1HenStore(GetCharacterGUID(pc), hen, FALSE))
    {
        if (!hadWage) DeleteLocalInt(hen, "k1hen_wage_v2");
        SetLocalInt(hen, K1_HEN_WAGE_PERIOD, previousPeriod);
        SetLocalInt(hen, "k1hen_day_left", previousRemaining);
        return FALSE;
    }
    if (refund)
    {
        GiveGoldToCreature(pc, refund);
        ExportSingleCharacter(pc);
        SendMessageToPC(pc, "Z minulého nájmu dostáváš zpìt " + IntToString(refund) + " zl.");
    }
    return TRUE;
}

void K1HenHold(object hen, int hold)
{
    if (hold)
    {
        SetCommandable(TRUE, hen);
        AssignCommand(hen, ClearAllActions(TRUE));
        SetCommandable(FALSE, hen);
    }
    else SetCommandable(TRUE, hen);
}

int K1HenCharge(object pc, int amount)
{
    int gold = GetGold(pc);
    if (amount <= 0 || gold < amount) return 0;
    SetLocalInt(pc, "k1hen_charge_gold", amount);
    ExecuteScript("k1hen_charge", pc);
    return gold - GetGold(pc);
}

void K1HenBill(object pc, object hen, int settle = FALSE)
{
    if (!GetLocalInt(hen, K1_HEN_WAGE_PERIOD) && !K1HenSave(pc, hen)) return;
    int now = K1HenWageClock();
    int past = GetLocalInt(hen, "k1hen_clock_v2");
    int due = GetLocalInt(hen, "k1hen_wage_due");
    int left = GetLocalInt(hen, "k1hen_day_left");
    int hold = GetLocalInt(hen, "k1hen_hold");
    int before = left;
    int oldDue = due;
    int oldHold = hold;
    if (now > past && past && !hold) left -= now - past;
    SetLocalInt(hen, "k1hen_clock_v2", now);

    if (settle && !due) return;
    if (!settle && left > 0)
    {
        SetLocalInt(hen, "k1hen_day_left", left);
        K1HenSave(pc, hen);
        return;
    }
    if (!settle && hold) return;

    int price = due ? due : K1HenWage(hen);
    int advance = due && left <= 0 ? K1HenWage(hen) : 0;
    int gold = GetGold(pc);
    int paid = 0;
    if ((!due || settle) && gold >= price + advance)
        paid = K1HenCharge(pc, price + advance);
    if (paid == price + advance)
    {
        due = 0;
        if (left <= 0) left = K1_HEN_DAY;
        hold = FALSE;
    }
    else if (!settle && !due)
    {
        due = price;
        left = K1_HEN_DAY;
    }
    else if (!settle)
    {
        hold = TRUE;
        left = 0;
    }
    else
    {
        if (paid) GiveGoldToCreature(pc, paid);
        SendMessageToPC(pc, "K doplacení žoldu potøebuješ " + IntToString(price + advance) + " zl.");
        return;
    }

    SetLocalInt(hen, "k1hen_wage_due", due);
    SetLocalInt(hen, "k1hen_day_left", left);
    SetLocalInt(hen, "k1hen_hold", hold);
    if (!K1HenSave(pc, hen))
    {
        if (paid) GiveGoldToCreature(pc, paid);
        SetLocalInt(hen, "k1hen_wage_due", oldDue);
        SetLocalInt(hen, "k1hen_day_left", before);
        SetLocalInt(hen, "k1hen_hold", oldHold);
        SetLocalInt(hen, "k1hen_clock_v2", past);
        return;
    }
    if (hold != oldHold)
    {
        K1HenHold(hen, hold);
        if (!hold) ExecuteScript("k1hen_gear", hen);
    }
    if (paid)
    {
        ExportSingleCharacter(pc);
        SendMessageToPC(pc, "Žold zaplacen. " + IntToString(paid) + " zl.");
    }
    else if (hold)
        SendMessageToPC(pc, "Žoldák pozastavil službu. Dlužný žold a další den zaplatíš v rozhovoru s ním.");
    else
        SendMessageToPC(pc, "Žoldák oèekává " + IntToString(due) + " zl. Doplatit mùžeš v rozhovoru bìhem dalších 24 hodin služby.");
}

int K1HenCanJoin(object pc)
{
    int capacity = GetMaxHenchmen();
    return capacity > 0 && !GetIsObjectValid(GetHenchman(pc, capacity));
}

void K1HenResetFollow(object hen)
{
    SetCommandable(TRUE, hen);
    AssignCommand(hen, ClearAllActions(TRUE));
    SetActionMode(hen, ACTION_MODE_STEALTH, FALSE);
    AssignCommand(hen, SetAssociateState(NW_ASC_IS_BUSY, FALSE));
    SetLootable(hen, FALSE);
}

int K1HenAvailable(object pc)
{
    if (!K1HenOwner(pc) || !GetIsObjectValid(GetArea(pc)) ||
        GetIsDead(pc) || GetCurrentHitPoints(pc) <= 0) return FALSE;
    string area = GetStringLowerCase(GetTag(GetArea(pc)));
    return area != "ds_hell" && area != "ocistec";
}

int K1HenLoad(object pc, int fallen, object recruiter = OBJECT_INVALID)
{
    sqlquery query = K1HenQuery(pc, "SELECT actor FROM rental WHERE owner = @owner AND fallen = @fallen");
    SqlBindInt(query, "@fallen", fallen);
    if (!SqlStep(query))
    {
        DeleteLocalInt(pc, K1_HEN_PENDING);
        return FALSE;
    }
    object hen = SqlGetObject(query, 0, GetLocation(pc), OBJECT_INVALID, TRUE);
    if (!GetIsObjectValid(hen)) return FALSE;
    if (K1HenBaseLevel(GetResRef(hen)) == 0 || GetLocalInt(hen, "hench_rent") <= 0 ||
        GetLocalString(hen, K1_HEN_OWNER) != GetCharacterGUID(pc))
    {
        DestroyObject(hen);
        DeleteLocalInt(pc, K1_HEN_PENDING);
        return FALSE;
    }
    if (fallen && GetLocalString(hen, K1_HEN_HIRE_SITE) == "" && K1HenIsRecruiter(recruiter))
        K1HenSetHireSite(hen, recruiter);
    K1HenResetFollow(hen);
    if (GetIsDead(hen)) ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectResurrection(), hen);
    DeleteLocalInt(hen, "k1hen_on_ground");
    SetIsDestroyable(TRUE, TRUE, FALSE, hen);
    int hp = fallen ? GetMaxHitPoints(hen) : GetLocalInt(hen, "k1hen_hp");
    SetCurrentHitPoints(hen, hp > 0 ? hp : 1);
    SetLocalInt(hen, "k1hen_clock_v2", K1HenWageClock());
    AddHenchman(pc, hen);
    if (GetMaster(hen) != pc || !K1HenSave(pc, hen))
    {
        if (GetMaster(hen) == pc) RemoveHenchman(pc, hen);
        K1HenUntrack(pc);
        DestroyObject(hen);
        return FALSE;
    }
    DeleteLocalInt(pc, K1_HEN_PENDING);
    if (GetLocalInt(hen, "k1hen_hold")) K1HenHold(hen, TRUE);
    else DelayCommand(.25, ExecuteScript("k1hen_gear", hen));
    DelayCommand(2.0, ExecuteScript("k1hen_rank", hen));
    return TRUE;
}

void K1HenRestore(object pc)
{
    if (!K1HenAvailable(pc) || !GetLocalInt(pc, K1_HEN_PENDING)) return;

    object active = K1HenActive(pc);
    if (GetIsObjectValid(active))
    {
        DeleteLocalInt(pc, K1_HEN_PENDING);
        if (GetLocalInt(active, "k1hen_on_ground")) ExecuteScript("k1hen_wake", active);
        K1HenResetFollow(active);
        SetLocalInt(active, "k1hen_clock_v2", K1HenWageClock());
        if (GetLocalInt(active, "k1hen_hold")) K1HenHold(active, TRUE);
        else DelayCommand(.25, ExecuteScript("k1hen_gear", active));
        K1HenSave(pc, active);
        DelayCommand(2.0, ExecuteScript("k1hen_rank", active));
        return;
    }
    if (!K1HenCanJoin(pc)) return;
    object tracked = GetLocalObject(GetModule(), K1HenLiveKey(pc));
    if (GetIsObjectValid(tracked))
    {
        if (GetIsDead(tracked) || GetIsObjectValid(GetMaster(tracked))) return;
        if (!GetIsDead(tracked) && GetLocalString(tracked, K1_HEN_OWNER) == GetCharacterGUID(pc))
        {
            K1HenResetFollow(tracked);
            AssignCommand(tracked, JumpToLocation(GetLocation(pc)));
            AddHenchman(pc, tracked);
            if (GetMaster(tracked) == pc)
            {
                SetLocalInt(tracked, "k1hen_clock_v2", K1HenWageClock());
                K1HenTrack(pc, tracked);
                if (GetLocalInt(tracked,"k1hen_hold")) K1HenHold(tracked,TRUE);
                else DelayCommand(.25,ExecuteScript("k1hen_gear",tracked));
                DeleteLocalInt(pc, K1_HEN_PENDING);
                DelayCommand(2.0, ExecuteScript("k1hen_rank", tracked));
            }
            return;
        }
    }
    K1HenLoad(pc, FALSE);
}

int K1HenCheckGear(object hen, int markStock = FALSE)
{
    object item = GetFirstItemInInventory(hen);
    while (GetIsObjectValid(item))
    {
        if (markStock) SetLocalInt(item, "k1hen_stock", TRUE);
        else if (!GetLocalInt(item, "k1hen_stock")) return TRUE;
        item = GetNextItemInInventory(hen);
    }
    int slot;
    for (slot = 0; slot < NUM_INVENTORY_SLOTS; ++slot)
    {
        item = GetItemInSlot(slot, hen);
        if (!GetIsObjectValid(item)) continue;
        if (markStock) SetLocalInt(item, "k1hen_stock", TRUE);
        else if (!GetLocalInt(item, "k1hen_stock")) return TRUE;
    }
    return FALSE;
}

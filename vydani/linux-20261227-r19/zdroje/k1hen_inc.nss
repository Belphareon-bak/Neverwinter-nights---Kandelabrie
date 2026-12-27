#include "_inc_db_char"
#include "x0_i0_henchman"
#include "hench_include"

const string K1_HEN_DB = "k1_hench_v1";
const string K1_HEN_OWNER = "k1hen_owner";
const string K1_HEN_MASTER = "k1hen_master";
const string K1_HEN_PENDING = "k1hen_pending";
const int K1_HEN_LEVEL_CAP = 30;
const string K1_HEN_ATTACHED = "k1hen_attached";

int K1HenOwner(object pc)
{
    return GetIsPC(pc) && !GetIsDM(pc) && !GetIsDMPossessed(pc);
}

string K1HenLiveKey(object pc)
{
    return "k1hen_live_" + GetCharacterGUID(pc);
}

int K1HenBaseLevel(string resref)
{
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

int K1HenDailyRent(string resref)
{
    int level = K1HenBaseLevel(resref);
    if (level == 5) return HENCH_RENT_01;
    if (level == 10) return HENCH_RENT_02;
    if (level == 15) return HENCH_RENT_03;
    if (level == 20) return HENCH_RENT_04;
    return 0;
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

sqlquery K1HenQuery(object pc, string statement)
{
    object mod = GetModule();
    if (!GetLocalInt(mod, "k1hen_schema"))
    {
        SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "CREATE TABLE IF NOT EXISTS rental (owner TEXT PRIMARY KEY NOT NULL, actor BLOB NOT NULL, fallen INTEGER NOT NULL DEFAULT 0)"));
        sqlquery column = SqlPrepareQueryCampaign(K1_HEN_DB,
            "SELECT name FROM pragma_table_info('rental') WHERE name = 'fallen'");
        if (!SqlStep(column)) SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "ALTER TABLE rental ADD COLUMN fallen INTEGER NOT NULL DEFAULT 0"));
        SqlStep(SqlPrepareQueryCampaign(K1_HEN_DB,
            "CREATE TABLE IF NOT EXISTS progress (owner TEXT NOT NULL, blueprint TEXT NOT NULL, xp INTEGER NOT NULL, PRIMARY KEY(owner, blueprint))"));
        SetLocalInt(mod, "k1hen_schema", TRUE);
    }
    sqlquery query = SqlPrepareQueryCampaign(K1_HEN_DB, statement);
    SqlBindString(query, "@owner", GetCharacterGUID(pc));
    return query;
}

int K1HenHasSaved(object pc)
{
    return SqlStep(K1HenQuery(pc, "SELECT 1 FROM rental WHERE owner = @owner"));
}

int K1HenIsFallen(object pc)
{
    return SqlStep(K1HenQuery(pc, "SELECT 1 FROM rental WHERE owner = @owner AND fallen = 1"));
}

void K1HenUntrack(object pc)
{
    DeleteLocalObject(GetModule(), K1HenLiveKey(pc));
    DeleteLocalInt(pc, K1_HEN_ATTACHED);
}

void K1HenEnd(object pc)
{
    SqlStep(K1HenQuery(pc, "DELETE FROM rental WHERE owner = @owner"));
    K1HenUntrack(pc);
    DeleteLocalInt(pc, K1_HEN_PENDING);
}

int K1HenGameHour()
{
    return (GetCalendarYear() * 336 + (GetCalendarMonth() - 1) * 28 + GetCalendarDay() - 1)
        * 24 + GetTimeHour();
}

int K1HenBilledHours(object hen)
{
    int now = K1HenGameHour();
    int previous = GetLocalInt(hen, "k1hen_clock");
    int hours = GetLocalInt(hen, "k1hen_hours");
    if (hours == 0)
    {
        hours = GetHoursEra() - GetLocalInt(hen, "hench_payday");
        if (hours < 24) hours = 24;
    }
    else if (previous > 0 && now > previous)
        hours += now - previous;
    if (hours > 240) hours = 240;
    SetLocalInt(hen, "k1hen_hours", hours);
    SetLocalInt(hen, "k1hen_clock", now);
    return hours;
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
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_DEATH, "k1hen_death", "k1hen_prev_death");
    K1HenHook(hen, EVENT_SCRIPT_CREATURE_ON_DISTURBED, "k1hen_inv", "k1hen_prev_inv");
}

int K1HenSaveState(object pc, object hen, int fallen)
{
    if (!K1HenOwner(pc) || !GetIsObjectValid(hen) || K1HenBaseLevel(GetResRef(hen)) == 0 ||
        GetLocalInt(hen, "hench_rent") <= 0) return FALSE;
    string owner = GetLocalString(hen, K1_HEN_OWNER);
    if (owner != "" && owner != GetCharacterGUID(pc)) return FALSE;
    if (!fallen)
    {
        if (GetIsDead(hen) || GetCurrentHitPoints(hen) <= 0) return FALSE;
        K1HenTrack(pc, hen);
        object item = GetFirstItemInInventory(hen);
        while (GetIsObjectValid(item))
        {
            K1HenSecureItem(item);
            item = GetNextItemInInventory(hen);
        }
        int slot;
        for (slot = 0; slot < NUM_INVENTORY_SLOTS; ++slot) K1HenSecureItem(GetItemInSlot(slot, hen));
    }
    K1HenBilledHours(hen);
    SetLocalInt(hen, "k1hen_hp", GetCurrentHitPoints(hen));
    sqlquery query = K1HenQuery(pc, "INSERT INTO rental(owner, actor, fallen) VALUES(@owner, @actor, @fallen)"
        + " ON CONFLICT(owner) DO UPDATE SET actor = excluded.actor, fallen = excluded.fallen RETURNING 1");
    SqlBindObject(query, "@actor", hen, TRUE);
    SqlBindInt(query, "@fallen", fallen);
    return SqlStep(query);
}

int K1HenSave(object pc, object hen)
{
    return K1HenSaveState(pc, hen, FALSE);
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

int K1HenLoad(object pc, int fallen)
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
    K1HenResetFollow(hen);
    if (GetIsDead(hen)) ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectResurrection(), hen);
    int hp = fallen ? GetMaxHitPoints(hen) : GetLocalInt(hen, "k1hen_hp");
    SetCurrentHitPoints(hen, hp > 0 ? hp : 1);
    SetLocalInt(hen, "k1hen_clock", K1HenGameHour());
    AddHenchman(pc, hen);
    if (GetMaster(hen) != pc || !K1HenSave(pc, hen))
    {
        if (GetMaster(hen) == pc) RemoveHenchman(pc, hen);
        K1HenUntrack(pc);
        DestroyObject(hen);
        return FALSE;
    }
    DeleteLocalInt(pc, K1_HEN_PENDING);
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
        K1HenResetFollow(active);
        K1HenSave(pc, active);
        DelayCommand(2.0, ExecuteScript("k1hen_rank", active));
        return;
    }
    if (!K1HenCanJoin(pc)) return;
    object tracked = GetLocalObject(GetModule(), K1HenLiveKey(pc));
    if (GetIsObjectValid(tracked))
    {
        if (GetIsObjectValid(GetMaster(tracked))) return;
        if (!GetIsDead(tracked) && GetLocalString(tracked, K1_HEN_OWNER) == GetCharacterGUID(pc))
        {
            K1HenResetFollow(tracked);
            AssignCommand(tracked, JumpToLocation(GetLocation(pc)));
            AddHenchman(pc, tracked);
            if (GetMaster(tracked) == pc)
            {
                SetLocalInt(tracked, "k1hen_clock", K1HenGameHour());
                K1HenTrack(pc, tracked);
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

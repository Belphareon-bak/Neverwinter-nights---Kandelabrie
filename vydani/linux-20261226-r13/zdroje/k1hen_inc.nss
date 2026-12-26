#include "_inc_db_char"
#include "x0_i0_henchman"
#include "hench_include"

const string K1_HEN_DB = "k1_hench_v1";
const string K1_HEN_OWNER = "k1hen_owner";
const string K1_HEN_MASTER = "k1hen_master";
const string K1_HEN_PENDING = "k1hen_pending";
const string K1_HEN_ATTACHED = "k1hen_attached";

int K1HenOwner(object pc)
{
    return GetIsPC(pc) && !GetIsDM(pc) && !GetIsDMPossessed(pc);
}

string K1HenLiveKey(object pc)
{
    return "k1hen_live_" + GetCharacterGUID(pc);
}

int K1HenDailyRent(string resref)
{
    if (GetStringLength(resref) != 15) return 0;
    string family = GetStringLeft(resref, 13);
    if (family != "hench_straze_" && family != "hench_zoldak_" &&
        family != "hench_odpady_" && family != "hench_druidy_" &&
        family != "hench_drowak_" && family != "hench_undead_") return 0;
    string rank = GetStringRight(resref, 2);
    if (rank == "01") return HENCH_RENT_01;
    if (rank == "02") return HENCH_RENT_02;
    if (rank == "03") return HENCH_RENT_03;
    if (rank == "04") return HENCH_RENT_04;
    return 0;
}

object K1HenActive(object pc)
{
    int index = 1;
    object hen = GetHenchman(pc, index);
    while (GetIsObjectValid(hen))
    {
        if (GetLocalInt(hen, "hench_rent") > 0 && K1HenDailyRent(GetResRef(hen)) > 0)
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
        sqlquery schema = SqlPrepareQueryCampaign(K1_HEN_DB,
            "CREATE TABLE IF NOT EXISTS rental (owner TEXT PRIMARY KEY NOT NULL, actor BLOB NOT NULL)");
        SqlStep(schema);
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

int K1HenSave(object pc, object hen)
{
    if (!K1HenOwner(pc) || !GetIsObjectValid(hen) || GetIsDead(hen) ||
        GetCurrentHitPoints(hen) <= 0 || K1HenDailyRent(GetResRef(hen)) == 0 ||
        GetLocalInt(hen, "hench_rent") <= 0) return FALSE;
    string owner = GetLocalString(hen, K1_HEN_OWNER);
    if (owner != "" && owner != GetCharacterGUID(pc)) return FALSE;
    K1HenTrack(pc, hen);
    K1HenBilledHours(hen);
    SetLocalInt(hen, "k1hen_hp", GetCurrentHitPoints(hen));
    sqlquery query = K1HenQuery(pc, "INSERT INTO rental(owner, actor) VALUES(@owner, @actor)"
        + " ON CONFLICT(owner) DO UPDATE SET actor = excluded.actor RETURNING 1");
    SqlBindObject(query, "@actor", hen, TRUE);
    return SqlStep(query);
}

int K1HenCanJoin(object pc)
{
    int capacity = GetMaxHenchmen();
    return capacity > 0 && !GetIsObjectValid(GetHenchman(pc, capacity));
}

void K1HenRestore(object pc)
{
    if (!K1HenOwner(pc) || !GetLocalInt(pc, K1_HEN_PENDING) ||
        !GetIsObjectValid(GetArea(pc)) || GetIsDead(pc) || GetCurrentHitPoints(pc) <= 0) return;
    string area = GetStringLowerCase(GetTag(GetArea(pc)));
    if (area == "ds_hell" || area == "ocistec") return;

    object active = K1HenActive(pc);
    if (GetIsObjectValid(active))
    {
        DeleteLocalInt(pc, K1_HEN_PENDING);
        K1HenSave(pc, active);
        return;
    }
    if (!K1HenCanJoin(pc)) return;
    object tracked = GetLocalObject(GetModule(), K1HenLiveKey(pc));
    if (GetIsObjectValid(tracked))
    {
        if (GetIsObjectValid(GetMaster(tracked))) return;
        if (!GetIsDead(tracked) && GetLocalString(tracked, K1_HEN_OWNER) == GetCharacterGUID(pc))
        {
            AssignCommand(tracked, JumpToLocation(GetLocation(pc)));
            AddHenchman(pc, tracked);
            if (GetMaster(tracked) == pc)
            {
                SetLocalInt(tracked, "k1hen_clock", K1HenGameHour());
                K1HenTrack(pc, tracked);
                DeleteLocalInt(pc, K1_HEN_PENDING);
            }
            return;
        }
    }

    sqlquery query = K1HenQuery(pc, "SELECT actor FROM rental WHERE owner = @owner");
    if (!SqlStep(query))
    {
        DeleteLocalInt(pc, K1_HEN_PENDING);
        return;
    }
    object hen = SqlGetObject(query, 0, GetLocation(pc), OBJECT_INVALID, TRUE);
    if (!GetIsObjectValid(hen)) return;
    if (K1HenDailyRent(GetResRef(hen)) == 0 || GetLocalInt(hen, "hench_rent") <= 0 ||
        GetLocalString(hen, K1_HEN_OWNER) != GetCharacterGUID(pc))
    {
        DestroyObject(hen);
        DeleteLocalInt(pc, K1_HEN_PENDING);
        return;
    }
    AssignCommand(hen, ClearAllActions(TRUE));
    SetCommandable(TRUE, hen);
    int hp = GetLocalInt(hen, "k1hen_hp");
    SetCurrentHitPoints(hen, hp > 0 ? hp : 1);
    SetLocalInt(hen, "k1hen_clock", K1HenGameHour());
    AddHenchman(pc, hen);
    if (GetMaster(hen) != pc)
    {
        DestroyObject(hen);
        return;
    }
    K1HenTrack(pc, hen);
    DeleteLocalInt(pc, K1_HEN_PENDING);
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

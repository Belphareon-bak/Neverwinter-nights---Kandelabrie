#include "kf_artifact"

const int KF_SCHEMA_VERSION = 3;
const int KF_RELIC_CAP = 3;
const int KF_SIEGE = 1;
const int KF_PRISON = 2;
const int KF_PATROL = 3;
const int KF_CITY_GUARD = 4;
const int KF_MUSTER = 1;
const int KF_BATTLE = 2;
const int KF_MARCHING = 1;
const int KF_CITY_FIGHT = 2;
const int KF_TO_STRONGHOLD = 3;
const int KF_STRONGHOLD_FIGHT = 4;

struct KfWar
{
    int id;
    int phase;
    int attacker;
    int defender;
    int relic;
    string leader;
    int hired;
    int level;
    int deadline;
    int nextRaid;
    int stage;
    int gate;
};

struct KfCaptive
{
    int id;
    int faction;
    int captor;
    int deadline;
};

struct KfPatrol
{
    int id;
    int faction;
    int deadline;
    int nextPatrol;
    int looted;
};

int KfMin(int a, int b) { if (a < b) return a; return b; }
int KfMax(int a, int b) { if (a > b) return a; return b; }
string KfNum(int value) { return IntToString(value); }

sqlquery KfQuery(string query)
{
    return SqlPrepareQueryCampaign(KF_DATABASE, query);
}

int KfDone(sqlquery query)
{
    SqlStep(query);
    string error = SqlGetError(query);
    if (error == "") return TRUE;
    PrintString("KFWAR|SQL|" + error);
    return FALSE;
}

int KfExec(string query) { return KfDone(KfQuery(query)); }

int KfScalar(sqlquery query)
{
    if (SqlStep(query)) return SqlGetInt(query, 0);
    string error = SqlGetError(query);
    if (error != "") PrintString("KFWAR|SQL|" + error);
    return 0;
}

int KfNow() { return KfScalar(KfQuery("SELECT CAST(strftime('%s','now') AS INTEGER)")); }

int KfCommit(int okay)
{
    if (okay && KfExec("COMMIT")) return TRUE;
    KfExec("ROLLBACK");
    return FALSE;
}

#include "kf_roster_db"

int KfMigrateHoldings()
{
    if (!KfExec("CREATE TABLE IF NOT EXISTS schema_version(id INTEGER PRIMARY KEY CHECK(id=1), version INTEGER NOT NULL)"))
        return FALSE;
    int version = KfScalar(KfQuery("SELECT version FROM schema_version WHERE id=1"));
    if (version == KF_SCHEMA_VERSION) return TRUE;
    if (version != 0 && version != 2)
    {
        PrintString("KFWAR|SCHEMA|" + KfNum(version));
        return FALSE;
    }
    int previous = KfScalar(KfQuery("SELECT COUNT(*) FROM sqlite_master WHERE type='table' AND name='faction'"));
    if (previous && !(KfExec("CREATE TABLE old_faction AS SELECT id,supply,watch FROM faction")
        && KfExec("CREATE TABLE old_relic AS SELECT id,owner FROM relic")
        && KfExec("DROP TABLE main.faction") && KfExec("DROP TABLE main.relic"))) return FALSE;
    string sides = KfNum(KF_FACTION_COUNT);
    if (!KfExec("CREATE TABLE faction(id INTEGER PRIMARY KEY CHECK(id BETWEEN 1 AND " + sides
        + "), supply INTEGER NOT NULL CHECK(supply>=0), watch INTEGER NOT NULL DEFAULT 0 CHECK(watch BETWEEN 0 AND 2))")
        || !KfExec("CREATE TABLE relic(id INTEGER PRIMARY KEY CHECK(id BETWEEN 1 AND " + KfNum(KF_RELIC_COUNT)
        + "), owner INTEGER NOT NULL CHECK(owner BETWEEN 1 AND " + sides + "))")) return FALSE;
    if (previous && !(KfExec("INSERT INTO faction SELECT id,supply,watch FROM old_faction")
        && KfExec("INSERT INTO relic SELECT id,owner FROM old_relic")
        && KfExec("DROP TABLE old_faction") && KfExec("DROP TABLE old_relic"))) return FALSE;
    return KfExec("INSERT OR REPLACE INTO schema_version VALUES (1," + KfNum(KF_SCHEMA_VERSION) + ")");
}

int KfCreateTables()
{
    if (!KfExec("CREATE TABLE IF NOT EXISTS war(id INTEGER NOT NULL, phase INTEGER NOT NULL CHECK(phase BETWEEN 0 AND 2), attacker INTEGER NOT NULL, defender INTEGER NOT NULL, relic INTEGER NOT NULL, leader TEXT NOT NULL, hired INTEGER NOT NULL, level INTEGER NOT NULL, deadline INTEGER NOT NULL, next_raid INTEGER NOT NULL)")) return FALSE;
    if (!KfExec("CREATE TABLE IF NOT EXISTS raid_route(raid INTEGER PRIMARY KEY, stage INTEGER NOT NULL CHECK(stage BETWEEN 1 AND 4), gate INTEGER NOT NULL)")) return FALSE;
    if (!KfExec("CREATE TABLE IF NOT EXISTS captive(id INTEGER PRIMARY KEY, faction INTEGER NOT NULL, captor INTEGER NOT NULL, deadline INTEGER NOT NULL)")) return FALSE;
    if (!KfExec("CREATE TABLE IF NOT EXISTS contract(faction INTEGER NOT NULL, role INTEGER NOT NULL CHECK(role BETWEEN 1 AND 3), level INTEGER NOT NULL CHECK(level BETWEEN 5 AND 30 AND level%5=0), tries INTEGER NOT NULL CHECK(tries BETWEEN 0 AND 2), PRIMARY KEY(faction,role))")) return FALSE;
    if (!KfExec("CREATE TABLE IF NOT EXISTS deployment(role INTEGER PRIMARY KEY, level INTEGER NOT NULL)")) return FALSE;
    if (!KfExec("CREATE TABLE IF NOT EXISTS casualty(kind INTEGER NOT NULL, id INTEGER NOT NULL, slot INTEGER NOT NULL, PRIMARY KEY(kind,id,slot))")) return FALSE;
    if (!KfExec("CREATE TABLE IF NOT EXISTS patrol(id INTEGER NOT NULL,faction INTEGER NOT NULL,deadline INTEGER NOT NULL,next_patrol INTEGER NOT NULL,looted INTEGER NOT NULL)")) return FALSE;
    if (!KfExec("CREATE TABLE IF NOT EXISTS expedition(side INTEGER PRIMARY KEY, serial INTEGER NOT NULL DEFAULT 0, "
        + "site INTEGER NOT NULL DEFAULT 0, phase INTEGER NOT NULL DEFAULT 0, deadline INTEGER NOT NULL DEFAULT 0, "
        + "next_at INTEGER NOT NULL, taken INTEGER NOT NULL DEFAULT 0, level INTEGER NOT NULL DEFAULT 0, "
        + "size INTEGER NOT NULL DEFAULT 0)")) return FALSE;
    return KfExec("CREATE TABLE IF NOT EXISTS history(id INTEGER PRIMARY KEY, attacker INTEGER NOT NULL, defender INTEGER NOT NULL, relic INTEGER NOT NULL, result INTEGER NOT NULL, ended INTEGER NOT NULL)");
}

int KfSeedHoldings(int now)
{
    int n;
    for (n = 1; n <= KF_FACTION_COUNT; n++)
        if (!KfExec("INSERT OR IGNORE INTO faction(id,supply) VALUES (" + KfNum(n) + ","
            + KfNum(KF_INITIAL_SUPPLY) + ")") || !KfExec("INSERT OR IGNORE INTO expedition(side,next_at) VALUES("
                + KfNum(n) + "," + KfNum(now + 210 + 90 * (n - 1)) + ")")) return FALSE;
    for (n = 1; n <= KF_RELIC_COUNT; n++)
        if (!KfExec("INSERT OR IGNORE INTO relic VALUES (" + KfNum(n) + "," + KfNum(n) + ")")) return FALSE;
    return KfExec("INSERT INTO war SELECT 0,0,0,0,0,'',0,10,0,"
            + KfNum(now + KF_FIRST_RAID_SECONDS) + " WHERE NOT EXISTS(SELECT 1 FROM war)")
        && KfExec("INSERT INTO patrol SELECT 0,0,0,"
            + KfNum(now + KF_FIRST_PATROL_SECONDS) + ",0 WHERE NOT EXISTS(SELECT 1 FROM patrol)");
}

int KfInit()
{
    int now = KfNow();
    if (now <= 0 || !KfExec("BEGIN IMMEDIATE")) return FALSE;
    int okay = KfMigrateHoldings() && KfCreateTables() && KfSeedHoldings(now) && KfInitRoster();
    // Při převodu staré držby dostane přednost otisk doma a rozběhnutý cíl raidu.
    while (okay)
    {
        int excess = KfScalar(KfQuery("SELECT id FROM relic r WHERE (SELECT COUNT(*) FROM relic "
            + "WHERE owner=r.owner)>" + KfNum(KF_RELIC_CAP)
            + " ORDER BY (id=(SELECT relic FROM war WHERE phase>0)), (id=owner), id DESC LIMIT 1"));
        if (!excess) break;
        okay = KfExec("UPDATE relic SET owner=(SELECT f.id FROM faction f LEFT JOIN relic r "
            + "ON r.owner=f.id GROUP BY f.id HAVING COUNT(r.id)<" + KfNum(KF_RELIC_CAP)
            + " ORDER BY (f.id!=" + KfNum(excess) + "), COUNT(r.id), f.id LIMIT 1) WHERE id=" + KfNum(excess));
    }
    return KfCommit(okay);
}

struct KfWar KfReadWar()
{
    struct KfWar war;
    sqlquery query = KfQuery("SELECT id,phase,attacker,defender,relic,leader,hired,level,deadline,next_raid,"
        + "COALESCE(stage,0),COALESCE(gate,0) FROM war LEFT JOIN raid_route ON raid=id");
    if (!SqlStep(query)) return war;
    war.id = SqlGetInt(query, 0);
    war.phase = SqlGetInt(query, 1);
    war.attacker = SqlGetInt(query, 2);
    war.defender = SqlGetInt(query, 3);
    war.relic = SqlGetInt(query, 4);
    war.leader = SqlGetString(query, 5);
    war.hired = SqlGetInt(query, 6);
    war.level = SqlGetInt(query, 7);
    war.deadline = SqlGetInt(query, 8);
    war.nextRaid = SqlGetInt(query, 9);
    war.stage = SqlGetInt(query, 10);
    war.gate = SqlGetInt(query, 11);
    return war;
}

int KfStrongholdBattle(struct KfWar war)
{
    return war.phase == KF_BATTLE && (!war.stage || war.stage == KF_STRONGHOLD_FIGHT);
}

struct KfCaptive KfReadCaptive()
{
    struct KfCaptive captive;
    sqlquery query = KfQuery("SELECT id,faction,captor,deadline FROM captive LIMIT 1");
    if (!SqlStep(query)) return captive;
    captive.id = SqlGetInt(query, 0);
    captive.faction = SqlGetInt(query, 1);
    captive.captor = SqlGetInt(query, 2);
    captive.deadline = SqlGetInt(query, 3);
    return captive;
}

struct KfPatrol KfReadPatrol()
{
    struct KfPatrol patrol;
    sqlquery query = KfQuery("SELECT id,faction,deadline,next_patrol,looted FROM patrol");
    if (!SqlStep(query)) return patrol;
    patrol.id = SqlGetInt(query, 0);
    patrol.faction = SqlGetInt(query, 1);
    patrol.deadline = SqlGetInt(query, 2);
    patrol.nextPatrol = SqlGetInt(query, 3);
    patrol.looted = SqlGetInt(query, 4);
    return patrol;
}

int KfSupplies(int side)
{
    return KfScalar(KfQuery("SELECT supply FROM faction WHERE id=" + KfNum(side)));
}

int KfWatch(int side)
{
    return KfScalar(KfQuery("SELECT watch FROM faction WHERE id=" + KfNum(side)));
}

int KfOwner(int relic)
{
    return KfScalar(KfQuery("SELECT owner FROM relic WHERE id=" + KfNum(relic)));
}

int KfHoldings(int side)
{
    return KfScalar(KfQuery("SELECT COUNT(*) FROM relic WHERE owner=" + KfNum(side)));
}

int KfFirstRelic(int side)
{
    return KfScalar(KfQuery("SELECT id FROM relic WHERE owner=" + KfNum(side) + " ORDER BY id LIMIT 1"));
}

int KfReinforce(int side)
{
    if (!KfExec("UPDATE faction SET supply=supply-" + KfNum(KF_WATCH_COST) + ",watch=watch+1 WHERE id="
        + KfNum(side) + " AND supply>=" + KfNum(KF_WATCH_COST) + " AND watch<" + KfNum(KF_MAX_WATCH)
        + " AND NOT EXISTS(SELECT 1 FROM captive WHERE faction=" + KfNum(side) + ")"))
        return FALSE;
    return KfScalar(KfQuery("SELECT changes()")) == 1;
}

int KfCost(int level) { return 2 + level / 5; }

int KfHire(int side, int role, int level)
{
    if (role < 1 || role > 3 || level < 5 || level > KfMaxLevel() || level % 5) return FALSE;
    if (!KfExec("BEGIN IMMEDIATE")) return FALSE;
    string faction = KfNum(side);
    string price = KfNum(KfCost(level));
    int okay = KfExec("UPDATE faction SET supply=supply-" + price + " WHERE id=" + faction
        + " AND supply>=" + price + " AND (SELECT COUNT(*) FROM contract WHERE tries>0 AND faction=" + faction
        + ")<2 AND NOT EXISTS(SELECT 1 FROM contract WHERE faction=" + faction + " AND tries>0 AND role=" + KfNum(role)
        + ") AND NOT EXISTS(SELECT 1 FROM captive WHERE faction=" + faction + ")");
    if (okay) okay = KfScalar(KfQuery("SELECT changes()")) == 1;
    return KfCommit(okay && KfExec("INSERT OR REPLACE INTO contract VALUES ("
        + faction + "," + KfNum(role) + "," + KfNum(level) + ",2)"));
}

int KfDeclare(int attacker, int defender, int relic, string leader, int hired, int level)
{
    if (attacker < 1 || attacker > KF_FACTION_COUNT
        || defender < 1 || defender > KF_FACTION_COUNT || attacker == defender) return FALSE;
    if (relic != 0 && (KfOwner(relic) != defender || KfHoldings(attacker) >= KF_RELIC_CAP)) return FALSE;
    if (relic == 0 && KfReadCaptive().id != 0) return FALSE;
    sqlquery query = KfQuery("UPDATE war SET id=id+1,phase=1,attacker=@a,defender=@d,relic=@o,leader=@l,hired=@h,level=@v,deadline=@t WHERE phase=0");
    SqlBindInt(query, "@a", attacker);
    SqlBindInt(query, "@d", defender);
    SqlBindInt(query, "@o", relic);
    SqlBindString(query, "@l", leader);
    SqlBindInt(query, "@h", hired);
    SqlBindInt(query, "@v", level);
    SqlBindInt(query, "@t", KfNow() + KF_MUSTER_SECONDS);
    return KfDone(query) && KfScalar(KfQuery("SELECT changes()")) == 1;
}

int KfDeploy(struct KfWar war, int seconds)
{
    int okay = KfExec("UPDATE war SET phase=2,deadline=" + KfNum(KfNow() + seconds)
        + " WHERE phase=1 AND id=" + KfNum(war.id)) && KfScalar(KfQuery("SELECT changes()")) == 1;
    if (okay) okay = KfExec("DELETE FROM deployment")
        && KfExec("DELETE FROM casualty WHERE kind IN (1,4)");
    if (okay && war.hired == KF_ROSTER_RAID) okay = KfArmRoster(war);
    else if (okay && war.hired)
    {
        string selection = " WHERE tries>0 AND faction=" + KfNum(war.attacker);
        okay = KfExec("INSERT INTO deployment SELECT role,level FROM contract" + selection)
            && KfExec("UPDATE contract SET tries=tries-1" + selection)
            && KfExec("UPDATE recruit SET tries=tries-1 WHERE legacy_role>0 AND tries>0 AND faction="
                + KfNum(war.attacker));
    }
    return okay;
}

int KfArm(struct KfWar war)
{
    return KfExec("BEGIN IMMEDIATE") && KfCommit(KfDeploy(war, KF_BATTLE_SECONDS));
}

int KfDeclareMarch(int from, int to, int relic, string leader, int level)
{
    if (!relic || leader == "" || !KfExec("BEGIN IMMEDIATE")) return FALSE;
    int okay = KfDeclare(from, to, relic, leader, KF_ROSTER_RAID, level);
    if (okay)
    {
        struct KfWar war = KfReadWar();
        okay = KfDeploy(war, KF_MARCH_SECONDS) && KfExec("INSERT INTO raid_route VALUES ("
            + KfNum(war.id) + "," + KfNum(KF_MARCHING) + ",0)");
    }
    return KfCommit(okay);
}

int KfAdvanceStage(struct KfWar war, int next, int gate, int seconds)
{
    if (war.phase != KF_BATTLE || !war.stage || next != war.stage + 1 || next > KF_STRONGHOLD_FIGHT
        || gate < 1 || gate > KF_GATE_COUNT || (war.gate && gate != war.gate)
        || !KfExec("BEGIN IMMEDIATE")) return FALSE;
    string id = KfNum(war.id);
    int now = KfNow();
    int okay = KfExec("UPDATE raid_route SET stage=" + KfNum(next) + ",gate=" + KfNum(gate)
        + " WHERE raid=" + id + " AND stage=" + KfNum(war.stage))
        && KfScalar(KfQuery("SELECT changes()")) == 1;
    if (okay)
        okay = KfExec("UPDATE war SET deadline=" + KfNum(now + seconds)
            + " WHERE id=" + id + " AND phase=2 AND deadline>" + KfNum(now))
            && KfScalar(KfQuery("SELECT changes()")) == 1;
    return KfCommit(okay);
}

int KfFinish(struct KfWar war, int result)
{
    if ((war.phase != KF_BATTLE && result != -1) || war.phase == 0
        || (result == 1 && !KfStrongholdBattle(war))) return FALSE;
    if (!KfExec("BEGIN IMMEDIATE")) return FALSE;
    string id = KfNum(war.id);
    string attacker = KfNum(war.attacker);
    string defender = KfNum(war.defender);
    int now = KfNow();
    int okay = KfExec("UPDATE war SET phase=0,deadline=0,next_raid="
        + KfNum(now + KF_RAID_PAUSE_SECONDS) + " WHERE id=" + id + " AND phase=" + KfNum(war.phase))
        && KfScalar(KfQuery("SELECT changes()")) == 1;
    if (okay && result == 1)
    {
        if (war.relic > 0)
            okay = KfHoldings(war.attacker) < KF_RELIC_CAP
                && KfExec("UPDATE relic SET owner=" + attacker + " WHERE owner=" + defender
                + " AND id=" + KfNum(war.relic)) && KfScalar(KfQuery("SELECT changes()")) == 1;
        else
            okay = KfExec("INSERT INTO captive SELECT " + id + "," + defender + "," + attacker + ","
                + KfNum(now + KF_CAPTURE_SECONDS) + " WHERE NOT EXISTS(SELECT 1 FROM captive)")
                && KfScalar(KfQuery("SELECT changes()")) == 1;
    }
    if (okay && war.phase == KF_BATTLE && war.hired == KF_ROSTER_RAID) okay = KfFinishRoster(result);
    else if (okay && war.phase == KF_BATTLE && war.hired)
    {
        if (result == -2)
            okay = KfExec("UPDATE contract SET tries=tries+1 WHERE faction=" + attacker
                + " AND tries<2 AND role IN(SELECT role FROM deployment)")
                && KfExec("UPDATE recruit SET tries=tries+1 WHERE faction=" + attacker
                    + " AND legacy_role IN (SELECT role FROM deployment) AND tries<2");
        else
            okay = KfExec("UPDATE contract SET level=MIN(" + KfNum(KfMaxLevel()) + ",level+5) WHERE faction="
                + attacker + " AND tries=1 AND role IN(SELECT role FROM deployment)");
    }
    if (okay && result >= 0)
        okay = KfExec("UPDATE faction SET supply=MIN(" + KfNum(KF_MAX_SUPPLY) + ",supply+"
            + KfNum(KF_RESOLUTION_SUPPLY) + ") WHERE id IN (" + attacker + "," + defender + ")");
    if (okay && result == 1)
        okay = KfExec("UPDATE faction SET watch=MAX(0,watch-1) WHERE id=" + defender);
    if (okay && war.stage) okay = KfExec("DELETE FROM raid_route WHERE raid=" + id);
    return KfCommit(okay && KfExec("INSERT INTO history VALUES (" + id + "," + attacker + "," + defender
        + "," + KfNum(war.relic) + "," + KfNum(result) + "," + KfNum(now) + ")"));
}

int KfLiberate(struct KfCaptive captive, int rescued)
{
    if (!captive.id || !KfExec("BEGIN IMMEDIATE")) return FALSE;
    int okay = KfExec("DELETE FROM captive WHERE id=" + KfNum(captive.id))
        && KfScalar(KfQuery("SELECT changes()")) == 1;
    if (okay) okay = KfExec("DELETE FROM casualty WHERE kind=2 AND id=" + KfNum(captive.id));
    if (okay && rescued)
        okay = KfExec("UPDATE faction SET supply=MIN(" + KfNum(KF_MAX_SUPPLY) + ",supply+"
            + KfNum(KF_RESCUE_SUPPLY) + ") WHERE id=" + KfNum(captive.faction));
    return KfCommit(okay);
}

int KfIsLoss(int kind, int id, int slot)
{
    return KfScalar(KfQuery("SELECT 1 FROM casualty WHERE kind=" + KfNum(kind)
        + " AND id=" + KfNum(id) + " AND slot=" + KfNum(slot)));
}

void KfSaveLoss(int kind, int id, int slot)
{
    KfExec("INSERT OR IGNORE INTO casualty VALUES (" + KfNum(kind) + "," + KfNum(id) + "," + KfNum(slot) + ")");
}

int KfPatrolLoot(int id, int side)
{
    if (!KfExec("BEGIN IMMEDIATE")) return FALSE;
    int okay = KfExec("UPDATE patrol SET looted=1 WHERE looted=0 AND faction>0 AND id=" + KfNum(id))
        && KfScalar(KfQuery("SELECT changes()")) == 1;
    return KfCommit(okay && KfExec("UPDATE faction SET supply=MIN(" + KfNum(KF_MAX_SUPPLY) + ",supply+"
        + KfNum(KF_PATROL_SUPPLY) + ") WHERE id=" + KfNum(side)));
}

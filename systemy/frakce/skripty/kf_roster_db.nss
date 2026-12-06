const int KF_GUARD = 1;
const int KF_MERC = 2;
const int KF_ROSTER_RAID = 2;

struct KfRecruit
{
    int id;
    int side;
    int kind;
    int role;
    int xp;
    int tries;
    int fell;
    int legacyRole;
};

int KfPaidXP(int level) { return 500 * level * (level - 1); }

int KfPaidLevel(int xp)
{
    int level = 15;
    while (level < KF_PAID_MAX_LEVEL && xp >= KfPaidXP(level + 1)) level++;
    return level;
}

int KfPaidRoleAllowed(int side, int role)
{
    return side >= 1 && side <= KF_FACTION_COUNT && role >= 1 && role <= 5 && (role < 5 || side == KF_OLATH);
}

int KfInitRoster()
{
    if (!KfExec("CREATE TABLE IF NOT EXISTS recruit(id INTEGER PRIMARY KEY,faction INTEGER NOT NULL,"
        + "kind INTEGER NOT NULL CHECK(kind IN(1,2)),role INTEGER NOT NULL CHECK(role BETWEEN 1 AND 5),"
        + "xp INTEGER NOT NULL,tries INTEGER NOT NULL,dead INTEGER NOT NULL DEFAULT 0,"
        + "fell INTEGER NOT NULL DEFAULT 0,legacy_role INTEGER NOT NULL DEFAULT 0)")
        || !KfExec("CREATE TABLE IF NOT EXISTS recruit_deployment(war INTEGER NOT NULL,id INTEGER PRIMARY KEY)")
        || !KfExec("CREATE TABLE IF NOT EXISTS recruit_upgrade(marker INTEGER PRIMARY KEY)")) return FALSE;
    if (KfScalar(KfQuery("SELECT marker FROM recruit_upgrade"))) return TRUE;
    string xp = KfNum(KfPaidXP(15));
    return KfExec("INSERT INTO recruit(faction,kind,role,xp,tries,legacy_role)"
        + " SELECT id,1,4," + xp + ",-1,-1 FROM faction WHERE watch>=1 UNION ALL"
        + " SELECT id,1,4," + xp + ",-1,-1 FROM faction WHERE watch>=2")
        && KfExec("INSERT INTO recruit(faction,kind,role,xp,tries,legacy_role)"
        + " SELECT faction,2,CASE role WHEN 1 THEN 4 ELSE role END,"
        + " 500*MAX(15,level)*(MAX(15,level)-1),tries,role FROM contract WHERE tries>0")
        && KfExec("INSERT INTO recruit_upgrade VALUES(1)");
}

struct KfRecruit KfPaidRow(sqlquery row)
{
    struct KfRecruit unit;
    unit.id = SqlGetInt(row, 0);
    unit.side = SqlGetInt(row, 1);
    unit.kind = SqlGetInt(row, 2);
    unit.role = SqlGetInt(row, 3);
    unit.xp = SqlGetInt(row, 4);
    unit.tries = SqlGetInt(row, 5);
    unit.fell = SqlGetInt(row, 6);
    unit.legacyRole = SqlGetInt(row, 7);
    return unit;
}

string KfPaidColumns()
{
    return "SELECT id,faction,kind,role,xp,tries,fell,legacy_role FROM recruit";
}

struct KfRecruit KfReadRecruit(int id)
{
    sqlquery row = KfQuery(KfPaidColumns() + " WHERE dead=0 AND id=" + KfNum(id));
    if (SqlStep(row)) return KfPaidRow(row);
    struct KfRecruit empty;
    return empty;
}

int KfRecordRecruit(int side, int kind, int role, int level)
{
    if (!KfPaidRoleAllowed(side, role) || !KfPaidPrice(level) || (kind != KF_GUARD && kind != KF_MERC)) return 0;
    int tries = 2;
    if (kind == KF_GUARD) tries = -1;
    if (!KfExec("INSERT INTO recruit(faction,kind,role,xp,tries) VALUES(" + KfNum(side) + ","
        + KfNum(kind) + "," + KfNum(role) + "," + KfNum(KfPaidXP(level)) + "," + KfNum(tries) + ")"))
        return 0;
    return KfScalar(KfQuery("SELECT last_insert_rowid()"));
}

int KfArmRoster(struct KfWar war)
{
    if (!KfExec("DELETE FROM recruit_deployment")) return FALSE;
    string selected = " FROM recruit WHERE kind=2 AND dead=0 AND tries>0 AND faction=" + KfNum(war.attacker);
    return KfExec("INSERT INTO recruit_deployment SELECT " + KfNum(war.id) + ",id" + selected)
        && KfExec("UPDATE recruit SET tries=tries-1 WHERE id IN (SELECT id FROM recruit_deployment)");
}

int KfRefundRoster()
{
    return KfExec("UPDATE recruit SET tries=tries+1 WHERE id IN(SELECT id FROM recruit_deployment)");
}

int KfFinishRoster(int result)
{
    return (result != -2 || KfRefundRoster()) && KfExec("DELETE FROM recruit_deployment");
}

int KfTrainRecruit(int id, int xp)
{
    return KfExec("UPDATE recruit SET xp=MIN(" + KfNum(KfPaidXP(KF_PAID_MAX_LEVEL)) + ",xp+" + KfNum(xp)
        + ") WHERE id=" + KfNum(id) + " AND dead=0");
}

#!/usr/bin/env python3
"""Spusť zkoušky na soukromém NWN:EE serveru a ulož záznamy."""

import argparse
from contextlib import contextmanager
import os
from pathlib import Path
import re
import secrets
import socket
import sqlite3
import subprocess
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from postav import TYPE, digest, gff_decode, gff_encode, read_archive, ref, scripts, write_archive
from profil import prepare


def instrument(module, output, game, compiler):
    header, local, resources = read_archive(module)
    ifo = gff_decode(resources["module", TYPE["ifo"]][1], "latin1")
    ifo.fields["Mod_OnModLoad"] = ref("kf_probe")
    resources["module", TYPE["ifo"]] = "module", gff_encode("IFO", ifo, "latin1")
    probe = Path(__file__).with_name("kf_probe.nss")
    scripts(resources, game, compiler, sources={probe.name: probe.read_text()})
    with output.open("xb") as stream:
        write_archive(stream, header, local, resources)


@contextmanager
def running(game, profile, name, boot_log):
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as picker:
        picker.bind(("127.0.0.1", 0))
        port = picker.getsockname()[1]
    server = game / "bin/linux-x86/nwserver-linux"
    with boot_log.open("wb") as stream:
        process = subprocess.Popen(
            [str(server), "-userdirectory", str(profile), "-module", name, "-publicserver", "0",
             "-port", str(port), "-playerpassword", secrets.token_hex(18), "-maxclients", "2", "-interactive"],
            cwd=server.parent, stdin=subprocess.PIPE, stdout=stream, stderr=subprocess.STDOUT,
        )
        try:
            yield process
        finally:
            if process.poll() is None:
                try:
                    process.communicate(b"quit\n", timeout=4)
                except subprocess.TimeoutExpired:
                    process.terminate()
                    try:
                        process.wait(timeout=4)
                    except subprocess.TimeoutExpired:
                        process.kill()
                        process.wait()


def read_log(profile, boot_log):
    game_logs = sorted(profile.glob("logs.0/nwserverLog*.txt"))
    return "\n".join(path.read_text(encoding="cp1250", errors="replace")
                     for path in [boot_log, *game_logs] if path.exists())


def wait(profile, boot_log, process, pattern, seconds):
    end = time.monotonic() + seconds
    expected = re.compile(pattern, re.M)
    while time.monotonic() < end and process.poll() is None:
        report = read_log(profile, boot_log)
        if expected.search(report):
            return report
        time.sleep(0.35)
    report = read_log(profile, boot_log)
    raise RuntimeError(f"Čekání na {pattern!r} skončilo.\n{report[-4500:]}")


def checks(report):
    result = dict(re.findall(r"^KFTEST\|([a-z0-9-]+)\|([01])$", report, re.M))
    if not result:
        raise RuntimeError("Server neprovedl žádnou zkoušku.")
    for name, value in result.items():
        print(f"{'PASS' if value == '1' else 'FAIL'} {name}")
    return result


def verify_upgrade(previous, module, game, dependencies, root, evidence, old_max=False):
    profile = prepare(previous, dependencies, root / "server")
    boot_log = root / "legacy.txt"
    with running(game, profile, previous.stem, boot_log) as process:
        wait(profile, boot_log, process, r"^KFWAR\|READY$", 45)

    database = profile / "database/k1_war_v1.sqlite3"
    now = int(time.time())
    with sqlite3.connect(database) as db:
        db.execute("UPDATE relic SET owner=2 WHERE id=1")
        if old_max:
            db.execute("UPDATE relic SET owner=2 WHERE id IN (3,4)")
        db.execute("UPDATE faction SET supply=13,watch=1 WHERE id=2")
        db.execute("INSERT INTO contract VALUES (1,1,15,1)")
        if db.execute("SELECT 1 FROM sqlite_master WHERE type='table' AND name='recruit'").fetchone():
            db.executemany("INSERT INTO recruit (faction,kind,role,xp,tries,legacy_role) VALUES (?,?,?,?,?,?)",
                           [(2, 1, 4, 105000, -1, -1), (1, 2, 4, 105000, 1, 1)])
        db.execute("INSERT INTO deployment VALUES (1,10)")
        db.execute("INSERT INTO casualty VALUES (1,2,1)")
        db.execute("INSERT INTO history VALUES (1,2,1,1,1,?)", (now - 100,))
        db.execute("UPDATE war SET id=2,phase=2,attacker=1,defender=2,relic=1,"
                   "leader='upgrade-fixture',hired=1,level=10,deadline=?", (now + 220,))

    prepare(module, dependencies, profile)
    findings = [f"Původní MOD SHA-256 {digest(previous)}", f"Nový MOD SHA-256 {digest(module)}"]
    expected = {
        "SELECT id,owner FROM relic ORDER BY id": [(1, 2), (2, 2), (3, 2 if old_max else 3), (4, 4), (5, 5)],
        "SELECT supply,watch FROM faction WHERE id=2": [(13, 1)],
        "SELECT faction,role,level,tries FROM contract": [(1, 1, 15, 1)],
        "SELECT role,level FROM deployment": [(1, 10)],
        "SELECT kind,id,slot FROM casualty WHERE kind=1": [(1, 2, 1)],
        "SELECT attacker,defender,relic,result FROM history": [(2, 1, 1, 1)],
        "SELECT id,phase,attacker,defender,relic FROM war": [(2, 2, 1, 2, 1)],
        "SELECT version FROM schema_version": [(3,)],
        "SELECT raid,stage,gate FROM raid_route": [],
        "SELECT faction,kind,role,xp,tries FROM recruit ORDER BY kind": [
            (2, 1, 4, 105000, -1), (1, 2, 4, 105000, 1),
        ],
    }
    for name in ("migration", "restart"):
        boot_log = root / f"{name}.txt"
        with running(game, profile, module.stem, boot_log) as process:
            report = wait(profile, boot_log, process, r"^KFWAR\|(FIELD\|2\|1\|2|INIT_FAILED)$", 45)
            lines = [line for line in report.splitlines() if line.startswith("KFWAR|")]
            findings.extend([name, *lines])
            (evidence / "prechod-databaze.txt").write_text("\n".join(findings) + "\n")
            if "KFWAR|FIELD|2|1|2" not in lines or any(line.startswith("KFWAR|SQL|") for line in lines):
                raise RuntimeError(f"{name} neobnovil rozběhnutou bitvu.")
            with sqlite3.connect(database.as_uri() + "?mode=ro", uri=True) as db:
                for sql, rows in expected.items():
                    actual = db.execute(sql).fetchall()
                    if actual != rows:
                        raise RuntimeError(f"{name}: {sql}: {actual!r}, očekáváno {rows!r}")
                    findings.append(f"PASS {sql} → {actual!r}")
    (evidence / "prechod-databaze.txt").write_text("\n".join(findings) + "\n")
    print("Zachování rozehraného stavu, převod soupisu a následný restart prošly.")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    for field in ("module", "game", "compiler", "dependencies"):
        cli.add_argument(f"--{field}", required=True, type=Path)
    mode = cli.add_mutually_exclusive_group()
    mode.add_argument("--autonomy", action="store_true")
    mode.add_argument("--legacy-module", type=Path)
    cli.add_argument("--old-max", action="store_true", help="Při převodu vyzkoušej držitele čtyř otisků.")
    cli.add_argument("--evidence", required=True, type=Path)
    args = cli.parse_args()
    root = Path(os.environ["CODEX_SCRATCH_DIR"])
    args.evidence.mkdir(exist_ok=True, parents=True)
    if args.legacy_module:
        verify_upgrade(args.legacy_module, args.module, args.game, args.dependencies, root, args.evidence, args.old_max)
        return
    profile = root / "server"
    prepare(args.module, args.dependencies, profile)
    module = args.module.stem
    print(f"MOD SHA-256 {digest(args.module)}", flush=True)
    if not args.autonomy:
        module = "k1_frakce_probe"
        instrument(args.module, profile / "modules" / (module + ".mod"), args.game, args.compiler)
    boot_log = root / "server.txt"
    cases = {}
    try:
        with running(args.game, profile, module, boot_log) as process:
            if args.autonomy:
                report = wait(profile, boot_log, process, r"^KFWAR\|RESULT\|", 510)
                with sqlite3.connect(profile / "database/k1_war_v1.sqlite3") as db:
                    print("Historie", db.execute("SELECT id,attacker,defender,relic,result FROM history").fetchall())
                    print("Ztráty", db.execute("SELECT kind,id,slot FROM casualty WHERE kind=1 ORDER BY slot").fetchall())
                lines = [line for line in report.splitlines() if line.startswith("KFWAR|")]
                (args.evidence / "autonomie.log").write_text("\n".join(lines) + "\n")
                if not any(line.startswith("KFWAR|FALL|1|") for line in lines):
                    raise RuntimeError("Výsledek výpadu bez skutečné bojové ztráty.")
                return
            report = wait(profile, boot_log, process, "^KFTEST\\|ALL_DONE", 155)
            cases.update(checks(report))
    finally:
        name = "autonomie-server.log" if args.autonomy else "engine-server.log"
        (args.evidence / name).write_text(read_log(profile, boot_log))
    boot_log = root / "restart.txt"
    try:
        with running(args.game, profile, module, boot_log) as process:
            report = wait(profile, boot_log, process, "^KFTEST\\|RESTART_DONE", 90)
            cases.update(checks(report))
    finally:
        (args.evidence / "restart-server.log").write_text(read_log(profile, boot_log))
    summary = "\n".join(f"{'PASS' if value == '1' else 'FAIL'} {name}" for name, value in cases.items()) + "\n"
    (args.evidence / "engine-pripady.txt").write_text(summary)
    print(f"{sum(value == '1' for value in cases.values())}/{len(cases)} PASS")
    if "0" in cases.values():
        sys.exit(1)


if __name__ == "__main__":
    main()

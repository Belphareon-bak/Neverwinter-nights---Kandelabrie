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


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    for field in ("module", "game", "compiler", "dependencies"):
        cli.add_argument(f"--{field}", required=True, type=Path)
    cli.add_argument("--autonomy", action="store_true")
    cli.add_argument("--evidence", required=True, type=Path)
    args = cli.parse_args()
    root = Path(os.environ["CODEX_SCRATCH_DIR"])
    args.evidence.mkdir(exist_ok=True, parents=True)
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

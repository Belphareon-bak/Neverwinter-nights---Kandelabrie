#!/usr/bin/env python3
"""Ověř oba zdvihy v lokálním NWN:EE serveru a ulož protokol."""

import argparse
import os
from pathlib import Path
import re
import secrets
import socket
import subprocess
import time

from priprav import build
from profil import prepare
from postav import digest


EXPECTED={
    "enabled-at-entrance","eight-complete-stops","both-depart","reject-inflight-destination",
    "freight-brakes-and-holds","passenger-independent","common-intake-stops-both",
    "freight-arrives","passenger-arrives","freight-cage-at-correct-stop","manual-recovery","royal-key-in-chest",
    "shaft-moves-before-loading","animation-aligns-at-dock","emergency-between-landings",
    "closed-boarding-while-braked","walking-thresholds-on-all-stops",
    "exits-outside-boarding-threshold","boarding-only-at-current-stop",
}


def local_port():
    with socket.socket(socket.AF_INET,socket.SOCK_DGRAM) as picker:
        picker.bind(("127.0.0.1",0))
        return str(picker.getsockname()[1])


def read_log(profile):
    logs=sorted(profile.glob("logs.0/nwserverLog*.txt"))
    return "\n".join(path.read_text(encoding="cp1250",errors="replace") for path in logs)


def run(module,hak,game,compiler,work,evidence):
    instrumented=work/"Erebor QA.mod"
    build(module,game,compiler,instrumented,"server")
    profile=prepare(instrumented,hak,work/"server",snapshot=True)
    binary=game/"bin/linux-x86/nwserver-linux"
    with (work/"boot.log").open("wb") as stream:
        server=subprocess.Popen(
            [str(binary),"-userdirectory",str(profile),"-module",instrumented.stem,
             "-publicserver","0","-port",local_port(),"-playerpassword",secrets.token_hex(18),
             "-maxclients","2","-interactive"],
            cwd=binary.parent,stdin=subprocess.PIPE,stdout=stream,stderr=subprocess.STDOUT,
        )
        try:
            end=time.monotonic()+34.
            while time.monotonic()<end and server.poll() is None:
                report=read_log(profile)
                if "ERTEST|DONE" in report:
                    break
                time.sleep(.25)
        finally:
            if server.poll() is None:
                try:
                    server.communicate(b"quit\n",timeout=4)
                except subprocess.TimeoutExpired:
                    server.kill()
                    server.wait()
    report=read_log(profile)
    if "ERTEST|DONE" not in report:
        report+="\n"+(work/"boot.log").read_text(errors="replace")
    tests=dict(re.findall(r"^ERTEST\|([a-z0-9-]+)\|([01])\s*$",report,re.M))
    result="\n".join(f"{'PASS' if tests.get(name)=='1' else 'FAIL'} {name}" for name in sorted(EXPECTED))
    evidence.write_text(f"MOD SHA-256 {digest(module)}\nHAK SHA-256 {digest(hak)}\n{result}\n\n{report}")
    print(result,flush=True)
    return "ERTEST|DONE" in report and all(tests.get(name)=="1" for name in EXPECTED)


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    for field in ("module","hak","game","compiler","output"):
        cli.add_argument("--"+field,type=Path,required=True)
    args=cli.parse_args()
    raise SystemExit(0 if run(args.module,args.hak,args.game,args.compiler,
                              Path(os.environ["CODEX_SCRATCH_DIR"]),args.output) else 1)

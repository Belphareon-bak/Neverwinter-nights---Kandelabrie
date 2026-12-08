#!/usr/bin/env python3
"""Spusť skutečný NWN:EE klient a snímej jeho soukromý X11 displej."""

import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import time

from PIL import ImageGrab
from Xlib import X, XK, display
from Xlib.ext import xtest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from profil import prepare
from postav import TYPE, gff_decode, gff_encode, read_archive, ref, scripts, write_archive


def install_probe(module, profile, game, compiler):
    header, local, resources = read_archive(module)
    ifo = gff_decode(resources["module", TYPE["ifo"]][1], "latin1")
    ifo.fields["Mod_OnPlrChat"] = ref("kf_client_probe")
    resources["module", TYPE["ifo"]] = "module", gff_encode("IFO", ifo, "latin1")
    probe = Path(__file__).with_name("kf_client_probe.nss")
    scripts(resources, game, compiler, sources={probe.name: probe.read_text()})
    target = profile / "modules" / "kf_client_probe.mod"
    with target.open("xb") as stream:
        write_archive(stream, header, local, resources)
    return target.stem


def stop(process):
    if process.poll() is None:
        process.terminate()
        try:
            process.wait(timeout=6)
        except subprocess.TimeoutExpired:
            process.kill()
            process.wait()


def inputs(connection, screen, root, entries):
    for action, *args in entries:
        if action == "quit":
            return False
        if action == "shot":
            target = root / (Path(args[0]).name + ".png")
            temporary = target.with_suffix(".tmp")
            ImageGrab.grab(xdisplay=screen).save(temporary, format="PNG")
            temporary.replace(target)
        elif action == "wait":
            time.sleep(args[0])
        elif action in {"click", "move"}:
            xtest.fake_input(connection, X.MotionNotify, x=args[0], y=args[1])
            if action == "click":
                button = args[2] if len(args) > 2 else 1
                xtest.fake_input(connection, X.ButtonPress, button)
                connection.sync()
                time.sleep(0.22)
                xtest.fake_input(connection, X.ButtonRelease, button)
        elif action == "key":
            key = connection.keysym_to_keycode(XK.string_to_keysym(args[0]))
            modifier = connection.keysym_to_keycode(XK.string_to_keysym(args[2])) if len(args) > 2 else 0
            if modifier:
                xtest.fake_input(connection, X.KeyPress, modifier)
            xtest.fake_input(connection, X.KeyPress, key)
            connection.sync()
            time.sleep(args[1] if len(args) > 1 else 0.1)
            xtest.fake_input(connection, X.KeyRelease, key)
            if modifier:
                xtest.fake_input(connection, X.KeyRelease, modifier)
        elif action == "chat":
            def key_for(char):
                if char == "_":
                    return ["key", "minus", 0.045, "Shift_L"]
                if char.isupper():
                    return ["key", char.lower(), 0.045, "Shift_L"]
                return ["key", "space" if char == " " else char, 0.045]

            keys = [["key", "Return"], ["wait", 0.25],
                    *map(key_for, args[0]),
                    ["key", "Return"], ["wait", 0.3]]
            inputs(connection, screen, root, keys)
        connection.sync()
    return True


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    for field in ("module", "game", "xvfb", "dependencies", "character"):
        cli.add_argument(f"--{field}", required=True, type=Path)
    cli.add_argument("--probe-compiler", type=Path)
    args = cli.parse_args()
    root = Path(os.environ["CODEX_SCRATCH_DIR"])
    home = prepare(args.module, args.dependencies, root / "client", player_key=True, character=args.character)
    module = args.module.stem
    if args.probe_compiler:
        module = install_probe(args.module, home, args.game, args.probe_compiler)
    with (root / "xvfb.log").open("wb") as error:
        server = subprocess.Popen([str(args.xvfb), "-screen", "0", "1280x900x24", "-nolisten",
                                   "tcp", "-noreset", "-displayfd", "1"],
                                  stdout=subprocess.PIPE, stderr=error, text=True)
    try:
        number = server.stdout.readline().strip()
        if not number.isdigit():
            raise RuntimeError("Xvfb neposkytl displej.")
        screen = ":" + number
        connection = display.Display(screen)
        binary = args.game / "bin/linux-x86/nwmain-linux"
        env = dict(os.environ, DISPLAY=screen, SDL_AUDIODRIVER="dummy", LIBGL_ALWAYS_SOFTWARE="1", LP_NUM_THREADS="2")
        with (root / "client.log").open("wb") as log:
            client = subprocess.Popen(
                [str(binary), "-userdirectory", str(home), "+LoadNewModule", module],
                cwd=binary.parent, env=env, stdout=log, stderr=subprocess.STDOUT,
            )
        try:
            print(f"{root} · displej {screen}", flush=True)
            seen = set()
            limit = time.monotonic() + 1200
            while client.poll() is None and time.monotonic() < limit:
                for path in sorted(root.glob("cmd-*.json")):
                    if path in seen:
                        continue
                    try:
                        entries = json.loads(path.read_text())
                    except json.JSONDecodeError:
                        continue
                    seen.add(path)
                    if not inputs(connection, screen, root, entries):
                        return
                time.sleep(0.2)
            raise RuntimeError(f"Zkušební klient skončil se stavem {client.poll()}.")
        finally:
            stop(client)
    finally:
        stop(server)


if __name__ == "__main__":
    main()

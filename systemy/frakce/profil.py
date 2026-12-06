#!/usr/bin/env python3
"""Vytvoř nebo spusť oddělený profil frakčního prototypu."""

import argparse
import os
from pathlib import Path
from shutil import copy2

from postav import TYPE, digest, gff_decode, read_archive

STUDY = "k1-frakce-v1"
PROFILE_STAMP = ".k1-frakce"


def prepare(module, source, profile, *, player_key=False, character=None):
    _, _, entries = read_archive(module)
    ifo = gff_decode(entries["module", TYPE["ifo"]][1], "latin1")
    if ifo.value("Mod_OnModLoad") != "kf_load":
        raise ValueError(f"{module.name} není sestava frakčního prototypu.")
    haks = [row.value("Mod_Hak") + ".hak" for row in ifo.value("Mod_HakList")]
    tlks = [ifo.value("Mod_CustomTlk") + ".tlk"]
    dependencies = [(folder, name) for folder, names in (("hak", haks), ("tlk", tlks)) for name in names]
    for folder, name in dependencies:
        if not (source / folder / name).is_file():
            raise FileNotFoundError(source / folder / name)

    marker = profile / PROFILE_STAMP
    if profile.exists():
        if not marker.is_file() or marker.read_text() != STUDY:
            raise ValueError(f"Už existuje jiný profil {profile}.")
    else:
        profile.mkdir(mode=0o700, parents=True)
        marker.write_text(STUDY)

    for folder, name in dependencies:
        target = profile / folder / name
        path = (source / folder / name).resolve()
        target.parent.mkdir(exist_ok=True)
        if target.is_symlink() and target.resolve() == path:
            continue
        target.symlink_to(path)
    modules = profile / "modules"
    modules.mkdir(exist_ok=True)
    installed = modules / module.name
    if installed.is_symlink() and installed.resolve() == module.resolve():
        pass
    elif not installed.exists():
        installed.symlink_to(module.resolve())
    elif digest(installed) != digest(module):
        raise ValueError(f"V izolovaném profilu je odlišný MOD {installed}.")

    settings = profile / "settings.tml"
    if not settings.exists():
        settings.write_text(
            '[game.language]\ncodepage = "cp1250"\n'
            '[client.identity]\nname = "K1 Frakcni valky"\n'
            '[graphics.window]\nmode = "windowed"\n'
            '[graphics.window.windowed]\nwidth = 1174\nheight = 800\n'
            '[graphics.window.windowed.position]\nmode = "center"\n'
        )
    if player_key and (source / "cdkey.ini").is_file() and not (profile / "cdkey.ini").exists():
        key = profile / "cdkey.ini"
        with key.open("xb") as target, (source / "cdkey.ini").open("rb") as supplied:
            os.fchmod(target.fileno(), 0o600)
            target.write(supplied.read())
    if character:
        vault = profile / "localvault"
        vault.mkdir(exist_ok=True)
        target = vault / character.name
        if not target.exists():
            copy2(character, target)
    return profile


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--module", type=Path, required=True)
    cli.add_argument("--game", type=Path, required=True)
    cli.add_argument("--profile", type=Path, default=Path.home() / ".local/share/Kandelabrie - Frakcni valky")
    cli.add_argument("--dependencies", type=Path, default=Path.home() / ".local/share/Neverwinter Nights")
    cli.add_argument("--character", type=Path, help="Volitelná kopie zkušební postavy")
    cli.add_argument("--play", action="store_true")
    args = cli.parse_args()
    try:
        module = args.module.resolve()
        profile = prepare(module, args.dependencies.resolve(), args.profile.resolve(),
                          player_key=args.play, character=args.character)
        print(profile, flush=True)
        if args.play:
            client = args.game.resolve() / "bin/linux-x86/nwmain-linux"
            os.chdir(client.parent)
            os.execv(client, [str(client), "-userdirectory", str(profile), "+LoadNewModule", module.stem])
    except (OSError, ValueError, KeyError) as error:
        cli.exit(1, f"{error}\n")


if __name__ == "__main__":
    main()

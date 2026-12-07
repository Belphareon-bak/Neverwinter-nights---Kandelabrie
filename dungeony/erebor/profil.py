#!/usr/bin/env python3
"""Spusť Erebor ve vlastním uživatelském profilu NWN:EE."""

import argparse
import os
from pathlib import Path
from shutil import copy2, copyfileobj


MODULE = "Erebor - Mithrilove doly.mod"
HAK = "erebor_mithril.hak"
MARKER = ".erebor-mithril"
NWN_HOME = Path.home() / ".local/share/Neverwinter Nights"


def install(source, target, snapshot=False):
    source = source.resolve(strict=True)
    target.parent.mkdir(exist_ok=True)
    if snapshot:
        with target.open("xb") as staged, source.open("rb") as supplied:
            copyfileobj(supplied, staged)
        return
    if target.is_symlink() and target.resolve() == source:
        return
    target.symlink_to(source)


def prepare(module, hak, profile, *, character=None, player_key=False, snapshot=False):
    stamp = profile / MARKER
    if profile.exists():
        if not stamp.is_file():
            raise ValueError(f"V {profile} už je jiný profil.")
    else:
        profile.mkdir(mode=0o700, parents=True)
        stamp.touch()
    install(module, profile / "modules" / module.name, snapshot)
    install(hak, profile / "hak" / HAK, snapshot)
    settings = profile / "settings.tml"
    if not settings.exists():
        settings.write_text(
            '[game.language]\ncodepage = "cp1250"\n'
            '[graphics.window]\nmode = "windowed"\n'
            '[graphics.window.windowed]\nwidth = 1174\nheight = 800\n'
            '[graphics.window.windowed.position]\nmode = "center"\n'
        )
    existing_key = NWN_HOME / "cdkey.ini"
    key = profile / "cdkey.ini"
    if player_key and existing_key.is_file() and not key.exists():
        with key.open("xb") as target, existing_key.open("rb") as supplied:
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
    cli.add_argument("--files", type=Path, default=Path(__file__).resolve().parent / "moduly")
    cli.add_argument("--game", type=Path, default=Path.home() / "Games/Neverwinter Nights Enhanced Edition/game")
    cli.add_argument("--profile", type=Path, default=Path.home() / ".local/share/Erebor - Mithrilove doly")
    args = cli.parse_args()
    profile = prepare(args.files / MODULE, args.files / HAK, args.profile.resolve(), player_key=True)
    binary = args.game.resolve() / "bin/linux-x86/nwmain-linux"
    os.chdir(binary.parent)
    os.execv(binary, [str(binary), "-userdirectory", str(profile), "+LoadNewModule", Path(MODULE).stem])


if __name__ == "__main__":
    main()

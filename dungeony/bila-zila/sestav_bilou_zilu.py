"""Sestav modul Bílá Žíla z ověřené místní kopie Kandelábrie I."""

from argparse import ArgumentParser
import json
from pathlib import Path
import struct
import sys
from tempfile import NamedTemporaryFile


HERE = Path(__file__).resolve().parent
if not (HERE / "sestav_k1.py").is_file():
    sys.path.insert(0, str(HERE.parent / "hvezdarna-druheho-nebe" / "napojeni"))

from sestav_k1 import digest, read_archive, write_archive


def verify(path, expected, description):
    if not path.is_file():
        raise FileNotFoundError(f"Chybí {description} ({path}).")
    if digest(path) != expected:
        raise ValueError(f"{description} má jiný kontrolní součet ({path}). Ověř verzi souboru.")


def assemble(base, package, output):
    manifest = json.loads((package / "obsah.json").read_text(encoding="utf-8"))
    verify(base, manifest["kandelabrie_sha256"], "původní modul Kandelábrie I")
    delta = package / "bila-zila.erf"
    verify(delta, manifest["resources_sha256"], "soubor úprav Bílé Žíly")
    verify(package / manifest["hak"], manifest["hak_sha256"], "HAK Bílé Žíly")

    target = output.absolute()
    if target.exists() or target.is_symlink():
        raise FileExistsError(f"Výstup už existuje ({target}). Použij jinou cestu s --output.")
    header, local, records = read_archive(base)
    _, _, replacements = read_archive(delta)
    with NamedTemporaryFile(dir=target.parent, prefix=".bila-zila-", delete=False) as stream:
        temporary = Path(stream.name)
    try:
        with temporary.open("wb") as stream:
            write_archive(stream, header, local, records | replacements)
        verify(temporary, manifest["module_sha256"], "výsledný modul Bílé Žíly")
        target.hardlink_to(temporary)
    finally:
        temporary.unlink(missing_ok=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("kandelabrie", type=Path, help="původní soubor Kandelabrie201126.mod")
    parser.add_argument("--output", type=Path, default=Path("Kandelabrie - Bila Zila.mod"))
    args = parser.parse_args()
    try:
        assemble(args.kandelabrie, HERE, args.output)
    except (OSError, ValueError, KeyError, struct.error) as error:
        parser.exit(1, f"{error}\n")
    print(args.output.resolve())


if __name__ == "__main__":
    main()

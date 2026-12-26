"""Obnoví modul r11 z vydání r10 a opravy svahu Sněhového Údolí."""

from argparse import ArgumentParser
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / "dungeony/hvezdarna-druheho-nebe/napojeni"))
from sestav_k1 import digest, read_archive, write_archive


def verify(path, expected):
    if digest(path) != expected:
        raise ValueError(f"{path} neodpovídá kontrolnímu součtu vydání.")


def rebuild(baseline, output):
    change = json.loads((HERE / "zmena.json").read_text(encoding="utf-8"))
    patch = HERE / "snehove-udoli-r11.erf"
    verify(baseline, change["modul_r10_sha256"])
    verify(patch, change["erf_sha256"])
    header, locale, old = read_archive(baseline)
    _, _, terrain = read_archive(patch)
    with TemporaryDirectory(prefix=".kandelabrie-r11-", dir=output.parent) as temp:
        result = Path(temp) / output.name
        with result.open("xb") as stream:
            write_archive(stream, header, locale, old | terrain)
        verify(result, change["modul_r11_sha256"])
        output.hardlink_to(result)


if __name__ == "__main__":
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("modul_r10", type=Path)
    cli.add_argument("vystup_r11", type=Path)
    args = cli.parse_args()
    rebuild(args.modul_r10, args.vystup_r11)

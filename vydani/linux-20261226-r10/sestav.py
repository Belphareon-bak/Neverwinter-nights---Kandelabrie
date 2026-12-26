"""Obnoví kompletní modul r10 z vydání r9 a původního přístupu."""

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
    change = json.loads((HERE / "zmena-trasy.json").read_text(encoding="utf-8"))
    patch = HERE / "puvodni-pristup-r10.erf"
    verify(baseline, change["vstup_r9_sha256"])
    verify(patch, change["erf_sha256"])
    header, locale, old = read_archive(baseline)
    _, _, restored_route = read_archive(patch)
    with TemporaryDirectory(prefix=".kandelabrie-r10-", dir=output.parent) as temp:
        result = Path(temp) / output.name
        with result.open("xb") as stream:
            write_archive(stream, header, locale, old | restored_route)
        verify(result, change["modul_r10_sha256"])
        output.hardlink_to(result)


if __name__ == "__main__":
    cli = ArgumentParser(description=__doc__)
    cli.add_argument("modul_r9", type=Path)
    cli.add_argument("vystup_r10", type=Path)
    args = cli.parse_args()
    rebuild(args.modul_r9, args.vystup_r10)

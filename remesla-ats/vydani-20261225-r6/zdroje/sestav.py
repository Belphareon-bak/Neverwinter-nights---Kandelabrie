"""Obnoví finální modul r6 z přesného vydání r5 a rozdílového ERFu."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
OBSERVATORY = HERE.parents[2] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(OBSERVATORY/'zdroje'), str(OBSERVATORY/'napojeni')]
from sestav_k1 import digest, read_archive, write_archive


def verify(path, expected):
    actual = digest(path)
    if actual != expected:
        raise ValueError(f'{path} má SHA-256 {actual}, očekávaný je {expected}.')


def rebuild(base, output):
    manifest = json.loads((HERE/'obsah.json').read_text())
    patch = HERE/'mithril-r6.erf'
    verify(base, manifest['vstup'])
    verify(patch, manifest['erf_sha256'])
    header, locale, mod = read_archive(base)
    _, _, additions = read_archive(patch)
    if not additions.keys() <= mod.keys():
        raise ValueError('Rozdíl obsahuje neočekávaný nový zdroj.')
    with TemporaryDirectory(prefix='.mithril-r6-', dir=output.parent) as temp:
        candidate = Path(temp)/output.name
        with candidate.open('xb') as stream:
            write_archive(stream, header, locale, mod | additions)
        verify(candidate, manifest['vystup'])
        output.hardlink_to(candidate)


if __name__ == '__main__':
    cli = ArgumentParser(description=__doc__)
    cli.add_argument('modul_r5', type=Path)
    cli.add_argument('vystup_r6', type=Path)
    args = cli.parse_args()
    rebuild(args.modul_r5, args.vystup_r6)
    print(args.vystup_r6.resolve())

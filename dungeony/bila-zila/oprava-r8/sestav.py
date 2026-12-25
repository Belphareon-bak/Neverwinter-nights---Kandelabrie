"""Sestaví finální modul r8 z r7 a opravného ERFu Odpadové šachty."""

from argparse import ArgumentParser
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1] / 'hvezdarna-druheho-nebe' / 'napojeni'))
from sestav_k1 import digest, read_archive, write_archive


def verify(path, expected):
    actual = digest(path)
    if actual != expected:
        raise ValueError(f'{path} má SHA-256 {actual}, očekával se {expected}.')


def rebuild(base, output):
    manifest = json.loads((HERE / 'obsah.json').read_text(encoding='utf-8'))
    patch = HERE / 'odpadova-sachta-r8.erf'
    verify(base, manifest['vstup_r7'])
    verify(patch, manifest['erf_sha256'])
    header, locale, old = read_archive(base)
    _, _, additions = read_archive(patch)
    if additions.keys() != {('wbd_travel', 2009), ('wbd_travel', 2010)} or not additions.keys() <= old.keys():
        raise ValueError('ERF obsahuje nečekané zdroje.')
    with TemporaryDirectory(prefix='.odpadova-sachta-r8-', dir=output.parent) as temp:
        candidate = Path(temp) / output.name
        with candidate.open('xb') as stream:
            write_archive(stream, header, locale, old | additions)
        verify(candidate, manifest['modul_sha256'])
        output.hardlink_to(candidate)


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul_r7', type=Path)
    parser.add_argument('vystup_r8', type=Path)
    args = parser.parse_args()
    rebuild(args.modul_r7, args.vystup_r8)
    print(args.vystup_r8.resolve())

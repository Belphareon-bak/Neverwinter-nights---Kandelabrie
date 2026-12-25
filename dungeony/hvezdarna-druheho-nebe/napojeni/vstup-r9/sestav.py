"""Obnoví finální sestavu r9 z doloženého vstupu a aktualizačního ERFu."""

from argparse import ArgumentParser
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from sestav_k1 import digest, read_archive, write_archive


def verify(path, expected):
    actual = digest(path)
    if actual != expected:
        raise ValueError(f'{path} má SHA-256 {actual}, očekával se {expected}.')


def rebuild(base, output):
    manifest = json.loads((HERE / 'obsah.json').read_text(encoding='utf-8'))
    patch = HERE / 'aktualizace-r9.erf'
    if digest(base) not in manifest['vstupy']:
        raise ValueError('Vstupní modul neodpovídá doloženému vydání r8 ani místní sestavě z aktualizace.')
    verify(patch, manifest['erf_sha256'])
    header, locale, old = read_archive(base)
    _, _, additions = read_archive(patch)
    with TemporaryDirectory(prefix='.kandelabrie-r9-', dir=output.parent) as temp:
        candidate = Path(temp) / output.name
        with candidate.open('xb') as stream:
            write_archive(stream, header, locale, old | additions)
        verify(candidate, manifest['modul_sha256'])
        output.hardlink_to(candidate)


if __name__ == '__main__':
    cli = ArgumentParser(description=__doc__)
    cli.add_argument('modul_r8', type=Path)
    cli.add_argument('vystup_r9', type=Path)
    args = cli.parse_args()
    rebuild(args.modul_r8, args.vystup_r9)
    print(args.vystup_r9.resolve())

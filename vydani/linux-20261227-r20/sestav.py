"""Sestaví modul r20 z ověřeného modulu r19 a archivované úpravy Maugů."""

import argparse
import json
from pathlib import Path
import sys
from tempfile import NamedTemporaryFile

HERE = Path(__file__).resolve().parent
HVD = HERE.parents[1] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVD / 'napojeni'), str(HVD / 'zdroje')]
from aurora import TYPE
from sestav_k1 import digest, read_archive, write_archive


def resource_key(filename):
    name, ext = filename.rsplit('.', 1)
    return name, TYPE[ext]


def assemble(module, output):
    change = json.loads((HERE / 'zmena.json').read_text(encoding='utf-8'))
    patch = HERE / 'maugove-r20.erf'
    if digest(module) != change['modul_r19_sha256'] or digest(patch) != change['erf_sha256']:
        raise ValueError('Vstupní modul nebo úprava nemají očekávaný SHA-256.')
    if output.exists():
        raise FileExistsError(output)
    header, locale, old = read_archive(module)
    _, _, additions = read_archive(patch)
    if set(additions) != {resource_key(name) for name in change['prostredky']}:
        raise ValueError('Úprava nemá očekávané prostředky.')
    for alias in change['odstranene_prostredky']:
        del old[resource_key(alias)]
    with NamedTemporaryFile(dir=output.parent, prefix='.kandelabrie-r20-', delete=False) as stream:
        staged = Path(stream.name)
    try:
        with staged.open('wb') as stream:
            write_archive(stream, header, locale, old | additions)
        if digest(staged) != change['modul_r20_sha256']:
            raise ValueError('Výsledný modul nemá očekávaný SHA-256.')
        output.hardlink_to(staged)
    finally:
        staged.unlink(missing_ok=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('modul_r19', type=Path)
    parser.add_argument('vystupni_modul_r20', type=Path)
    args = parser.parse_args()
    assemble(args.modul_r19, args.vystupni_modul_r20)

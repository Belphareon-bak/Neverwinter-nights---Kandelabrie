"""Sestaví modul r19 z přesného modulu r18 a archivované úpravy žoldáků a klíče Železné věže."""

import argparse
import json
from pathlib import Path
import sys
from tempfile import NamedTemporaryFile

HERE = Path(__file__).resolve().parent
HVD = HERE.parents[1] / 'dungeony/hvezdarna-druheho-nebe'
sys.path.insert(0, str(HVD / 'napojeni'))
from sestav_k1 import digest, read_archive, write_archive


def assemble(module, output):
    change = json.loads((HERE / 'zmena.json').read_text(encoding='utf-8'))
    patch = HERE / 'zoldaci-r19.erf'
    if digest(module) != change['modul_r18_sha256'] or digest(patch) != change['erf_sha256']:
        raise ValueError('Vstupní modul nebo úprava nemají očekávaný SHA-256.')
    if output.exists():
        raise FileExistsError(output)
    header, locale, old = read_archive(module)
    _, _, additions = read_archive(patch)
    if len(additions) != len(change['prostredky']):
        raise ValueError('Úprava nemá očekávaný počet prostředků.')
    with NamedTemporaryFile(dir=output.parent, prefix='.kandelabrie-r19-', delete=False) as stream:
        staged = Path(stream.name)
    try:
        with staged.open('wb') as stream:
            write_archive(stream, header, locale, old | additions)
        if digest(staged) != change['modul_r19_sha256']:
            raise ValueError('Výsledný modul nemá očekávaný SHA-256.')
        output.hardlink_to(staged)
    finally:
        staged.unlink(missing_ok=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('modul_r18', type=Path)
    parser.add_argument('vystupni_modul_r19', type=Path)
    args = parser.parse_args()
    assemble(args.modul_r18, args.vystupni_modul_r19)

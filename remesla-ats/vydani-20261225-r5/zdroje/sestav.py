"""Obnoví modul Kandelábrie I r5 z modulu a knihovny vydání r4."""

from argparse import ArgumentParser
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
OBSERVATORY = HERE.parents[2] / 'dungeony' / 'hvezdarna-druheho-nebe'
sys.path[:0] = [str(OBSERVATORY / 'zdroje'), str(OBSERVATORY / 'napojeni')]

from aurora import TYPE, erf_encode
from sestav_final import hak_files
from sestav_k1 import digest, read_archive, write_archive


def verify(path, expected):
    actual = digest(path)
    if actual != expected:
        raise ValueError(f'{path} má SHA-256 {actual}, očekávaný je {expected}.')


def rebuild(base_mod, base_hak, target):
    config = json.loads((HERE / 'obsah.json').read_text(encoding='utf-8'))
    mod_patch = HERE / 'opravy-r5.erf'
    hak_patch = HERE / 'opravy-r5-hak.erf'
    verify(base_mod, config['vstup_mod'])
    verify(base_hak, config['vstup_hak'])
    verify(mod_patch, config['soubory'][mod_patch.name])
    verify(hak_patch, config['soubory'][hak_patch.name])

    header, locale, old = read_archive(base_mod)
    _, _, addons = read_archive(mod_patch)
    for key in config['odstranit_mod']:
        del old[tuple(key)]
    extensions = {kind: ext for ext, kind in TYPE.items()}
    _, _, hak_additions = read_archive(hak_patch)
    new_hak = hak_files(base_hak) | {key: data for key, (_, data) in hak_additions.items()}
    entries = {f'{name}.{extensions[kind]}': data for (name, kind), data in new_hak.items()}
    with TemporaryDirectory(prefix='.kandelabrie-r5-', dir=target.parent) as work:
        staging = Path(work)
        module = staging / 'Kandelabrie - Finalni sestava.mod'
        libraries = staging / 'kand_build.hak'
        with module.open('xb') as stream:
            write_archive(stream, header, locale, old | addons)
        libraries.write_bytes(erf_encode(entries, kind='HAK'))
        verify(module, config['vystup_mod'])
        verify(libraries, config['vystup_hak'])
        target.mkdir()
        completed = []
        try:
            for file in (module, libraries):
                dest = target / file.name
                dest.hardlink_to(file)
                completed.append(dest)
        except OSError:
            for dest in completed:
                dest.unlink()
            target.rmdir()
            raise


if __name__ == '__main__':
    cli = ArgumentParser(description=__doc__)
    cli.add_argument('modul_r4', type=Path)
    cli.add_argument('hak_r4', type=Path)
    cli.add_argument('vystup', type=Path, help='Cesta k nové výstupní složce')
    args = cli.parse_args()
    rebuild(args.modul_r4, args.hak_r4, args.vystup)
    print(args.vystup.resolve())

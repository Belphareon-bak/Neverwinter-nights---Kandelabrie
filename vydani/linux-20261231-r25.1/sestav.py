"""Sestaví ověřený modul r25.1 z vydání r25 a archivované úpravy."""

from argparse import ArgumentParser
import json
from pathlib import Path
import sys
from tempfile import NamedTemporaryFile

HERE = Path(__file__).resolve().parent
HVEZDARNA = HERE.parents[1] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVEZDARNA / 'napojeni'), str(HVEZDARNA / 'zdroje')]
from aurora import TYPE
from sestav_k1 import digest, read_archive, write_archive


def resource_key(filename):
    name, extension = filename.rsplit('.', 1)
    return name, int(extension) if extension.isdigit() else TYPE[extension]


def assemble(module, output):
    manifest = json.loads((HERE / 'zmena.json').read_text(encoding='utf-8'))
    patch = HERE / 'zmeny-r25.1.erf'
    if digest(module) != manifest['modul_r25_sha256'] or digest(patch) != manifest['erf_sha256']:
        raise ValueError('Vstupní modul nebo úprava nemají očekávaný SHA-256.')
    if output.exists():
        raise FileExistsError(output)
    header, locale, old = read_archive(module)
    _, _, additions = read_archive(patch)
    if set(additions) != {resource_key(name) for name in manifest['prostredky']}:
        raise ValueError('Úprava nemá očekávané prostředky.')
    with NamedTemporaryFile(dir=output.parent, prefix='.kandelabrie-r25_1-', delete=False) as stream:
        staged = Path(stream.name)
        try:
            write_archive(stream, header, locale, old | additions)
            stream.flush()
            if digest(staged) != manifest['modul_r25_1_sha256']:
                raise ValueError('Výsledný modul nemá očekávaný SHA-256.')
            output.hardlink_to(staged)
        finally:
            staged.unlink(missing_ok=True)


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul_r25', type=Path)
    parser.add_argument('vystupni_modul_r25_1', type=Path)
    args = parser.parse_args()
    assemble(args.modul_r25, args.vystupni_modul_r25_1)

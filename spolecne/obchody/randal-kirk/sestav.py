"""Sestaví aktualizaci Randala Kirka z ověřeného modulu a HAKu r6."""

from argparse import ArgumentParser
import json
from pathlib import Path
import struct
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
OBSERVATORY = HERE.parents[2] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(OBSERVATORY / 'zdroje'), str(OBSERVATORY / 'napojeni')]
from sestav_final import hak_files
from sestav_k1 import digest, read_archive, write_archive

MODULE = 'Kandelabrie - Finalni sestava.mod'
HAK = 'kand_ats.hak'
SPELLS = 'iprp_spells', 2017
SPELL_ROWS = (
    b'593 Negative_Energy_Protection_Randal 1307 15 3 7500 125 1 1 1 iss_NegProt\n',
    b'594 Death_Ward_Randal 1181 7 4 18750 38 1 1 1 iss_DeaWard\n',
)


def verify(path, expected):
    value = digest(path)
    if value != expected:
        raise ValueError(f'{path} má SHA-256 {value}, očekával se {expected}.')


def rebuild(base, hak, output):
    manifest = json.loads((HERE / 'obsah.json').read_text(encoding='utf-8'))
    patch = HERE / 'randal-r7.erf'
    verify(base, manifest['vstup'][MODULE])
    verify(hak, manifest['vstup'][HAK])
    verify(patch, manifest['erf_sha256'])
    if output.exists():
        raise FileExistsError(output)
    header, locale, old = read_archive(base)
    _, _, additions = read_archive(patch)
    files = hak_files(hak)
    files[SPELLS] = files[SPELLS].rstrip(b'\r\n') + b'\n' + b''.join(SPELL_ROWS)
    with hak.open('rb') as stream:
        hak_header = stream.read(160)
        _, size, _, offset = struct.unpack_from('<4I', hak_header, 8)
        stream.seek(offset)
        hak_locale = stream.read(size)
    with TemporaryDirectory(prefix='.randal-r7-', dir=output.parent) as temp:
        staging = Path(temp) / 'vystup'
        staging.mkdir()
        with (staging / MODULE).open('xb') as stream:
            write_archive(stream, header, locale, old | additions)
        with (staging / HAK).open('xb') as stream:
            write_archive(stream, hak_header, hak_locale, {key: (key[0], blob) for key, blob in files.items()})
        for name in (MODULE, HAK):
            verify(staging / name, manifest['vystup'][name])
        staging.rename(output)


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul_r6', type=Path)
    parser.add_argument('hak_r6', type=Path)
    parser.add_argument('vystup_r7', type=Path)
    args = parser.parse_args()
    rebuild(args.modul_r6, args.hak_r6, args.vystup_r7)
    print(args.vystup_r7.resolve())

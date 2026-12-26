"""Sestaví finální modul a HAK vydání r14 z ověřeného vydání r13."""

from argparse import ArgumentParser
import json
from pathlib import Path
import struct
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
HVD = HERE.parents[1] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVD/'napojeni'), str(HVD/'zdroje')]
from aurora import erf_index
from sestav_k1 import digest, read_archive, write_archive

MODULE = 'Kandelabrie - Finalni sestava.mod'
HAK = 'kand_bila_spoj.hak'


def verify(path, expected):
    if digest(path) != expected:
        raise ValueError(f'{path} neodpovídá kontrolnímu součtu vydání.')


def read_hak(path):
    with path.open('rb') as stream:
        header = stream.read(160)
        if not header.startswith(b'HAK V1.0'):
            raise ValueError(f'Neplatný HAK {path}.')
        length = struct.unpack_from('<I', header, 12)[0]
        stream.seek(struct.unpack_from('<I', header, 20)[0])
        locale = stream.read(length)
    resources = {(name.lower(), kind): (name, blob) for (name, kind), blob in erf_index(path).items()}
    return header, locale, resources


def write(path, original, additions):
    header, locale, records = original
    with path.open('xb') as stream:
        write_archive(stream, header, locale, records | additions)


def rebuild(module, hak, output):
    change = json.loads((HERE/'zmena.json').read_text(encoding='utf-8'))
    patch = HERE/'bila-zila-r14.erf'
    models = HERE/'bila-zila-model-r14.erf'
    verify(module, change['modul_r13_sha256'])
    verify(hak, change['hak_r13_sha256'])
    verify(patch, change['erf_sha256'])
    verify(models, change['model_erf_sha256'])
    output.mkdir(exist_ok=True)
    if (output/MODULE).exists() or (output/HAK).exists():
        raise FileExistsError('Ve výstupní složce už existuje modul nebo HAK.')
    with TemporaryDirectory(prefix='.kandelabrie-r14-', dir=output) as temp:
        dest = Path(temp)
        write(dest/MODULE, read_archive(module), read_archive(patch)[2])
        write(dest/HAK, read_hak(hak), read_archive(models)[2])
        verify(dest/MODULE, change['modul_r14_sha256'])
        verify(dest/HAK, change['hak_r14_sha256'])
        (output/MODULE).hardlink_to(dest/MODULE)
        (output/HAK).hardlink_to(dest/HAK)


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul_r13', type=Path)
    parser.add_argument('hak_r13', type=Path)
    parser.add_argument('vystup_r14', type=Path)
    args = parser.parse_args()
    rebuild(args.modul_r13, args.hak_r13, args.vystup_r14)

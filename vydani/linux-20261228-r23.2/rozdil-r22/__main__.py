
from argparse import ArgumentParser
from hashlib import sha256
import sys
from pathlib import Path
import struct


HEADER_SIZE = 160


def digest(path):
    with path.open("rb") as stream:
        checksum = sha256()
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            checksum.update(block)
        return checksum.hexdigest()


def read_archive(path):
    data = path.read_bytes()
    header = bytearray(data[:HEADER_SIZE])
    if header[:8] not in (b"MOD V1.0", b"ERF V1.0"):
        raise ValueError(f"Neplatný archiv Aurora {path.name}")
    _, local_size, count, local_at, keys_at, resources_at = struct.unpack_from("<6I", header, 8)
    local = data[local_at:local_at + local_size]
    records = {}
    for index in range(count):
        raw_name, slot, kind, _ = struct.unpack_from("<16sIHH", data, keys_at + index * 24)
        start, size = struct.unpack_from("<II", data, resources_at + slot * 8)
        if start + size > len(data):
            raise ValueError(f"Poškozený archiv {path.name}")
        name = raw_name.rstrip(b"\0").decode("ascii")
        key = name.lower(), kind
        if key in records:
            raise ValueError(f"Opakovaný záznam {name} v archivu {path.name}")
        records[key] = name, data[start:start + size]
    return header, local, records


def write_archive(stream, header, local, records):
    header = bytearray(header)
    keys_at = HEADER_SIZE + len(local)
    resources_at = keys_at + 24 * len(records)
    data_at = resources_at + 8 * len(records)
    struct.pack_into("<4I", header, 16, len(records), HEADER_SIZE, keys_at, resources_at)
    stream.write(header)
    stream.write(local)
    ordered = sorted((name, kind, blob) for (_, kind), (name, blob) in records.items())
    for index, (name, kind, _) in enumerate(ordered):
        stream.write(struct.pack("<16sIHH", name.encode("ascii"), index, kind, 0))
    for _, _, blob in ordered:
        stream.write(struct.pack("<II", data_at, len(blob)))
        data_at += len(blob)
    for _, _, blob in ordered:
        stream.write(blob)


R22 = "37ade2d92a9d0fb8d76a8c6d62745ec93515f1b2a1dafbd768af5d267243fe5d"


def find_module():
    matches = []
    for path in sorted(Path.cwd().iterdir()):
        if path.suffix.lower() != ".mod":
            continue
        try:
            if path.is_file() and digest(path) == R22:
                matches.append(path)
        except OSError as exc:
            print(f"Přeskakuji {path.name} ({exc})", file=sys.stderr)
    if not matches:
        raise SystemExit(f"V adresáři {Path.cwd()} nebyl nalezen žádný modul se SHA-256 původní r22.")
    if len(matches) > 1:
        names = "\n".join(f"  {p.name}" for p in matches)
        raise SystemExit(f"Více shod s r22. Zadej cestu k jednomu modulu jako první argument.\n{names}")
    return matches[0]


def main():
    import zipfile, io
    parser = ArgumentParser(description="Aktualizace modulu Kandelábrie I z r22 na r23.2")
    parser.add_argument("modul", type=Path, nargs="?", help="výchozí je automatické hledání *.mod v aktuální složce podle SHA-256")
    parser.add_argument("vystup", type=Path, nargs="?", help="výchozí je r23.2/<původní název>")
    args = parser.parse_args()
    base = args.modul or find_module()
    target = args.vystup or Path("r23.2") / base.name
    if target.exists() or target.is_symlink():
        raise SystemExit("Výstup už existuje. Zvol jinou cestu.")
    if args.modul and (not base.is_file() or digest(base) != R22):
        raise SystemExit("Zvolený soubor nemá SHA-256 původní r22.")
    print("Ověřený vstup r22:", base)
    if zipfile.is_zipfile(sys.argv[0]):
        with zipfile.ZipFile(sys.argv[0]) as z:
            delta = z.read('zmeny.erf')
    else:
        delta = Path(__file__).with_name('zmeny.erf').read_bytes()
    header, locale, old = read_archive(base)
    class Patch:
        name = 'zmeny.erf'
        def read_bytes(self): return delta
    _, _, changes = read_archive(Patch())
    buf = io.BytesIO()
    write_archive(buf, header, locale, {**old, **changes})
    expected = 'dbe21752a1f0a34818de3073466d816354f501b56c6fa3c593b1b5d0def2bbe0'
    if sha256(buf.getbuffer()).hexdigest() != expected:
        raise SystemExit('Výsledek neodpovídá r23.2.')
    target.parent.mkdir(parents=True,exist_ok=True)
    with target.open('xb') as f:
        f.write(buf.getbuffer())
    if digest(target) != expected:
        raise SystemExit('Chyba zápisu. Výsledek nepoužívej.')
    print('Ověřený modul r23.2:',target,'SHA-256',expected)

if __name__ == '__main__':
    main()

"""Assemble Hvězdná hora from the matching Kandelábrie I module."""

from argparse import ArgumentParser
from hashlib import sha256
import json
from pathlib import Path
import struct
from tempfile import NamedTemporaryFile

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


def assemble(base, package, output):
    manifest = json.loads((package / "obsah.json").read_text(encoding="utf-8"))
    if digest(base) != manifest["kandelabrie_sha256"]:
        raise ValueError("Vstupní .mod má jiný obsah než doložená sestava Kandelábrie I.")
    if output.exists():
        raise FileExistsError(f"Výstup už existuje {output}")
    delta = package / "hvezdna-hora.erf"
    if digest(delta) != manifest["resources_sha256"]:
        raise ValueError("Balíček úprav má jiný otisk než soupis vydání.")
    header, local, original = read_archive(base)
    _, _, additions = read_archive(delta)
    target = output.resolve()
    with NamedTemporaryFile(dir=target.parent, prefix=".hvezdna-hora-", delete=False) as stream:
        temporary = Path(stream.name)
    try:
        with temporary.open("wb") as stream:
            write_archive(stream, header, local, original | additions)
        if digest(temporary) != manifest["module_sha256"]:
            raise ValueError("Výsledný modul neodpovídá doloženému vydání.")
        # Link exclusively so a concurrently created file cannot be overwritten.
        target.hardlink_to(temporary)
    finally:
        temporary.unlink(missing_ok=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("kandelabrie", type=Path, help="Původní Kandelabrie201126.mod")
    parser.add_argument("--output", type=Path, default=Path("Kandelabrie - Hvezdna hora.mod"))
    parser.add_argument("--package", type=Path, default=Path(__file__).resolve().parent,
                        help="Složka rozbaleného balíčku")
    args = parser.parse_args()
    try:
        assemble(args.kandelabrie, args.package, args.output)
    except (OSError, ValueError, struct.error) as error:
        parser.exit(1, f"{error}\n")
    print(args.output.resolve())


if __name__ == "__main__":
    main()

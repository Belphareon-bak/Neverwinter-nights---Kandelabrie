"""Work with Aurora GFF records while augmenting a built dungeon."""

from aurora import EXT, TYPE, Record, gff_decode, gff_encode, lst, string


def read_resources(files):
    resources = {}
    for filename, payload in files.items():
        name, extension = filename.rsplit(".", 1)
        resources[name, TYPE[extension]] = (name, payload)
    return resources


def write_resources(resources):
    return {f"{name}.{EXT[kind]}": payload for (_, kind), (name, payload) in resources.items()}


def edit(resources, name, extension):
    return gff_decode(resources[name, TYPE[extension]][1], "cp1250")


def put(resources, name, extension, record):
    resources[name, TYPE[extension]] = name, gff_encode(extension, record)


def table(raw):
    lines = [line for line in raw.decode("latin-1").splitlines() if line.strip()]
    columns = lines[1].split()
    rows = {}
    for line in lines[2:]:
        index, value = line.split(None, 1)
        rows[int(index)] = value
    return columns, rows


def table_data(columns, rows):
    empty = " ".join("****" for _ in columns)
    body = "\n".join(f"{index} {rows.get(index, empty)}" for index in range(max(rows) + 1))
    return f"2DA V2.0\n\n   {' '.join(columns)}\n{body}\n".encode("latin-1")


def append(git, gic, collection, records):
    git.value(collection).extend(records)
    if gic.value(collection) is None:
        gic.fields[collection] = lst([])
    gic.value(collection).extend(Record(record.ident, Comment=string("")) for record in records)


def reset_list(git, gic, collection, records):
    git.fields[collection] = lst(list(records))
    gic.fields[collection] = lst([Record(record.ident, Comment=string("")) for record in records])

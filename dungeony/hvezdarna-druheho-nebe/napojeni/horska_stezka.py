"""Join the two paths in Sněhové Údolí on the existing terrain walkmesh."""

from functools import lru_cache
from math import cos, hypot, sin
import re

from art import Material, Mesh
from aurora import TYPE, integer
from flights import floor_node
from world import CORNERS


ROCK = Material((.65, .71, .81), "tts01_grass02")
WALKABLE = {1, 3, 4, 5, 6, 9, 10, 11, 12, 13, 14, 18, 19, 20, 21, 22, 23}
SUBDIVISIONS = 8
COLUMNS = range(7, 11)


def section(lines, key):
    head = next(i for i, line in enumerate(lines) if line[0] == key)
    return lines[head + 1:head + 1 + int(lines[head][1])]


def triangle_height(x, y, a, b, c):
    ax, ay, az = a
    bx, by, bz = b
    cx, cy, cz = c
    cross = (by - cy) * (ax - cx) + (cx - bx) * (ay - cy)
    if abs(cross) < 1e-6:
        return None
    u = ((by - cy) * (x - cx) + (cx - bx) * (y - cy)) / cross
    v = ((cy - ay) * (x - cx) + (ax - cx) * (y - cy)) / cross
    w = 1 - u - v
    if min(u, v, w) >= -1e-5:
        return az * u + bz * v + cz * w
    return None


def blend(value):
    value = max(0., min(value, 1.))
    return value * value * (3 - 2 * value)


def across_trail(x, y):
    return blend((x - 73) / 3) * blend((108.75 - x) / 3) * blend((y - 1.8) / 3) * blend((10 - y) / 2.4)


def snow_mesh(name, vertices, normals, faces):
    lines = [f"node trimesh {name}_snow", f"  parent {name}", "  position 0 0 0",
             "  orientation 0 0 0 0", "  ambient 1 1 1", "  diffuse 1 1 1",
             "  bitmap tts01_grass02", "  render 1", "  shadow 0", f"  verts {len(vertices)}"]
    lines.extend("    %.5f %.5f %.5f" % point for point in vertices)
    lines.append(f"  normals {len(normals)}")
    lines.extend("    %.6f %.6f %.6f" % normal for normal in normals)
    lines.append(f"  tverts {len(vertices)}")
    lines.extend("    %.5f %.5f 0" % (x * .30 + .5, y * .30 + .5) for x, y, _ in vertices)
    lines.append(f"  faces {len(faces)}")
    lines.extend("    %d %d %d 2 %d %d %d 1" % (face * 2) for face in faces)
    return ("\n".join(lines) + "\nendnode\n").encode("ascii")


def valley_trail(area, terrain):
    set_key = "tpms1", TYPE["set"]
    tileset = terrain[set_key].decode("latin-1")
    rows = {int(index): dict(line.strip().split("=", 1) for line in body.splitlines() if "=" in line)
            for index, body in re.findall(r"\[TILE(\d+)\]\s*([^\[]+)", tileset)}
    tiles = area.value("Tile_List")
    width = area.value("Width")

    @lru_cache(maxsize=None)
    def triangles(col, row):
        tile = tiles[row * width + col]
        model = rows[tile.value("Tile_ID")]["Model"].lower()
        lines = [line.split() for line in terrain[model, TYPE["wok"]].decode("ascii").splitlines() if line.strip()]
        orientation = next(line for line in lines if line[0] == "orientation")
        angle = float(orientation[3]) * float(orientation[4])
        turn = tile.value("Tile_Orientation")
        base = 15 * tile.value("Tile_Height")
        vertices = []
        for line in section(lines, "verts"):
            x, y, z = map(float, line[:3])
            x, y = cos(angle) * x - sin(angle) * y, sin(angle) * x + cos(angle) * y
            x, y = ((x, y), (-y, x), (-x, -y), (y, -x))[turn]
            vertices.append((10 * col + 5 + x, 10 * row + 5 + y, base + z))
        return [(int(face[-1]) in WALKABLE, *(vertices[int(i)] for i in face[:3]))
                for face in section(lines, "faces")]

    def original(x, y):
        candidates = ((height, walk) for walk, *corners in triangles(int(x // 10), int(y // 10))
                      if (height := triangle_height(x, y, *corners)) is not None)
        floor = max(candidates, default=None)
        if floor is None:
            raise ValueError(f"Sněhové Údolí: výchozí podlaha chybí v bodě {x:.2f}, {y:.2f}")
        return floor

    @lru_cache(maxsize=None)
    def trail_height(x, y):
        y = max(y, 0)
        floor, _ = original(x, y)
        grade = max(0, min((x - 76) / 29.6, 1))
        return floor + across_trail(x, y) * (15.12 + 10.21 * grade - floor)

    count = re.search(r"(\[TILES\]\s+Count=)(\d+)", tileset)
    first = int(count[2])
    additions = []
    assets = {}
    west, east = COLUMNS[0] * 10, (COLUMNS[-1] + 1) * 10
    for index, col in enumerate(COLUMNS, first):
        tile = tiles[col]
        previous = rows[tile.value("Tile_ID")]
        base = 15 * tile.value("Tile_Height")
        name = f"k1f_trail{col:02d}"
        side = SUBDIVISIONS + 1
        step = 10 / SUBDIVISIONS
        half = step / 2
        vertices, normals = [], []
        for v in range(side):
            for u in range(side):
                x, y = 10 * col + u * step, v * step
                vertices.append((u * step - 5, y - 5, trail_height(x, y) - base))
                left, right = max(west, x - half), min(east, x + half)
                south, north = max(0, y - half), min(10, y + half)
                dx = (trail_height(left, y) - trail_height(right, y)) / (right - left)
                dy = (trail_height(x, south) - trail_height(x, north)) / (north - south)
                length = hypot(dx, dy, 1)
                normals.append((dx / length, dy / length, 1 / length))

        mesh = Mesh()
        faces, materials = [], []
        for v in range(SUBDIVISIONS):
            for u in range(SUBDIVISIONS):
                a = v * side + u
                for face in ((a, a + 1, a + side + 1), (a, a + side + 1, a + side)):
                    points = tuple(vertices[i] for i in face)
                    x = 10 * col + 5 + sum(p[0] for p in points) / 3
                    y = 5 + sum(p[1] for p in points) / 3
                    on_path = 74.5 <= x <= 107.75 and 4.45 <= y <= 8.05
                    slope = max(abs(p[2] - q[2]) / hypot(p[0] - q[0], p[1] - q[1])
                                for p, q in zip(points, (*points[1:], points[0]), strict=True))
                    _, used_to_walk = original(x, y)
                    faces.append(face)
                    materials.append(4 if slope < .80 and (on_path or used_to_walk) else 7)
        for a, b in zip(vertices[:SUBDIVISIONS], vertices[1:side], strict=True):
            mesh.polygon(ROCK, (b, a, (a[0], a[1], -22), (b[0], b[1], -22)))
        walk = floor_node(name, vertices, faces, materials).encode("ascii")
        model = mesh.mdl(name).replace(b"classification Other", b"classification Tile", 1)
        ground = snow_mesh(name, vertices, normals, faces)
        assets[name, TYPE["mdl"]] = model.replace(b"endmodelgeom", ground + walk + b"endmodelgeom", 1)
        assets[name, TYPE["wok"]] = (f"#MAXWALKMESH ASCII\nbeginwalkmeshgeom {name}\n".encode("ascii")
                                    + walk + f"endwalkmeshgeom {name}\n".encode("ascii"))

        entry = dict(previous, Model=name, PathNode="C", Orientation="0")
        turn = tile.value("Tile_Orientation")
        rotated = CORNERS[-turn:] + CORNERS[:-turn] if turn else CORNERS
        for target, source in zip(CORNERS, rotated, strict=True):
            entry[target] = previous[source]
            entry[target + "Height"] = previous[source + "Height"]
        additions.append(f"[TILE{index}]\r\n" + "".join(f"{key}={value}\r\n" for key, value in entry.items()))

    # Sample against the original tile IDs until every new tile is finished.
    for index, col in enumerate(COLUMNS, first):
        tiles[col].fields.update(Tile_ID=integer(index), Tile_Orientation=integer(0))
    tileset = tileset[:count.start(2)] + str(first + len(additions)) + tileset[count.end(2):]
    split = tileset.index("[GROUPS]")
    assets[set_key] = (tileset[:split] + "\r\n".join(additions) + "\r\n" + tileset[split:]).encode("latin-1")
    return assets

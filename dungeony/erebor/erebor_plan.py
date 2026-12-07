"""Půdorys Ereboru v souřadnicích NWN a trasy kolem nástupišť."""

from collections import Counter, deque
from dataclasses import dataclass
from math import floor, hypot, sin
import json
from zipfile import ZipFile


COLS, ROWS = 15, 11
VILLAGE_ROWS = 16
FLOORS = tuple(range(-5, 3))
SHAFT_INTERVAL = 8.5
CABIN_POSITION = (15., 15.)
CABIN_ENTRY = (15., 13.)
CABIN_GATE = (15., 18.83)
WALK = {"hall", "room", "path", "royal", "treasure", "market", "forge", "mine",
        "mithril", "cave", "machine", "bridge", "stairs"}
BORDERS = ((-1, 0), (1, 0), (0, -1), (0, 1))
GATE_X = 70.0
PORTAL = (GATE_X, 5.5)
VILLAGE_GATE = (GATE_X, 97.0)
ENTRANCE_FROM_VILLAGE = (GATE_X, 111.0)
VILLAGE_RETURN = (GATE_X, 105.5)
EXIT_TO_VILLAGE = (GATE_X, 5.6)
EXTERIOR_PASSAGE_WIDTH = 16.0
HALL_PASSAGE_WIDTH = 16.0
VILLAGE_START = (GATE_X, 19.0)
SOUTH_STAIR = (72.0, 51.1)
NORTH_STAIR = (80.0, 60.9)
TREASURY = (27.0, 23.0)
SECRET = (19.8, 84.9)
VILLAGE_BRIDGE = (70., 48.)
HOMES = (
    (52., 20., "Směnovna", 0), (89., 19., "Hostinec pod horou", 0),
    (97., 33., "Sklad soumarů", 90), (50., 33., "Kamenná kovárna", 270),
    (85., 65., "Dům hlídky", 90), (56., 70., "Dům převozníka", 270),
    (97., 76., "Chalupa tesaře", 270),
)


def river_x(y):
    outline = ((0,129),(25,101),(35,90),(48,69),(59,55),(71,46),(83,46),(94,50),(110,55))
    for (a,x),(b,u) in zip(outline,outline[1:]):
        if y <= b:
            return x + (u-x)*(y-a)/(b-a)
    return outline[-1][1]


def mountain_foot(x):
    offset = abs(x-GATE_X)
    if offset < 11.:
        return 99.
    ridge = 94.2 + 3.2*sin(x*.096) + 2.15*sin(x*.231)
    if x > GATE_X:
        ridge += .31*max(0.,x-97.)
    else:
        ridge += .23*max(0.,27.-x)
    return ridge


def village_kind(x,y):
    if not (4. <= x <= 146. and 4. <= y <= VILLAGE_ROWS*10.):
        return "solid"
    if y >= 96. and abs(x-GATE_X) < 8.3:
        return "hall" if y < 116. else "rock"
    if y >= mountain_foot(x):
        return "rock"
    if abs(x-river_x(y)) < 4.5:
        return "bridge" if 63. <= x <= 78. and 42. <= y <= 55. else "water"
    if abs(x-GATE_X) < (13. if y > 83. else 5.2) or (15. <= y <= 36. and 45. <= x <= 91.):
        return "hall"
    return "grass"


def village_height(x,y):
    grade = .28 * min(6., max(0., (y-82.)/2.))
    ground = (0.25+.22*sin(x*.13+y*.22)) * min(1.,abs(x-GATE_X)/9.)
    return grade + ground * min(1.,max(0.,(82.-y)/18.))


def xy(x, y):
    return 2.0 + 2.0 * x, 108.0 - 2.0 * y


def cell(x, y):
    return floor((x - 2.0) / 2.0), floor((108.0 - y) / 2.0)


def center(pos):
    return xy(pos[0] + .5, pos[1] + .5)


def rectangle(rect):
    x, y, w, h = rect
    return ((x, y), (x+w, y), (x+w, y+h), (x, y+h))


def inside(point, polygon):
    x, y = point
    result = False
    for (a, b), (u, v) in zip(polygon, polygon[1:] + polygon[:1]):
        if (b > y) != (v > y) and x < a + (u - a) * (y - b) / (v - b):
            result = not result
    return result


def polygon_cells(polygon):
    xs, ys = zip(*polygon)
    return {(x, y) for y in range(floor(min(ys)), floor(max(ys)) + 1)
            for x in range(floor(min(xs)), floor(max(xs)) + 1)
            if inside((x + .5, y + .5), polygon)}


def name(level):
    return "P0" if level == 0 else f"P{level:+d}"


def resref(level):
    return "er_" + ("zero" if not level else f"{'p' if level > 0 else 'm'}{abs(level)}")


@dataclass(frozen=True)
class Room:
    name: str
    kind: str
    polygon: tuple
    cells: set

    @classmethod
    def read(cls, row):
        polygon = tuple(map(tuple, row["poly"])) if "poly" in row else rectangle(row["rect"])
        return cls(row["name"], row["type"], polygon, polygon_cells(polygon))

    @property
    def bounds(self):
        xs, ys = zip(*(xy(*p) for p in self.polygon))
        return min(xs), min(ys), max(xs), max(ys)

    @property
    def center(self):
        x0, y0, x1, y1 = self.bounds
        return (x0 + x1) / 2., (y0 + y1) / 2.


@dataclass(frozen=True)
class Lift:
    key: str
    title: str
    shaft: tuple
    cabin: tuple
    sill: tuple
    lever: tuple
    landing: tuple
    wheel: tuple
    valve: tuple
    drum: tuple

    @property
    def boarding_bounds(self):
        x,y=self.sill
        # Spoušť leží na pochozí straně rámu, před hranou šachty.
        direction=1. if self.landing[0]>x else -1.
        a,b=sorted((x-.10*direction,x+1.65*direction))
        return (a,y-1.95,b,y+1.95)


def lifts(plan):
    hydraulics = plan["hydraulics"]
    result = []
    for key, title, cage, sill, button, landing in (
        ("a", "VA · Nákladní zdvih", (12.50, 27.0), (15.25, 27.0), (17.2, 28.1), (17.0, 26.4)),
        ("b", "VB · Osobní zdvih", (62.0, 27.0), (59.75, 27.0), (57.8, 28.1), (58.0, 26.4)),
    ):
        ident = "V" + key.upper()
        machine = hydraulics[ident]
        result.append(Lift(key, title, tuple(plan["connections"][ident]["rect"]),
                           xy(*cage), xy(*sill), xy(*button), xy(*landing),
                           xy(*machine["wheel"]), xy(*machine["gate"]), xy(*machine["drum"])))
    return tuple(result)


class Floor:
    def __init__(self, plan, level):
        self.level = level
        self.key = resref(level)
        raw = plan["levels"][str(level)]
        self.title = name(level) + " · " + raw["name"]
        self.rooms = tuple(map(Room.read, raw["rooms"]))
        self.cells = {}
        self.tracks = tuple(tuple(xy(*point) for point in route)
                            for route in plan.get("tracks", {}).get(str(level), ()))
        self.veins = tuple(tuple(xy(*point) for point in route)
                           for route in plan.get("mithril_veins", {}).get(str(level), ()))
        for room in self.rooms:
            for pos in room.cells:
                was = self.cells.get(pos)
                if was is None or room.kind == "water" or was == "path" and room.kind != "path":
                    self.cells[pos] = room.kind
        for rect in ((14,24,7,6),(55,24,6,6),(33,21,8,2),(33,29,8,2),(33,22,2,3),(39,27,2,4)):
            self.fill(rect, "path", only_empty=True)
        if level == 1:
            self.fill((13,23,9,6), "path", only_empty=True)
        if level == -3:
            self.fill((15,26,6,8), "path", only_empty=True)
        if level == -4:
            self.fill((31,20,7,5), "path", only_empty=True)
            # Vůz míjí obě ramena S po jižní podestě třídírny.
            self.tracks = tuple(tuple(xy(*point) for point in route) for route in (
                ((12.5,26.6),(18,26.6),(28.8,26.9),(32.5,29.9),(34.8,31.7),(40.8,31.55),
                 (44.25,27.25),(51.4,26.8),(54.7,25.8),(55,19.5),(55,12.5),(56.7,10.75),(61,10.4)),
                ((28.8,26.9),(32,25.95),(32.4,22.4),(33.7,21.2),(36.55,20.2),(36.65,14),
                 (35.5,11.50),(29.2,11.2),(22.0,11.25),(17.8,10.9),(11.8,10.6)),
                ((34.8,31.7),(36.6,34.5),(37.4,38.7),(38.3,41.25),(44.1,41.65),(53.2,41.55),(59,41.3)),
            ))
        if level == 0:
            for rect in plan["level_0_water"]:
                self.fill(rect, "water")
            for rect in plan["level_0_bridges"]:
                self.fill(rect, "bridge")
        for label in ("VA", "VB"):
            self.fill(plan["connections"][label]["rect"], "shaft")
        for i,j in polygon_cells(rectangle(plan["connections"]["S"]["rect"])):
            self.cells[i,j] = "stairs" if (i <= 35 and level > -5 or i >= 38 and level < 2) else "core"
        for i,j in raw["pillars"]:
            if self.kind(i,j) not in {"shaft","stairs","core"}:
                self.cells[i,j] = "pillar"
        self.repair_access()

    def fill(self, rect, kind, only_empty=False):
        for pos in polygon_cells(rectangle(rect)):
            if not only_empty or pos not in self.cells:
                self.cells[pos] = kind

    def kind(self, x, y):
        return self.cells.get((x,y), "solid")

    def walk(self, x, y):
        return self.kind(*cell(x,y)) in WALK

    def z(self, x, y, pos=None):
        i,j = cell(x,y) if pos is None else pos
        if self.kind(i,j) == "stairs":
            return .40 * (y - (50.0 if i >= 38 else 62.0))
        return 0.0

    def joined(self, left, right):
        a,b = self.kind(*left),self.kind(*right)
        if a not in WALK or b not in WALK:
            return False
        if a == b:
            return a != "stairs" or (left[0] < 36) == (right[0] < 36)
        if "stairs" not in (a,b):
            return True
        stair,other = (left,right) if a == "stairs" else (right,left)
        return stair[0] == other[0] and other[1] == (29 if stair[0] >= 38 else 22)

    def connected(self, start):
        assert self.kind(*start) in WALK,(self.title,start)
        found, queue = {start}, deque([start])
        while queue:
            left = queue.popleft()
            for dx,dy in BORDERS:
                right = left[0]+dx,left[1]+dy
                if right not in found and self.joined(left,right):
                    found.add(right)
                    queue.append(right)
        return found

    def repair_access(self):
        """Ponech průchody v hranách předlohy schůdné na mřížce enginu."""
        self.repairs = []
        room = next(c for c in ((36,21),(32,25),(39,30),(36,17),(39,26)) if self.kind(*c) in WALK)
        reached = self.connected(room)
        targets = {p for p,t in self.cells.items() if t in WALK and t != "stairs"}
        # Široký hlavní vstup má světlý průjezd i po rasterizaci břehů.
        if self.level == 0:
            self.fill((30,46,12,6),"hall")
            targets |= {p for p,t in self.cells.items() if t in WALK and t != "stairs"}
        while targets - reached:
            component = self.connected(min(targets - reached))
            a,b = min(((a,b) for a in reached if self.kind(*a) != "stairs" for b in component
                       if self.kind(*b) != "stairs"), key=lambda ab:(abs(ab[0][0]-ab[1][0])+abs(ab[0][1]-ab[1][1]),ab))
            if abs(a[0]-b[0])+abs(a[1]-b[1]) > 5:
                raise ValueError(f"{self.title} · oddělené části u {a} a {b}")
            options = []
            for first in (0,1):
                c = list(a)
                points = []
                for axis in (first,1-first):
                    while c[axis] != b[axis]:
                        c[axis] += 1 if c[axis] < b[axis] else -1
                        points.append(tuple(c))
                if all(self.kind(*p) not in {"pillar","shaft","stairs","core"} for p in points):
                    options.append(points)
            if not options:
                raise ValueError(f"{self.title} · nelze spojit {a} a {b}")
            for pos in options[0]:
                if self.kind(*pos) not in WALK:
                    self.cells[pos] = "bridge" if self.kind(*pos) == "water" else "path"
                    self.repairs.append(pos)
            updated = self.connected(room)
            if updated == reached:
                raise ValueError(f"{self.title} · nezpřístupněné pole {b}")
            reached = updated

    def nearest(self, position, candidates=None):
        if candidates is None:
            candidates = self.cells
        return min((center(p) for p in candidates if self.kind(*p) in WALK - {"stairs","bridge"}),
                   key=lambda p:(hypot(p[0]-position[0],p[1]-position[1]),p))


def load_plan(path):
    with ZipFile(path) as archive:
        root = json.loads(archive.read("erebor_8pater/pudorysy.json"))
    assert root["grid"]["width"] == 72 and root["grid"]["height"] == 52
    assert set(root["levels"]) == {str(level) for level in FLOORS}
    for tag in ("S","VA","VB"):
        assert tuple(root["connections"][tag]["levels"]) == FLOORS
    return root, tuple(Floor(root,n) for n in FLOORS)

"""Reversible mirrors in the existing Filtrovna and Sál skládání."""

from dataclasses import dataclass
from itertools import product
from math import hypot

from opticky_plan import B, G, R, WHITE, MIXING_FLOOR, OUTLET, RUBBLE_BLOCKS, Z1, Z2


PURPLE = R | B
SOURCE = (31.46, 24.5)
WALL_INSET = .06
EAST, NORTH, WEST, SOUTH = range(4)
DIRECTIONS = ((1, 0), (0, 1), (-1, 0), (0, -1))
# / and \\ as viewed north-up, followed by the edge-on detent.
REFLECTION = ((NORTH, EAST, SOUTH, WEST), (SOUTH, WEST, NORTH, EAST), tuple(range(4)))
LAMP, SUN, STAR = range(1, 4)


@dataclass(frozen=True)
class Optic:
    point: tuple[float, float]
    name: str
    reflect: int
    head: int = 0
    detents: tuple[int, ...] = (0, 1)
    initial: int = 0


@dataclass(frozen=True)
class Layout:
    east: float
    west: float
    green: float
    low: float
    sapphire_first: bool
    sensor: int
    initial: tuple[int, ...]


LAYOUTS = (
    Layout(24.65, 20.25, 18.73, 22.95, False, SUN, (0, 2, 0, 1, 0, 1, 1, 0, 1)),
    Layout(25.20, 21.20, 19.05, 22.70, True,  STAR, (2, 0, 1, 1, 0, 0, 0, 1, 1)),
    Layout(24.05, 20.65, 18.80, 23.00, True,  SUN, (0, 2, 0, 0, 1, 0, 1, 1, 0)),
    Layout(25.45, 20.00, 18.65, 22.86, False, STAR, (2, 1, 0, 1, 1, 1, 0, 0, 1)),
    Layout(23.95, 21.10, 18.90, 22.61, False, SUN, (1, 0, 1, 0, 0, 0, 1, 1, 0)),
)


def instruments(layout):
    glass = (("Rubínové zrcadlo", R, 4), ("Safírové zrcadlo", B, 6))
    if layout.sapphire_first:
        glass = glass[::-1]
    return (
        Optic(Z1, "Velké přívodní zrcadlo", WHITE, 1, (0, 1, 2), layout.initial[0]),
        Optic(Z2, "Velké zrcadlo u průzoru", WHITE, 2, (0, 1, 2), layout.initial[1]),
        *(Optic((x, 24.5), name, color, head, initial=layout.initial[i + 2])
          for i, (x, (name, color, head)) in enumerate(zip((layout.east, layout.west), glass, strict=True))),
        Optic((layout.east, layout.low), "Malé zrcátko pod přívodem", WHITE, initial=layout.initial[4]),
        Optic((layout.west, layout.low), "Malé zrcátko pod druhým sklem", WHITE, initial=layout.initial[5]),
        Optic((layout.east, OUTLET[1]), "Velké výstupní zrcadlo", WHITE, 9, initial=layout.initial[6]),
        Optic((layout.west, OUTLET[1]), "Malé zrcátko u světlovodu", WHITE, detents=(0, 2),
              initial=layout.initial[7]),
        Optic((layout.green, 24.5), "Malé zrcátko zelené větve", WHITE, initial=layout.initial[8]),
    )


def receivers(layout):
    return {LAMP: OUTLET, SUN: (layout.green, 29.45), STAR: (layout.green, 22.32)}


def span_limit(point, direction):
    """First wall or rubble face on an axis-aligned ray within the existing hall."""
    dx, dy = DIRECTIONS[direction]
    x, y = point
    axis = 0 if dx else 1
    sign = dx or dy
    fixed = y if dx else x
    ranges = []
    for l, b, r, t in MIXING_FLOOR:
        if (b <= fixed <= t if dx else l <= fixed <= r):
            ranges.append((l, r) if dx else (b, t))
    start = point[axis]
    spans = [(min(a, b), max(a, b)) for a, b in ranges if min(a, b) <= start <= max(a, b)]
    if not spans:
        raise ValueError(f"Optika je mimo sál {point}")
    low, high = min(a for a, _ in spans), max(b for _, b in spans)
    for a, b in ranges:
        if a <= high and b >= low:
            low, high = min(a, low), max(b, high)
    wall = (high - WALL_INSET) if sign > 0 else (low + WALL_INSET)
    for l, b, r, t, _ in RUBBLE_BLOCKS:
        if not (b <= fixed <= t if dx else l <= fixed <= r):
            continue
        face = (l if sign > 0 else r) if dx else (b if sign > 0 else t)
        if 0 < (face - start) * sign < (wall - start) * sign:
            wall = face - sign * WALL_INSET
    return (wall, y) if dx else (x, wall)


def network(layout):
    """Edges link points within clear passages. Each edge preserves its direction."""
    optics = instruments(layout)[2:]
    stations = (SOURCE, *(o.point for o in optics), *receivers(layout).values())
    edges = {}
    source_id = 1
    last_optic = source_id + len(optics)
    for node, start in enumerate(stations[:last_optic], source_id):
        for direction, (dx, dy) in enumerate(DIRECTIONS):
            stop = span_limit(start, direction)
            maximum = hypot(stop[0] - start[0], stop[1] - start[1])
            target = 0
            for other, point in enumerate(stations, source_id):
                a, b = point[0] - start[0], point[1] - start[1]
                dist = a * dx + b * dy
                if 0 < dist < maximum and abs(a * dy - b * dx) < .001:
                    maximum, stop, target = dist, point, other
            edges[node, direction] = target, stop
    return edges


def trace(layout, edges, marks):
    rays, reached = {}, {}
    optics = instruments(layout)[2:]
    for color in (R, G, B):
        node, direction = 1, WEST
        seen = set()
        while node and (node, direction) not in seen:
            seen.add((node, direction))
            if node > 1 + len(optics):
                port = node - 1 - len(optics)
                if port != LAMP or direction == WEST:
                    reached[port] = reached.get(port, 0) | color
                break
            if node > 1 and optics[node - 2].reflect & color:
                direction = REFLECTION[optics[node - 2].detents[marks[node]]][direction]
            edge = node, direction
            rays[edge] = rays.get(edge, 0) | color
            node = edges[edge][0]
    return rays, reached


def validate():
    verified = []
    for layout in LAYOUTS:
        optics = instruments(layout)
        edges = network(layout)
        # Feed marks use the original bypass. The collapsed setting cannot illuminate the hall.
        candidates = product((1,), (1,), *(range(len(o.detents)) for o in optics[2:]))
        solutions, decoys, colors = [], [], set()
        for marks in candidates:
            rays, reached = trace(layout, edges, marks)
            outlet, green = reached.get(LAMP, 0), reached.get(layout.sensor, 0) == G
            if green and outlet == PURPLE:
                solutions.append(marks)
            if green:
                colors.add(outlet)
                # The two colors share a southbound segment toward the lower zrcátko.
                if rays.get((2, SOUTH)) == PURPLE and not outlet:
                    decoys.append(marks)
        if len(solutions) != 1 or not decoys or not {R, B} <= colors:
            raise ValueError(f"Neplatná filtrovna {layout}: {solutions}, {decoys}, {colors}")
        solved = solutions[0]
        if any(marks[2:4] == solved[2:4] for marks in decoys):
            raise ValueError(f"Slepý purpur lze opravit pouze výstupem v {layout}")
        if solved == layout.initial:
            raise ValueError(f"Výprava začíná vyřešená v {layout}")
        verified.append((solved, decoys[0]))
    return tuple(verified)

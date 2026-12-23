"""Optical layout and exhaustive solution check for the four-by-five array."""

from dataclasses import dataclass
from functools import cache
from math import hypot

from opticky_plan import B, G, R, WHITE, MIXING_FLOOR, OUTLET, RUBBLE


COLS, ROWS = 5, 4
WESTMOST, SOUTHMOST = 15.95, 27.55
COL_STEP, ROW_STEP = 2.40, 3.00
POINTS = tuple((round(WESTMOST + col * COL_STEP, 2), round(SOUTHMOST + row * ROW_STEP, 2))
               for row in range(ROWS) for col in range(COLS))
INTAKE = (31.46, 24.5)
FEED_ELBOW = (28.95, INTAKE[1])
SOURCE = (FEED_ELBOW[0], SOUTHMOST)
EAST, NORTH, WEST, SOUTH = range(4)
DIRECTIONS = ((1, 0), (0, 1), (-1, 0), (0, -1))
STRAIGHT = (EAST, NORTH, WEST, SOUTH)
SLASH = (NORTH, EAST, SOUTH, WEST)
BACKSLASH = (SOUTH, WEST, NORTH, EAST)
LAMP, SUN, STAR = range(1, 4)
FIRST_RECEIVER = len(POINTS) + 2
ALL_MARKS = (1 << len(POINTS)) - 1
PRIMARY = (R, G, B)
PURPLE = R | B


@dataclass(frozen=True)
class Layout:
    mirrors: tuple[tuple[int, int], ...]
    initial: tuple[int, ...]
    feed: tuple[int, int]
    sun_column: int
    star_column: int
    sensor: int


def layout(rows, initial, feed, sun, star, sensor):
    # The rows are written from north to south, as viewed on the floor plan.
    mirrors = tuple(tuple(map(int, token)) for row in reversed(rows) for token in row.split())
    return Layout(mirrors, tuple(map(int, initial)), feed, sun, star, sensor)


LAYOUTS = (
    layout(("24 21 25 43 07", "41 50 52 21 04", "40 10 07 04 60", "07 60 02 06 06"),
           "01110111111011011001", (0, 2), 1, 1, SUN),
    layout(("05 43 07 12 41", "30 52 06 01 24", "52 10 07 06 04", "60 40 12 42 07"),
           "00010110001110110110", (1, 0), 2, 2, STAR),
    layout(("01 03 40 60 05", "30 16 12 12 30", "07 02 07 40 30", "05 21 61 50 07"),
           "11110000111101000100", (2, 0), 3, 3, SUN),
    layout(("70 60 04 24 07", "07 07 12 30 25", "03 06 01 06 34", "01 34 42 43 40"),
           "11101011001110010101", (1, 2), 4, 1, STAR),
    layout(("10 70 14 42 03", "16 43 42 34 70", "52 10 70 21 70", "60 04 14 07 07"),
           "11110101110011100111", (1, 1), 1, 2, SUN),
)


GLASS = {
    R: "Rubín", G: "Smaragd", B: "Safír", R | G: "Jantar", G | B: "Tyrkys",
    PURPLE: "Ametyst", WHITE: "Stříbro",
}


def label(index, mirrors):
    row, col = divmod(index, COLS)
    panes = ' a '.join(GLASS[color].lower() for color in mirrors if color)
    return f"{chr(65 + col)}{ROWS - row} · {panes}"


def receivers(layout):
    return {LAMP: OUTLET, SUN: (POINTS[layout.sun_column][0], 38.35),
            STAR: (POINTS[layout.star_column][0], 25.75)}


def span_limit(point, direction):
    """Stop a free ray at the first connected wall or actual rubble polygon."""
    dx, dy = DIRECTIONS[direction]
    x, y = point
    axis = 0 if dx else 1
    sign = dx or dy
    start, fixed = point[axis], point[1 - axis]
    ranges = [(l, r) if dx else (b, t) for l, b, r, t in MIXING_FLOOR
              if (b <= fixed <= t if dx else l <= fixed <= r)]
    spans = [(a, b) for a, b in ranges if a <= start <= b]
    if not spans:
        raise ValueError(f"Optika je mimo sál {point}")
    low, high = min(a for a, _ in spans), max(b for _, b in spans)
    for a, b in ranges:
        if a <= high and b >= low:
            low, high = min(a, low), max(b, high)
    wall = high if sign > 0 else low
    for polygon in RUBBLE:
        for a, b in zip(polygon, (*polygon[1:], polygon[0]), strict=True):
            ai, bi = a[1 - axis], b[1 - axis]
            if not min(ai, bi) <= fixed < max(ai, bi):
                continue
            face = a[axis] + (b[axis] - a[axis]) * (fixed - ai) / (bi - ai)
            if 0 < (face - start) * sign < (wall - start) * sign:
                wall = face
    wall -= sign * .085
    return (wall, y) if dx else (x, wall)


def network(layout):
    stations = (SOURCE, *POINTS, *receivers(layout).values())
    edges = {}
    for node, start in enumerate(stations[:FIRST_RECEIVER - 1], 1):
        for direction, (dx, dy) in enumerate(DIRECTIONS):
            stop = span_limit(start, direction)
            maximum = hypot(stop[0] - start[0], stop[1] - start[1])
            target = 0
            for other, point in enumerate(stations, 1):
                x, y = point[0] - start[0], point[1] - start[1]
                distance = x * dx + y * dy
                if .001 < distance < maximum and abs(x * dy - y * dx) < .001:
                    maximum, stop, target = distance, point, other
            edges[node, direction] = target, stop
    return edges


def deflect(masks, turned, hue, incoming):
    slash, back = masks[::-1] if turned else masks
    if slash & hue:
        return SLASH[incoming]
    if back & hue:
        return BACKSLASH[incoming]
    return incoming


def port(node, direction):
    if node < FIRST_RECEIVER:
        return 0
    code = node - FIRST_RECEIVER + LAMP
    return 0 if code == LAMP and direction != WEST else code


def trace(layout, edges, turns):
    beams, arrivals, ends = {}, {}, []
    for hue in PRIMARY:
        node, direction = 1, WEST
        visited = set()
        while 0 < node < FIRST_RECEIVER:
            if node > 1:
                direction = deflect(layout.mirrors[node - 2], turns & (1 << (node - 2)), hue, direction)
            edge = node, direction
            if edge in visited:
                node = 0
                break
            visited.add(edge)
            beams[edge] = beams.get(edge, 0) | hue
            node = edges[edge][0]
            if node == 1:
                node = 0
            last = edge
        reached = port(node, direction)
        if reached:
            arrivals[reached] = arrivals.get(reached, 0) | hue
        ends.append((reached, last, node))
    return beams, arrivals, ends


def solve(layout, edges):
    """Assign a station only when a ray must reflect there. Each free bit doubles a result."""
    colors, goals = (R, B, G), (LAMP, LAMP, layout.sensor)

    def walk(color, node, incoming, visited, fixed, turns):
        if node < 2 or node >= FIRST_RECEIVER:
            if port(node, incoming) != goals[color]:
                return
            if color + 1 == len(colors):
                yield fixed, turns
            else:
                yield from walk(color + 1, edges[1, WEST][0], WEST, 0, fixed, turns)
            return
        masks = layout.mirrors[node - 2]
        hue = colors[color]
        bit = 1 << (node - 2)
        free = not fixed & bit and (masks[0] | masks[1]) & hue
        for turned in (0, bit) if free else (turns & bit,):
            direction = deflect(masks, turned, hue, incoming)
            segment = 1 << (node * 4 + direction)
            if not visited & segment:
                yield from walk(color, edges[node, direction][0], direction, visited | segment,
                                fixed | bit if free else fixed, turns | turned)

    yield from walk(0, edges[1, WEST][0], WEST, 0, 0, 0)


@dataclass(frozen=True)
class Audit:
    solution: int
    changes: int
    splitters: int
    crossed_faces: int
    decoy: int
    wrong_color: int
    wrong_sensor: int
    palette: dict[int, int]


def check(layout):
    edges = network(layout)
    if (len(layout.mirrors) != len(POINTS) or len(layout.initial) != len(POINTS) or
            any(not (a or b) or a & b or (a | b) > WHITE for a, b in layout.mirrors)):
        raise ValueError("Neplatná dvojice odstínů v matici")
    solutions = list(solve(layout, edges))
    if len(solutions) != 1 or solutions[0][0] != ALL_MARKS:
        raise ValueError(f"Každá poloha v matici musí mít jediné řešení: {solutions}")
    _, solution = solutions[0]
    initial = sum(mark << index for index, mark in enumerate(layout.initial))
    changes = (solution ^ initial).bit_count()
    splitters = sum(bool(a and b) for a, b in layout.mirrors)
    _, reached, _ = trace(layout, edges, solution)
    if reached != {LAMP: PURPLE, layout.sensor: G} or changes < 9 or splitters < 3:
        raise ValueError("Neplatné výchozí postavení nebo cílové paprsky")

    decoy = wrong_color = wrong_sensor = None
    palette = {}
    other = SUN if layout.sensor == STAR else STAR
    # Visit a permutation of all 2^20 detent settings until all counterexamples are found.
    for sample in range(ALL_MARKS + 1):
        turns = (sample * 267533 + initial) & ALL_MARKS
        beams, reached, ends = trace(layout, edges, turns)
        for hue in set(beams.values()):
            palette.setdefault(hue, turns)
        outlet = reached.get(LAMP, 0)
        if reached.get(layout.sensor) == G:
            if wrong_color is None and outlet in (R, B):
                wrong_color = turns
            if (decoy is None and not outlet and ends[0] == ends[2] and not ends[0][0] and
                    (turns ^ solution) & ~(1 << 15)):
                decoy = turns
        if wrong_sensor is None and outlet == PURPLE and reached.get(other) == G:
            wrong_sensor = turns
        if len(palette) == WHITE and all(item is not None for item in (decoy, wrong_color, wrong_sensor)):
            return Audit(solution, changes, splitters, sum(bool(a and b and (a | b) == WHITE)
                                                          for a, b in layout.mirrors),
                         decoy, wrong_color, wrong_sensor, palette)
    raise ValueError(f"V matici chybí pozorovatelný stav {decoy, wrong_color, wrong_sensor, sorted(palette)}")


@cache
def validate():
    return tuple(map(check, LAYOUTS))

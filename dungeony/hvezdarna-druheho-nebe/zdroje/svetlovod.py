"""The two return arms around the collapsed optical path in Sál skládání."""

from dataclasses import dataclass
from functools import cache
from math import hypot

from opticky_plan import B, G, R, WHITE, MIXING_FLOOR, OUTLET, RUBBLE_BLOCKS, Z1, Z2


PURPLE = R | B
SOURCE = (31.46, 24.5)
EAST, NORTH, WEST, SOUTH = range(4)
DIRECTIONS = ((1, 0), (0, 1), (-1, 0), (0, -1))
SLASH, BACK, OPEN = range(3)
REFLECTION = ((NORTH, EAST, SOUTH, WEST), (SOUTH, WEST, NORTH, EAST), tuple(range(4)))
LAMP, SUN, STAR = range(1, 4)
PRIMARY = (R, G, B)

PLAIN = ((SLASH, WHITE), (BACK, WHITE))
CLEAR = ((OPEN, 0),)
PARKABLE = PLAIN + CLEAR
COLORED = ((SLASH, R), (BACK, R), (SLASH, B), (BACK, B))
TOP_COMBINER = ((BACK, WHITE), (BACK, R), (BACK, B)) + CLEAR
BOTTOM_COMBINER = ((SLASH, WHITE), *COLORED)


@dataclass(frozen=True)
class Optic:
    point: tuple[float, float]
    name: str
    detents: tuple[tuple[int, int], ...] = PLAIN
    tall: bool = False


@dataclass(frozen=True)
class Layout:
    west: float
    center: float
    east: float
    feed: float
    upper: float
    lower: float
    sensor: int
    initial: tuple[int, ...]
    blind_mirror: tuple[float, float]
    # The last small mirror is on either the green arm or the white detour.
    offset_feed: tuple[float, float] | None = None
    offset_green: tuple[float, float] | None = None


LAYOUTS = (
    Layout(16.15, 21.60, 24.00, 25.95, 38.05, 30.25, SUN,
           (0, 2, 0, 0, 0, 0, 1, 0, 1, 2, 0, 2, 1, 2, 1), (24.00, 27.1)),
    Layout(16.65, 21.35, 24.20, 26.10, 37.97, 29.85, STAR,
           (1, 0, 2, 1, 0, 1, 0, 3, 1, 2, 0, 4, 1, 2, 2), (27.50, 29.85)),
    Layout(16.40, 21.90, 24.10, 25.90, 38.02, 30.45, SUN,
           (2, 0, 0, 0, 0, 2, 0, 3, 1, 1, 0, 4, 2, 2, 0), (23.05, 30.45),
           offset_feed=(28.40, 28.75)),
    Layout(15.80, 21.25, 23.85, 25.65, 38.06, 30.75, STAR,
           (1, 1, 0, 1, 2, 3, 0, 3, 1, 2, 0, 4, 2, 2, 0), (23.85, 27.1),
           offset_green=(18.65, 26.85)),
    Layout(16.30, 22.00, 24.60, 26.05, 37.96, 29.95, STAR,
           (1, 1, 0, 0, 0, 3, 1, 3, 1, 2, 0, 1, 2, 0, 2), (16.30, 33.4),
           offset_green=(24.65, 23.15)),
)


def instruments(layout):
    west, center, east, feed = layout.west, layout.center, layout.east, layout.feed
    upper, lower, middle = layout.upper, layout.lower, OUTLET[1]
    knee, branch = layout.offset_feed or (feed, lower)
    if layout.offset_feed:
        extra = Optic((feed, branch), "Přemostění u suti", PARKABLE)
    elif layout.offset_green:
        extra = Optic((center, layout.offset_green[1]), "Zrcátko před zeleným čidlem", PARKABLE)
    else:
        extra = Optic((center, SOURCE[1]), "Spodní odbočka", PARKABLE)
    return (
        Optic(Z1, "Velké přívodní zrcadlo", PARKABLE, tall=True),
        Optic(Z2, "Velké zrcadlo u průzoru", PARKABLE, tall=True),
        Optic((knee, SOURCE[1]), "Zrcátko pod průzorem", PARKABLE),
        Optic((knee, branch), "Zrcátko u závalu", PARKABLE),
        Optic((feed, middle), "Velké zrcadlo přívodní větve", PARKABLE, tall=True),
        Optic((east, middle), "Dvojité barvodělné sklo", COLORED, tall=True),
        Optic((east, upper), "Horní zrcátko u stěny"),
        Optic((center, upper), "Horní převodové zrcadlo", TOP_COMBINER, tall=True),
        Optic((west, upper), "Horní vratné zrcátko"),
        Optic((west, middle), "Velké zrcadlo před světlovodem", PARKABLE, tall=True),
        Optic((west, lower), "Dolní vratné zrcátko"),
        Optic((center, lower), "Dolní převodové zrcadlo", BOTTOM_COMBINER, tall=True),
        Optic((east, lower), "Dolní zrcátko u sloupu", PARKABLE),
        Optic(layout.blind_mirror, "Zrcátko servisní odbočky", PARKABLE),
        extra,
    )


def receivers(layout):
    return {LAMP: OUTLET, SUN: (layout.center, 38.82),
            STAR: layout.offset_green or (layout.center, 27.1)}


def span_limit(point, direction):
    """Stop the directed segment just inside its first wall or rubble face."""
    dx, dy = DIRECTIONS[direction]
    x, y = point
    axis = 0 if dx else 1
    sign = dx or dy
    fixed = y if dx else x
    ranges = [(l, r) if dx else (b, t) for l, b, r, t in MIXING_FLOOR
              if (b <= fixed <= t if dx else l <= fixed <= r)]
    start = point[axis]
    spans = [(a, b) for a, b in ranges if a <= start <= b]
    if not spans:
        raise ValueError(f"Optika je mimo sál {point}")
    low, high = min(a for a, _ in spans), max(b for _, b in spans)
    for a, b in ranges:
        if a <= high and b >= low:
            low, high = min(a, low), max(b, high)
    inset = .06
    wall = (high - inset) if sign > 0 else (low + inset)
    for l, b, r, t, _ in RUBBLE_BLOCKS:
        if not (b <= fixed <= t if dx else l <= fixed <= r):
            continue
        face = (l if sign > 0 else r) if dx else (b if sign > 0 else t)
        if 0 < (face - start) * sign < (wall - start) * sign:
            wall = face - sign * inset
    return (wall, y) if dx else (x, wall)


def network(layout):
    """Link stations in the real room without bending rays at an empty intersection."""
    optics = instruments(layout)[2:]
    stations = (SOURCE, *(o.point for o in optics), *receivers(layout).values())
    if len(set(stations)) != len(stations):
        raise ValueError("Optické stanice nesmějí mít stejnou polohu")
    edges = {}
    for node, start in enumerate(stations[:1 + len(optics)], 1):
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


def cases(layout, edges):
    """Enumerate all observable paths, assigning detents only when a ray needs them."""
    optics = instruments(layout)
    terminal = len(optics)
    settings = {1: 1, 2: 1}  # The old white path hits the collapse.

    def walk(color_index, node, direction, path, paths, ports):
        color = PRIMARY[color_index]
        if node < terminal:
            index = node + 1
            marks = (range(len(optics[index - 1].detents)) if node > 1 and index not in settings
                     else (settings.get(index, 0),))
            unassigned = index not in settings
            for mark in marks:
                turn, reflected = optics[index - 1].detents[mark] if node > 1 else (OPEN, 0)
                outgoing = REFLECTION[turn][direction] if reflected & color else direction
                segment = node, outgoing
                if segment in path:
                    yield from end(color_index, path, 0, paths, ports)
                    continue
                if unassigned:
                    settings[index] = mark
                destination = edges[segment][0]
                new_path = (*path, segment)
                if destination > 1:
                    yield from walk(color_index, destination, outgoing, new_path, paths, ports)
                else:
                    yield from end(color_index, new_path, 0, paths, ports)
                if unassigned:
                    del settings[index]
            return
        port = node - terminal + LAMP
        if port == LAMP and direction != WEST:
            port = 0
        yield from end(color_index, path, port, paths, ports)

    def end(color_index, path, port, paths, ports):
        paths, ports = (*paths, path), (*ports, port)
        if color_index + 1 < len(PRIMARY):
            yield from walk(color_index + 1, 1, WEST, (), paths, ports)
        else:
            yield dict(settings), paths, ports

    yield from walk(0, 1, WEST, (), (), ())


def combined(paths, ports):
    colors, arrivals = {}, {}
    for color, path, port in zip(PRIMARY, paths, ports, strict=True):
        for segment in path:
            colors[segment] = colors.get(segment, 0) | color
        if port:
            arrivals[port] = arrivals.get(port, 0) | color
    return colors, arrivals


@dataclass(frozen=True)
class Audit:
    scenes: int
    terminal_colors: frozenset[int]
    clicks: int
    changes: int
    solution: tuple[int, ...]
    alternate: tuple[int, ...]
    decoy: tuple[int, ...]
    wrong_color: tuple[int, ...]
    wrong_sensor: tuple[int, ...]
    palette: dict


def audit(layout):
    optics = instruments(layout)
    edges = network(layout)
    initial = layout.initial
    if len(initial) != len(optics) or any(m >= len(o.detents) for o, m in zip(optics, initial, strict=True)):
        raise ValueError(f"Neplatné výchozí postavení optiky {layout}")

    def complete(settings):
        return tuple(settings.get(i, start) for i, start in enumerate(initial, 1))

    def clicks(marks):
        return sum((target - start) % len(optic.detents)
                   for optic, target, start in zip(optics, marks, initial, strict=True))

    def changes(marks):
        return sum(target != start for target, start in zip(marks, initial, strict=True))

    # Keep one shortest-click witness for each distinct observable sequence.
    scenes = {}
    winning_settings = []
    for settings, paths, ports in cases(layout, edges):
        marks = complete(settings)
        if ports == (LAMP, layout.sensor, LAMP):
            winning_settings.append(settings)
        key = paths, ports
        if key not in scenes or clicks(marks) < clicks(scenes[key]):
            scenes[key] = marks

    solved, decoys = {}, []
    outlet_colors, colors, palette = set(), set(), {}
    wrong_color, wrong_sensor = None, None
    other = STAR if layout.sensor == SUN else SUN
    for (paths, ports), marks in scenes.items():
        beams, arrivals = combined(paths, ports)
        outlet = arrivals.get(LAMP, 0)
        green = arrivals.get(layout.sensor, 0) == G
        outlet_colors.add(outlet)
        colors.update(beams.values())
        palette.setdefault(outlet, marks)
        if outlet == PURPLE and not green and arrivals.get(other) == G:
            wrong_sensor = marks
        if not green:
            continue
        if outlet in (R, B):
            wrong_color = marks
        if outlet == PURPLE:
            solved[paths] = marks
        if ports[0] == ports[2] == 0 and paths[0][-1] == paths[2][-1]:
            last_segment = paths[0][-1]
            if edges[last_segment][0] == 0:
                decoys.append(marks)
    if len(solved) != 2 or not decoys or colors != set(range(1, 8)) or not wrong_color or not wrong_sensor:
        raise ValueError(f"Neplatný sál {layout}: {len(solved)} řešení, {len(decoys)} slepých purpurů, "
                         f"{colors}, chybná barva={bool(wrong_color)}, chybné čidlo={bool(wrong_sensor)}")
    first, second = sorted(solved, key=lambda route: clicks(solved[route]))
    if second != (first[2], first[1], first[0]):
        raise ValueError(f"Zapojené čidlo nepředepisuje jedinou geometrii trasy {layout}")
    minimum_changes = min(changes(complete(settings)) for settings in winning_settings)
    if minimum_changes < 7 or len(scenes) < 500 or outlet_colors != set(range(8)):
        raise ValueError(f"Sál má příliš málo odlišných rozhodnutí {layout}: {minimum_changes}, {len(scenes)}")
    output = 10  # Number of the mirror immediately before the iris.
    decoy = next((marks for marks in sorted(decoys, key=clicks)
                  if not any(all(i == output or marks[i - 1] == mark for i, mark in settings.items())
                             for settings in winning_settings)), None)
    if not decoy:
        raise ValueError(f"Slepou větev lze opravit jen zrcadlem u světlovodu {layout}")
    return Audit(len(scenes), frozenset(outlet_colors), clicks(solved[first]), minimum_changes,
                 solved[first], solved[second], decoy, wrong_color, wrong_sensor, palette)


@cache
def validate():
    return tuple(audit(layout) for layout in LAYOUTS)

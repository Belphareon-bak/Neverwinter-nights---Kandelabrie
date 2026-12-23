"""Doorway positions, navigation inlays and their native transition volumes."""

from dataclasses import dataclass

from architecture import BASALT, LIMESTONE
from art import GILT, Mesh
from aurora import bite
from flights import terrace_view
from interiors import VIEW_MODELS, shared_view_assets
from lightart import ADIT_CENTER, service_mouth
from opticky_plan import REPAIR_PASSAGES
from plan import JOINS, LANDING_INSET, PASSAGE_WIDTH, SECRET_LEVEL, SKY_JOINS, THRESHOLD_INSET, ZONES


@dataclass(frozen=True)
class Threshold:
    x: float
    y: float
    facing: int
    width: float
    label: str
    depth: float

    @property
    def bearing(self):
        return (self.facing - 90) % 360

    @property
    def bounds(self):
        # The transition starts at the front edge of the metal band.
        cross = self.width / 2
        dx, dy = (cross, self.depth) if self.facing in (90, 270) else (self.depth, cross)
        return self.x - dx, self.y - dy, self.x + dx, self.y + dy


# Both markers are inset from the same edge in the master floor plan.
THRESHOLDS = {
    join.route(source, target): Threshold(*join.point(source, THRESHOLD_INSET),
                                          join.heading(source), PASSAGE_WIDTH, sign, 1.08 if join.secret else .44)
    for join in JOINS for source, target, _, sign, _ in join.destinations()
}

NAMES = {route: f'hvd_sill{index:02}' for index, route in enumerate(THRESHOLDS)}
SECRET_SILLS = {NAMES[join.route(source, target)]
                for join in JOINS if join.secret for source, target, _, _, _ in join.destinations()}
TERRACE_VIEWS = {
    (join.label,target): (f'hvd_sky{join.label}{index}', join)
    for join in JOINS if join.label in SKY_JOINS
    for index,target in enumerate((join.first,join.second))
}
REPAIR_SIGNS = {"halls": ("hvd_sill_rh", "FILTROVNA", 90), "service": ("hvd_sill_rs", "CHODBY CLON", 270)}
REPAIR_THRESHOLDS = {
    source: Threshold((bounds[0] + bounds[2]) / 2, (bounds[1] + bounds[3]) / 2,
                      REPAIR_SIGNS[source][2], bounds[2] - bounds[0],
                      REPAIR_SIGNS[source][1], (bounds[3] - bounds[1]) / 2)
    for source, _, _, bounds, _ in REPAIR_PASSAGES
}

def sill_model(sill):
    mesh = Mesh()
    half = sill.width / 2
    mesh.box(BASALT, 0, 0, -.027, sill.width, .88, .066)
    for y in (-.39, .39):
        mesh.box(LIMESTONE, 0, y, .022, sill.width, .095, .024)
    for x in (-half + .35, 0, half - .35):
        for d in (-1, 1):
            mesh.trace(GILT, (x + d * .21, -.16, .047), (x, .16, .047), .069)
    return mesh


def route_assets():
    appearances = {NAMES[route]: (f'Práh · {sill.label}', lambda sill=sill: sill_model(sill))
                   for route, sill in THRESHOLDS.items()}
    appearances.update({
        REPAIR_SIGNS[source][0]: (f'Práh · {sill.label}', lambda sill=sill: sill_model(sill))
        for source, sill in REPAIR_THRESHOLDS.items()
    })
    terraces = {model: ('Podesta za prahem',lambda join=join,target=target:terrace_view(join,target))
                for (_,target),(model,join) in TERRACE_VIEWS.items()}
    terraces['hvd_adit_view']=('Zmrzlá římsa za ústím štoly',adit_view)
    return appearances | shared_view_assets() | terraces


def adit_view():
    join=next(join for join in JOINS if join.label=='S2')
    mesh=terrace_view(join,'walks')
    for material,polygons in service_mouth().faces.items():
        for points,uv in polygons:
            mesh.polygon(material,[(-x,ADIT_CENTER[1]+THRESHOLD_INSET-y,z) for x,y,z in points],uv)
    return mesh


def transition(area, name, tag, target, require, minimum_level, secret, view):
    route = tag.removeprefix('hvt_')
    sill = THRESHOLDS[route]
    area.transition(name, tag, sill.bounds, target, require=require, minimum_level=minimum_level, secret=secret)
    asset = NAMES[route]
    if not require:
        area.prop(area.art[asset], name, sill.x, sill.y, bearing=sill.bearing)
    # The waypoint gives the real destination on the map, at the same location as the sill.
    # CreateObject takes a compass facing. The static placeable bearing is offset by 90 degrees.
    area.point('hvd_route', sill.x, sill.y, sill.facing, f'Přechod · {name}',
               required=require, resource=asset, view=view if secret else "",
               target=target, minimum_level=minimum_level, secret=secret)
    if require:
        area.waypoints[-1].fields['MapNoteEnabled'] = bite(0)


def place_transitions(zones):
    areas = {area.key[4:]: area for area in zones}
    for join in JOINS:
        for source, target, name, _, require in join.destinations():
            route = join.route(source, target)
            landing = 'hvd_land_' + join.route(target, source)
            areas[target].point(landing, *join.point(target, LANDING_INSET), join.heading(source))
            model = 'hvd_join_hall' if ZONES[target].interior else 'hvd_join_deck'
            model = VIEW_MODELS.get((join.label,target),model)
            if (join.label,target) in TERRACE_VIEWS:
                model = TERRACE_VIEWS[join.label,target][0]
            if join.label == 'S1':
                model = 'hvd_rift_in' if target == 'study' else 'hvd_rift_out'
            if join.label == 'S2' and target == 'walks':
                model = 'hvd_adit_view'
            transition(areas[source], name, 'hvt_' + route, landing, require,
                       SECRET_LEVEL if join.secret and target == 'study' else 0, int(join.secret), model)
            if not require:
                area = areas[source]
                sill = THRESHOLDS[route]
                area.prop(area.art[model], name, sill.x, sill.y, bearing=sill.bearing)
                if join.label in SKY_JOINS:
                    x,y = join.point(source)
                    area.prop(area.art['hvd_skyport'], 'Sdílené kamenné ostění',
                              x,y,bearing=sill.bearing)
    for source, target, label, bounds, landing in REPAIR_PASSAGES:
        area = areas[source]
        sill = REPAIR_THRESHOLDS[source]
        destination = f'hvd_land_{target}_r1'
        area.trigger(label, f'hvt_repair_{source}', bounds, 'hvd_travel',
                     target=destination, repair_entry=int(source == 'halls'))
        area.prop(area.art[REPAIR_SIGNS[source][0]], label, sill.x, sill.y, bearing=sill.bearing)
        area.point('hvd_route', sill.x, sill.y, sill.facing, f'Přechod · {label}', target=destination)
        areas[target].point(destination, *landing)

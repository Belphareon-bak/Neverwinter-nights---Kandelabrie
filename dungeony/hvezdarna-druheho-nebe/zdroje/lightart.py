"""Optical paths and architectural glimpses beyond the observatory's thresholds."""

from math import cos, hypot, pi, sin, tau

from architecture import (BASALT, ICE, INDIGO, LIMESTONE, MASONRY, OLDWOOD, ROOF_SLATE, SLATE, SNOW,
                          WOOD, banner, cliff_course, entry_walls, hall_bulkhead, lantern_cage, rosette,
                          service_slab)
from art import AMBER, BRASS, CROWN, DARK, GILT, TRIM, Material, Mesh
from plan import GATE_JOIN, OPTICS_JOIN, PASSAGE_WIDTH, THRESHOLD_INSET, TILE, WALKS, ZONES


REFRACTOR = (30.0, 31.0)
STAIR_PORTAL = OPTICS_JOIN.point('dome', THRESHOLD_INSET)
LAST_TOWER = (14.9, 46.5, 10.0)
LAST_LANTERN = (38.15, 55.5)
LAST_LANTERN_HEIGHT = 10.0
TOWER_LENS = (2.92, 0.0, 8.38)
LANTERN_GLASS = (0.0, 0.0, 2.24)
LANTERN_TURN = (30.0, 52.02)
LANTERN_SINK = (30.0, 58.85, 13.0)

COLD = Material((.59, .86, 1.0), 'hvd_raylight', (.43, .76, .96), alpha=.89)
PALE_MIST = Material((.53, .80, 1.0), 'hvd_raylight', (.25, .51, .85), alpha=.22)
GOLD = Material((1.0, .80, .43), 'hvd_raylight', (.93, .66, .25), alpha=.90)
GOLD_MIST = Material((1.0, .71, .30), 'hvd_raylight', (.71, .42, .16), alpha=.21)
VIOLET = Material((.98,.36,1), 'hvd_raylight', (.90,.28,1), alpha=.94)
VIOLET_MIST = Material((.95,.36,1), 'hvd_raylight', (.76,.23,.89), alpha=.24)


def aperture(m, radius, spring, crown, y, material, foot=.02):
    profile = [(radius*cos(i*pi/24), y, spring+(crown-spring)*sin(i*pi/24))
               for i in range(25)]
    profile.extend(((-radius,y,foot), (radius,y,foot)))
    uv = [(.5+x/(2*radius), z/crown) for x, _, z in profile]
    m.polygon(material, profile, uv)
    m.polygon(material, profile[::-1], uv[::-1])


def brass_rim(m, radius, spring, crown, y, material, size=.05):
    contour = [(radius*cos(i*pi/24), y, spring+(crown-spring)*sin(i*pi/24))
               for i in range(25)]
    contour.insert(0, (radius,y,.06))
    contour.append((-radius,y,.06))
    for a,b in zip(contour,contour[1:]):
        m.tube(material,a,b,size,sides=7)


def preview_approach(m, join):
    """Use the actual landing and first stair of the next area in the aperture."""
    target = join.second
    zone = ZONES[target]
    _, row = zone.stairs[0]
    left, right = next(zone.flights(row))
    stair_x, stair_y = (left+right)/2, TILE*row
    origin, _ = join.point(target)
    approach = [(x-origin, y + THRESHOLD_INSET) for x,y in WALKS[target][0] if y < stair_y]
    approach.append((stair_x-origin, stair_y+THRESHOLD_INSET))
    for (x0,y0), (x1,y1) in zip(approach,approach[1:]):
        m.polygon(SLATE,((x0-2.72,y0,.012),(x0+2.72,y0,.012),
                         (x1+2.72,y1,.012),(x1-2.72,y1,.012)))
        for offset in (-2.66,2.66):
            m.trace(LIMESTONE,(x0+offset,y0,.07),(x1+offset,y1,.07),.20)
    x = stair_x-origin
    width = right-left
    for i in range(20):
        y = stair_y + THRESHOLD_INSET + (i+.5)*.5
        z = .25*(i+1)
        m.box(MASONRY,x,y,-.08,width,.5,z+.08)
        m.box(LIMESTONE,x,y-.22,z-.04,width,.067,.04)


def dome_shutter():
    m = Mesh()
    aperture(m,2.92,2.19,3.80,.055,BASALT)
    brass_rim(m,2.87,2.18,3.75,-.017,BRASS,.064)
    for x in (-2.32,-1.55,-.78,0,.78,1.55,2.32):
        m.box(DARK,x,-.006,.13,.06,.13,2.63)
        for z in (.29,2.38):
            m.disc(BRASS,(x,-.063,z),(x,-.123,z),.054,sides=8)
    for z in (.29,2.36):
        m.box(TRIM,0,-.026,z,5.77,.21,.13)
    m.disc(BRASS,(0,-.12,1.69),(0,-.18,1.69),.50,sides=12)
    rosette(m,0,-.202,1.69,.32)
    return m


def adjoining_landing(*, enclosed):
    """Draw the first part of the neighboring floor beyond an ordinary threshold."""
    m = Mesh()
    start, length = THRESHOLD_INSET, 7.4
    half = PASSAGE_WIDTH / 2 + .35
    center = start + length / 2
    m.box(MASONRY, 0, center, -.24, 2 * half, length, .23)
    m.box(SLATE, 0, center, -.025, 2 * half, length, .034)
    for edge in (-half, half):
        if enclosed:
            m.box(MASONRY, edge, center, -.01, .26, length, 3.28)
            m.box(LIMESTONE, edge, center, .03, .39, length, .29)
        else:
            for y in (start + 1.9, start + 5.1):
                m.box(MASONRY, edge, y, -1.48, .32, .34, 2.17)
                m.box(TRIM, edge, y, .67, .42, .48, .12)
            m.box(LIMESTONE, edge, center, .57, .24, length, .15)
    return m


def service_view(outside):
    """A rock-cut threshold continues into snow on one side and the adit on the other."""
    m = Mesh()
    start = THRESHOLD_INSET - .06
    end = start + 6.25
    m.box(SNOW if outside else MASONRY,0,(start+end)/2,-.32,5.75,end-start,.32,tile_uv=.31)
    for side in (-1,1):
        lower = [(side*2.8,start,0),(side*2.71,start+1.52,0),
                 (side*2.42,start+3.41,0),(side*(2.02 if side>0 else 3.6),end,0)]
        upper = [(x + side*.2*(i%2),y,3.47+.33*(i%3)) for i,(x,y,_) in enumerate(lower)]
        for a,b,c,d in zip(lower,lower[1:],upper,upper[1:]):
            m.polygon(BASALT,(a,b,d,c),[(y*.30,z*.31) for _,y,z in (a,b,d,c)])
            m.polygon(BASALT,(c,d,b,a),[(y*.30,z*.31) for _,y,z in (c,d,b,a)])
            m.tube(SNOW if outside else SLATE,(a[0],a[1],.11),(b[0],b[1],.13),.16,sides=6)
    if not outside:
        m.box(SLATE,.72,end-.12,0,4.06,.39,3.92,tile_uv=.32)
    return m


ADIT_CENTER = (75,2.68)


def service_mouth():
    """A real stone collar around the rock-cut service exit."""
    mesh=Mesh()
    for side in (-1,1):
        x=side*2.86
        mesh.box(BASALT,x,-.06,-.48,.65,5.28,.84,tile_uv=.33)
        mesh.box(MASONRY,x,-.03,.35,.54,5.13,2.86,tile_uv=.35)
        mesh.box(LIMESTONE,x,-2.51,.15,.73,.48,3.11,tile_uv=.34)
        mesh.box(TRIM,x,-2.34,2.75,.77,.68,.30)
    mesh.box(MASONRY,0,-.03,3.16,6.31,5.28,.52,tile_uv=.32)
    mesh.box(SNOW,0,.02,3.66,6.16,4.96,.19,tile_uv=.28)
    mesh.box(BASALT,0,-2.63,3.08,6.44,.33,.30,tile_uv=.35)
    for x,z in ((-1.6,3.22),(0,3.22),(1.6,3.22)):
        rosette(mesh,x,-2.815,z,.099,BRASS,4)
    return mesh


def service_rock_door():
    mesh = Mesh()
    mesh.box(BASALT,0,0,-.07,5.25,.54,3.24,tile_uv=.30)
    face = ((-2.62,-.267,0),(-1.19,-.42,0),(.58,-.36,0),(2.62,-.267,0))
    for i,(a,b) in enumerate(zip(face,face[1:])):
        mesh.polygon((MASONRY,BASALT,LIMESTONE)[i],
                     (a,b,(b[0],b[1],3.12),(a[0],a[1],3.12)))
    return mesh


def stair_approach():
    m = Mesh()
    m.box(SLATE,0,0,.006,5.48,11.4,.022,tile_uv=.35)
    for x in (-2.69,2.69):
        m.trace(TRIM,(x,-5.7,.031),(x,5.7,.031),.096)
        for y in (-5.1,-3.9,-2.7,2.7,3.9,5.1):
            m.trace(BRASS,(x,y,.032),(x*.76,y,.032),.074)
    for r in (.79,1.51):
        m.ring(BRASS,r,.047,.036)
    rosette(m,0,0,.038,.66,TRIM,8)
    return m


def mountain_roads(zone='rim'):
    m = Mesh()
    origin = (26,12) if zone=='rim' else (27,16)
    for road in WALKS[zone]:
        normals = []
        for (x, y), (nx, ny) in zip(road, road[1:]):
            length = hypot(nx-x, ny-y)
            normals.append(((y-ny)/length, (nx-x)/length))
        sides = []
        for i, (x, y) in enumerate(road):
            left = normals[max(0,i-1)]
            right = normals[min(i,len(normals)-1)]
            mx,my = left[0]+right[0], left[1]+right[1]
            scale = 2.32/(mx*right[0]+my*right[1])
            x,y = x-origin[0],y-origin[1]
            sides.append(((x+mx*scale,y+my*scale,.037),(x-mx*scale,y-my*scale,.037)))
        for (a,b),(c,d) in zip(sides,sides[1:]):
            vertices = (a,b,d,c)
            m.polygon(SLATE,vertices,[(x*.37,y*.37) for x,y,_ in vertices])
            if hypot(a[0],a[1])>4 or hypot(c[0],c[1])>4:
                m.trace(LIMESTONE,a,c,.064)
                m.trace(LIMESTONE,b,d,.064)
    if zone=='rim':
        m.disc(SLATE,(0,0,.032),(0,0,.052),2.74,sides=12)
        m.disc(TRIM,(0,0,.048),(0,0,.073),.44,sides=10)
    return m


def stair_portal():
    m = Mesh()
    brass_rim(m,2.77,2.17,3.78,-.025,PALE_MIST,.13)
    brass_rim(m,2.75,2.17,3.79,-.048,COLD,.039)
    m.disc(BRASS,(0,.01,3.94),(0,-.28,3.94),.27,sides=12)
    m.disc(COLD,(0,-.255,3.94),(0,-.307,3.94),.16,sides=16)
    preview_approach(m,OPTICS_JOIN)
    return m


def dome_ray():
    m = Mesh()
    source = (0,2.72,3.201)
    receiver = (0,STAIR_PORTAL[1]-REFRACTOR[1]-.28,3.94)
    m.tube(COLD,source,receiver,.063,.076,sides=10,open_ends=True)
    m.tube(PALE_MIST,source,receiver,.25,.33,sides=14,open_ends=True)
    m.disc(COLD,(0,2.705,3.20),(0,2.745,3.202),.75,sides=24)
    return m


def gate_preview():
    m = Mesh()
    preview_approach(m,GATE_JOIN)
    return m


def last_tower():
    m = Mesh()
    m.tube(BASALT,(0,0,-3.4),(0,0,5.6),3.04,2.83,sides=12)
    m.tube(MASONRY,(0,0,5.55),(0,0,9.12),2.82,2.78,sides=12)
    for level in (5.53,6.0,8.87,9.10):
        m.disc(TRIM,(0,0,level),(0,0,level+.16),2.97,sides=12)
    for i in range(12):
        a = (i+.5)*tau/12
        x,y = 2.83*cos(a),2.83*sin(a)
        m.box(BRASS,x,y,7.01,.27,.24,1.17)
    for low,high,bottom,top in ((9.15,10.4,2.96,2.40),(10.4,11.24,2.40,1.28),
                                (11.24,11.57,1.28,.29)):
        m.tube(CROWN,(0,0,low),(0,0,high),bottom,top,sides=12)
        m.disc(BRASS,(0,0,low),(0,0,low+.047),bottom+.024,sides=12)
    m.tube(BRASS,(0,0,11.55),(0,0,12.39),.15,.035,sides=10)
    m.box(LIMESTONE,2.74,0,7.52,.51,1.61,.35)
    m.disc(DARK,(2.60,0,8.38),(2.83,0,8.38),.61,sides=16)
    m.disc(BRASS,(2.79,0,8.38),TOWER_LENS,.54,sides=20)
    m.disc(ICE,TOWER_LENS,(2.95,0,8.38),.45,sides=18)
    return m


def last_lantern():
    m = Mesh()
    m.disc(BASALT,(0,0,0),(0,0,.22),.88,sides=8)
    m.box(MASONRY,0,0,.17,1.08,1.03,1.45)
    m.box(LIMESTONE,0,0,1.51,1.31,1.24,.20)
    rosette(m,0,-.53,1.04,.31)
    m.box(BRASS,0,0,1.70,.83,.82,.15)
    m.box(DARK,0,0,1.86,.55,.55,.78)
    for x in (-.34,.34):
        for y in (-.34,.34):
            m.box(BRASS,x,y,1.83,.072,.074,.88)
    m.tube(BRASS,(0,0,2.67),(0,0,3.03),.56,.17,sides=8)
    m.disc(GILT,(0,0,3.01),(0,0,3.16),.106,sides=12)
    # The handle is bolted to the same pedestal as the glass it closes.
    m.tube(BRASS,(.55,-.23,1.24),(.74,-.46,1.66),.064,sides=9)
    m.tube(WOOD,(.65,-.47,1.68),(.83,-.47,1.68),.084,sides=8)
    return m


def lantern_ray(color=GOLD, mist=GOLD_MIST):
    m = Mesh()
    source = (LAST_TOWER[0]+TOWER_LENS[0]-LAST_LANTERN[0],
              LAST_TOWER[1]-LAST_LANTERN[1],LAST_TOWER[2]+TOWER_LENS[2]-LAST_LANTERN_HEIGHT)
    m.tube(color,source,LANTERN_GLASS,.062,.13,sides=14,open_ends=True)
    m.tube(mist,source,LANTERN_GLASS,.29,.40,sides=16,open_ends=True)
    m.box(color,0,0,1.914,.61,.61,.70)
    m.disc(mist,(0,0,1.76),(0,0,2.74),.50,sides=14)
    return m


def lantern_closed():
    m = Mesh()
    m.box(BRASS,-.387,0,1.85,.072,.76,.81)
    for y in (-.26,.26):
        m.box(TRIM,-.428,y,2.12,.068,.083,.35)
    m.box(DARK,0,-.367,1.88,.68,.066,.77)
    return m


def lantern_diverted():
    m = lantern_closed()
    source = tuple(a+b for a,b in zip(LAST_TOWER,TOWER_LENS))
    sink = (*LAST_LANTERN,LAST_LANTERN_HEIGHT+LANTERN_GLASS[2])
    t = (LANTERN_TURN[0]-source[0]) / (sink[0]-source[0])
    crossing = tuple(a+t*(b-a) for a,b in zip(source,sink))
    origin = (*LAST_LANTERN,LAST_LANTERN_HEIGHT)
    start, turn, end = (tuple(a-b for a,b in zip(point,origin))
                        for point in (source,crossing,LANTERN_SINK))
    for a,b in ((start,turn),(turn,end)):
        m.tube(GOLD,a,b,.067,.094,sides=12,open_ends=True)
        m.tube(GOLD_MIST,a,b,.25,.33,sides=12,open_ends=True)
    return m


def return_deflector():
    m = Mesh()
    m.box(BASALT,0,0,0,1.25,1.02,.24)
    for x in (-.48,.48):
        m.box(MASONRY,x,.12,.23,.25,.34,4.54,tile_uv=.42)
        m.box(BRASS,x,.12,4.77,.31,.40,.17)
    m.box(TRIM,0,.12,4.80,1.28,.41,.20)
    m.disc(BRASS,(0,.05,4.66),(0,-.083,4.66),.73,sides=20)
    m.disc(ICE,(0,-.08,4.66),(0,-.14,4.66),.62,sides=20)
    m.tube(BRASS,(.37,-.21,1.22),(.55,-.54,1.68),.064,sides=8)
    return m


def return_sink():
    m = Mesh()
    m.box(BASALT,0,.06,0,1.70,.90,.30)
    m.box(MASONRY,0,.12,.3,1.32,.59,2.7,tile_uv=.41)
    m.box(TRIM,0,.10,2.9,1.56,.82,.26)
    m.disc(BRASS,(0,.06,3.00),(0,-.23,3.00),.52,sides=20)
    m.disc(DARK,(0,-.23,3.00),(0,-.267,3.00),.41,sides=20)
    return m


def watch_lintel():
    m = Mesh()
    m.box(MASONRY,0,0,5.48,.78,16.09,.45,tile_uv=.35)
    m.box(LIMESTONE,0,0,5.89,.98,16.23,.19,tile_uv=.31)
    m.box(BRASS,0,0,6.08,.45,16.09,.047,tile_uv=.35)
    return m


BRONZE = Material((.69, .50, .26), "hvd_brass")


def slate_roof(mesh, x, half_width, front, rear, eave, ridge, *, hip=0.0):
    """A closed slate roof with timber eaves and snow lying on the upper courses."""
    for side in (-1, 1):
        def slope(y, inward, lift=0.0):
            tapered_y = y + hip * inward * (1 - 2 * (y - front) / (rear - front))
            return (x + side * half_width * (1 - inward), tapered_y, eave + (ridge - eave) * inward + lift)

        edge_front, apex_front = slope(front, 0), slope(front, 1)
        edge_rear, apex_rear = slope(rear, 0), slope(rear, 1)
        face = (edge_front, apex_front, apex_rear, edge_rear)
        face = face if side == -1 else face[::-1]
        mesh.polygon(ROOF_SLATE, face, [(py * .42, px * .39) for px, py, _ in face])
        mesh.polygon(OLDWOOD, [(px, py, z - .17) for px, py, z in face[::-1]])
        mesh.box(OLDWOOD, edge_front[0], (front + rear) / 2, eave - .30, .24, rear - front, .29)
        for bottom, top in ((edge_front, apex_front), (edge_rear, apex_rear)):
            mesh.tube(OLDWOOD, bottom, top, .13, sides=6)
            mesh.tube(BRONZE, (bottom[0], bottom[1], bottom[2] + .10),
                      (top[0], top[1], top[2] + .10), .034, sides=6)

        sections = max(3, round((rear - front) / .95))
        for index in range(sections):
            near = front + (rear - front) * index / sections
            far = front + (rear - front) * (index + 1) / sections
            snow_near = .32 + .15 * cos(near * 1.24 + side) + .05 * sin(near * 2.36)
            snow_far = .32 + .15 * cos(far * 1.24 + side) + .05 * sin(far * 2.36)
            snow = (slope(near, snow_near, .024), slope(near, 1, .063),
                    slope(far, 1, .063), slope(far, snow_far, .024))
            mesh.polygon(SNOW, snow if side == -1 else snow[::-1])

    for y, side in ((front, 1), (rear, -1)):
        if hip:
            end = ((x - side * half_width, y, eave), (x + side * half_width, y, eave),
                   (x, y + side * hip, ridge))
            mesh.polygon(ROOF_SLATE, end, [(px * .42, py * .40) for px, py, _ in end])
            snow_feet = tuple(((px + x) / 2, py + side * hip / 2, (pz + ridge) / 2 + .029)
                              for px, py, pz in end[:2])
            mesh.polygon(SNOW, (*snow_feet, (x, y + side * hip, ridge + .063)))
        else:
            face_y = y + side * .15
            mesh.polygon(MASONRY, ((x - side * half_width, face_y, eave - .21),
                                   (x + side * half_width, face_y, eave - .21),
                                   (x, face_y, ridge - .16)))
    mesh.tube(ROOF_SLATE, (x, front + hip, ridge + .02), (x, rear - hip, ridge + .02), .14, sides=8)


def rim_portico():
    m = Mesh()
    for side in (-1, 1):
        x = side * 5.12
        # Keep the original footprint clear of the arch, stairs and area transition.
        m.box(BASALT, x, .29, -.24, 3.13, 3.60, .65)
        m.box(MASONRY, x, .44, .27, 3.01, 3.35, 3.91, tile_uv=.38)
        m.box(LIMESTONE, x, .40, 4.00, 3.20, 3.52, .26, tile_uv=.38)
        m.box(TRIM, x, -1.26, .31, 3.12, .23, .29)
        for dx in (-1.34, 1.34):
            m.box(LIMESTONE, x + dx, -1.21, .53, .25, .28, 3.46, tile_uv=.43)
        pier = side * 3.17
        m.box(LIMESTONE, pier, 2.89, 2.78, .60, .76, 3.43, tile_uv=.39)
        m.box(TRIM, pier, 2.89, 5.96, .85, .91, .29)
        m.box(OLDWOOD, pier, 3.30, 6.14, .23, 8.22, .23, tile_uv=.55)
        m.tube(WOOD, (pier,2.50,5.40), (pier,-.62,6.21), .13, sides=6)
        slate_roof(m, x, 1.76, -1.64, 2.47, 4.28, 5.57)

        lantern_x = side * 4.10
        m.box(BASALT, lantern_x, -1.28, 2.63, .28, .15, .41)
        m.tube(BRONZE, (lantern_x,-1.36,2.98), (lantern_x,-1.82,3.26), .044, sides=8)
        for ornament, offset in ((banner(False, long=True), (x,-1.46,1.40)),
                                  (lantern_cage(), (lantern_x,-1.82,2.55))):
            for material, polygons in ornament.faces.items():
                for points, uv in polygons:
                    m.polygon(material, [tuple(a + b for a, b in zip(point, offset)) for point in points], uv)

    # Fill the spandrels behind the older arch above the passable opening.
    for i in range(12):
        a = pi * (1 - i / 12)
        b = pi * (1 - (i + 1) / 12)
        left, right = 2.86 * cos(a), 2.86 * cos(b)
        low_left, low_right = 3.32 + 2.86 * sin(a), 3.32 + 2.86 * sin(b)
        opening = ((left,2.63,low_left), (right,2.63,low_right), (right,2.63,6.42), (left,2.63,6.42))
        m.polygon(MASONRY, opening, [(px * .40, pz * .38) for px, _, pz in opening])
        m.polygon(MASONRY, [(px, py + .49, pz) for px, py, pz in reversed(opening)])
    for x in (-3.49,3.49):
        m.box(MASONRY, x, 2.87, 3.40, 1.33, .50, 3.02, tile_uv=.39)

    m.box(OLDWOOD, 0, 1.15, 6.10, 8.18, 3.92, .27, tile_uv=.45)
    slate_roof(m, 0, 4.24, -.82, 7.48, 6.37, 8.78)
    # Close the borrowed exterior view over the hall beyond the area boundary.
    for x in (-9.88, 8.64):
        m.box(MASONRY, x, 15.96, -.14, .42, 17.42, 6.66, tile_uv=.40)
    slate_roof(m, -.62, 9.60, 6.51, 24.91, 6.55, 9.84, hip=3.62)
    m.disc(BASALT, (0,-.65,7.49), (0,-.75,7.49), .65, sides=20)
    m.disc(BRONZE, (0,-.75,7.49), (0,-.79,7.49), .55, sides=20)
    m.disc(INDIGO, (0,-.79,7.49), (0,-.813,7.49), .46, sides=20)
    m.disc(AMBER, (0,-.814,7.49), (0,-.825,7.49), .31, sides=16)
    rosette(m, 0, -.851, 7.49, .49, GILT)
    return m


def bridge_rail():
    m = Mesh()
    # Native bridge tiles level off across the crown. This rail carries that profile.
    stations = ((-9, .66), (-6.2,1.31), (-3.1,1.65), (0,1.76),
                (3.1,1.65), (6.2,1.31), (9,.66))
    for x in (-1.78,1.78):
        for y,z in stations:
            m.box(BASALT,x,y,z-.29,.29,.31,.46)
            m.box(LIMESTONE,x,y,z+.15,.21,.22,.71)
            m.box(TRIM,x,y,z+.80,.31,.30,.11)
        for (y,z),(y2,z2) in zip(stations,stations[1:]):
            for h,r in ((.31,.057),(.81,.119)):
                m.tube(LIMESTONE,(x,y,z+h),(x,y2,z2+h),r,sides=7)
    return m


SCENERY = {
    'hvd_rim_roads': ('Dlážděné rozcestí', mountain_roads),
    'hvd_camp_path': ('Dlážděná stezka výpravy', lambda: mountain_roads('camp')),
    'hvd_lighttower': ('Věž návratového objektivu', last_tower),
    'hvd_signallamp': ('Poslední lucerna s ruční clonou', last_lantern),
    'hvd_letout': ('Odkláněcí zrcadlo lucerny', return_deflector),
    'hvd_lightdump': ('Světlotěsný záchyt', return_sink),
    'hvd_watchroof': ('Překlad sloupové síně', watch_lintel),
    'hvd_flankwalls': ('Zastřešené průčelí hvězdárny', rim_portico),
    'hvd_bridgeedge': ('Zábradlí visutého ochozu', bridge_rail),
    'hvd_entrywalls': ('Nosné zdivo vstupní síně', entry_walls),
    'hvd_talus': ('Zasněžené vrstvy skalního hřbetu', lambda: cliff_course(6.3,5.45,271)),
    'hvd_bulkhead': ('Kamenný rám s vedením clon', hall_bulkhead),
    'hvd_stairaxis': ('Dlažba poledníku', stair_approach),
    'hvd_adit_mouth': ('Kamenné ústí služební štoly',service_mouth),
}

VISUALS = {
    'hvd_join_deck': ('Podesta za prahem', lambda: adjoining_landing(enclosed=False)),
    'hvd_join_hall': ('Chodba za prahem', lambda: adjoining_landing(enclosed=True)),
    'hvd_sliprock': ('Zvětralý líc skalního hřbetu', lambda: cliff_course(5.94,5.08,622)),
    'hvd_serviceslab': ('Kamenná vyzdívka', service_slab),
    'hvd_rift_in': ('Pokračování do skalní štoly',lambda: service_view(False)),
    'hvd_rift_out': ('Zasněžené závětří před štolou',lambda: service_view(True)),
    'hvd_walks_rock': ('Zasazená skalní deska',service_rock_door),
    'hvd_optcover': ('Uzávěr Schodů do nebe', dome_shutter),
    'hvd_stairview': ('První schody pod září portálu', stair_portal),
    'hvd_domelight': ('Paprsek seřízeného refraktoru', dome_ray),
    'hvd_topview': ('Schody za Bránou tří paprsků', gate_preview),
    'hvd_lampray': ('Trvalý odraz u poslední lucerny', lantern_ray),
    'hvd_lampclosed': ('Sklopená clona poslední lucerny', lantern_closed),
    'hvd_lampdivert': ('Odraz mimo poslední lucernu', lantern_diverted),
    'hvd_lampguard': ('Purpurové světlo ochranné lucerny', lambda: lantern_ray(VIOLET,VIOLET_MIST)),
}

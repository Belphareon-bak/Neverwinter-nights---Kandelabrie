"""Dřevěný stojan Bílé Žíly se třemi kovanými sekerami."""

from art import Material, Mesh
from collision import rectangle, walkmesh

MODEL = 'wb14_axerack'
WOOD = Material((.74, .57, .41), 'wbd_oak', shadow=1)
SHAFT = Material((.84, .68, .47), 'wbd_oak', shadow=1)
IRON = Material((.68, .69, .73), 'wbd_iron', shadow=1)
EDGE = Material((.93, .93, .88), 'wbd_iron', shadow=1)
LEATHER = Material((.46, .32, .22), 'wbd_oak', shadow=1)


def head(mesh, x, z, width, beard):
    outline = [(-.095, .08), (.06, .105), (width * .71, .17),
               (width, .195), (width + .016, .07), (width, -.07 - beard),
               (width * .62, -.105 - beard), (.055, -.065), (-.095, -.051)]
    front = [(x + dx, -.269, z + dz) for dx, dz in outline]
    back = [(x + dx, -.211, z + dz) for dx, dz in outline]
    mesh.polygon(IRON, front)
    mesh.polygon(IRON, back[::-1])
    for i, a in enumerate(front):
        j = (i + 1) % len(front)
        mesh.polygon(EDGE if i in (3, 4, 5) else IRON, (a, back[i], back[j], front[j]))
    bevel = [(x + width - .036, -.271, z + .185), front[3], front[4], front[5],
             (x + width - .036, -.271, z - .065 - beard)]
    mesh.polygon(EDGE, bevel)


def assets():
    mesh = Mesh()
    for x in (-.70, .70):
        mesh.box(WOOD, x, 0, 0, .23, .79, .15, tile_uv=.76)
        mesh.box(WOOD, x, .115, .12, .17, .23, 1.42, tile_uv=.9)
        for z in (.38, 1.34):
            mesh.box(IRON, x, .115, z, .184, .244, .078)
    mesh.box(WOOD, 0, .115, .19, 1.53, .25, .16, tile_uv=.75)
    mesh.box(WOOD, 0, .09, 1.02, 1.55, .28, .17, tile_uv=.76)
    for x, z, width, beard in ((-.52, 1.19, .29, .095), (-.06, 1.35, .29, .045), (.40, 1.18, .24, .025)):
        mesh.tube(SHAFT, (x - .045, -.32, .29), (x, -.24, z + .13), .047, .035, sides=8)
        mesh.tube(LEATHER, (x - .04, -.302, .38), (x - .031, -.284, .63), .051, .043, sides=8)
        mesh.box(IRON, x, -.153, .976, .119, .23, .046)
        head(mesh, x, z, width, beard)
    return {MODEL + '.mdl': mesh.mdl(MODEL), MODEL + '.pwk': walkmesh(MODEL, [rectangle(0, 0, 1.64, .79)])}

"""Profily tesaného kamene, dekorativní klenby a kované díly Ereboru."""

from math import cos, pi, sin, tau


def chamfer(mesh, material, x, y, z, width, depth, height, bevel, uv=.32):
    """Blok s okosenými rohy a ložnými hranami."""
    b = min(bevel, width*.18, depth*.18, height*.28)
    w, d = width/2, depth/2
    corners = ((-w+b, -d), (w-b, -d), (w, -d+b), (w, d-b),
               (w-b, d), (-w+b, d), (-w, d-b), (-w, -d+b))
    rings = [tuple((x+u*scale, y+v*scale, z+h) for u, v in corners)
             for h, scale in ((0, 1-b/min(w,d)), (b, 1), (height-b, 1), (height, 1-b/min(w,d)))]
    for lower, upper in zip(rings, rings[1:]):
        for i, a in enumerate(lower):
            j = (i+1) % 8
            points = (a, lower[j], upper[j], upper[i])
            use_x = abs(a[0]-lower[j][0]) >= abs(a[1]-lower[j][1])
            mesh.polygon(material, points, [((u if use_x else v)*uv, h*uv) for u,v,h in points])
    for cap in (rings[-1], rings[0][::-1]):
        mesh.polygon(material, cap, [(u*uv, v*uv) for u,v,_ in cap])


def section(mesh, material, radius, depth, spring, rise, band, y=0., steps=14):
    """Jednotlivé klínové kameny v segmentovém oblouku."""
    def vertex(angle, offset, side):
        return ((radius+offset)*cos(angle), y+side, spring+(rise+offset)*sin(angle))

    for i in range(steps):
        start, end = pi*(i+.026)/steps, pi*(i+1-.026)/steps
        face = [vertex(t, r, -depth/2) for t,r in ((start,0),(start,band),(end,band),(end,0))]
        far = [(x, ay+depth, z) for x,ay,z in face]
        for points in (face, far[::-1]):
            mesh.polygon(material, points, [(x*.34, z*.36) for x,_,z in points])
        for j in range(4):
            k = (j+1) % 4
            points = (face[k], face[j], far[j], far[k])
            mesh.polygon(material, points, [(a*.38, (x*.57+z*.43)*.35) for x,a,z in points])


def turn(mesh, material, x, y, profile, sides=18):
    """Profil soustruženého nebo kovaného kruhového dílu."""
    def point(z, r, i):
        a = tau*i/sides
        return x+r*cos(a), y+r*sin(a), z

    for (z0, r0), (z1, r1) in zip(profile, profile[1:]):
        for i in range(sides):
            points = (point(z0,r0,i), point(z0,r0,i+1), point(z1,r1,i+1), point(z1,r1,i))
            mesh.polygon(material, points, [(j * .16, z*.68) for j, z in ((i,z0),(i+1,z0),(i+1,z1),(i,z1))])


def rivet(mesh, material, point, normal, radius=.055):
    cap = tuple(a+.036*b for a,b in zip(point,normal))
    mesh.tube(material, point, cap, radius, radius*.77, sides=8)


def chain(mesh, material, x, y, start, count, size=.19):
    for i in range(count):
        z = start + i*size*1.25
        points = []
        for j in range(10):
            side = size*.41*cos(tau*j/10)
            points.append((x+(side if i%2==0 else 0), y+(side if i%2 else 0), z+size*.84*sin(tau*j/10)))
        for a,b in zip(points, points[1:]+points[:1]):
            mesh.tube(material, a, b, size*.105, sides=5, open_ends=True)

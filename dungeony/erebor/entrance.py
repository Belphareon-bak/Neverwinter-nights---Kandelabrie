"""Vrásně hory, vytesaný vstup a osazené portálové kameny."""

from math import cos, sin, tau
from random import Random
from struct import pack

from art import Material, Mesh, BRASS
from erebor_plan import GATE_X, VILLAGE_GATE, mountain_foot


GRANITE = Material((.90, .92, .91), "er_gneiss", (.038,.043,.046))
LEDGE = Material((.82, .85, .86), "er_gneiss", (.027,.034,.038))
QUARTZ = Material((.96, .95, .91), "er_gneiss", (.062,.067,.068))
SNOW = Material((.98, 1., 1.), "er_drift", (.091,.103,.119))
HEWN = Material((.98, .93, .84), "er_hewn", (.045,.034,.024))
EDGE = Material((1., .98, .90), "er_hewn", (.091,.064,.035))
INSET = Material((.63, .67, .72), "er_gneiss", (.025,.025,.026))
SHADOW = Material((.39, .44, .48), "er_gneiss", (.012,.014,.017))
ASH = Material((.43, .43, .43), "er_gneiss", (.018,.015,.013))
DEPTH = Material((.23, .25, .27), "er_gneiss", (.004,.005,.006))
GOLD = Material((.93, .72, .40), "er_bronze", (.23,.143,.048))
COAL = Material((1., .83, .52), "er_ember", (.55,.29,.079))
IRON = Material((.57,.65,.69), "er_iron", (.063,.054,.047))

# Polovina průjezdného obrysu od paty ostění po středový klenák.
ARCH = ((-8.40,0.),(-8.40,5.90),(-8.10,7.53),(-7.20,8.98),
        (-5.85,10.36),(-4.15,11.67),(-2.20,12.85),(0.,13.97))
RIM = ARCH + tuple((-x,z) for x,z in reversed(ARCH[:-1]))
PEAKS = ((-76.,27.),(-67.,35.),(-51.,42.),(-38.,46.),(-26.,57.),
         (-17.,51.),(-6.,64.),(6.,59.),(16.,54.),(30.,46.),
         (43.,55.),(54.,50.),(65.,35.),(79.,29.))


def blend(a,b,t):
    return a+(b-a)*t


def smooth(t):
    t=max(0.,min(1.,t))
    return t*t*(3.-2.*t)


def interpolate(points,x):
    for (a,y),(b,z) in zip(points,points[1:]):
        if x<=b:
            return blend(y,z,smooth((x-a)/(b-a)))
    return points[-1][1]


def periodic_noise(resolution, rng):
    samples=[[rng.uniform(-1.,1.) for _ in range(resolution)] for _ in range(resolution)]

    def at(x,y):
        u,v=(x%1)*resolution,(y%1)*resolution
        i,j=int(u),int(v)
        p,q=(i+1)%resolution,(j+1)%resolution
        s,t=smooth(u-i),smooth(v-j)
        return blend(blend(samples[j][i],samples[j][p],s),blend(samples[q][i],samples[q][p],s),t)
    return at


def textures():
    size=256
    header=pack("<BBBHHBHHHHBB",0,0,2,0,0,0,0,0,size,size,24,0)
    files={}
    rng=Random(724)
    broad,medium,fine=[periodic_noise(n,rng) for n in (5,13,39)]
    for name,color,layered in (("er_gneiss",(115,113,106),True),
                               ("er_hewn",(128,123,111),False),
                               ("er_drift",(183,198,209),False)):
        pixels=bytearray()
        for row in range(size):
            v=row/size
            for col in range(size):
                u=col/size
                stone=broad(u,v)
                lines=sin(tau*(7*v-2*u+.41*stone+.13*medium(u,v)))
                mica=9*fine(u,v)+5*medium(u,v)+rng.uniform(-4,4)
                cleft=max(0.,lines-.64)**1.8
                shade=19*stone+mica
                if layered:
                    shade+=5*lines-89*cleft
                pixels.extend(max(0,min(255,round(value+shade))) for value in reversed(color))
        files[name+".tga"]=header+pixels
    return files


def rock_face(mesh, material, points):
    uv=[(.091*x+.043*y+.020*z,.114*z+.045*y+.012*x) for x,y,z in points]
    mesh.polygon(material,points,uv)


def cliff_columns(left):
    samples=((-76.,0.),(-71.6,0.),(-65.1,0.),(-59.2,0.),(-54.7,0.),(-48.9,0.),
             (-44.,0.),(-38.1,0.),(-33.8,0.),(-29.5,0.),(-24.6,0.),(-20.2,0.),
             (-16.45,0.),(-13.1,0.),(-10.56,0.),(-9.18,0.),(-8.46,0.))
    profile=tuple((x*.994,z*.989) for x,z in ARCH[1:])
    raw=samples+profile
    if not left:
        raw=tuple((-x+(1.4*sin(x*.21) if x<-15 else 0.),z) for x,z in reversed(raw))
    detailed=[]
    for (x,z),(u,v) in zip(raw,raw[1:]):
        detailed.append((x,z))
        if z==0. and v==0. and u-x>2.8:
            split=.47+.12*sin(x*.817)
            detailed.append((blend(x,u,split),0.))
    detailed.append(raw[-1])
    return detailed


def massif():
    mesh=Mesh()
    front_bands=(0.,.045,.108,.174,.255,.318,.405,.48,.56,.63,.714,.773,.84,.915,.96,1.)
    back_bands=(.14,.28,.45,.60,.77,1.)
    for left in (True,False):
        columns=[]
        for x,mouth in cliff_columns(left):
            # V kamenné stěně se střídají převisy a odhalené šikmé vrstvy.
            foot=mountain_foot(GATE_X+x)-VILLAGE_GATE[1]
            foot=max(foot,1.18) if abs(x)<8.6 else foot
            peak=interpolate(PEAKS,x)
            crest=29.2+6.6*sin(x*.057)+3.6*sin(x*.173)
            row=[]
            for step in front_bands:
                depth=sin(step*3.14159)
                seam=sin(.22*x+step*18.)
                t=step+depth*(.026*sin(x*.17+step*16.)+.012*cos(x*.49+step*21.))
                relief=depth*(2.5*cos(x*.32+t*15.)+1.8*seam+.72*sin(x*.77+t*44.))
                z=blend(mouth,peak,t)+1.46*depth*cos(x*.55+t*20.)
                y=blend(foot,crest,t*t)+relief
                u=x+depth*min(1.,abs(x)*.20)*(.72*sin(x*.44+t*29.)+.47*seam)
                row.append((u,y,z))
            for t in back_bands:
                z=blend(peak,12.+10.*sin(x*.066)**2,t)+2.3*sin(t*3.14159+x*.67)
                row.append((x,blend(crest,63.,t),z))
            columns.append(row)
        for i,(current,next_column) in enumerate(zip(columns,columns[1:])):
            for j,(a,b,c,d) in enumerate(zip(current,next_column,next_column[1:],current[1:])):
                middle=sum(p[2] for p in (a,b,c,d))/4
                strata=sin(a[0]*.092+middle*.52+sin(a[1]*.19))
                ledge=strata>.60
                material=LEDGE if ledge else GRANITE
                if middle > 46.+5.1*sin(a[0]*.112) and (j>=len(front_bands)-2 or ledge and sin(a[0]*.19)>.38):
                    material=SNOW
                elif strata<-.91 and sin(a[0]*.087)>.04:
                    material=QUARTZ
                for face in (((a,b,c),(a,c,d)) if (i+j)%2==0 else ((a,b,d),(b,c,d))):
                    rock_face(mesh,material,face)
    return mesh


def sculpture(mesh,x,y):
    """Reliéf strážce se zaoblenými hranami vytesaný ze žulové stojky."""
    def form(z,width,depth,dx=0.,dy=0.):
        points=((-1.,-.37),(-.70,-.83),(0.,-1.),(.70,-.83),
                (1.,-.37),(.84,.72),(0.,1.),(-.84,.72))
        return tuple((x+dx+u*width,y+dy+v*depth,z) for u,v in points)

    def loft(rows,material):
        sections=[form(*row) for row in rows]
        for lower,upper in zip(sections,sections[1:]):
            for i in range(len(lower)):
                j=(i+1)%len(lower)
                rock_face(mesh,material,(lower[i],lower[j],upper[j],upper[i]))
        rock_face(mesh,material,sections[-1])

    loft(((0.,2.21,1.40),(.37,2.24,1.37),(.66,1.85,1.22),(1.0,1.71,1.15)),HEWN)
    loft(((.92,1.43,.97),(1.84,1.26,.94),(3.18,1.27,.87),(4.5,1.42,.97),
          (5.55,1.49,1.02),(6.68,1.74,1.04),(7.13,1.41,.84)),GRANITE)
    loft(((7.03,.82,.71),(7.46,.86,.75),(8.05,.82,.72),(8.57,.85,.77),
          (8.95,.67,.67),(9.63,.40,.48),(9.87,.18,.23)),HEWN)
    loft(((8.13,.91,.77),(8.23,.99,.84),(8.43,.89,.76)),INSET)
    for d in (-1,1):
        mesh.tube(GRANITE,(x+d*1.30,y-.09,6.6),(x+d*1.35,y-.56,5.74),.48,.33,sides=8)
        mesh.tube(HEWN,(x+d*1.35,y-.55,5.77),(x+d*.37,y-1.11,4.99),.34,.27,sides=8)
        mesh.tube(INSET,(x+d*.54,y-.68,7.97),(x+d*.24,y-.79,7.96),.105,.075,sides=5)
        mesh.tube(LEDGE,(x+d*.55,y-.56,7.67),(x+d*.36,y-.83,6.28),.23,.09,sides=7)
    for i in range(-4,5):
        u=i*.147
        mesh.tube(GRANITE if i%2 else HEWN,(x+u,y-.73+abs(u)*.17,7.64-.2*abs(u)),
                  (x+u*.73,y-.93,6.19+.23*abs(i)),.17,.066,sides=6)
    mesh.tube(HEWN,(x,y-.68,7.96),(x,y-.91,7.58),.16,.11,sides=6)
    mesh.tube(INSET,(x,y-1.07,1.13),(x,y-1.07,5.85),.125,.11,sides=6)
    mesh.tube(GOLD,(x-.54,y-1.12,5.48),(x+.54,y-1.12,5.48),.112,.112,sides=6)


def ring_profile(x,z,width,thickness):
    return x*(width+thickness)/8.40,z+(thickness*.74 if z>0. else 0.)


def masonry(mesh, y, width, depth, thickness, *, ornament=False):
    for (x,z),(u,v) in zip(RIM,RIM[1:]):
        if x==u:
            cuts=max(1,int(abs(z-v)/1.32))
        else:
            cuts=1
        for j in range(cuts):
            a,b=(j+.017)/cuts,(j+.983)/cuts
            pairs=[(blend(x,u,t),blend(z,v,t)) for t in (a,b)]
            inner=[ring_profile(*p,width,0.) for p in pairs]
            outer=[ring_profile(*p,width,thickness) for p in pairs]
            front=[(a,y,c) for a,c in (*inner,*reversed(outer))]
            bevel=[(blend(a,b,.12),y-.26,blend(c,d,.12))
                   for (a,_,c),(b,_,d) in zip(front,front[2:]+front[:2])]
            rock_face(mesh,HEWN,tuple(bevel))
            for i in range(4):
                nxt=(i+1)%4
                p,q=front[i],front[nxt]
                rock_face(mesh,EDGE,(p,q,bevel[nxt],bevel[i]))
                rock_face(mesh,INSET,(q,p,(p[0],y+depth,p[2]),(q[0],y+depth,q[2])))
            if ornament and v>0. and z>0.:
                p,q=(tuple(blend(inner[i][n],outer[i][n],.47) for n in (0,1)) for i in (0,1))
                mesh.tube(GOLD,(p[0],y-.285,p[1]),(q[0],y-.285,q[1]),.058,sides=5)


def tunnel(mesh):
    # Temnější zalomení zůstává vidět z návsi, dlažba vede pod čtyřmi klenbami.
    sections=((-1.0,0.,1.04),(3.6,0.,.99),(8.,0.,.93),(13.,.34,.90),(18.8,1.65,.85),(23.,3.45,.82))
    rings=[tuple((shift+x*scale,y,z*scale) for x,z in RIM) for y,shift,scale in sections]
    for n,(front,back) in enumerate(zip(rings,rings[1:])):
        for a,b,c,d in zip(front,front[1:],back,back[1:]):
            rock_face(mesh,INSET if n==0 else SHADOW,(b,a,c,d))
        if n>1:
            p,q=back[0],back[-1]
            rock_face(mesh,ASH,(front[-1],q,p,front[0]))
    last=rings[-1]
    for a,b in zip(last,last[1:]):
        # Líc skalního ohybu míří dovnitř tunelu. Za průjezdem nepokračuje nebe.
        rock_face(mesh,DEPTH,(b,a,(a[0],a[1],0.),(b[0],b[1],0.)))


def entrance(outside):
    mesh=Mesh()
    masonry(mesh,-2.62,8.40,1.65,1.86,ornament=True)
    masonry(mesh,-.91,8.15,1.12,.71)
    if outside:
        tunnel(mesh)
        for x in (-12.35,12.35):
            sculpture(mesh,x,-2.36)
        for y in (3.9,8.6,13.2):
            masonry(mesh,y,7.75-.075*y,.77,.50,ornament=y<5.)
        for y,offset in ((2.5,7.46),(7.3,6.95),(12.45,6.38)):
            for x in (-offset,offset):
                mesh.tube(IRON,(x,y+.32,3.54),(x,y-.20,4.24),.108,sides=6)
                mesh.tube(GOLD,(x,y-.24,4.16),(x,y-.24,4.48),.218,.174,sides=7)
                mesh.tube(COAL,(x,y-.24,4.44),(x-.08,y-.27,5.00),.158,.02,sides=7)
    for d in (-1,1):
        for r,y in ((1.38,-2.95),(.84,-2.98)):
            mesh.tube(BRASS,(d*r,y,15.46-r*.41),(0.,y,15.46+r*.67),.081,sides=5)
    return mesh

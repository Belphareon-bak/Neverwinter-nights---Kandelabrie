"""Vlastní architektura a vybavení zvedáků, pracovišť, síní a vesnice."""

from dataclasses import dataclass
from math import cos, sin, tau
import random

from art import Mesh
from collision import rectangle, walkmesh
from geometry import BRONZE, CINDERS, CUT, EMBER, FLOOR, FOAM, IRON, LEAVES, ORE, RED, ROUGH, SNOW, STONE, STONE_DARK, WATER, WOOD


@dataclass(frozen=True)
class Prototype:
    model: Mesh
    bounds: tuple = ()
    lights: tuple = ()


def frame(m,y,opening,lower,rise,thick,depth,trim=False):
    contour=[(-opening,0),(-opening,lower),(-opening*.78,lower+rise*.45),
             (-opening*.40,lower+rise*.78),(0,lower+rise),
             (opening*.40,lower+rise*.78),(opening*.78,lower+rise*.45),(opening,lower),(opening,0)]
    for i,((x,z),(u,v)) in enumerate(zip(contour,contour[1:])):
        a,b=((xx*(1.+thick/opening),zz+(thick*.58 if zz>=lower else 0.)) for xx,zz in ((x,z),(u,v)))
        f=(x,y,z),(u,y,v),(b[0],y,b[1]),(a[0],y,a[1])
        m.polygon(CUT if i%2 else STONE,f)
        m.polygon(CUT,tuple((px,py+depth,pz) for px,py,pz in f[::-1]))
        for pair in ((f[0],f[1]),(f[2],f[3])):
            p,q=pair
            m.polygon(STONE,(p,q,(q[0],q[1]+depth,q[2]),(p[0],p[1]+depth,p[2])))
        if trim:
            p=(.77*x+.23*a[0],y-.026,.77*z+.23*a[1]+.075)
            q=(.77*u+.23*b[0],y-.026,.77*v+.23*b[1]+.075)
            m.tube(BRONZE,p,q,.065,sides=4)


def rune(m,x,y,z,size):
    for a,b in (((-1.,-.3),(0.,.9)),((0.,.9),(1.,-.3)),((-.55,-.20),(0.,.4)),((0.,.4),(.55,-.20)),
                ((-.69,-.55),(.69,-.55))):
        m.tube(BRONZE,(x+a[0]*size,y,z+a[1]*size),(x+b[0]*size,y,z+b[1]*size),size*.044,sides=4)


def dwarf(m,x,y,size):
    def box(mat,dx,dy,z,w,d,h):
        m.box(mat,x+dx*size,y+dy*size,z*size,w*size,d*size,h*size,tile_uv=.34)
    def tube(mat,a,b,ra,rb=None,sides=9):
        m.tube(mat,(x+a[0]*size,y+a[1]*size,a[2]*size),(x+b[0]*size,y+b[1]*size,b[2]*size),
               ra*size,None if rb is None else rb*size,sides=sides)
    box(CUT,0,0,-.045,2.4,1.75,.31)
    for d in (-1,1):
        box(STONE_DARK,d*.37,-.081,.26,.61,1.01,.31)
        box(STONE,d*.37,.02,.57,.60,.83,1.15)
    tube(STONE_DARK,(0,0,1.43),(0,0,3.37),.92,1.07)
    box(BRONZE,0,-.73,1.86,1.54,.20,.13)
    tube(CUT,(0,0,3.24),(0,-.01,4.23),.57,.47)
    tube(STONE_DARK,(0,0,3.94),(0,0,4.54),.65,.24,sides=8)
    box(BRONZE,0,-.47,3.89,1.09,.21,.10)
    box(CUT,0,-.55,3.51,.21,.24,.31)
    for d in (-1,1):
        box(STONE_DARK,d*.28,-.515,3.71,.19,.09,.078)
        tube(STONE,(d*.64,.03,3.20),(d*1.03,-.21,2.70),.38,.29)
        tube(CUT,(d*1.03,-.20,2.70),(d*.21,-.85,2.45),.285,.23)
        box(CUT,d*.19,-.84,2.37,.27,.39,.33)
    for i in range(-3,4):
        d=i*.117
        tube(STONE_DARK if i%2 else STONE,(d,-.49,3.57),(d*.75,-.66,2.79+abs(i)*.08),
             .123,.068,sides=5)
    tube(IRON,(0,-.91,.54),(0,-.91,2.98),.10,.10,sides=8)
    box(CUT,0,-.91,2.96,1.09,.29,.45)
    box(BRONZE,0,-1.092,3.14,.47,.06,.10)


def portal(outside):
    m=Mesh()
    cap=15.0 if outside else 10.1
    for x in (-15.3,15.3):
        m.box(STONE_DARK,x,1.8,0,9.3,6.1,cap,tile_uv=.28)
        for h,w in ((.05,9.7),(1.2,9.5),(cap-.62,9.8)):
            m.box(CUT,x,1.65,h,w,6.4,.53,tile_uv=.26)
        for d in (-1,1):
            m.box(STONE,x+d*3.1,-1.44,.55,.91,.7,cap-.76,tile_uv=.37)
            m.tube(BRONZE,(x+d*3.05,-1.86,2.1),(x+d*3.05,-1.86,cap-.75),.072,sides=4)
        if outside:
            dwarf(m,x,-2.62,3.04)
            m.box(RED,x+(-4.11 if x<0 else 4.11),-1.60,6.8,1.3,.16,4.7,tile_uv=.29)
            rune(m,x+(-4.11 if x<0 else 4.11),-1.71,9.4,.38)
    for y,o,s,r,t in ((-3.1,9.45,7.8,9.05,2.47),(-1.45,9.18,7.57,8.65,1.22),(1.4,8.98,7.32,8.35,1.14),
                       (4.8,8.85,7.1,8.1,.94)):
        if outside or y<=1.4:
            frame(m,y,o,s,r,t,1.14,True)
    if outside:
        # Otevřený portál ukazuje klenutou chodbu uvnitř masivu.
        frame(m,7.9,8.22,6.9,7.75,1.35,1.10,True)
        frame(m,10.,7.65,6.75,7.1,1.22,.95,True)
        m.box(STONE_DARK,0.,12.5,-2.,22.,1.4,19.6,tile_uv=.28)
        m.box(STONE_DARK,0.,9.1,15.2,22.,7.6,4.2,tile_uv=.26)
        for x in (-9.3,9.3):
            m.box(STONE_DARK,x,7.85,-.35,2.45,9.4,15.8,tile_uv=.28)
        for x in (-6.6,6.6):
            m.tube(BRONZE,(x,8.2,1.8),(x,8.2,4.9),.17,.08,sides=8)
            m.tube(EMBER,(x,8.2,4.9),(x,8.2,5.55),.32,.08,sides=8)
    m.box(STONE_DARK,0.,.83,18.05,8.7,2.9,1.38,tile_uv=.3)
    m.box(CUT,0.,-.43,17.86,7.2,.48,2.19,tile_uv=.29)
    rune(m,0.,-.694,18.89,1.61)
    lights=((-8.5,-4.0,3.8,13.,1.,.69,.34),(8.5,-4.,3.8,13.,1.,.69,.34),
            (-8.2,3.5,4.8,12.,1.,.62,.31),(8.2,3.5,4.8,12.,1.,.62,.31),
            (-6.6,8.2,5.1,8.,1.,.62,.23),(6.6,8.2,5.1,8.,1.,.62,.23))
    return Prototype(m,tuple(rectangle(x,1.3,9.26,6.1) for x in (-15.3,15.3)),lights)


def ridge(seed):
    rng=random.Random(seed)
    mesh=Mesh()
    for i in range(10):
        x,y,h=rng.uniform(-12.,12.),rng.uniform(-4.3,4.3),rng.uniform(16.,32.)
        w=rng.uniform(3.1,8.3)
        lean=rng.uniform(-3.,3.)
        rgba=STONE if i%2 else STONE_DARK
        mesh.tube(rgba,(x,y,-1.35),(x+lean*.42,y+.7,h*.59),w,w*.66,sides=6)
        mesh.tube(rgba,(x+lean*.42,y+.7,h*.588),(x+lean,y+2.,h),w*.66,w*.14,sides=6)
        if i%3!=1:
            mesh.tube(SNOW,(x+lean*.75,y+1.35,h*.82),(x+lean,y+2.,h+.19),w*.37,w*.13,sides=6)
    return Prototype(mesh,(rectangle(0,0,30.,8.75),))


def cottage(smith=False):
    m=Mesh()
    m.box(CUT,0,0,0,8.6,6.8,.91,tile_uv=.35)
    m.box(STONE if smith else WOOD,0,0,.91,8.25,6.37,2.46,tile_uv=.35)
    columns=[(-4.37,3.27),(0,5.64),(4.37,3.27)]
    for (x,z),(u,v) in zip(columns,columns[1:]):
        m.polygon(STONE_DARK,((x,-3.62,z),(u,-3.62,v),(u,3.62,v),(x,3.62,z)))
        m.polygon(SNOW,((x*.97,-3.53,z+.021),(u,-3.53,v+.07),(u,3.54,v+.07),(x*.97,3.54,z+.021)))
    for y in (-3.19,3.19):
        m.polygon(WOOD,[(-4.13,y,3.31),(4.13,y,3.31),(0,y,5.61)])
        m.polygon(WOOD,[(0,y,5.61),(4.13,y,3.31),(-4.13,y,3.31)])
        for x in (-3.95,-1.48,1.48,3.95):
            m.box(STONE_DARK,x,y,.81,.21,.23,2.58,tile_uv=.35)
    for x in (-2.67,2.67):
        m.box(WOOD,x,-3.21,1.69,1.33,.16,.89,tile_uv=.37)
        m.box(EMBER,x,-3.305,1.79,1.07,.05,.67,tile_uv=.31)
        for p in (-.18,.18):
            m.box(IRON,x+p,-3.36,1.77,.061,.07,.71)
    m.box(STONE_DARK,0,-3.26,.80,1.55,.23,2.18,tile_uv=.42)
    m.box(WOOD,0,-3.41,.84,1.23,.12,2.03,tile_uv=.51)
    m.box(CUT,0,-3.38,2.89,1.79,.37,.31,tile_uv=.37)
    m.box(STONE,2.74,1.73,4.01,1.17,1.1,2.13,tile_uv=.40)
    m.box(CUT,2.74,1.73,6.02,1.38,1.24,.17,tile_uv=.30)
    m.box(CUT,0,-3.66,-.02,2.27,.90,.38,tile_uv=.35)
    return Prototype(m,(rectangle(0,0,8.60,6.75),),())


def pine():
    m=Mesh()
    m.tube(WOOD,(0,0,-.05),(0,0,5.2),.26,.07,sides=7)
    for i in range(4):
        z=1.55+i*1.1
        r=2.2-.44*i
        m.tube(LEAVES,(0,0,z),(0,0,z+2.35),r,.05,sides=9)
        if i%2==0:
            m.tube(SNOW,(0,0,z+.84),(0,0,z+2.37),r*.64,.06,sides=9)
    return Prototype(m,(rectangle(0,0,.68,.68),))


def brazier(floor=True):
    m=Mesh()
    if floor:
        m.box(CUT,0,0,-.04,1.01,1.01,.34,tile_uv=.46)
        m.tube(STONE,(0,0,.3),(0,0,1.2),.31,.24,sides=8)
    else:
        m.box(IRON,0,.19,.51,.51,.44,.60,tile_uv=.45)
    m.tube(IRON,(0,0,1.08),(0,0,1.52),.24,.65,sides=11)
    m.tube(EMBER,(0,0,1.52),(0,0,1.65),.49,.43,sides=11)
    for i in range(7):
        a=tau*i/7
        x,y=.34*cos(a),.34*sin(a)
        m.tube(EMBER,(x,y,1.60),(x*.7+.09,y*.73,2.12+(.13*(i%3))),.13,.027,sides=5)
    return Prototype(m,(rectangle(0,0,1.,1.),) if floor else (),
                     ((0,0,1.96,10.5,1.0,.62,.27),))


def table(long=False):
    m=Mesh()
    w=3.55 if long else 2.13
    for x in (-w*.4,w*.4):
        for y in (-.51,.51):
            m.box(WOOD,x,y,-.04,.21,.20,.88,tile_uv=.48)
    m.box(WOOD,0,0,.81,w,1.47,.16,tile_uv=.52)
    for z in (.08,.11):
        m.box(IRON,0,-.739,.8+z,w,.034,.027)
    return m, w


def book(m,x,y,z,open=True):
    m.box(RED,x,y,z,.49,.35,.056,tile_uv=.57)
    m.box(SNOW,x,y,z+.055,.45,.32,.052,tile_uv=.51)
    if open:
        for u in (-.115,.115):
            for v in (-.09,-.045,0,.045,.09):
                m.box(IRON,x+u,y+v,z+.109,.151,.009,.006)


def workstation(kind):
    m,w=table(kind in ("feast","market"))
    if kind=="scribe":
        book(m,.09,-.12,.969)
        m.box(IRON,.62,-.09,.98,.18,.18,.11)
        m.tube(SNOW,(.62,-.10,1.04),(.79,-.08,1.42),.038,.017,sides=5)
    elif kind=="tools":
        for i in range(4):
            x=-.71+i*.43
            m.tube(WOOD,(x,-.44,1.02),(x+.2,.27,1.02),.066,sides=5)
            m.box(IRON,x+.23,.27,1.04,.30,.15,.13,tile_uv=.47)
    elif kind in ("feast","market"):
        for i in range(5):
            x=(i-2)*.56
            m.disc(CUT,(x,.19,.98),(x,.19,1.065),.16 if kind=="feast" else .19,sides=8)
            if kind=="market":
                m.box(RED if i%2 else BRONZE,x,-.18,.98,.43,.32,.24,tile_uv=.58)
    elif kind=="sort":
        for x,mat in ((-.58,STONE_DARK),(0.,BRONZE),(.58,ORE)):
            m.box(IRON,x,.025,.97,.54,.67,.085)
            for i in range(3):
                m.tube(mat,(x+(i-1)*.144,.09-.09*i,1.05),(x+(i-1)*.11,.04,1.21),.09,.04,sides=5)
    return Prototype(m,(rectangle(0,0,w,1.47),))


def rack(archive):
    m=Mesh()
    for x in (-1.20,1.20):
        m.box(WOOD,x,0.,0,.18,.68,2.35,tile_uv=.45)
    for i in range(4):
        z=.12+i*.72
        m.box(WOOD,0,0,z,2.50,.66,.13,tile_uv=.42)
        if i==3:
            continue
        for j in range(7 if archive else 4):
            x=-.95+j*(.30 if archive else .62)
            if archive:
                m.box((RED,STONE_DARK,BRONZE,IRON)[(i+j)%4],x,-.05,z+.13,.16,.38,.35+(j%3)*.10,tile_uv=.61)
            else:
                m.box(WOOD,x,.03,z+.13,.49,.48,.41,tile_uv=.54)
    return Prototype(m,(rectangle(0,0,2.50,.69),))


def crate():
    m=Mesh()
    for x,y,z,d in ((0,0,0,1.1),(.72,.19,0,.67),(-.21,.11,.73,.60)):
        m.box(WOOD,x,y,z,d,d*.88,d*.67,tile_uv=.69)
        for s in (-.42,.42):
            m.box(IRON,x+s*d,y,z+.014,.078,d*.90,d*.68,tile_uv=.49)
    return Prototype(m,(rectangle(.29,.01,1.81,1.03),))


def bed(royal=False):
    m=Mesh()
    w=1.82 if royal else 1.16
    for x in (-w*.46,w*.46):
        for y in (-1.18,1.18):
            m.box(WOOD,x,y,0,.14,.16,1.0 if royal else .51,tile_uv=.46)
    m.box(WOOD,0,0,.31,w,2.68,.22,tile_uv=.46)
    m.box(SNOW,0,0,.53,w-.15,2.46,.21,tile_uv=.42)
    m.box(RED if royal else STONE_DARK,0,-.23,.74,w-.17,1.88,.078,tile_uv=.53)
    m.box(SNOW,0,.89,.73,w*.64,.38,.135,tile_uv=.54)
    return Prototype(m,(rectangle(0,0,w,2.68),))


def seat(throne=False):
    m=Mesh()
    if not throne:
        for x in (-.86,.86):
            m.box(CUT,x,0,.01,.23,.49,.42,tile_uv=.46)
        m.box(WOOD,0,0,.39,2.24,.60,.13,tile_uv=.42)
        return Prototype(m,(rectangle(0,0,2.24,.63),))
    m.box(CUT,0,0,-.012,4.2,3.72,.38,tile_uv=.33)
    m.box(STONE,0,.38,.366,3.19,2.85,.40,tile_uv=.39)
    m.box(WOOD,0,.39,.766,1.74,1.28,.49,tile_uv=.48)
    m.box(RED,0,.35,1.254,1.67,1.19,.18,tile_uv=.54)
    m.box(STONE_DARK,0,.97,.81,2.13,.37,2.38,tile_uv=.49)
    m.box(RED,0,.77,1.4,1.54,.12,1.51,tile_uv=.68)
    rune(m,0,.704,2.62,.38)
    for x in (-1.03,1.03):
        m.box(BRONZE,x,.36,1.53,.21,1.38,.17,tile_uv=.53)
        m.box(CUT,x,-.11,.72,.26,.38,.85,tile_uv=.40)
    return Prototype(m,(rectangle(0,0,4.20,3.72),))


def altar():
    m=Mesh()
    m.box(CUT,0,0,0,3.04,2.35,.27,tile_uv=.38)
    m.box(STONE_DARK,0,.06,.26,2.29,1.54,.88,tile_uv=.38)
    m.box(CUT,0,.06,1.13,2.73,1.84,.22,tile_uv=.36)
    rune(m,0,-.731,.81,.39)
    for x in (-.81,.81):
        m.tube(BRONZE,(x,0,1.35),(x,0,1.62),.13,.065,sides=7)
        m.tube(EMBER,(x,0,1.62),(x+.035,.02,1.78),.065,.017,sides=5)
    return Prototype(m,(rectangle(0,0,3.04,2.35),),((0.,0.,1.8,9.,1.,.60,.31),))


def forge():
    m=Mesh()
    m.box(STONE_DARK,0,.55,-.03,3.85,2.8,.76,tile_uv=.34)
    for x in (-1.44,1.44):
        m.box(STONE,x,1.14,.72,.99,1.86,2.14,tile_uv=.36)
    m.box(STONE_DARK,0,1.42,2.65,3.85,2.09,.71,tile_uv=.32)
    m.box(IRON,0,1.47,3.26,1.45,1.20,1.23,tile_uv=.45)
    m.box(EMBER,0,.13,.725,2.1,1.61,.14,tile_uv=.39)
    for i in range(5):
        x=(i-2)*.38
        m.tube(EMBER,(x,-.01,.86),(x+.08,.28,1.59+(i%2)*.25),.207,.021,sides=6)
    return Prototype(m,(rectangle(0,.66,3.85,2.83),),((0.,-.35,1.5,14.,1.,.44,.14),))


def anvil():
    m=Mesh()
    m.tube(WOOD,(0,0,-.02),(0,0,.83),.54,.42,sides=9)
    m.box(IRON,0,0,.80,.69,.45,.43,tile_uv=.43)
    m.box(IRON,-.10,0,1.17,1.26,.58,.20,tile_uv=.36)
    m.tube(IRON,(.53,0,1.28),(1.01,0,1.25),.26,.075,sides=6)
    return Prototype(m,(rectangle(.04,0,1.58,1.),))


def basin():
    m=Mesh()
    m.box(CUT,0,0,0,2.47,1.72,.78,tile_uv=.44)
    m.box(WATER,0,0,.792,2.09,1.38,.019,tile_uv=.42)
    for x in (-1.14,1.14):
        m.box(CUT,x,0,.65,.19,1.7,.26,tile_uv=.44)
    for y in (-.74,.74):
        m.box(CUT,0,y,.65,2.45,.19,.26,tile_uv=.44)
    return Prototype(m,(rectangle(0,0,2.47,1.72),))


def pitcart():
    m=Mesh()
    for x in (-.63,.63):
        for y in (-.74,.74):
            m.disc(IRON,(x,y-.08,.37),(x,y+.08,.37),.32,sides=10)
    m.box(WOOD,0,0,.51,1.83,1.43,.28,tile_uv=.5)
    for x in (-.83,.83):
        m.box(IRON,x,0,.74,.15,1.39,.69,tile_uv=.49)
    for y in (-.64,.64):
        m.box(IRON,0,y,.74,1.55,.15,.69,tile_uv=.49)
    for x in (-.45,.09,.43):
        m.tube(ORE,(x,.04,.81),(x-.04,.04,1.28),.25,.12,sides=6)
    return Prototype(m,(rectangle(0,0,1.83,1.47),))


def vein(mat=ORE):
    m=Mesh()
    rng=random.Random(471)
    m.tube(ROUGH,(0,0,-.04),(.12,0,.46),.75,.46,sides=7)
    for _ in range(9):
        x,y=rng.uniform(-.51,.51),rng.uniform(-.33,.33)
        col=rng.uniform(.36,1.06)
        r=rng.uniform(.067,.17)
        b=x+rng.uniform(-.16,.19),y+rng.uniform(-.13,.13),col
        m.tube(mat,(x,y,.18),b,r,r*.44,sides=5)
        m.tube(mat,b,(b[0]+.03,b[1]+.024,col+.26),r*.44,.027,sides=5)
    return Prototype(m,(rectangle(.08,0,1.32,1.05),))


def control():
    m=Mesh()
    m.box(CUT,0,0,-.03,.82,.71,.24,tile_uv=.54)
    m.box(IRON,0,0,.19,.55,.52,1.01,tile_uv=.45)
    m.box(BRONZE,0,0,1.17,.71,.71,.18,tile_uv=.51)
    m.tube(IRON,(0,0,1.35),(.22,.03,1.81),.083,.062,sides=6)
    m.tube(BRONZE,(.22,-.16,1.83),(.22,.19,1.83),.114,sides=8)
    return Prototype(m,(rectangle(0,0,.73,.69),))


def grille(width=5.94):
    m=Mesh()
    for i in range(11):
        x=width*(i/10-.5)
        m.box(IRON,x,0,.012,.122,.16,3.47,tile_uv=.53)
    for z in (.29,1.39,3.21):
        m.box(IRON,0,0,z,width+.18,.24,.135,tile_uv=.42)
    for x in (-width*.505,width*.505):
        m.box(BRONZE,x,0.,0,.17,.35,3.52,tile_uv=.45)
    return Prototype(m,(rectangle(0,0,width+.30,.34),))


def rails_cage(width):
    m=Mesh()
    w,d=width/2,3.9
    m.box(WOOD,0,0,-.24,width,2*d,.22,tile_uv=.43)
    for x in (-w+.15,w-.15):
        for y in (-d+.19,d-.19):
            m.box(IRON,x,y,-.02,.23,.24,4.1,tile_uv=.44)
            m.tube(IRON,(x,y,4.00),(0,0,5.0),.064,sides=5)
            m.box(BRONZE,x,y,3.58,.26,.27,.22,tile_uv=.46)
    for y in (-d+.14,d-.14):
        for z in (.48,1.05,3.8):
            m.box(IRON,0,y,z,width,.15,.19,tile_uv=.43)
    m.tube(IRON,(0,0,4.88),(0,0,12.0),.09,sides=7)
    return Prototype(m)


def cage_room():
    m=Mesh()
    for x in (-3.92,3.92):
        for y in (-3.91,3.91):
            m.box(IRON,x,y,0,.29,.28,3.84,tile_uv=.42)
    for x in (-3.88,3.88):
        for z in (.31,1.03,3.52):
            m.box(IRON,x,0,z,.21,7.82,.15,tile_uv=.43)
    for y in (-3.87,3.87):
        for z in (.31,1.03,3.52):
            m.box(IRON,0,y,z,7.78,.22,.15,tile_uv=.43)
    for x in (-3.25,3.25):
        m.box(WOOD,x,0,3.59,.49,7.9,.26,tile_uv=.43)
    return Prototype(m,(),((.2,.35,2.5,10.,1.,.83,.54),))


def brake_frame():
    m=Mesh()
    for x in (-3.14,3.14):
        m.box(CUT,x,0,-.04,.74,1.01,4.16,tile_uv=.35)
        m.box(IRON,x,-.51,1.32,.42,.25,2.47,tile_uv=.37)
    m.box(BRONZE,0,0,3.91,6.70,.96,.46,tile_uv=.34)
    return Prototype(m,tuple(rectangle(x,0.,.78,1.05) for x in (-3.14,3.14)))


def wheel():
    m=Mesh()
    segments=[(1.70*cos(i*tau/12),1.70*sin(i*tau/12)) for i in range(12)]
    for x in (-.59,.59):
        m.disc(IRON,(x-.09,0,0),(x+.09,0,0),.36,sides=10)
        for i,((y,z),(next_y,next_z)) in enumerate(zip(segments,segments[1:]+segments[:1])):
            m.tube(WOOD,(x,y,z),(x,next_y,next_z),.135,sides=5)
            if i%2==0:
                m.tube(WOOD,(x,0,0),(x,y,z),.10,sides=5)
    for y,z in segments:
        m.tube(IRON,(-.81,y,z),(.81,y,z),.08,sides=6)
        m.tube(WOOD,(-.72,y*.94,z*.94),(.72,y*.94,z*.94),.17,sides=4)
    m.tube(IRON,(-1.44,0,0),(1.44,0,0),.21,sides=10)
    return Prototype(m)


def drum():
    m=Mesh()
    m.box(CUT,0,0,-.03,2.64,1.63,.54,tile_uv=.37)
    m.disc(IRON,(-.95,0,1.23),(.95,0,1.23),.57,sides=14)
    for i in range(9):
        x=(i-4)*.174
        m.disc(BRONZE,(x,0,1.23),(x+.044,0,1.23),.585,sides=14)
    for x in (-.99,.99):
        m.box(WOOD,x,0,.49,.51,.97,1.50,tile_uv=.41)
    return Prototype(m,(rectangle(0,0,2.68,1.64),))


def channel(points,wet=False,start=0,total=None):
    m=Mesh()
    total=len(points)-1 if total is None else total
    for i,((x,y),(u,v)) in enumerate(zip(points,points[1:])):
        step=start+i
        z,zz=2.34-.82*step/total,2.34-.82*(step+1)/total
        if wet:
            m.trace(WATER,(x,y,z+.093),(u,v,zz+.093),.48)
            m.trace(FOAM,(x,y,z+.096),(u,v,zz+.096),.046)
            if step==total-1:
                m.tube(FOAM,(u,v,zz),(u+.17,v-.33,.26),.226,.17,sides=6)
            continue
        m.trace(WOOD,(x,y,z),(u,v,zz),.77)
        norm=((v-y)/((u-x)**2+(v-y)**2)**.5,(x-u)/((u-x)**2+(v-y)**2)**.5)
        for d in (-.37,.37):
            m.tube(IRON,(x+d*norm[0],y+d*norm[1],z+.10),(u+d*norm[0],v+d*norm[1],zz+.10),.087,sides=4)
        if i%2==0:
            m.box(CUT,x,y,0,.49,.54,.48,tile_uv=.49)
            m.box(WOOD,x,y,.46,.23,.26,z-.44,tile_uv=.45)
    return Prototype(m)


def waterfall():
    m=Mesh()
    for i in range(5):
        x=(i-2)*.41
        m.tube(WATER,(x,1.45,17.0+(i%2)),(x,-.57,.04),.19,.53,sides=6)
        m.tube(FOAM,(x+.125,1.45,16.3),(x+.2,-.68,.82),.076,.22,sides=5)
    return Prototype(m)


def trim_wall(material):
    m=Mesh()
    m.box(material,0,0,.016,2.17,.31,3.15,tile_uv=.37)
    for x in (-.7,.7):
        m.box(CUT,x,-.19,0,.21,.21,3.18,tile_uv=.45)
    return Prototype(m,(rectangle(0,0,2.17,.35),))


def shaft_support():
    m=Mesh()
    for x in (-1.83,1.83):
        m.box(WOOD,x,0,-.03,.35,.49,3.0,tile_uv=.43)
    m.box(WOOD,0,0,2.81,4.11,.54,.36,tile_uv=.43)
    return Prototype(m,tuple(rectangle(x,0,.35,.49) for x in (-1.83,1.83)))


def roster():
    pier=Mesh()
    pier.box(CUT,0,0,-.05,2.42,2.42,.63,tile_uv=.31)
    pier.box(STONE,0,0,.58,1.84,1.84,11.43,tile_uv=.28)
    pier.box(CUT,0,0,11.9,2.44,2.44,.44,tile_uv=.28)
    rib=Mesh()
    frame(rib,0,12.0,9.7,5.25,.65,.58,True)
    return {
        "er_portal":portal(True),"er_introarch":portal(False),"er_pier":Prototype(pier,(rectangle(0,0,2.42,2.42),)),
        "er_rib":Prototype(rib),"er_ridge_a":ridge(45),"er_ridge_b":ridge(201),"er_fall":waterfall(),
        "er_home":cottage(),"er_smithhome":cottage(True),"er_pine":pine(),"er_light":brazier(),
        "er_walllamp":brazier(False),"er_register":workstation("scribe"),"er_tools":workstation("tools"),
        "er_feast":workstation("feast"),"er_market":workstation("market"),"er_sort":workstation("sort"),
        "er_archive":rack(True),"er_stores":rack(False),"er_crate":crate(),"er_bunk":bed(),
        "er_royalbed":bed(True),"er_bench":seat(),"er_throne":seat(True),"er_altar":altar(),"er_forge":forge(),
        "er_anvil":anvil(),"er_basin":basin(),"er_cart":pitcart(),"er_mithril":vein(),
        "er_gold":vein(BRONZE),"er_iron":vein(IRON),
        "er_control":control(),"er_gate":grille(),"er_shgate":grille(4.0),"er_a_cage":rails_cage(7.7),
        "er_b_cage":rails_cage(6.6),"er_inside":cage_room(),"er_brake":brake_frame(),
        "er_wheel":wheel(),"er_drum":drum(),"er_panel":trim_wall(STONE),"er_support":shaft_support(),
    }


def light_node(model,index,x,y,z,radius,red,green,blue):
    return f"""node light {model}_l{index}
  parent {model}
  position {x} {y} {z}
  orientation 0 0 1 0
  color {red} {green} {blue}
  radius {radius}
  multiplier 0.88
  ambientOnly 0
  ndynamictype 1
  affectDynamic 1
  shadow 0
  lightpriority 4
  lensflares 0
  fadingLight 1
endnode
""".encode("ascii")


def assets(game,models):
    raw=game.read("placeables","2da").decode("latin-1").rstrip()
    start=int(raw.splitlines()[-1].split()[0])+1
    entries,appearances,rows={},{},[]
    for n,(model,part) in enumerate(models.items(),start):
        appearances[model]=n
        rows.append(f"{n} {model} 8932 {model} **** **** **** **** 0 1 0 **** **** 1")
        nodes=b"".join(light_node(model,i,*node) for i,node in enumerate(part.lights))
        entries[model+".mdl"]=part.model.mdl(model).replace(b"endmodelgeom",nodes+b"endmodelgeom")
        if part.bounds:
            entries[model+".pwk"]=walkmesh(model,list(part.bounds))
    entries["placeables.2da"]=(raw+"\r\n"+"\r\n".join(rows)+"\r\n").encode("latin-1")
    return entries,appearances

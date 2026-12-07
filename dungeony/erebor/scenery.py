"""Vlastní architektura a vybavení zvedáků, pracovišť, síní a vesnice."""

from dataclasses import dataclass
from math import cos, sin, tau
import random

from art import Material, Mesh
from collision import rectangle, walkmesh
from entrance import entrance
from erebor_plan import SHAFT_INTERVAL
from geometry import BRONZE, CINDERS, CUT, EMBER, FLOOR, FOAM, IRON, LEAVES, LINEN, ORE, RED, ROUGH, SNOW, STONE, STONE_DARK, WATER, WOOD
from materials import mapped_model
from stonework import chain, chamfer, rivet, section, turn


@dataclass(frozen=True)
class Prototype:
    model: Mesh
    bounds: tuple = ()
    lights: tuple = ()


LAMP_GLASS = Material((.95,.90,.77),"er_lamp_glass",(.16,.095,.043),alpha=.32)
WICK = Material((1.,.97,.78),"er_lamp_glass",(.95,.65,.27))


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


def portal(outside):
    lights=((-7.8,-3.3,3.8,12.,1.,.72,.38),(7.8,-3.3,3.8,12.,1.,.72,.38))
    if outside:
        lights+=tuple((side*x,y,4.78,10.,1.,.64,.32)
                      for x,y in ((7.46,2.5),(6.95,7.3),(6.38,12.45)) for side in (-1,1))
    else:
        lights+=((0.,2.55,5.1,13.,.58,.71,1.),)
    return Prototype(entrance(outside),tuple(rectangle(x,-1.,3.8,4.4) for x in (-12.35,12.35)),lights)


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
        chamfer(m,CUT,0,0,-.03,1.28,1.28,.19,.075)
        chamfer(m,STONE,0,0,.14,1.04,1.04,.54,.07)
        chamfer(m,CUT,0,0,.65,1.26,1.26,.17,.065)
    else:
        m.tube(IRON,(0,0,-.02),(0,0,.85),.084,.055,sides=10)
        for i in range(3):
            a=tau*i/3
            m.tube(IRON,(0,0,.24),(.22*cos(a),.22*sin(a),.02),.046,sides=6)
    scale=1. if floor else .47
    turn(m,IRON,0.,0.,[(.80+z,scale*r) for z,r in ((0,.17),(.07,.22),(.14,.41),(.31,.60),
                                                   (.39,.64),(.42,.60),(.33,.555),(.17,.31))],22)
    turn(m,BRONZE,0.,0.,((1.17,.640*scale),(1.205,.654*scale),(1.23,.613*scale)),22)
    m.disc(CINDERS,(0,0,1.055),(0,0,1.075),.40*scale,sides=18)
    for angle in range(12):
        a=tau*angle/12
        x,y=cos(a),sin(a)
        rivet(m,BRONZE,(x*.615*scale,y*.615*scale,1.153),(x,y,0),radius=.036*scale)
    for i in range(3):
        m.tube(CINDERS,(-.27*scale,(i-1)*.14*scale,1.10),(.29*scale,(i-1)*.105*scale,1.136),
               .056*scale,sides=6)
    return Prototype(m,(rectangle(0,0,1.28,1.28),) if floor else (rectangle(0,0,.46,.46),),
                     ((0,0,1.59,10.8 if floor else 6.7,1.0,.60,.32),))


def table(long=False):
    m=Mesh()
    w=3.55 if long else 2.13
    for x in (-w*.4,w*.4):
        for y in (-.51,.51):
            chamfer(m,WOOD,x,y,-.04,.195,.20,.88,.034,uv=.52)
    for y in (-.40,.40):
        chamfer(m,WOOD,0,y,.70,w-.27,.16,.16,.025)
    for j in range(4):
        chamfer(m,WOOD,0,(-1.5+j)*.363,.82+(.004 if j%2 else 0),w,.361,.153,.022,uv=.63)
    for x in (-w*.42,w*.42):
        for y in (-.73,.73):
            chamfer(m,IRON,x,y,.83,.16,.045,.128,.018)
            rivet(m,BRONZE,(x,y+(.026 if y>0 else -.026),.907),(0,1 if y>0 else -1,0),.026)
    return m, w


def book(m,x,y,z,open=True):
    chamfer(m,RED,x,y,z,.49,.35,.046,.017,uv=.66)
    chamfer(m,LINEN,x,y,z+.043,.45,.32,.044,.014,uv=.69)
    if open:
        for side in (-1,1):
            m.polygon(LINEN,((x,y-.163,z+.078),(x+side*.238,y-.163,z+.104),
                             (x+side*.238,y+.163,z+.104),(x,y+.163,z+.078))[::side])
        for u in (-.115,.115):
            for v in (-.09,-.045,0,.045,.09):
                m.box(IRON,x+u,y+v,z+.105,.141,.005,.004)


def lantern(mesh, x, y, z, size=1.):
    def profile(rows):
        return [(z+h*size,r*size) for h,r in rows]
    turn(mesh,BRONZE,x,y,profile(((0,.19),(.036,.202),(.075,.193),(.12,.128),(.17,.108))),14)
    turn(mesh,LAMP_GLASS,x,y,profile(((.17,.105),(.22,.15),(.40,.117),(.50,.09))),14)
    turn(mesh,WICK,x,y,profile(((.159,.022),(.196,.048),(.26,.044),(.347,.005))),10)
    for i in range(4):
        a=tau*i/4
        u,v=cos(a)*size,sin(a)*size
        mesh.tube(IRON,(x+.16*u,y+.16*v,z+.17*size),(x+.106*u,y+.106*v,z+.52*size),.013*size,sides=5)
    turn(mesh,BRONZE,x,y,profile(((.49,.094),(.54,.155),(.581,.12),(.63,.039))),14)
    chain(mesh,IRON,x,y,z+.68*size,1,.12*size)


def workstation(kind):
    m,w=table(kind in ("feast","market"))
    if kind=="scribe":
        book(m,.03,-.12,.972)
        book(m,-.67,.31,.975,False)
        book(m,-.62,.29,1.071,False)
        lantern(m,.70,.37,.975,.76)
        m.box(IRON,.62,-.09,.98,.18,.18,.11)
        m.tube(LINEN,(.62,-.10,1.04),(.79,-.08,1.42),.038,.017,sides=5)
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
    lights=((.70,.37,1.30,4.2,1.,.59,.31),) if kind=="scribe" else ()
    return Prototype(m,(rectangle(0,0,w,1.47),),lights)


def rack(archive):
    m=Mesh()
    h=2.85 if archive else 2.40
    chamfer(m,WOOD,0,.31,0,2.55,.14,h,.046)
    for x in (-1.20,0.,1.20):
        chamfer(m,WOOD,x,0,0,.155,.75,h,.046)
    chamfer(m,WOOD,0,0,.055,2.59,.79,.38,.066)
    chamfer(m,WOOD,0,0,h-.10,2.71,.86,.165,.045)
    for i in range(4 if archive else 3):
        z=.46+i*.57
        chamfer(m,WOOD,0,0,z,2.45,.70,.082,.021)
        for j in range(14 if archive else 4):
            x=-1.05+j*(.16 if archive else .67)
            if archive:
                if j==6 or (i*7+j)%9==3:
                    continue
                tone=(RED,WOOD,STONE_DARK,IRON)[(i+j*3)%4]
                depth=.32+(j%3)*.027
                high=.31+(i*3+j)%5*.034
                chamfer(m,tone,x,-.085,z+.082,.133,depth,high,.025)
                for off in (.12,high-.065):
                    m.box(BRONZE,x,-.09-depth/2,z+.082+off,.116,.017,.021)
            else:
                chamfer(m,WOOD,x+.052,.03,z+.082,.45,.48,.39,.033)
    return Prototype(m,(rectangle(0,0,2.71,.85),))


def crate():
    m=Mesh()
    for x,y,z,d in ((0,0,0,1.1),(.72,.19,0,.67),(-.21,.11,.73,.60)):
        m.box(WOOD,x,y,z,d,d*.88,d*.67,tile_uv=.69)
        for s in (-.42,.42):
            m.box(IRON,x+s*d,y,z+.014,.078,d*.90,d*.68,tile_uv=.49)
    return Prototype(m,(rectangle(.29,.01,1.81,1.03),))


def bed(royal=False):
    m=Mesh()
    w=1.65 if royal else 1.24
    for x in (-w*.46,w*.46):
        for y in (-1.18,1.18):
            high=1.34 if y>0 else .60
            chamfer(m,WOOD,x,y,0,.16,.16,high,.032)
            turn(m,BRONZE,x,y,[(high+a,b) for a,b in ((-.02,.060),(.03,.073),(.10,.027))],10)
    chamfer(m,WOOD,0,1.19,.47,w,.13,.69,.052)
    chamfer(m,WOOD,0,0,.30,w,2.68,.25,.055)
    chamfer(m,LINEN,0,0,.52,w-.12,2.46,.23,.112,uv=.80)
    points=[]
    for i in range(9):
        u=(w-.08)*(i/8-.5)
        fold=.023*sin(i*1.65)
        points.append(((u,.52,.756+fold),(u,-1.06,.772+fold),(u,-1.27,.534+2*fold)))
    for a,b in zip(points,points[1:]):
        for j in (0,1):
            quad=(a[j],a[j+1],b[j+1],b[j])
            m.polygon(RED if royal else LINEN,quad,[(u*1.4,v*.83+z) for u,v,z in quad])
    chamfer(m,LINEN,0,.87,.738,w*.64,.39,.19,.086,uv=1.)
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
    chamfer(m,CUT,0,.55,-.03,3.85,2.8,.29,.09)
    chamfer(m,STONE_DARK,0,.55,.24,3.70,2.62,.50,.10)
    for x in (-1.44,1.44):
        chamfer(m,STONE,x,1.14,.72,.99,1.86,1.26,.095)
    section(m,STONE,1.15,1.84,1.94,.76,.35,y=1.14,steps=10)
    chamfer(m,STONE_DARK,0,1.42,2.86,3.85,2.09,.37,.10)
    chamfer(m,IRON,0,1.47,3.21,1.45,1.20,1.27,.12)
    chamfer(m,CINDERS,0,.13,.725,2.10,1.61,.13,.056)
    for i in range(5):
        x=(i-2)*.38
        m.tube(CINDERS,(x,-.18,.864),(x+.13,.52,.97),.11,.075,sides=7)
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
            m.disc(IRON,(x,y-.09,.37),(x,y+.09,.37),.32,sides=16)
            m.disc(BRONZE,(x,y-.13,.37),(x,y+.13,.37),.12,sides=12)
    chamfer(m,WOOD,0,0,.51,1.83,1.43,.28,.068)
    for x in (-.83,.83):
        m.box(IRON,x,0,.74,.15,1.39,.69,tile_uv=.49)
    for y in (-.64,.64):
        chamfer(m,WOOD,0,y,.74,1.55,.15,.69,.039)
        for x in (-.59,.59):
            chamfer(m,IRON,x,y,.72,.12,.17,.73,.027)
            for z in (.84,1.01,1.25,1.36):
                rivet(m,BRONZE,(x,y*1.14,z),(0,1 if y>0 else -1,0),.038)
    rng=random.Random(741)
    for i in range(11):
        x,y,rng_z=rng.uniform(-.62,.62),rng.uniform(-.37,.37),rng.uniform(1.04,1.47)
        mat=ROUGH if i%4 else STONE_DARK
        m.tube(mat,(x,y,.83),(x-.034,y+.03,rng_z),.17,.064,sides=6)
    return Prototype(m,(rectangle(0,0,1.83,1.47),))


def vein(mat=ORE):
    m=Mesh()
    rng=random.Random(471)
    seams={ORE: Material((.93,.96,1.),"er_silver",(.040,.050,.059)), BRONZE: BRONZE, IRON: IRON}
    metal=seams[mat]
    # Rudné žilky sledují ložné plochy odkrytých kamenů.
    for x,y,z,r in ((-.34,-.03,.47,.45),(.30,.16,.61,.41),(.31,-.34,.29,.27),(-.49,.21,.23,.27)):
        tip=(x+rng.uniform(-.15,.16),y+.066,z)
        m.tube(ROUGH,(x,y,-.04),tip,r,r*.51,sides=7)
        m.tube(ROUGH,tip,(tip[0]-.08,tip[1]+.07,z+.13),r*.51,r*.27,sides=7)
        for i in range(3):
            from_x=x+(i-1)*r*.31
            crack=((from_x,y-r*.85,z*.27),(from_x+r*.11,y-r*.746,z*.57),
                   (tip[0]+(i-1)*r*.24,y-r*.50,z*.88))
            for a,b in zip(crack,crack[1:]):
                m.tube(metal,a,b,rng.uniform(.014,.034),sides=5)
    return Prototype(m,(rectangle(.08,0,1.32,1.05),))


def control():
    m=Mesh()
    chamfer(m,CUT,0,0,-.03,.80,.71,.22,.076)
    chamfer(m,STONE,0,0,.18,.55,.52,.94,.096)
    chamfer(m,BRONZE,0,0,1.10,.66,.63,.104,.052)
    m.disc(IRON,(-.13,0,1.20),(.13,0,1.20),.164,sides=14)
    m.tube(IRON,(0,0,1.21),(.28,.03,1.72),.068,.048,sides=12)
    m.tube(WOOD,(.28,-.16,1.75),(.28,.17,1.75),.101,sides=14)
    for x in (-.22,.22):
        for y in (-.22,.22):
            rivet(m,IRON,(x,y,1.205),(0,0,1),.047)
    rune(m,0.,-.267,.74,.21)
    return Prototype(m,(rectangle(0,0,.73,.69),))


def grille(width=5.94):
    m=Mesh()
    for i in range(13):
        x=width*(i/12-.5)
        chamfer(m,IRON,x,0,.012,.084,.112,3.47,.022,uv=.61)
        for z in (.27,1.45,3.24):
            rivet(m,BRONZE,(x,-.10,z),(0,-1,0),.052)
    for z in (.22,1.40,3.18):
        chamfer(m,IRON,0,0,z,width+.18,.19,.13,.033)
    for x in (-width*.505,width*.505):
        chamfer(m,IRON,x,0,0,.16,.29,3.52,.045)
        for z in (.41,2.96):
            chamfer(m,BRONZE,x,0,z,.24,.30,.15,.035)
    return Prototype(m,(rectangle(0,0,width+.30,.34),))


def rails_cage(width):
    m=Mesh()
    w,d=width/2,3.9
    for i in range(15):
        y=(i-7)*.519
        chamfer(m,WOOD,0,y,-.235,width-.053,.515,.215,.024,uv=.60)
    for y in (-d+.09,d-.09):
        chamfer(m,IRON,0,y,-.185,width,.16,.20,.044)
    for x in (-w+.15,w-.15):
        for y in (-d+.19,d-.19):
            chamfer(m,WOOD,x,y,-.02,.27,.28,4.1,.053)
            m.tube(IRON,(x,y,4.00),(0,0,5.0),.066,sides=8)
            for z in (.11,1.06,3.81):
                chamfer(m,IRON,x,y,z,.32,.32,.22,.041)
                rivet(m,BRONZE,(x,y*1.05,z+.11),(0,1 if y>0 else -1,0),.040)
    for y in (-d+.14,d-.14):
        for z,h in ((.05,.26),(.60,.105),(1.08,.14),(3.8,.24)):
            chamfer(m,WOOD,0,y,z,width,.16,h,.036)
        for x in (-w*.6,0,w*.6):
            m.tube(IRON,(x,y,.15),(x,y,1.20),.053,sides=7)
    chain(m,IRON,0.,0.,4.91,22,.242)
    return Prototype(m)


def cage_room():
    m=Mesh()
    for x in (-3.92,3.92):
        for y in (-3.91,3.91):
            chamfer(m,WOOD,x,y,0,.30,.29,3.84,.052)
            for z in (.09,.92,3.51):
                chamfer(m,IRON,x,y,z,.35,.34,.19,.043)
                rivet(m,BRONZE,(x*1.04,y,z+.09),(1 if x>0 else -1,0,0))
    for x in (-3.88,3.88):
        for z,h in ((.02,.23),(.51,.095),(.97,.155),(3.52,.245)):
            chamfer(m,WOOD,x,0,z,.21,7.82,h,.035)
        for y in (-2.67,-1.34,0,1.34,2.67):
            m.tube(IRON,(x,y,.08),(x,y,1.08),.049,sides=7)
    for z in (.31,1.03,3.52):
        chamfer(m,WOOD,0,-3.87,z,7.78,.22,.20,.041)
        for x in (-3.18,3.18):
            chamfer(m,WOOD,x,3.87,z,1.40,.22,.17,.038)
    for x in (-3.25,3.25):
        chamfer(m,WOOD,x,0,3.59,.49,7.9,.26,.06)
        lantern(m,x,-2.61,2.36,.94)
        chain(m,IRON,x,-2.61,2.96,5,.12)
    return Prototype(m,(),((-3.25,-2.61,2.68,6.6,1.,.66,.35),(3.25,-2.61,2.68,6.6,1.,.66,.35)))


def riding_gate():
    m=grille(4.49).model
    for x in (-2.28,2.28):
        m.box(IRON,x,-.06,.08,.19,.26,3.48,tile_uv=.56)
    return Prototype(m)


def station_well(freight):
    """Viditelná vyzdívka a ocelová vedení za klecí na nástupišti."""
    m=Mesh()
    half=4.91 if freight else 3.92
    radius=5.91
    z0,z1=-8.55,7.63
    courses=(-radius,-2.8,0.,2.8,radius)
    heights=(z0,-4.6,-.65,2.8,z1)
    for i,(y,v) in enumerate(zip(courses,courses[1:])):
        for j,(z,t) in enumerate(zip(heights,heights[1:])):
            points=((-half+.13*sin(y*.62+z*.91),y,z),(-half+.13*sin(v*.62+z*.91),v,z),
                    (-half+.13*sin(v*.62+t*.91),v,t),(-half+.13*sin(y*.62+t*.91),y,t))
            # Líc směřuje do šachty. Hornina může zůstat vidět mezi vyzděnými pásy.
            mat=STONE if (i+j)%3 else ROUGH
            m.polygon(mat,points,[(a*.29,h*.31) for _,a,h in points])
    for side in (-1,1):
        y=side*radius
        points=((-half,y,z0),(half-.26,y,z0),(half-.26,y,z1),(-half,y,z1))
        points=points if side==1 else points[::-1]
        m.polygon(ROUGH,points,[(x*.31,z*.30) for x,_,z in points])
        guide=side*4.75
        m.tube(IRON,(-half+.37,guide,z0),(-half+.37,guide,z1),.107,sides=8)
        for z in (-6.5,-2.4,1.5,5.6):
            chamfer(m,IRON,-half+.23,guide,z,.44,.47,.29,.052)
            rivet(m,BRONZE,(-half+.47,guide,z+.148),(1,0,0),.062)
        lantern(m,-half+.38,side*3.93,2.10,.83)
    for z in (-4.2,-.63,3.6,6.45):
        chamfer(m,STONE_DARK,-half+.10,0.,z,.61,2*radius,.36,.078)
    lights=tuple((-half+.83,s*3.93,2.41,7.5,1.,.61,.35) for s in (-1,1))
    return Prototype(m,(),lights)


def riding_shaft(freight):
    """Celý viditelný profil se míjí s klecí včetně rozdílných nástupišť."""
    m=Mesh()
    wall=5.38 if freight else 5.12
    y=6.65
    deck=SHAFT_INTERVAL
    colors=(ROUGH,STONE_DARK,ROUGH,CINDERS,STONE,CUT,FLOOR,CINDERS)
    for level,finish in enumerate(colors):
        base=level*deck
        # Ocelová vodítka mají vlastní kotvy mezi kamennými věnci.
        for sign in (-1,1):
            x=sign*wall
            for u,v in ((-8.8,-1.),(-1.,2.8),(2.8,y)):
                points=((x,u,base-1.6),(x,v,base-1.6),(x,v,base+deck-1.6),(x,u,base+deck-1.6))
                uv=[(p[1]*.27,p[2]*.23) for p in points]
                m.polygon(finish,points if sign<0 else points[::-1],uv if sign<0 else uv[::-1])
            m.box(STONE_DARK,sign*(wall-.15),.40,base-.68,.54,11.8,.47,tile_uv=.35)
            for guide in (1.50,5.02):
                m.tube(IRON,(sign*(wall-.42),guide,base-1.60),
                       (sign*(wall-.42),guide,base+deck-1.60),.070,sides=6,open_ends=True)
                for z in (base-.58,base+3.66):
                    m.box(BRONZE,sign*(wall-.39),guide,z,.39,.39,.17,tile_uv=.45)
            m.box(finish,sign*(wall+2.42)/2,y,base-1.60,wall-2.42,.39,deck,tile_uv=.33)
            m.box(IRON if freight else CUT,sign*2.50,y-.16,base-.13,.34,.64,3.99,tile_uv=.41)
            lantern(m,sign*2.55,y-.49,base+2.28,.78)
        m.box(finish,0.,y,base+3.58,4.84,.46,deck-3.58-1.60,tile_uv=.34)
        m.box(finish,0.,y,base-1.60,4.84,.53,1.52,tile_uv=.31)
        m.box(WOOD if freight else CUT,0.,y+1.48,base-.24,4.88,4.18,.25,tile_uv=.41)
        m.box(IRON if freight else CUT,0.,y-.03,base-.24,4.94,.83,.25,tile_uv=.37)
        m.box(STONE_DARK,0.,y+3.55,base-.21,4.86,.47,3.95,tile_uv=.32)
        m.box(STONE_DARK,0.,y+1.56,base+3.47,4.86,3.85,.24,tile_uv=.32)
        rune(m,0.,y-.33,base+4.34,.40)
        # Rozlišuje průmyslová podlaží od královského a hlubinného konce.
        if level<=1:
            for side in (-1,1):
                m.tube(ORE,(side*3.7,y-.35,base+1.09),
                       (side*4.22,y-.30,base+2.52),.12,.045,sides=5)
        elif level in (5,6):
            m.box(RED,0.,y+3.26,base+.30,1.10,.08,2.19,tile_uv=.46)
    m.box(STONE_DARK,0.,2.50,-9.6,2*wall,16.,.48,tile_uv=.29)
    return Prototype(m)


def brake_frame():
    m=Mesh()
    for x in (-3.14,3.14):
        chamfer(m,CUT,x,0,-.047,1.01,1.26,.39,.095)
        chamfer(m,STONE,x,0,.30,.79,1.06,3.27,.092)
        chamfer(m,CUT,x,0,3.55,1.02,1.24,.39,.079)
        chamfer(m,IRON,x,-.55,.72,.28,.18,2.64,.046)
        for z in (.92,1.40,2.52,3.14):
            rivet(m,BRONZE,(x,-.65,z),(0,-1,0))
        lantern(m,x,-.84,1.86,.71)
    section(m,CUT,2.89,1.07,3.64,1.32,.57,steps=13)
    section(m,STONE,2.82,1.14,3.64,1.32,.148,steps=13)
    for x in (-1.68,1.68):
        chamfer(m,WOOD,x,0,4.22,1.92,.52,.28,.062)
        m.disc(IRON,(x-.24,0,4.14),(x+.24,0,4.14),.41,sides=18)
        m.disc(BRONZE,(x-.31,0,4.14),(x+.31,0,4.14),.16,sides=14)
    return Prototype(m,tuple(rectangle(x,0.,1.02,1.26) for x in (-3.14,3.14)),
                     ((-3.14,-.96,2.20,7.1,1.,.59,.30),(3.14,-.96,2.20,7.1,1.,.59,.30)))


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
    sheet=Material((.77,.91,.94),"er_water",(.10,.19,.22),alpha=.78)
    points=((-.16,5.52,18.3,.27),(-.24,3.8,15.92,.49),(-.11,2.44,12.84,.56),
            (.02,1.11,9.20,.62),(.20,.20,5.6,.67),(.31,-.6,2.5,.76),(.16,-1.26,.08,1.11))
    for (x,y,z,r),(u,v,w,s) in zip(points,points[1:]):
        surface=((x-r,y,z),(u-s,v,w),(u+s,v,w),(x+r,y,z))
        m.polygon(sheet,surface,tuple((a*.53,c*.37) for a,b,c in surface))
        for side in (-.72,-.16,.47):
            m.tube(FOAM,(x+r*side,y-.025,z),(u+s*side,v-.025,w),
                   .038,.052,sides=4,open_ends=True)
    for i in range(5):
        x=(i-2)*.36
        m.tube(FOAM,(x,-1.46,.06),(x*1.72,-2.14-.12*i,.24),.072,.026,sides=5)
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
        side=1 if x>0 else -1
        chamfer(m,WOOD,x,0,-.03,.38,.49,3.08,.055)
        chamfer(m,IRON,x,0,.04,.43,.54,.14,.037)
        chamfer(m,IRON,x,0,2.68,.42,.55,.19,.038)
        m.tube(WOOD,(x,-.011,2.03),(x-side*.74,-.011,2.87),.151,sides=4)
        for z in (.12,2.78):
            rivet(m,BRONZE,(x,-.291,z),(0,-1,0),.049)
    chamfer(m,WOOD,0,0,2.81,4.11,.54,.36,.065)
    return Prototype(m,tuple(rectangle(x,0,.43,.54) for x in (-1.83,1.83)))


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
  multiplier 1.05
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
        content=part.model.mdl(model).replace(b"endmodelgeom",nodes+b"endmodelgeom")
        entries[model+".mdl"]=mapped_model(content)
        if part.bounds:
            entries[model+".pwk"]=walkmesh(model,list(part.bounds))
    entries["placeables.2da"]=(raw+"\r\n"+"\r\n".join(rows)+"\r\n").encode("latin-1")
    return entries,appearances

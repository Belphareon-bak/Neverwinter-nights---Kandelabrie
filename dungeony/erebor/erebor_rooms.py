"""Nosné a obytné sestavy od strojovny po těžní štoly."""

from math import cos, pi, sin

from art import Material, Mesh
from collision import rectangle
from erebor_plan import cell
from geometry import BRONZE, CINDERS, CUT, IRON, RED, STONE, STONE_DARK, WOOD
from scenery import Prototype, lantern, rune
from stonework import chain, chamfer, rivet, section


def pier(mesh, x, y, top, size):
    chamfer(mesh,CUT,x,y,-.04,1.42*size,1.40*size,.29,.12)
    chamfer(mesh,CUT,x,y,.23,1.26*size,1.25*size,.23,.09)
    chamfer(mesh,STONE,x,y,.43,1.05*size,1.04*size,top-.69,.071)
    chamfer(mesh,CUT,x,y,top-.27,1.20*size,1.18*size,.136,.055)
    chamfer(mesh,BRONZE,x,y,top-.14,1.23*size,1.21*size,.058,.020)
    chamfer(mesh,CUT,x,y,top-.09,1.41*size,1.36*size,.17,.074)
    for side in (-1,1):
        front = y+side*.531*size
        mesh.tube(BRONZE,(x,front,.84),(x,front,top-.74),.026,sides=6)
        for u in (-1,1):
            path=((x,front,top-1.42),(x+u*.14*size,front,top-.92),(x+u*.39*size,front,top-.61))
            for a,b in zip(path,path[1:]):
                mesh.tube(BRONZE,a,b,.027,sides=6)
        rune(mesh,x,front+side*.022,top-.55,.16*size)


def vault_frame(mesh, radius, spring, rise, y):
    size=1.02 if radius>4 else .73
    for x in (-radius-.25,radius+.25):
        pier(mesh,x,y,spring,size)
    section(mesh,STONE,radius,.49,spring,rise,.42,y=y,steps=17)
    section(mesh,CUT,radius-.10,.54,spring,rise,.17,y=y,steps=17)
    return tuple(rectangle(x,y,1.42*size,1.40*size) for x in (-radius-.25,radius+.25))


def vaulted_bay(radius, spring, rise, length, lined=False):
    """Viditelný rub klenby, křížová žebra a pilíře po stranách průchodu."""
    mesh=Mesh()
    bounds=vault_frame(mesh,radius,spring,rise,-length/2)
    # Podélné pásy sbíhají ze stejné patky k následujícímu pilíři.
    lengthwise=Mesh()
    section(lengthwise,STONE,length/2-.055,.53,spring-.08,1.27,.33,steps=15)
    for side in (-1,1):
        for material, facets in lengthwise.faces.items():
            for points,uv in facets:
                mesh.polygon(material,[(side*(radius+.25)-y,x,z) for x,y,z in points],uv)

    def vault(angle,y,inner=0):
        return ((radius-inner)*cos(angle),y,spring+(rise-inner)*sin(angle))

    for i in range(18):
        a,b=i*pi/18,(i+1)*pi/18
        for j in range(4):
            y0,y1=length*(j/4-.5),length*((j+1)/4-.5)
            points=(vault(a,y0),vault(b,y0),vault(b,y1),vault(a,y1))
            mesh.polygon(STONE_DARK,points,[(t*1.12,y*.38) for t,y in ((a,y0),(b,y0),(b,y1),(a,y1))])
    for sign in (-1,1):
        rib=[vault(t,sign*length*cos(t)/2,.155) for t in (i*pi/20 for i in range(21))]
        for u,v in zip(rib,rib[1:]):
            mesh.tube(CUT,u,v,.111,sides=7)
    chain(mesh,IRON,0.,0.,spring+rise-1.08,7,.151)
    lantern(mesh,0.,0.,spring+rise-1.81,1.14)
    for x in (-radius+.18,radius-.18):
        mesh.trace(CUT,(x,-length/2,.016),(x,length/2,.016),.114)
        mesh.trace(BRONZE,(x*.968,-length/2,.019),(x*.968,length/2,.019),.025)
    if lined:
        for side in (-1,1):
            x=side*(radius+.47)
            for z,h,m in ((0.,.26,CUT),(.26,spring-.38,STONE),(spring-.12,.33,CUT)):
                chamfer(mesh,m,x,0.,z,.45,length-.008,h,.045)
            bounds+=(rectangle(x,0.,.45,length-.014),)
    light=(0.,0.,spring+rise-1.48,7.0,1.,.69,.41)
    return Prototype(mesh,bounds,(light,))


def end_frame(radius, spring, rise):
    mesh=Mesh()
    bounds=vault_frame(mesh,radius,spring,rise,0.)
    return Prototype(mesh,bounds)


def stair_arch():
    mesh=Mesh()
    for x in (-2.05,2.05):
        pier(mesh,x,0.,2.94,.65)
        lantern(mesh,x,-.49,1.63,.65)
    section(mesh,STONE,1.79,.74,2.94,1.14,.42,steps=13)
    section(mesh,CUT,1.76,.81,2.94,1.14,.17,steps=13)
    section(mesh,BRONZE,1.90,.83,2.94,1.14,.031,steps=13)
    return Prototype(mesh,tuple(rectangle(x,0.,.93,.91) for x in (-2.05,2.05)),
                     tuple((x,-.65,2.02,6.4,1.,.62,.31) for x in (-2.05,2.05)))


def fireplace():
    mesh=Mesh()
    chamfer(mesh,CUT,0,0,-.045,3.54,1.57,.31,.096)
    chamfer(mesh,CINDERS,0,.60,.21,2.50,.38,1.84,.045)
    for x in (-1.34,1.34):
        chamfer(mesh,STONE,x,.23,.23,.67,1.15,1.32,.081)
    section(mesh,STONE,1.045,1.09,1.54,.56,.29,y=.22,steps=11)
    chamfer(mesh,CUT,0,.19,2.23,3.51,1.25,.25,.088)
    chamfer(mesh,STONE,0,.44,2.44,2.91,.73,1.96,.14)
    for x in (-.70,.70):
        chamfer(mesh,IRON,x,-.34,.235,.12,.43,.28,.029)
    for z in (.38,.51):
        mesh.tube(IRON,(-.77,-.49,z),(.77,-.49,z),.027,sides=7)
    for i in range(9):
        x=(i-4)*.17
        mesh.tube(IRON,(x,-.49,.31),(x,-.49,.57),.019,sides=6)
    for i in range(4):
        y=(i-1)*.14
        mesh.tube(CINDERS,(-.59,y,.35),(.55,y+.087,.378),.085,.062,sides=8)
    return Prototype(mesh,(rectangle(0.,0.,3.55,1.57),),((0.,-.45,1.03,7.4,1.,.51,.22),))


RUG_BORDER=Material((.50,.40,.32),"er_linen",(.033,.023,.016))


def rug():
    mesh=Mesh()
    mesh.polygon(RED,((-1.20,-2.20,.016),(1.2,-2.20,.016),(1.20,2.2,.016),(-1.20,2.2,.016)),
                 ((0,0),(2.2,0),(2.2,4.2),(0,4.2)))
    for w,d in ((1.09,2.08),(.98,1.97)):
        corners=((-w,-d,.020),(w,-d,.020),(w,d,.020),(-w,d,.020))
        for a,b in zip(corners,corners[1:]+corners[:1]):
            mesh.trace(RUG_BORDER,a,b,.028)
    for y in (-2.2,2.2):
        for i in range(27):
            x=.084*(i-13)
            mesh.trace(RUG_BORDER,(x,y,.015),(x+.012,y*1.031,.014),.018)
    return Prototype(mesh)


def curtain():
    mesh=Mesh()
    for x in (-1.29,1.29):
        chamfer(mesh,WOOD,x,.02,-.04,.23,.26,2.81,.046)
    chamfer(mesh,WOOD,0,.03,2.70,2.77,.27,.25,.061)
    for side in (-1,1):
        rows=[]
        for t in (0.,.20,.44,.61,.79,1.):
            width=.58-.31*sin(pi*t)**6
            rows.append(tuple((side*(1.34-width*(i/10)),.095*cos(i*2.39)+.13*sin(t*pi),
                               2.71*t + .019*sin(i*1.87)) for i in range(11)))
        for lower,upper in zip(rows,rows[1:]):
            for a,b,c,d in zip(lower,lower[1:],upper[1:],upper):
                points=(a,b,c,d)
                uv=[(x*1.33,z*.87) for x,_,z in points]
                mesh.polygon(RED,points,uv)
                mesh.polygon(RED,points[::-1],uv[::-1])
        mesh.tube(BRONZE,(side*1.00,-.125,1.32),(side*1.32,-.13,1.41),.035,sides=9)
    return Prototype(mesh,tuple(rectangle(x,0.,.26,.28) for x in (-1.29,1.29)))


def chair():
    mesh=Mesh()
    for x in (-.295,.295):
        for y in (-.26,.26):
            chamfer(mesh,WOOD,x,y,0,.115,.115,1.18 if y>0 else .49,.025)
    chamfer(mesh,WOOD,0.,0.,.47,.72,.69,.129,.054)
    chamfer(mesh,RED,0.,-.03,.594,.60,.58,.072,.036)
    for z in (.78,.96):
        chamfer(mesh,WOOD,0.,.273,z,.695,.105,.15,.043)
    for x in (-.27,.27):
        rivet(mesh,BRONZE,(x,.212,1.033),(0,-1,0),.034)
    return Prototype(mesh,(rectangle(0.,0.,.73,.69),))


def chamber_beams():
    mesh=Mesh()
    # Rub stropu zůstává čitelný z místnosti a při pohledu shora se odvrací od kamery.
    for i in range(4):
        y0,y1=-4.27+i*2.135,-4.27+(i+1)*2.135
        points=((-5.1,y1,3.765),(5.1,y1,3.765),(5.1,y0,3.765),(-5.1,y0,3.765))
        mesh.polygon(STONE_DARK,points,[(x*.31,y*.32) for x,y,_ in points])
    for y in (-3.15,-.15,2.85):
        chamfer(mesh,WOOD,0,y,3.52,10.32,.37,.31,.053)
        for x in (-4.65,4.65):
            chamfer(mesh,IRON,x,y,3.489,.143,.43,.365,.035)
            rivet(mesh,BRONZE,(x,y-.235,3.68),(0,-1,0),.043)
    for x in (-4.93,4.93):
        chamfer(mesh,WOOD,x,0,3.30,.45,8.54,.27,.059)
    return Prototype(mesh)


def assets():
    return {
        "er_nave": vaulted_bay(5.10,3.96,2.67,8.),
        "er_archivebay": vaulted_bay(3.75,3.22,1.85,7.6,lined=True),
        "er_naveend": end_frame(5.10,3.96,2.67), "er_archivend": end_frame(3.75,3.22,1.85),
        "er_stairarch": stair_arch(), "er_hearth": fireplace(),
        "er_rug": rug(), "er_curtain": curtain(), "er_chair": chair(), "er_roofbeam": chamber_beams(),
    }


ROOM_SETS = {
    1: (
        ("archivebay","Klenutý trakt archivu",116.2,75.2,0),
        ("archivebay","Klenutý trakt archivu",116.2,82.8,0),
        ("archivend","Čelní oblouk archivu",116.2,86.6,0),
        ("archive","Vazby a kroniky v dubových policích",112.55,73.54,90),
        ("archive","Písemnosti a mapy dolů",112.55,76.38,90),
        ("archive","Rodové zápisy",112.55,81.29,90),
        ("archive","Pozemkové knihy",119.85,76.36,270),
        ("archive","Sbírka starých svitků",119.85,81.33,270),
        ("archive","Staré účetní knihy",114.52,89.6,0),
        ("archive","Rodokmeny královského domu",117.42,89.6,0),
        ("walllamp","Kahan u závěrečných polic",112.98,88.4,0),
        ("register","Stůl správce archivu",118.8,83.5,180),
        ("chair","Židle písaře",118.8,84.8,180),
        ("rug","Běhoun mezi policemi",116.3,76.5,0),
        ("register","Rozložená studijní kronika",118.86,73.01,270),
        ("bench","Lavice při policích",112.5,84.5,90),
        ("roofbeam","Dubový stropní rošt komnaty",28.72,39.6,0),
        ("hearth","Krb v královské komnatě",30.45,43.13,0),
        ("royalbed","Lůžko za závěsem",24.7,39.6,0),
        ("curtain","Vlněné závěsy u lůžka",24.7,37.55,0),
        ("rug","Předložka v komnatě",29.7,35.9,90),
        ("register","Stůl s mapou a lampou",33.17,38.2,270),
        ("chair","Židle v komnatě",31.72,38.2,90),
        ("stores","Truhlice a výbava u lůžka",21.8,39.8,90),
        ("bench","Lavice u krbu",34.2,42.85,0),
    ),
    0: (
        ("hearth","Oheň ve strážnici",20.7,39.14,0),
        ("rug","Běhoun strážnice",22.8,31.2,0),
        ("chair","Židle u hlášení směny",27.45,28.6,90),
        ("register","Hlášení strážní směny a kahan",29.0,28.6,270),
        ("stores","Výstroj u mýtnice",25.1,58.4,90),
        ("crate","Zásoby do dolní směny",56.6,22.1,90),
        ("tools","Nářadí pro obsluhu velké brány",58.2,27.7,90),
        ("bench","Lavice při hlavní svítilně",64.7,31.7,90),
    ),
    -1: (
        ("hearth","Krb v noclehárně horníků",13.0,78.8,90),
        ("rug","Vlněný běhoun u pryčen",27.9,80.2,90),
        ("register","Zápis směn v noclehárně",23.9,83.2,90),
        ("chair","Židle u zápisu směn",25.1,83.2,270),
        ("hearth","Krb u hostinských stolů",23.1,49.12,0),
        ("rug","Běhoun u hostinských stolů",26.9,42.2,90),
    ),
    -2: (
        ("stairarch","Ostění u nástupu ke kovárnám",75.1,70.8,0),
        ("stairarch","Ostění slévárny",115.5,67.1,0),
    ),
    -3: (
        ("support","Výdřeva důlního rozcestí",48.2,54.0,90),
        ("support","Výdřeva vstupu ke zlatu",103.1,33.8,90),
    ),
    -4: (
        ("support","Výdřeva vlečky do třídírny",50.1,54.0,90),
        ("support","Rám u západní čelby",45.7,86.2,90),
        ("support","Výdřeva východní čelby",108.9,84.7,90),
    ),
    -5: (
        ("support","Výdřeva přístupové štoly",47.0,55.0,90),
        ("support","Výdřeva severní odbočky",74.9,79.3,0),
        ("support","Výdřeva přístupové štoly",108.0,55.0,90),
    ),
}


def dress(zone):
    floor=zone.site
    for model,label,x,y,bearing in ROOM_SETS.get(floor.level,()):
        if floor.walk(x,y):
            zone.place(model,label,(x,y),bearing=bearing)

    # Oblouky jsou na vnější hraně podest. Pochozí šířka uprostřed zůstává 3,5 m.
    for x,y,angle in ((72.,64.2,180),(80.,47.8,0)):
        if floor.walk(x,y) and floor.kind(*cell(x,y)) not in {"stairs","bridge"}:
            zone.place("stairarch","Kamenný portál středového schodiště",(x,y),bearing=angle)

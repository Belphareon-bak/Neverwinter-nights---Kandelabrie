"""Dlaždice s půdorysem v metrech, viditelným povrchem a odpovídajícím walkmeshem."""

import math
import re
import struct
from collections import defaultdict

from art import Material, Mesh, texture
from aurora import Record, bite, integer
from flights import floor_node, set_row
from erebor_plan import COLS, ROWS, GATE_X, WALK, cell, village_height, village_kind


STONE = Material((.89,.88,.86),"er_stone",(.043,.038,.033),shadow=0)
STONE_DARK = Material((.80,.81,.82),"er_slate",(.027,.030,.034),shadow=0)
CUT = Material((.91,.89,.83),"er_cut",(.045,.037,.028),shadow=0)
FLOOR = Material((.91,.88,.86),"er_flags",(.032,.026,.022),shadow=0)
ROUGH = Material((.87,.86,.83),"er_grit",(.028,.026,.025),shadow=0)
ORE = Material((.80,.93,1.),"er_silver",(.16,.27,.36),shadow=0)
BRONZE = Material((.92,.82,.64),"er_bronze",(.092,.061,.027),shadow=0)
IRON = Material((.86,.89,.91),"er_iron",(.043,.048,.045),shadow=0)
WOOD = Material((.93,.89,.79),"er_oak",(.026,.017,.012),shadow=0)
WATER = Material((.93,1.,1.),"er_water",(.06,.14,.18),shadow=0)
FOAM = Material((.91,.98,1.),"er_foam",(.18,.26,.28),alpha=.85,shadow=0)
GRASS = Material((.90,.92,.84),"er_grass",shadow=0)
SNOW = Material((.97,.99,1.),"er_snow",(.058,.067,.088),shadow=0)
RED = Material((.95,.85,.82),"er_red",(.030,.009,.006),shadow=0)
EMBER = Material((1.,1.,.89),"er_ember",(.62,.27,.07),shadow=0)
LEAVES = Material((.75,.87,.82),"er_pine",shadow=0)
CINDERS = Material((.88,.75,.73),"er_cinder",(.037,.022,.017),shadow=0)

HEIGHT = {2:6.7,1:10.4,0:15.6,-1:8.1,-2:7.7,-3:5.1,-4:6.0,-5:3.6}
WALLS = {"mine","cave","mithril"}
QUAD = ((0,0),(2,0),(2,2),(0,2))
EDGES = ((0,-1),(1,0),(0,1),(-1,0))
PALETTE={"water":(50,96,116),"shaft":(31,43,52),"solid":(15,18,21),"grass":(72,91,65),
         "bridge":(150,114,70),"stairs":(130,152,150),"core":(40,43,47),"pillar":(53,53,52),
         "royal":(148,119,87),"mine":(91,83,81),"mithril":(99,123,136),"forge":(137,90,71)}


def surfaces():
    colors=(
        ("stone",(102,106,108),False),("slate",(72,77,83),False),("cut",(132,128,119),True),
        ("flags",(118,110,97),True),("grit",(83,79,73),False),("silver",(153,184,197),False),
        ("bronze",(193,143,69),False),("iron",(68,79,85),False),("oak",(103,72,48),True),
        ("water",(53,101,132),False),("foam",(176,202,210),False),("grass",(78,94,63),False),
        ("snow",(181,191,202),False),("red",(95,33,28),True),("ember",(226,123,27),False),
        ("pine",(45,72,54),False),("cinder",(86,65,57),False),
    )
    return {f"er_{key}.tga":texture("er_"+key,128,color,i*17+2,slabs=slabs)
            for i,(key,color,slabs) in enumerate(colors)}


class Village:
    key="er_village"
    title="Horská vesnice"
    level=None
    width,height=COLS,ROWS
    tracks=()

    def kind_at(self,x,y):
        return village_kind(x,y)

    def z(self,x,y,pos=None):
        return village_height(x,y)


class Cabin:
    width,height=3,3
    level=None
    tracks=()

    def __init__(self,lift):
        self.key=f"er_v{lift.key}"
        self.title=f"Klec V{lift.key.upper()}"

    def kind_at(self,x,y):
        return "bridge" if 11.<=x<=19. and 11.<=y<=19. else "shaft"

    def z(self,x,y,pos=None):
        return 0.


def kind_at(site,x,y):
    return site.kind(*cell(x,y)) if hasattr(site,"cells") else site.kind_at(x,y)


def face(mesh,mat,points,wall=False,back=False):
    uv=[(.26*(x+y),.24*z) if wall else (.268*x,.268*y) for x,y,z in points]
    mesh.polygon(mat,points,uv)
    if back:
        mesh.polygon(mat,points[::-1],uv[::-1])


def surface(site,kind):
    if kind=="grass":
        return GRASS
    if kind=="bridge":
        return WOOD
    if kind in {"forge","machine"}:
        return CINDERS
    if kind in WALLS or (site.level is not None and site.level<=-3):
        return ROUGH
    return FLOOR


def wall_height(site,kind,x,y):
    high=HEIGHT[site.level]
    if kind=="path":
        return min(high,5.15) + .28*math.sin(x*.31-y*.21)
    if kind in WALLS:
        return high * .89 + .42*math.sin(x*.38+y*.22)
    return high


def point_samples(a,b,step):
    length=math.dist(a,b)
    if length==0:
        return []
    count=max(1,math.ceil(length/step))
    return [(a[0]+(b[0]-a[0])*i/count,a[1]+(b[1]-a[1])*i/count) for i in range(count+1)]


class TileGeometry:
    def __init__(self,site,col,row):
        self.site=site
        self.x0,self.y0=col*10,row*10
        self.mesh=Mesh()
        self.vertices,self.triangles,self.materials=[],[],[]
        self.index={}

    def local(self,x,y,z):
        return x-self.x0-5.,y-self.y0-5.,z

    def walk_surface(self,points,number):
        ids=[]
        for item in points:
            p=tuple(round(n,5) for n in item)
            if p not in self.index:
                self.index[p]=len(self.vertices)
                self.vertices.append(p)
            ids.append(self.index[p])
        a,b,c,d=ids
        self.triangles.extend(((a,b,c),(a,c,d)))
        self.materials.extend((number,number))

    def render(self,rail):
        for x in range(self.x0,self.x0+10,2):
            for y in range(self.y0,self.y0+10,2):
                self.subcell(x,y)
        for a,b,i in rail:
            self.track(a,b,i)
        return self.mesh,(self.vertices,self.triangles,self.materials)

    def subcell(self,x,y):
        f=self.site
        k=kind_at(f,x+1,y+1)
        walk=k in WALK or k=="grass"
        pos=cell(x+1,y+1)
        z=-1.05 if k=="water" else -11.8 if k=="shaft" else 0.
        if k=="water" and f.level==2:
            z=2.2
        quad=tuple(self.local(x+u,y+v,f.z(x+u,y+v,pos) if walk else z) for u,v in QUAD)
        mat=5 if k=="bridge" else 3 if k=="grass" else 4 if walk else 7
        self.walk_surface(quad,mat)
        if k=="stairs":
            self.steps(x,y,pos)
        elif walk:
            floor=surface(f,k)
            if f.key=="er_village" and 82<=y<94 and abs(x+1-GATE_X)<11.:
                flat=tuple(self.local(x+u,y+v,f.z(x,y)) for u,v in QUAD)
                face(self.mesh,floor,flat)
                face(self.mesh,CUT,(flat[3],flat[2],quad[2],quad[3]),wall=True,back=True)
                if abs(x+1-GATE_X)==9.:
                    side=(0,3) if x<GATE_X else (1,2)
                    a,b=side
                    face(self.mesh,CUT,(flat[a],flat[b],quad[b]),wall=True,back=True)
            else:
                face(self.mesh,floor,quad)
            if k=="bridge":
                for off in (.08,.68,1.28):
                    self.mesh.trace(IRON,self.local(x,y+off,.02),self.local(x+2.,y+off,.02),.044)
        elif k in {"water","shaft"}:
            face(self.mesh,WATER if k=="water" else STONE_DARK,quad)
            if isinstance(f,Cabin):
                self.shaft_sides(x,y)
            if k=="water" and math.sin(x*.23+y*1.14)>.48:
                self.mesh.trace(FOAM,self.local(x+.1,y+.27,z+.029),self.local(x+1.86,y+1.03,z+.029),.043)
        elif k in {"pillar","core"}:
            if k=="pillar":
                self.pillar(x,y)
            return
        if not walk:
            return
        for i,(dx,dy) in enumerate(EDGES):
            other=kind_at(f,x+1+2*dx,y+1+2*dy)
            if f.level is not None:
                peer=pos[0]+dx,pos[1]-dy
                if f.joined(pos,peer) or other=="pillar":
                    continue
                if f.level==0 and y==4 and dy==-1 and abs(x+1-GATE_X)<=10.:
                    continue
            elif other in WALK|{"grass","solid"}:
                continue
            a,b=quad[i],quad[(i+1)%4]
            if other in {"shaft","water","stairs"} or (k=="stairs" and other in WALK):
                landing=other=="shaft" and dy==0 and 51.<y+1<57. and ((dx==-1 and 31.<x+1<35.) or (dx==1 and 119.<x+1<123.))
                self.edge(a,b,other,landing)
            else:
                self.wall(a,b,k,x,y)

    def shaft_sides(self,x,y):
        sides=[]
        if x==0:
            sides.append(((1,y),(1,y+2)))
        if x==28:
            sides.append(((29,y+2),(29,y)))
        if y==28:
            sides.append(((x,29),(x+2,29)))
        for a,b in sides:
            points=tuple(self.local(u,v,z) for (u,v),z in ((a,-12.),(b,-12.),(b,14.),(a,14.)))
            face(self.mesh,STONE_DARK if (x+y)%4 else ROUGH,points,wall=True,back=True)
            self.mesh.tube(WOOD,self.local(*a,-12.),self.local(*a,14.),.075,sides=4)

    def steps(self,x,y,pos):
        f=self.site
        east=pos[0]>=38
        for i in range(4):
            a,b=y+i*.5,y+(i+1)*.5
            z=f.z(x+.5,a if east else b,pos)
            p=tuple(self.local(u,v,z) for u,v in ((x,a),(x+2,a),(x+2,b),(x,b)))
            face(self.mesh,FLOOR,p)
            yface=b if east else a
            face(self.mesh,CUT,tuple(self.local(u,yface,z+h) for u,h in ((x,0),(x+2,0),(x+2,.2),(x,.2))),
                 wall=True,back=True)

    def edge(self,a,b,other,open_rail):
        up=2.2 if other=="water" and self.site.level==2 else None
        bottom=up if up is not None else -11.8 if other=="shaft" else -1.08 if other=="water" else min(a[2],b[2])-1.
        face(self.mesh,CUT,(a,b,(*b[:2],bottom),(*a[:2],bottom)),wall=True,back=True)
        if open_rail:
            return
        if self.site.level is None and (other=="water" and min(a[2],b[2])<.7):
            return
        shelf=2.27 if up is not None else None
        for h in (.48,1.02):
            self.mesh.tube(IRON,(a[0],a[1],shelf or a[2]+h),(b[0],b[1],shelf or b[2]+h),.055,sides=4)
        if up is None:
            x,y,z=((a[n]+b[n])/2 for n in range(3))
            self.mesh.box(CUT,x,y,z-.04,.24,.23,1.14,tile_uv=.34)

    def wall(self,a,b,k,x,y):
        rough=k in WALLS or self.site.level<=-3
        high=wall_height(self.site,k,x,y)
        nx,ny=(a[1]-b[1])*.5,(b[0]-a[0])*.5
        mid=((a[0]+b[0])*.5,(a[1]+b[1])*.5,(a[2]+b[2])*.5)
        tiers=(0,.14,.37,.67,1.) if rough else (0,.12,.87,1.)
        bump=.32*math.sin(x*.55+y*.43)
        for left,right in ((a,mid),(mid,b)):
            for j,(lo,hi) in enumerate(zip(tiers,tiers[1:])):
                def at(p,t):
                    q=bump*math.sin(math.pi*t) if rough and p==mid else 0.
                    return (p[0]+nx*q,p[1]+ny*q,p[2]+t*(high-p[2]))
                mat=(STONE if (x+y+j)%3 else STONE_DARK) if rough else (CUT if j!=1 else STONE)
                face(self.mesh,mat,(at(right,lo),at(left,lo),at(left,hi),at(right,hi)),wall=True,back=True)

    def pillar(self,x,y):
        xx,yy,_=self.local(x+1,y+1,0)
        high=HEIGHT[self.site.level]
        self.mesh.box(CUT,xx,yy,-.05,2.,2.,.57,tile_uv=.42)
        self.mesh.box(STONE,xx,yy,.52,1.76,1.76,high-.94,tile_uv=.40)
        self.mesh.box(CUT,xx,yy,high-.43,2.0,2.0,.38,tile_uv=.38)
        if self.site.level>=0:
            for u in (-.87,.87):
                self.mesh.box(BRONZE,xx+u,yy,.64,.065,1.80,high-.94,tile_uv=.27)

    def track(self,a,b,i):
        dx,dy=b[0]-a[0],b[1]-a[1]
        dist=math.hypot(dx,dy)
        if dist<.03:
            return
        if any(kind_at(self.site,*p) not in WALK-{"stairs"} for p in (a,b)):
            return
        ux,uy=-dy/dist,dx/dist
        if i%2==0:
            self.mesh.trace(WOOD,self.local(a[0]+ux*.83,a[1]+uy*.83,.04),
                            self.local(a[0]-ux*.83,a[1]-uy*.83,.04),.19)
        for d in (-.53,.53):
            u=self.local(a[0]+ux*d,a[1]+uy*d,.095)
            v=self.local(b[0]+ux*d,b[1]+uy*d,.095)
            self.mesh.tube(IRON,u,v,.048,sides=4,open_ends=True)


def route_segments(site):
    found=defaultdict(list)
    for route in site.tracks:
        i=0
        for p,q in zip(route,route[1:]):
            points=point_samples(p,q,.82)
            for a,b in zip(points,points[1:]):
                tile=tuple(math.floor((u+v)/20.) for u,v in zip(a,b))
                found[tile].append((a,b,i))
                i+=1
    return found


def minimap(site,col,row):
    size=32
    buffer=bytearray(struct.pack("<BBBHHBHHHHBB",0,0,2,0,0,0,0,0,size,size,24,0))
    for v in range(size):
        for u in range(size):
            t=kind_at(site,10*(col+(u+.5)/size),10*(row+(v+.5)/size))
            buffer.extend(reversed(PALETTE.get(t,(118,106,89))))
    return buffer


def assets(game,site,width=COLS,height=ROWS):
    base=game.read("tdm01","set").decode("latin-1")
    head=base[base.index("[GENERAL]"):base.index("[TILES]")]
    for k,v in (("Name",site.key),("UnlocalizedName",site.title),("Border","Wall"),("Default","Wall")):
        head=re.sub(r"^"+k+r"=[^\r\n]*",k+"="+v,head,flags=re.M)
    rows,tilenames=[],[]
    entries={site.key+"_edge.2da":game.read("tdm01_edge","2da")}
    rails=route_segments(site)
    blank=None
    for y in range(height):
        for x in range(width):
            t=TileGeometry(site,x,y)
            mesh,foot=t.render(rails[x,y])
            if not mesh.faces and blank is not None:
                tilenames.append(blank)
                continue
            index=len(rows)
            model=f"{site.key if len(site.key)<=8 else 'ervil'}t{index:03x}"
            if not mesh.faces:
                blank=index
            node=floor_node(model,*foot).encode("ascii")
            modeldata=mesh.mdl(model).replace(b"classification Other",b"classification Tile")
            entries[model+".mdl"]=modeldata.replace(b"endmodelgeom",node+b"endmodelgeom",1)
            entries[model+".wok"]=f"#MAXWALKMESH ASCII\nbeginwalkmeshgeom {model}\n".encode()+node+f"endwalkmeshgeom {model}\n".encode()
            entries[f"mi_{model}.tga"]=minimap(site,x,y)
            rows.append(set_row(index,model,0,"Wall"))
            tilenames.append(index)
    entries[site.key+".set"]=(head+f"\r\n[TILES]\r\nCount={len(rows)}\r\n"+"".join(rows)+
                             "\r\n[GROUPS]\r\nCount=0\r\n").encode("cp1250")
    return entries,FixedTiles(tilenames)


class FixedTiles:
    def __init__(self,ids):
        self.ids=ids

    def make_tiles(self,_):
        return [Record(1,Tile_ID=integer(i),Tile_Orientation=integer(0),Tile_Height=integer(0),
                       Tile_MainLight1=bite(0),Tile_MainLight2=bite(0),Tile_SrcLight1=bite(0),
                       Tile_SrcLight2=bite(0),Tile_AnimLoop1=bite(1),Tile_AnimLoop2=bite(1),
                       Tile_AnimLoop3=bite(1)) for i in self.ids]

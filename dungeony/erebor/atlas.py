"""Export stavby do Kartografu a prohlížeče v počítači."""

import argparse
from collections import Counter
from html import escape
from io import BytesIO
import json
from pathlib import Path
import sys

from PIL import Image, ImageDraw, ImageFont

from erebor_plan import (COLS, ROWS, SECRET, SOUTH_STAIR, NORTH_STAIR, GATE_X, VILLAGE_GATE, ENTRANCE_FROM_VILLAGE,
                         EXIT_TO_VILLAGE, EXTERIOR_PASSAGE_WIDTH, HALL_PASSAGE_WIDTH, VILLAGE_START,
                         VILLAGE_BRIDGE, VILLAGE_RETURN, VILLAGE_ROWS,
                         HOMES, cell, xy, lifts, load_plan, name,
                         village_height, village_kind)


COLOR = {
    "solid": "#1c2528", "pillar": "#343739", "core": "#363c3b", "hall": "#85806b",
    "royal": "#886b54", "treasure": "#a27a45", "room": "#726352", "path": "#666659",
    "market": "#84654f", "forge": "#925743", "machine": "#7b614c", "mine": "#655c57",
    "cave": "#565059", "mithril": "#5c7480", "shaft": "#223339", "stairs": "#7a9fa3",
    "water": "#316472", "bridge": "#b08053", "grass": "#556c4f", "rock": "#394950",
}
FONT = Path("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf")
SCALE = 7
CABINS = {"er_va": "Klec VA · nákladní", "er_vb": "Klec VB · osobní"}


def image(width, height, kind, pins, tracks=(), veins=()):
    surface = Image.new("RGB",(width*10*SCALE,height*10*SCALE),COLOR["solid"])
    draw = ImageDraw.Draw(surface)
    label = ImageFont.truetype(str(FONT),13)
    for y in range(0,height*10,2):
        for x in range(0,width*10,2):
            u,v = x*SCALE,(height*10-y-2)*SCALE
            draw.rectangle((u,v,u+2*SCALE-1,v+2*SCALE-1),fill=COLOR[kind(x+1,y+1)])
    for i in range(width):
        x=i*10*SCALE
        draw.line((x,0,x,height*10*SCALE),fill="#3e4946")
        draw.text((x+4,3),chr(65+i),fill="#ddd4c1",font=label)
    for i in range(height):
        y=i*10*SCALE
        draw.line((0,y,width*10*SCALE,y),fill="#3e4946")
        draw.text((3,y+22),str(i+1),fill="#ddd4c1",font=label)
    def at(point):
        return point[0]*SCALE,(height*10-point[1])*SCALE
    for line in tracks:
        draw.line([at(p) for p in line],fill="#eab679",width=3)
    for line in veins:
        draw.line([at(p) for p in line],fill="#b5ecf2",width=3)
    for index,(point,title,_,hidden) in enumerate(pins,1):
        if hidden:
            continue
        x,y=at(point)
        draw.ellipse((x-9,y-9,x+9,y+9),fill="#172426",outline="#d4ae6e",width=1)
        draw.text((x,y),str(index),fill="#f3e7d0",font=label,anchor="mm")
    stream=BytesIO()
    surface.save(stream,format="PNG")
    return stream.getvalue()


def project(root, floors, output, tool, fittings):
    sys.path.insert(0,str(tool))
    from PyQt5.QtWidgets import QApplication
    from atlas_view import AtlasView
    from document import Area, Mark, Placement, Project, Reference, Target, Tile, load_project, save_project
    from drawing import export_atlas_pdf
    from nwn_import import add_mark

    lift_specs=lifts(root)
    land={
        "er_village": ("Horská vesnice",COLS,VILLAGE_ROWS,village_kind,(),(),
                        [(VILLAGE_START,"Začátek v horské vesnici","",False),
                         (VILLAGE_BRIDGE,"Most přes Celduin","Po mostě na sever k bráně",False),
                         (VILLAGE_GATE,"Hlavní brána","Vytesaná ve stěně hory",False),
                         (ENTRANCE_FROM_VILLAGE,"Klenutý tunel","Průchod do P0",False),
                         *[((x,y),title,"",False) for x,y,title,_ in HOMES]]),
    }
    for key,title in CABINS.items():
        land[key]=(title,3,3,lambda x,y:"bridge" if abs(x-15)<4 and abs(y-15)<4 else "shaft",
                   (),(),[((15.,15.),"Klec","Volí patra P+2 až P−5",False)])
    landmarks={"er_naveend","er_archivend","er_hearth","er_well_a","er_well_b"}
    for floor in floors:
        pins=[(room.center,room.name,room.kind,room.name=="Tajný vstup")
              for room in floor.rooms if room.name]
        if not fittings:
            pins+= [(lift.lever,lift.title,"Přivolání a nástup",False) for lift in lift_specs]
        pins+= [(point,"Schodiště S",direction,False)
                for point,direction in ((SOUTH_STAIR,"Dolů"),(NORTH_STAIR,"Nahoru"))
                if floor.kind(*cell(*point))=="stairs"]
        pins += [(tuple(row["xy"]),row["name"],row.get("role",""),row.get("secret",False))
                 for row in fittings.get(floor.key,()) if row.get("mark") or row.get("resref") in landmarks]
        land[floor.key]=(floor.title,COLS,ROWS,lambda x,y,f=floor:f.kind(*cell(x,y)),floor.tracks,floor.veins,pins)
    pairings=[]
    by_level={f.level:f.key for f in floors}
    pairings.append(("H","er_village",ENTRANCE_FROM_VILLAGE,VILLAGE_RETURN,270,
                     by_level[0],EXIT_TO_VILLAGE,(GATE_X,9.1),90,"Veřejný suchý průjezd",False))
    for low,high in zip(floors,floors[1:]):
        pairings.append((f"S{high.level+5}",low.key,NORTH_STAIR,(80.,57.7),270,
                         high.key,SOUTH_STAIR,(72.,54.3),90,"Sousední patro po schodišti",False))
    pairings.append(("D",by_level[1],SECRET,(21.6,84.8),0,
                     by_level[2],SECRET,(21.6,84.8),0,"Západka ukrytá za kamennou nikou",True))
    for f in floors:
        for lift in lift_specs:
            x0,y0,x1,y1=lift.boarding_bounds
            threshold=((x0+x1)/2,(y0+y1)/2)
            pairings.append((f"V{lift.key.upper()} {name(f.level)}",f.key,threshold,lift.landing,0,
                             f"er_v{lift.key}",(17.6,15.2),(15.,13.),90,
                             "Pákou přivolej klec, potom projdi pod mříží. Ovladač uvnitř vybírá patro.",False))

    areas={}
    layouts={}
    arrivals={}
    for uid,(title,w,h,kind,tracks,veins,pins) in land.items():
        a = Area("Erebor · "+title,w,h,uid=uid,source_ref=uid,kind="outdoor" if uid=="er_village" else "underground")
        tile_styles={"solid":"solid","rock":"mountain","water":"lake","shaft":"chasm","stairs":"stairs",
                     "bridge":"bridge","mine":"cave","mithril":"cave","grass":"grass"}
        for x in range(w):
            for y in range(h):
                samples=(kind(x*10+i,(h-y-1)*10+j) for i in (1,3,5,7,9) for j in (1,3,5,7,9))
                main=Counter(samples).most_common(1)[0][0]
                a.tiles[x,y]=Tile(tile_styles.get(main,"flagstone"))
        raw=image(w,h,kind,pins,tracks,veins)
        (output/(uid+".png")).write_bytes(raw)
        a.reference=Reference(raw,0,0,w,h,.90,above=True)
        for p,title,note,secret in pins:
            x,y=int(p[0]/10),min(h-1,int(h-p[1]/10))
            add_mark(a,(x,y),"label",Mark("point",name=title,note=note,hidden=secret))
        areas[uid]=a
        layouts[uid]=[]
        arrivals[uid]=[]
    height_at={f.key:f.z for f in floors}
    height_at["er_village"]=village_height
    height_at.update({key:lambda x,y:0. for key in CABINS})
    for code,src,a,ar,ra,dst,b,br,rb,note,secret in pairings:
        for u,p,v,q,heading in ((src,a,dst,br,rb),(dst,b,src,ar,ra)):
            here=areas[u]
            other=areas[v]
            pos=(p[0]/10,here.rows-p[1]/10)
            arr=(q[0]/10,other.rows-q[1]/10)
            add_mark(here,tuple(map(int,pos)),"link",
                     Mark("exit",name=f"{code} · {other.name}",note=note,
                          target=Target(v,*map(int,arr)),origin_xy=pos,arrival_xy=arr,hidden=secret))
            mark=f"{u}-{len(layouts[u])+1}"
            width=(EXTERIOR_PASSAGE_WIDTH if u=="er_village" else HALL_PASSAGE_WIDTH) if code=="H" else None
            if code.startswith("S"):
                width=2.1
            layouts[u].append((code,p,v,q,heading,note,secret,mark,width))
            if not secret:
                arrivals[v].append((mark,q,"Příchod "+code+" z "+land[u][0]))
    placements={f.key:Placement(0,(2-f.level)*13) for f in floors}
    placements.update(er_village=Placement(-18,26),er_va=Placement(18,30),er_vb=Placement(23,30))
    kf=output/"Erebor.kartograf"
    save_project(Project("Erebor · od vesnice do hlubiny",areas,"er_village",placements),kf)
    loaded=load_project(kf)
    assert set(loaded.areas)==set(areas)
    app=QApplication.instance() or QApplication([])
    view=AtlasView()
    view.set_project(loaded)
    view.show_all_areas=True
    view.show_routes=True
    view.set_project(loaded)
    assert len(view.positions)==len(areas)
    export_atlas_pdf(view,output/"Erebor.pdf","auto",grid=True,legend=True,reference=True,player=True)
    view.close()

    order=["er_village",*(f.key for f in reversed(floors)),*CABINS]
    nav="".join(f'<a href="#{key}">{escape(land[key][0])}</a>' for key in order)
    sections=[]
    for key in order:
        title,w,h,_,_,_,pins=land[key]
        rows="".join(f"<tr><td>{i}</td><td>{escape(label)}</td><td>{p[0]:.1f} / {p[1]:.1f}</td><td>{escape(note)}</td></tr>"
                     for i,(p,label,note,hidden) in enumerate(pins,1) if not hidden)
        edge_rows=[]
        marks=[]
        for code,p,v,q,heading,note,secret,mark,width in layouts[key]:
            if secret:
                continue
            def coords(uid,point):
                col=chr(65+int(point[0]/10))
                row=1+int(land[uid][2]-point[1]/10)
                return f"{col}{row} · {point[0]:.1f} / {point[1]:.1f} / {height_at[uid](*point):.1f}"
            span=f" · šířka {width:g} m" if width is not None else ""
            edge_rows.append(f'<tr id="spoj-{mark}"><td>{escape(code)}</td><td>{coords(key,p)}{span}</td>'
                             f'<td><a href="#prichod-{mark}">Přejít · {escape(land[v][0])}</a></td>'
                             f'<td>{coords(v,q)} · {heading}°</td><td>{escape(note)}</td></tr>')
            marks.append(f'<a class="marker" href="#spoj-{mark}" style="left:{10*p[0]/w:.2f}%;top:{100-10*p[1]/h:.2f}%">'
                         f'{escape(code)}</a>')
        for mark,point,caption in arrivals[key]:
            marks.append(f'<span id="prichod-{mark}" class="arrival" title="{escape(caption)}" '
                         f'style="left:{10*point[0]/w:.2f}%;top:{100-10*point[1]/h:.2f}%"></span>')
        edges="".join(edge_rows)
        full = f'<h3>Průchody</h3><table><tr><th>Spoj</th><th>Práh X / Y</th><th>Cíl</th><th>Příchod a směr</th><th>Podmínka</th></tr>{edges}</table>'
        sections.append(f'<section id="{key}"><h2>{escape(title)}</h2><div class="map"><img src="{key}.png" '
                        f'alt="Půdorys – {escape(title)}">{"".join(marks)}</div>'
                        f'<table><tr><th>Č.</th><th>Místo</th><th>X / Y</th><th>Účel</th></tr>{rows}</table>{full}</section>')
    html="""<!doctype html><html lang="cs"><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Erebor · Napojení a půdorysy</title>
<style>
body{background:#151e22;color:#e9dfcb;font:16px/1.5 system-ui;margin:0 auto;padding:2rem 1rem;max-width:70rem}
h1,h2,h3{font-family:Georgia,serif;color:#f6e8c9}a{color:#f3bf80}nav{display:grid;grid-template-columns:repeat(auto-fit,minmax(14rem,1fr));gap:.5rem}
nav a{background:#283439;padding:.55rem .8rem;border-left:2px solid #ac7950}section{margin:2rem 0 3rem}img{max-width:100%;display:block}
td,th{padding:.33rem .65rem;text-align:left;border-bottom:1px solid #3b474b}table{width:100%;margin-top:.7rem}th{color:#e0b685}
.map{position:relative;width:fit-content;max-width:100%}.marker,.arrival{position:absolute;transform:translate(-50%,-50%);white-space:nowrap}
.marker{background:#212a2b;color:#ffdd91;border:1px solid #ffdd91;border-radius:.2em;padding:0 .25em;font-size:.79rem}
.arrival:target{width:16px;height:16px;background:#179e99;border:3px solid white;border-radius:100%;z-index:2}
tr:target{background:#314b4b}
</style>
<h1>Erebor · Napojení a půdorysy</h1>
<p>Sever je nahoře. Velká síť odpovídá 10 m v Toolsetu. Měděná čára značí kolej, světlá čára vede ložiskem mithrilu.
Schodiště S spojuje sousední patra a ze stejné podesty se volá odpovídající klec VA nebo VB.
Prahy a příchody uvádějí pole a metrové souřadnice X / Y / Z. Směr příchodu je v orientaci NWN, kde 90° znamená sever.
Celkový plán je dostupný v <a href="Erebor.pdf">PDF</a> a <a href="Erebor.kartograf">Kartografu</a>.</p>
<nav>@NAV@</nav>
@SECTIONS@
</html>"""
    (output/"index.html").write_text(html.replace("@NAV@",nav).replace("@SECTIONS@","\n".join(sections)))
    print(f"{len(areas)} oblastí, {len(pairings)} spojů · {kf}")


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    for arg in ("plan","output","kartograf"):
        cli.add_argument(f"--{arg}",type=Path,required=True)
    cli.add_argument("--fittings",type=Path)
    args=cli.parse_args()
    source,floors=load_plan(args.plan)
    args.output.mkdir(parents=True,exist_ok=True)
    data=json.loads(args.fittings.read_text()) if args.fittings else {}
    project(source,floors,args.output,args.kartograf,data.get("fittings",data))

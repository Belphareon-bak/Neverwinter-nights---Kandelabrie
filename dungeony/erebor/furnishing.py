"""Vybavení jednotlivých místností podle doloženého půdorysu a provozu."""

from math import hypot

from erebor_plan import (GATE_X, HOMES, PORTAL, SECRET, SOUTH_STAIR, NORTH_STAIR, TREASURY,
                  VILLAGE_BRIDGE, VILLAGE_GATE, VILLAGE_START, WALK, cell, center, mountain_foot, xy)


THEMES = {
    "Sběrná nádrž": (),
    "Obslužná galerie": ("register","tools","light","bench"),
    "Údržba a náhradní díly": ("tools","stores","crate","drum","light","light"),
    "Tajný vstup": ("stores","tools","walllamp"),
    "Královská předsíň": ("bench","light","bench","light"),
    "Trůnní síň": ("throne","light","light","bench","bench"),
    "Chrám předků": ("altar","light","light","bench","bench"),
    "Archivy": ("archive","archive","archive","register","register","light"),
    "Královské komnaty": ("royalbed","register","stores","light","bench"),
    "Síně vyslanců": ("feast","bench","register","archive","light"),
    "Královská pokladnice": ("chest","chest","chest","stores","register","light"),
    "Hlavní brána": ("light","light"),
    "Vstupní síň": ("light","light","bench","register"),
    "Strážnice": ("bunk","bunk","stores","tools","feast","light"),
    "Sklady a mýtnice": ("register","stores","stores","crate","crate","light"),
    "Velká síň Thróra": ("throne","feast","bench","light","light"),
    "Pramen Celduinu": (),
    "Přijímací komnaty": ("feast","bench","archive","register","light"),
    "Rozcestí": ("register","light"),
    "Centrální náměstí": ("market","market","light","bench","bench"),
    "Tržiště": ("market","market","market","crate","crate","light","light"),
    "Hornické ubikace": ("bunk","bunk","bunk","bunk","stores","feast","light"),
    "Hostinec a lázně": ("feast","feast","bench","bench","basin","basin","light"),
    "Cechovní domy": ("register","register","archive","tools","light"),
    "Zásoby a noclehárny": ("bunk","bunk","bunk","stores","crate","crate","light"),
    "Společenská síň": ("feast","feast","bench","light","light"),
    "Průmyslové rozcestí": ("register","tools","light"),
    "Velká kovárna": ("forge","anvil","tools","crate","basin","light"),
    "Slévárna": ("forge","forge","sort","crate","anvil","light"),
    "Nástrojárna": ("tools","tools","anvil","stores","light"),
    "Praní a třídění rud": ("basin","basin","sort","sort","crate","light"),
    "Sklad vytříděné rudy": ("crate","crate","crate","sort","stores","light"),
    "Dílny": ("forge","tools","anvil","stores","light"),
    "Západní štoly": ("iron","tools","walllamp"),
    "Východní štoly": ("gold","cart","walllamp"),
    "Důlní uzel": ("tools","crate","cart","light"),
    "Staré železné doly": ("iron","iron","cart","walllamp","tools"),
    "Zlaté štoly": ("gold","gold","cart","walllamp","tools"),
    "Sklady rud": ("stores","crate","crate","sort","light"),
    "Stanice VA": ("cart","sort","light"),
    "Stanice VB": ("bench","light"),
    "Třídírna mithrilu": ("sort","sort","tools","crate","light","light"),
    "Západní mithrilová žíla": ("cart","tools","walllamp","walllamp"),
    "Východní mithrilová žíla": ("cart","tools","walllamp","walllamp"),
    "Zřícené galerie": ("iron","walllamp"),
    "Servisní základna": ("tools","stores","crate","light","bench"),
}
LABELS = {
    "register":"Zápisový pult","tools":"Ponk s nástroji","light":"Oheň v kamenném koši",
    "walllamp":"Kahan na stojanu","bench":"Lavice","stores":"Police se zásobami","crate":"Vázané bedny",
    "drum":"Náhradní naviják","throne":"Kamenný trůn","altar":"Oltář předků","archive":"Police s kronikami",
    "royalbed":"Komorové lůžko","bunk":"Hornická pryčna","feast":"Prostřený stůl",
    "chest":"Královská truhlice","market":"Tržní pult","basin":"Kamenná káď","forge":"Výheň s odtahem",
    "anvil":"Kovadlina na špalku","sort":"Třídicí stůl","iron":"Železná rudná pecka",
    "gold":"Železem zbarvený zlatonosný výrůstek","cart":"Důlní vozík",
}
SIZES={"forge":1.95,"throne":2.07,"royalbed":1.23,"bunk":1.14,"feast":1.65,
       "market":1.65,"archive":1.25,"stores":1.24,"sort":1.03,"altar":1.55,
       "cart":1.14,"chest":.69,"drum":1.39,"hearth":1.80,"register":1.18,
       "light":.79,"chair":.48,"curtain":1.42}
ANCHORS = ((.25,.78,0),(.72,.74,180),(.19,.27,90),(.80,.26,270),
           (.46,.83,0),(.77,.51,180),(.27,.53,90),(.54,.22,0))


def depot(zone, floor, lifts):
    protected=[(72,49,2.1),(80,63,2.1),(72,62,2.1),(80,50,2.1)]
    for lift in lifts:
        protected.extend((*p,2.9) for p in (lift.lever,lift.landing,lift.sill))
    if floor.level==0:
        protected.extend((GATE_X,y,4.4) for y in range(5,58,4))
    if floor.level==1:
        protected.extend(((*TREASURY,3.8),(21.6,84.8,1.6),(21.0,33.6,1.6)))
    if floor.level==2:
        protected.extend(((*SECRET,2.3),(72.4,77.8,2.4),*((l.valve[0],l.valve[1],2.65) for l in lifts)))
    occupied=[*protected, *((*p["xy"],SIZES.get(p["resref"][3:],.71)) for p in zone.props
                         if p["resref"] not in {"er_rug","er_nave","er_archivebay"})]

    def safe(p,radius,clear_rails=True):
        x,y=p
        if any(hypot(x-u,y-v)<radius+r+.40 for u,v,r in occupied):
            return False
        if any(floor.kind(*cell(x+dx,y+dy)) not in WALK - {"stairs","bridge"}
               for dx,dy in ((radius,0),(-radius,0),(0,radius),(0,-radius),(0,0))):
            return False
        if clear_rails:
            for line in floor.tracks:
                for a,b in zip(line,line[1:]):
                    u,v=b[0]-a[0],b[1]-a[1]
                    n=u*u+v*v
                    if n<=0: continue
                    t=max(0.,min(1.,((x-a[0])*u+(y-a[1])*v)/n))
                    if hypot(x-a[0]-u*t,y-a[1]-v*t)<radius+1.:
                        return False
        return True

    for room in floor.rooms:
        if not room.name:
            continue
        if floor.level==1 and room.name in {"Archivy","Královské komnaty"}:
            continue
        x0,y0,x1,y1=room.bounds
        candidates=[center(p) for p in sorted(room.cells)]
        for i,thing in enumerate(THEMES.get(room.name,("bench","light"))):
            radius=SIZES.get(thing,.74)
            tx,ty,heading=ANCHORS[i%len(ANCHORS)]
            if thing in ("throne","altar"):
                tx, ty, heading=.50,.79,0
            ideal=(x0+(x1-x0)*tx,y0+(y1-y0)*ty)
            ordered=sorted(candidates,key=lambda p:(hypot(p[0]-ideal[0],p[1]-ideal[1]),p))
            p=next((point for point in ordered if safe(point,radius)),None)
            if p is None:
                continue
            occupied.append((*p,radius))
            title=LABELS[thing]
            opts={}
            if thing=="chest":
                opts.update(items=(("nw_it_gold001",40+i*18),),inventory=True)
            zone.place(thing,title,p,bearing=heading,role=room.name,**opts)
    if floor.level in (-4,-5):
        for i,line in enumerate(floor.veins):
            spots=[line[len(line)//2],line[-1]] if floor.level==-4 else [line[len(line)//2]]
            for j,ideal in enumerate(spots):
                points=sorted((center(c) for c in floor.cells),key=lambda p:(hypot(p[0]-ideal[0],p[1]-ideal[1]),p))
                p=next((p for p in points if hypot(p[0]-ideal[0],p[1]-ideal[1])<7.4 and safe(p,.68)),None)
                if p is None:
                    continue
                occupied.append((*p,.68))
                zone.place("mithril","Mithril v hornině",p,tag=f"er_ore{abs(floor.level)}_{i}_{j}",
                           action="ore",mark=True,role="Odštípnutí vzorku rudy")
    if floor.level==-5:
        for p in (xy(22,26),xy(46,27),xy(9,8),xy(50,13),xy(49,31),xy(28,45),xy(60,44),xy(36,41)):
            near=floor.nearest(p)
            if not safe(near,.40):
                continue
            occupied.append((*near,.40))
            zone.place("walllamp","Kahan v hlubinné štole",near)
        p=next((point for point in sorted((center(c) for c in floor.cells),
                                         key=lambda point:hypot(point[0]-75.,point[1]-27.))
                if safe(point,1.02)),None)
        if p:
            zone.place("basin","Samostatná odvodňovací jímka",p,mark=True,
                       role="Sběr průsaků pod úrovní pramene. Odvodnění hlubiny je oddělené od náhonů.")
    return occupied


def village(zone):
    zone.point("er_start",VILLAGE_START,bearing=90,title="Horská vesnice · náves")
    for x,y,title,angle in HOMES:
        key="smithhome" if title=="Kamenná kovárna" else "home"
        zone.place(key,title,(x,y),bearing=angle,mark=True,role="Obslužné zázemí vesnice")
    for i,(x,y) in enumerate(((15,17),(25,23),(33,33),(19,49),(28,65),(32,76),
                              (119,21),(120,48),(125,68),(134,75),(46,84),(104,93),(116,89),(15,82))):
        zone.place("pine","Smrk pod horou",(x,y),bearing=(i*41)%360)
    zone.place("massif","Jižní stěna Ereboru",VILLAGE_GATE)
    cascade=(48.,mountain_foot(48.)-.74)
    zone.place("fall","Celduin vystupuje ze skály",cascade,bearing=-14,z=-1.0)
    zone.place("portal","Hlavní brána Ereboru",VILLAGE_GATE,mark=True,role="P0 · Vstupní síň")
    for x,y in ((56.,92.),(83.,91.),(64.,67.),(76.,66.),(64.,36.),(76.,37.)):
        zone.place("light","Cestovní ohniště",(x,y))
    zone.place("register","Rozpis příchodů do hory",(64.,27.),tag="er_guider",action="read",
               role="Přejdi lávku přes Celduin a pokračuj na sever do hory. Středové schody S a obě klece obsluhují všechna patra.")
    zone.place("anvil","Kovadlina vesnické výhně",(56.,36.))
    zone.place("tools","Příprava podkov",(47.,29.),bearing=90)
    for p,label in (((93,28),"Přijaté pytle mouky"),((57,24),"Bedny střídající se směny"),((101,35),"Dřevo na nosiče")):
        zone.place("crate",label,p,bearing=90)
    zone.area.sound("er_celduin","Celduin tekoucí z hory","al_na_waterfall2",*cascade,radius=27.,volume=61)


def main_hall(zone):
    zone.place("introarch","Vnitřní ostění hlavní brány",PORTAL)
    for y in (17.6,25.6,33.6,41.6):
        zone.place("nave","Žebrová klenba vstupní síně",(73.8,y),role="Hlavní průchozí trakt")
    zone.place("naveend","Koncový oblouk před schodištěm",(73.8,45.6))
    for x,y in ((67.9,15.2),(79.7,15.2),(67.9,23.2),(79.7,23.2),(67.9,31.2),(79.7,31.2)):
        if zone.site.walk(x,y):
            zone.place("light","Kovaný koš na patce pilíře",(x,y))
    adjacent=zone.site.nearest(xy(36.5,34.8))
    zone.place("register","Rozdělení pater hory",adjacent,tag="er_directory",action="read",
               mark=True,role="S uprostřed. VA vlevo vozí rudu. VB vpravo vozí postavy. Nad síní je trůn a o další patro výš strojovny.")
    zone.area.sound("er_spring","Ozvěna pramene Celduinu","al_na_waterfall1",100.,49.,radius=17.,volume=48)


def royal(zone):
    zone.place("chest","Uzavřená schrána s královským znakem",(21.0,33.6),
               tag="er_keybox",inventory=True,role="Železný klíč k boční pokladnici")
    zone.place("gate","Mříž královské pokladnice",TREASURY,tag="er_vault",action="vault",
               secret=True,mark=True,role="Zámek je přístupný z královských komnat")
    secret(zone,False)


def secret(zone,high):
    zone.point("er_secretarr_hi" if high else "er_secretarr_lo",(21.6,84.8),bearing=0)
    zone.place("panel","Kamenná nika při stěně",SECRET,tag="er_secret_hi" if high else "er_secret_low",
               action="secret",secret=True,mark=True,target="er_secretarr_lo" if high else "er_secretarr_hi",
               role="Servisní průlez D mezi chrámem a technickým patrem")


def waterways(root,lifts):
    a,b,w,h=root["hydraulics"]["source_rect"]
    origin=xy(36,17.4)
    paths=(
        (xy(a+.17*w,b+h-.5),xy(27.5,15.4),xy(17.2,15.6),xy(9.4,19.4),xy(6.5,21.2),lifts[0].wheel),
        (xy(a+.825*w,b+h-.5),xy(46.4,15.50),xy(54.5,16.0),xy(63.6,19.25),xy(67.5,22.),lifts[1].wheel),
    )
    bypasses=tuple((*path[:-2],(path[-2][0]+(1.7 if i else -1.7),path[-2][1]-1.2),
                    (path[-1][0]+(3.1 if i else -3.1),path[-1][1]-6.2)) for i,path in enumerate(paths))
    return origin,paths,bypasses


def water_sections(path):
    for start in range(0,len(path)-1,2):
        section=path[start:start+3]
        yield start,section[1],section


def waterworks(zone,lifts,origin,streams,bypasses):
    zone.place("control","Přítok nádrže · otevřený",(72.4,77.8),tag="er_intake",action="cistern",
               mark=True,role="Společný přívod obou vodních kol")
    zone.place("register","Předpis obsluhy vodních zdvihů",(76.1,74.9),tag="er_instr",action="read",
               mark=True,role="Stavidla VA a VB otevírají vlastní náhon. Odstavenou klec drží brzda. Z klece se dá ručně dojet na poslední podestu.")
    for i,lift in enumerate(lifts):
        key=lift.key
        zone.place("wheel","Vodní kolo "+lift.title,lift.wheel,tag="er_wheel_"+key,z=1.89,dynamic=True)
        zone.place("drum","Naviják s protiváhou",lift.drum)
        zone.place("control","Stavidlo "+lift.title,lift.valve,tag="er_valve_"+key,action="valve",lift=i,
                   mark=True,role="Rozdělení vody mezi kolo a obtok")
        for model in ("duct","drain"):
            zone.place(f"{model}_{key}",f"Náhon V{key.upper()}",origin)
        for model,path in (("stream",streams[i]),("bypass",bypasses[i])):
            for start,anchor,_ in water_sections(path):
                part=f"{model}_{key}{start//2}"
                zone.place(part,f"Náhon V{key.upper()}",anchor,tag=f"er_{part}",dynamic=True)
        zone.area.sound("er_water_"+key,"Chod kola","al_na_waterfall2",*lift.wheel,radius=16.,volume=51,active=False)
    secret(zone,True)

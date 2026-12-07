#!/usr/bin/env python3
"""Sestav samostatný Erebor z půdorysů a základní instalace NWN:EE."""

import argparse
from copy import deepcopy
from hashlib import file_digest
import json
from math import cos, radians, sin
import os
from pathlib import Path
from shutil import copy2
import sys
from tempfile import NamedTemporaryFile, TemporaryDirectory
from uuid import NAMESPACE_URL, uuid5


HERE=Path(__file__).resolve().parent
SHARED=HERE.parent/"hvezdarna-druheho-nebe/zdroje"
sys.path.append(str(SHARED))

from aurora import (VOID, Record, GameResources, bite, dword, erf_encode, flt, gff_decode, gff_encode,
                    integer, loc, lst, ref, string, word)
from build import compile_scripts
from content import factions, item
from world import Area, color, coordinates, object_fields, variables

from furnishing import depot, main_hall, royal, village, water_sections, waterways, waterworks
from geometry import Cabin, Village, assets as terrain_assets, surfaces
from entrance import massif, textures as rock_textures
from materials import material_textures
from erebor_plan import (CABIN_ENTRY, CABIN_GATE, CABIN_POSITION, COLS, ENTRANCE_FROM_VILLAGE,
                         EXIT_TO_VILLAGE, EXTERIOR_PASSAGE_WIDTH, FLOORS, GATE_X, HALL_PASSAGE_WIDTH,
                         NORTH_STAIR, ROWS, SHAFT_INTERVAL, SOUTH_STAIR, VILLAGE_RETURN, lifts,
                         load_plan, name)
from scenery import Prototype, assets as prop_assets, channel, riding_gate, riding_shaft, roster, station_well
from erebor_rooms import assets as interior_assets, dress


HAK="erebor_mithril"
FILE="Erebor - Mithrilove doly.mod"
TITLE="Erebor · Mithrilové doly"
FIRE = {
    "er_light": (333, 0., 1.06), "er_walllamp": (230, 0., 1.05),
    "er_hearth": (333, -.11, .38), "er_forge": (332, -.06, .83),
}


def digest(path):
    with path.open("rb") as stream:
        return file_digest(stream,"sha256").hexdigest()


def write_atomic(path,data):
    with NamedTemporaryFile(dir=path.parent,prefix=".erebor-",delete=False) as handle:
        staged=Path(handle.name)
        try:
            handle.write(data)
            handle.flush()
            os.fsync(handle.fileno())
            staged.chmod(0o644)
            staged.replace(path)
        finally:
            staged.unlink(missing_ok=True)


def appearance_tag(model):
    return model if model.startswith("er_") else "er_"+model


def object_data(appear,tag,title,note="",*,action="",inventory=False,items=(),dynamic=False,**settings):
    fields=object_fields(tag,title,note)
    fields.update(Appearance=dword(appear),Type=bite(0),HasInventory=bite(inventory),
                  Static=bite(not (action or inventory or dynamic)),Useable=bite(bool(action or inventory)),
                  BodyBag=bite(0),OnUsed=ref("er_use" if action else ""),OnInvDisturbed=ref(""))
    if action:
        fields["VarTable"]=variables(er_action=action,**{"er_"+k:v for k,v in settings.items()})
    if inventory:
        fields["ItemList"]=lst([Record(0,InventoryRes=ref(rr),Repos_PosX=word(i),Repos_Posy=word(0),
                                       Dropable=bite(1),StackSize=word(count)) for i,(rr,count) in enumerate(items)])
    return fields


class Zone:
    def __init__(self,site,appearance):
        self.site=site
        self.appearances=appearance
        self.width,self.height=getattr(site,"width",COLS),getattr(site,"height",ROWS)
        self.area=Area(site.key,"Erebor · "+site.title,site.key,self.width,self.height,[],site.title)
        self.props=[]
        self.creatures=[]

    def place(self,model,title,point,*,bearing=0,tag="",action="",z=None,mark=False,secret=False,role="",
              inventory=False,items=(),dynamic=False,**settings):
        res=appearance_tag(model)
        appearance=self.appearances[res]
        x,y=point
        z=self.site.z(x,y) if z is None else z
        fields=object_data(appearance,tag or res,title,role,action=action,inventory=inventory,items=items,
                           dynamic=dynamic,**settings)
        self.area.places.append(Record(9,**fields,**coordinates(x,y,z,bearing)))
        if res in FIRE:
            fire, offset, rise=FIRE[res]
            angle=radians(bearing)
            ember=object_data(fire,"er_flame","Živý oheň")
            self.area.places.append(Record(9,**ember,**coordinates(x-offset*sin(angle),y+offset*cos(angle),z+rise,bearing)))
        self.props.append({"resref":res,"name":title,"xy":[x,y],"z":z,"bearing":bearing,"role":role,
                           "tag":tag or res,"mark":mark,"secret":secret,"action":action})

    def point(self,tag,point,*,bearing=90,title=""):
        x,y=point
        self.area.point(tag,x,y,bearing,title,z=self.site.z(x,y))

    def passage(self,code,point,width,destination,title):
        x,y=point
        trigger=self.area.trigger(title,"er_link_"+code,(x-width/2,y-.67,x+width/2,y+.67),"er_cross",
                                  er_destination=destination)
        trigger.fields["ZPosition"]=flt(self.site.z(x,y))

    def pack(self,tiles):
        records=self.area.records(tiles)
        exterior=self.site.key=="er_village"
        deep=self.site.level is not None and self.site.level<=-3
        fields=records["are"].fields
        fields.update(Flags=dword(0 if exterior else 1),OnEnter=ref("er_enter"),OnExit=ref(""),OnHeartbeat=ref(""),
                      FogClipDist=flt(151. if exterior else 82.),
                      IsNight=bite(not exterior),MoonAmbientColor=color(66,69,76) if deep else color(87,82,79),
                      MoonDiffuseColor=color(125,122,126),MoonFogColor=color(14,15,18) if not exterior else color(81,104,155),
                      MoonFogAmount=bite(3 if not exterior else 0),MoonShadows=bite(0),
                      SunAmbientColor=color(172,177,177),SunDiffuseColor=color(236,223,194),
                      SunFogAmount=bite(0),SunFogColor=color(169,182,193),
                      SunShadows=bite(1),ChanceSnow=integer(0),WindPower=integer(2 if exterior else 0),
                      SkyBox=bite(4 if exterior else 0),NoRest=bite(0))
        ambience=records["git"].value("AreaProperties")
        ambience.fields.update(AmbientSndDay=integer(31 if exterior else 67),
                               AmbientSndNight=integer(31 if exterior else 67),EnvAudio=integer(0 if exterior else 13),
                               MusicDay=integer(59 if exterior else 50),MusicNight=integer(59 if exterior else 50))
        records["git"].fields["Creature List"]=lst(self.creatures)
        records["gic"].fields["Creature List"]=lst([Record(4,Comment=string("")) for unused in self.creatures])
        return {f"{self.site.key}.{kind}":gff_encode(kind.upper(),record) for kind,record in records.items()}


def links(village_zone,levels):
    ground=levels[0]
    village_zone.point("er_return",VILLAGE_RETURN,bearing=270,title="Pod klenbou ve skále")
    village_zone.passage("h_out",ENTRANCE_FROM_VILLAGE,EXTERIOR_PASSAGE_WIDTH,
                         "er_enter_p0","Do vstupní síně Ereboru")
    ground.point("er_enter_p0",(GATE_X,9.1),bearing=90,title="Vstupní síň")
    ground.passage("h_in",EXIT_TO_VILLAGE,HALL_PASSAGE_WIDTH,"er_return","Do horské vesnice")
    for level in FLOORS:
        zone=levels[level]
        idx=level+5
        if level>-5:
            zone.point(f"er_up_arr{idx}",(72.,54.3),bearing=90,title="S · z nižšího patra")
            zone.passage(f"sd{idx}",SOUTH_STAIR,2.1,f"er_dn_arr{idx-1}","S · schody dolů do "+name(level-1))
        if level<2:
            zone.point(f"er_dn_arr{idx}",(80.,57.7),bearing=270,title="S · z vyššího patra")
            zone.passage(f"su{idx}",NORTH_STAIR,2.1,f"er_up_arr{idx+1}","S · schody nahoru do "+name(level+1))


def stations(zone,level,specs):
    for i,lift in enumerate(specs):
        suffix=lift.key+str(level+5)
        angle=0 if i==0 else 180
        zone.point("er_cage_"+suffix,lift.cabin,bearing=angle)
        zone.point("er_landing_"+suffix,lift.landing,bearing=angle)
        zone.place("well_"+lift.key,"Kamenná vyzdívka šachty "+lift.title,lift.cabin,bearing=angle,z=0.)
        zone.area.trigger("Nástup do klece "+lift.title,"er_board_"+suffix,lift.boarding_bounds,
                          "er_board",er_lift=i,er_floor=level+5)
        zone.place("brake","Brzdový rám "+lift.title,lift.sill,bearing=90,role="Přístup k nástupišti")
        zone.place("shgate","Zábrana šachty "+lift.title,lift.sill,tag="er_grille_"+suffix,bearing=90,dynamic=True)
        zone.place("control",lift.title+" · Přivolání a nástup",lift.lever,tag="er_bell_"+suffix,action="bell",
                   lift=i,floor=level+5,mark=True,
                   role="Přivolej klec. Po otevření mříže projdi přes práh nebo znovu použij páku.")


def cabin(zone,lift,index):
    zone.point("er_cabin_"+lift.key,CABIN_ENTRY,bearing=90)
    zone.place("inside",lift.title,CABIN_POSITION)
    zone.place("shaft_"+lift.key,"Stěny šachty "+lift.title,CABIN_POSITION,
               tag="er_shaft_"+lift.key,dynamic=True)
    zone.place("cgate","Posuvná klecová mříž",CABIN_GATE,tag="er_cgate_"+lift.key,dynamic=True)
    zone.area.sound("er_drive_"+lift.key,"Lano a dřevěné vedení","al_cv_millwheel1",
                    *CABIN_POSITION,radius=17.,volume=51,active=False)
    zone.area.sound("er_clunk_"+lift.key,"Dosazení klece","as_cv_woodcreak2",
                    *CABIN_POSITION,radius=17.,volume=67,active=False,loop=False)
    zone.place("control","Volba patra v "+lift.title,(13.1,17.1),tag="er_panel_"+lift.key,
               action="panel",lift=index,mark=True,role="Výtahářský ovladač a nouzová brzda")
    zone.place("control","Výstup na přistavenou podestu",(17.6,15.2),tag="er_exit_"+lift.key,
               action="exit",lift=index,mark=True,role="Výstup po dojezdu klece")
    if index==0:
        zone.place("chest","Přepravní schrána na rudu",(16.95,17.35),tag="er_freight",inventory=True,mark=True,
                   role="Náklad zůstává ve stejné kleci během přesunu")
    else:
        zone.place("bench","Lavice v osobní kleci",(15.,17.65))


def conversation(line,replies):
    def node(text,script=""):
        return Record(0,Text=loc(text),Script=ref(script),Delay=dword(0xFFFFFFFF),
                      EntriesList=lst([]),RepliesList=lst([]))
    entry=node(line)
    entry.fields["RepliesList"]=lst([Record(0,Index=dword(i),Active=ref(""),IsChild=bite(0))
                                     for i in range(len(replies))])
    return Record(DelayEntry=dword(0),DelayReply=dword(0),NumWords=dword(0),PreventZoomIn=bite(1),
                  EntryList=lst([entry]),ReplyList=lst([node(text,script) for text,script in replies]),
                  StartingList=lst([Record(0,Index=dword(0),Active=ref(""),IsChild=bite(0))]))


def inhabitants(game,resources,village_zone,levels):
    stock=gff_decode(game.read("nw_dwarfmerc001","utc"))
    people=(
        (village_zone,(64.,21.9),"er_borin","Borin, strážný od brány",
         "Schody k hoře vedou přes lávku. Za pilíři ve vstupní síni je rozcestí k oběma výtahům."),
        (village_zone,(91.,25.7),"er_gerda","Gerda, správkyně vesnice",
         "Směna se zapíše u pultu. Večer se díváme podle náhonu, jestli pro horníky běží klec."),
        (levels[0],(63.,38.7),"er_norin","Norin, výběrčí mýta",
         "VA bere rudu ze spodních nástupišť. VB je pro lidi. Bez vody se chodí prostředními schody S."),
        (levels[-1],(65.,70.8),"er_brek","Brek, zásobovač tržiště",
         "Vlevo jsou hornické ubikace. Kovárny mají vlastní celé patro přímo pod naším tržištěm."),
        (levels[2],(70.,75.),"er_dagna","Dagna, vodní mistryně",
         "Rozdělujeme přítok na dvě kola. Každé stavidlo může pustit vodu obtokem. Brzda pak klec přidrží."),
    )
    for zone,point,key,title,speech in people:
        if hasattr(zone.site,"nearest"):
            point=zone.site.nearest(point)
        row=deepcopy(stock)
        for field in row.fields.copy():
            if field.startswith("Script"):
                row.fields[field]=ref("")
        row.fields.update(Tag=string(key),TemplateResRef=ref(key),FirstName=loc(title),LastName=loc(""),
                          Conversation=ref(key),ScriptDialogue=ref("nw_c2_default9"),FactionID=word(2),
                          Plot=bite(1),IsPC=bite(0),Disarmable=bite(0))
        resources[key+".utc"]=gff_encode("UTC",row)
        resources[key+".dlg"]=gff_encode("DLG",conversation(speech,[("Rozumím.","")]))
        row.ident=4
        x,y=point
        row.fields.update(XPosition=flt(x),YPosition=flt(y),ZPosition=flt(zone.site.z(x,y)),
                          XOrientation=flt(0.),YOrientation=flt(-1.))
        zone.creatures.append(row)


def module_info(zones):
    start=next(w for w in zones[0].area.waypoints if w.value("Tag")=="er_start")
    return Record(
        Mod_ID=(VOID,uuid5(NAMESPACE_URL,"local:nwn/erebor-osm-pater").bytes),
        Mod_Creator_ID=integer(0),Mod_Version=dword(1),Expansion_Pack=word(3),
        Mod_Name=loc(TITLE),Mod_Tag=string("EREBOR"),Mod_Hak=string(""),
        Mod_HakList=lst([Record(8,Mod_Hak=string(HAK))]),Mod_CustomTlk=string(""),
        Mod_Description=loc("Horská vesnice, monumentální brána a osm původně rozvržených pater Ereboru. "
                            "Dva funkční vodní zdvihy, schodiště, pokladnice, kovárny a mithrilové štoly."),
        Mod_IsSaveGame=bite(0),Mod_Entry_Area=ref(zones[0].site.key),
        Mod_Entry_X=start.fields["XPosition"],Mod_Entry_Y=start.fields["YPosition"],Mod_Entry_Z=start.fields["ZPosition"],
        Mod_Entry_Dir_X=start.fields["XOrientation"],Mod_Entry_Dir_Y=start.fields["YOrientation"],
        Mod_Expan_List=lst([]),Mod_DawnHour=bite(6),Mod_DuskHour=bite(18),Mod_MinPerHour=bite(5),
        Mod_StartMonth=bite(9),Mod_StartDay=bite(2),Mod_StartHour=bite(11),Mod_StartYear=dword(1372),
        Mod_XPScale=bite(0),Mod_StartMovie=ref(""),Mod_CutSceneList=lst([]),Mod_GVar_List=lst([]),
        Mod_Area_list=lst([Record(6,Area_Name=ref(z.site.key)) for z in zones]),Mod_OnModLoad=ref("er_load"),
    )


def assemble(plan_path,game_path,compiler,output):
    game=GameResources(game_path)
    raw,floors=load_plan(plan_path)
    specs=lifts(raw)
    origin,streams,bypasses=waterways(raw,specs)
    templates=roster()
    for lift,stream,bypass in zip(specs,streams,bypasses,strict=True):
        local=lambda p: [(u-origin[0],v-origin[1]) for u,v in p]
        templates[f"er_duct_{lift.key}"]=channel(local(stream))
        templates[f"er_drain_{lift.key}"]=channel(local(bypass))
        for kind,path in (("stream",stream),("bypass",bypass)):
            for start,anchor,section in water_sections(path):
                points=[(x-anchor[0],y-anchor[1]) for x,y in section]
                templates[f"er_{kind}_{lift.key}{start//2}"]=channel(points,True,start,len(path)-1)
    templates["er_massif"]=Prototype(massif())
    templates["er_shaft_a"]=riding_shaft(freight=True)
    templates["er_shaft_b"]=riding_shaft(freight=False)
    templates["er_cgate"]=riding_gate()
    templates.update(interior_assets())
    templates["er_well_a"]=station_well(freight=True)
    templates["er_well_b"]=station_well(freight=False)
    hak,appearances=prop_assets(game,templates)
    appearances["er_chest"]=7
    hak.update(surfaces())
    hak.update(rock_textures())
    hak.update(material_textures())
    resources={}
    village_zone=Zone(Village(),appearances)
    levels={floor.level:Zone(floor,appearances) for floor in floors}
    cabins=[Zone(Cabin(lift),appearances) for lift in specs]
    zones=[village_zone,*levels.values(),*cabins]
    village(village_zone)
    links(village_zone,levels)
    main_hall(levels[0])
    for level,zone in levels.items():
        stations(zone,level,specs)
        dress(zone)
        depot(zone,zone.site,specs)
    royal(levels[1])
    waterworks(levels[2],specs,origin,streams,bypasses)
    for i,(zone,lift) in enumerate(zip(cabins,specs,strict=True)):
        cabin(zone,lift,i)
        key=f"er_{lift.key}_cage"
        fields=object_data(appearances[key],key,lift.title,dynamic=True)
        fields["TemplateResRef"]=ref(key)
        resources[key+".utp"]=gff_encode("UTP",Record(**fields))
    inhabitants(game,resources,village_zone,levels)
    for zone in zones:
        tiles,reader=terrain_assets(game,zone.site,zone.width,zone.height)
        hak.update(tiles)
        resources.update(zone.pack(reader))
        print(zone.site.key, len(zone.props),"placeablů", flush=True)
    opts=[(f"Jet do {name(level)} · {levels[level].site.title.split(' · ',1)[1]}",f"er_dest{i}")
          for i,level in reversed(tuple(enumerate(FLOORS)))]
    opts.extend((("Nouzově srovnat klec na poslední podestu","er_brake"),("Zavřít ovladač","")))
    resources["er_panel.dlg"]=gff_encode("DLG",conversation("Volba patra vodního zdvihu.",opts))
    resources["er_royalkey.uti"]=gff_encode("UTI",item("er_royalkey",65,"Klíč k pokladnici",
                                                      "Na železné hlavici je značka královského domu.",plot=1))
    resources["er_mithrilore.uti"]=gff_encode("UTI",item("er_mithrilore",24,"Vzorek mithrilové rudy",
                                                        "Stříbřitá žilka v poněkud tmavší hornině.",model=2))
    resources["module.ifo"]=gff_encode("IFO",module_info(zones))
    resources["repute.fac"]=gff_encode("FAC",factions())
    with TemporaryDirectory(prefix="er-nss-") as workdir:
        scripts=Path(workdir)
        (scripts/"er_measure.nss").write_text(f"float ERDeck(int floor) {{ return IntToFloat(floor)*{SHAFT_INTERVAL:g}; }}\n")
        for script in (HERE/"skripty").glob("*.nss"):
            copy2(script,scripts/script.name)
        for i in range(8):
            (scripts/f"er_dest{i}.nss").write_text(f'#include "er_core"\n\nvoid main()\n{{\n    ERChoose(GetPCSpeaker(),{i});\n}}\n')
        compile_scripts(resources,game_path,compiler,scripts)
    output.mkdir(parents=True,exist_ok=True)
    modfile=output/FILE
    hakfile=output/(HAK+".hak")
    write_atomic(hakfile,erf_encode(hak,"HAK"))
    write_atomic(modfile,erf_encode(resources))
    manifest={
        "module":modfile.name,"hak":hakfile.name,"sha256":digest(modfile),"hak_sha256":digest(hakfile),
        "plan_sha256":digest(plan_path),"areas":[z.site.key for z in zones],
        "fittings":{z.site.key:z.props for z in zones},"repairs":{f.key:f.repairs for f in floors},
    }
    (output/"obsah.json").write_text(json.dumps(manifest,ensure_ascii=False,indent=2)+"\n")
    print(f"{modfile}\n{manifest['sha256']}\n{len(zones)} oblastí, {len(hak)} prostředků v HAKu",flush=True)


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    for field in ("plan","game","compiler","output"):
        cli.add_argument(f"--{field}",type=Path,required=True)
    args=cli.parse_args()
    assemble(args.plan.resolve(),args.game.resolve(),args.compiler.resolve(),args.output.resolve())

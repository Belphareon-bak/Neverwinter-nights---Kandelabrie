"""Sestaví samostatnou zkušební kopii modulu s novými zdroji, hranicemi těžby a tavením."""

from argparse import ArgumentParser
from collections import Counter
import json
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory


HERE = Path(__file__).resolve().parent
HVEZDARNA = HERE.parents[1] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVEZDARNA / 'zdroje'), str(HVEZDARNA / 'napojeni')]
from aurora import TYPE, Record, bite, dword, flt, gff_decode, gff_encode, integer, loc, lst, ref, string
from sestav_k1 import read_archive, write_archive


MANIFEST = HERE.parent / 'zdroje-lokaci.json'
SMELT = {'SYENITE': (260, 330, 1000000), 'MITHRAL': (310, 390, 950000),
         'ADAMANTINE': (340, 420, 902500), 'MYRKANDITE': (400, 500, 857375)}
CONTROL = {'MST', 'XST', 'CLU', 'DST', 'FRS', 'CRS', 'DUR'}
UTW = 2058


def overwrite(source, pattern, replacement):
    result, count = re.subn(pattern, replacement, source)
    if count != 1:
        raise ValueError(f'Skript nemá jednoznačnou kotvu {pattern}.')
    return result


def script_sources(resources, profile):
    const = resources['ats_const_skill', TYPE['nss']][1].decode('cp1250')
    for symbol, threshold in profile['prahy_kamenu'].items():
        const = overwrite(const, rf'(CINT_MINELEVEL_{symbol}\s*=\s*)\d+', lambda m: m[1]+str(threshold))
    for symbol, (_, threshold, _) in SMELT.items():
        const = overwrite(const, rf'(CINT_SMELTLEVEL_{symbol}\s*=\s*)\d+', lambda m: m[1]+str(threshold))

    smith = resources['ats_forge_smelt', TYPE['nss']][1].decode('cp1250')
    minima = '\n'.join(f'    if (ore == CINT_MATERIAL_{metal}) return {m};' for metal,(m,_,_) in SMELT.items())
    factors = '\n'.join(f'    if (ore == CINT_MATERIAL_{metal}) return Random(1000000) < {factor};'
                        for metal,(_,_,factor) in SMELT.items() if factor<1000000)
    prefix = f'''int K1SmeltMinimum(int ore, int trivial)
{{
{minima}
    return trivial - 50;
}}

int K1SmeltStep(int ore)
{{
{factors}
    return TRUE;
}}

'''
    smith = overwrite(smith, r'(?=int ATS_CalculateSmeltingSuccess\()', prefix)
    smith = overwrite(smith, r'int iSuccessLevel = iMaterialDifficulty - ATS_GetTradeskill\(oPlayer, CSTR_SKILLNAME_BLACKSMITHING\);',
        '''int skill = ATS_GetTradeskill(oPlayer, CSTR_SKILLNAME_BLACKSMITHING);
    int minimum = K1SmeltMinimum(iOreType, iMaterialDifficulty);
    if (skill < minimum) return CINT_UNSKILLED;
    int width = iMaterialDifficulty - minimum;
    int iSuccessLevel = iMaterialDifficulty - skill;
    if (width > 50 && iSuccessLevel > 0)
        iSuccessLevel = (50 * iSuccessLevel + width - 1) / width;''')
    smith = overwrite(smith, r'if\(iDiceRoll <= \(iBaseSkillGainChance \+ iSkillGainAdjustment\) \)',
                      'if (iDiceRoll <= iBaseSkillGainChance + iSkillGainAdjustment && K1SmeltStep(iOreType))')
    smith = overwrite(smith, r'if\(d100\(1\) <= CINT_SKILLGAIN_FAILURE \)',
                      'if ((width <= 50 || iSuccessLevel > 0) && d100() <= CINT_SKILLGAIN_FAILURE && K1SmeltStep(iOreType))')
    return {
        'ats_const_skill': const, 'ats_forge_smelt': smith,
        'ats_mrock_atk': resources['ats_mrock_atk', TYPE['nss']][1].decode('cp1250'),
        **{name:(HERE/f'{name}.nss').read_text() for name in ('k1h_cyklus','k1h_sber')},
    }


def compile_scripts(resources, planned, compiler, game, folder):
    # Includes in the base module take precedence. Only the reachable source closure is copied.
    jobs = tuple(name for name in planned if name!='ats_const_skill')
    complete = dict(planned)
    pending = list(complete)
    while pending:
        src = complete[pending.pop()]
        for name in re.findall(r'(?m)^\s*#include\s+"([^".]+)(?:\.nss)?"',src):
            key = name.lower()
            if key not in complete and (key,TYPE['nss']) in resources:
                complete[key] = resources[key,TYPE['nss']][1].decode('cp1250')
                pending.append(key)
    for name,value in complete.items():
        (folder/f'{name}.nss').write_bytes(value.encode('cp1250'))
    output = folder/'ncs'
    output.mkdir()
    subprocess.run([str(compiler),'--quiet','--root',str(game),'--userdirectory',str(folder),
                    '--dirs',str(folder),'--nwn-encoding','windows-1250','-j','2','-c','-d',str(output),
                    *[str(folder/f'{name}.nss') for name in jobs]],cwd=folder,check=True,timeout=90)
    for name in planned:
        resources[name,TYPE['nss']] = name,(folder/f'{name}.nss').read_bytes()
    for name in jobs:
        data=(output/f'{name}.ncs').read_bytes()
        if not data.startswith(b'NCS V1.0'):
            raise ValueError(f'Chybí platný zkompilovaný skript {name}.')
        resources[name,TYPE['ncs']] = name,data


def loc_text(record, label):
    _,names=record.value(label)
    value=next(iter(names.values()))
    return value.decode('cp1250') if isinstance(value,bytes) else value


def encoded(resources, name, ext, record):
    kind=UTW if ext=='utw' else TYPE[ext]
    old=resources.get((name,kind))
    resources[name,kind]=(old[0] if old else name,gff_encode(ext,record))


def mining(resources, site, group):
    if sum(group['materialy'].values())!=100:
        raise ValueError(f'Váhy ložisek v {site} musí dát 100 %.')
    record=gff_decode(resources[site,TYPE['git']][1],'cp1250')
    nodes=[r for r in record.value('WaypointList',[]) if r.value('Tag')=='ATS_MSP_WP']
    if len(nodes)!=group['body']:
        raise ValueError(f'{site} má {len(nodes)} značek, podklad pro mísení eviduje {group["body"]}.')
    for r in nodes:
        cfg=loc_text(r,'LocalizedName').split('_')
        assert cfg[0]=='MSP'
        prefix=[t for t in cfg[1:] if t[:3] in CONTROL]
        new=loc('_'.join(['MSP',*prefix,*(f'{code}{weight:02}' for code,weight in group['materialy'].items())]))
        r.fields['LocalizedName']=new
        blueprint=(r.value('TemplateResRef','').lower(),UTW)
        if blueprint in resources and blueprint[0].startswith('wbo_'):
            raw=gff_decode(resources[blueprint][1],'cp1250')
            raw.fields['LocalizedName']=new
            encoded(resources,blueprint[0],'utw',raw)
    encoded(resources,site,'git',record)
    return len(nodes)


def variables(**pairs):
    types={int:(1,integer), float:(2,flt), str:(3,string)}
    # Aurora načítá kód typu proměnné jako DWORD. Pole Value má vlastní typ.
    return lst([Record(0, Name=string(n), Type=dword(types[type(v)][0]), Value=types[type(v)][1](v))
                for n,v in pairs.items()])


def blank_scripts(record):
    for label in tuple(record.fields):
        if label.startswith('On') or label.startswith('Script'):
            record.fields[label]=ref('')


def herbs(resources, site, plant):
    # One invisible manager per species. Resources are private to the new harvesting cycle.
    item=f'k1h_i_{plant["kod"]}'
    shoot=f'k1h_p_{plant["kod"]}'
    manager=f'k1h_m_{plant["kod"]}'
    layout=gff_decode(resources[site,TYPE['git']][1],'cp1250')
    if any((n,k) in resources for n,k in [(item,TYPE['uti']),(shoot,TYPE['utp']),(manager,TYPE['utp'])]):
        raise ValueError(f'{site} má existující variantu tohoto osazení.')
    variant=plant['vzor']
    obj=gff_decode(resources[f'ats_byl_b{variant:02}',TYPE['uti']][1],'cp1250')
    obj.fields.update(Tag=string(item.upper()),TemplateResRef=ref(item),LocalizedName=loc(plant['nazev']))
    obj.fields['StackSize']=obj.fields.get('StackSize', (2,1))[:1]+(1,)
    encoded(resources,item,'uti',obj)

    active=gff_decode(resources[f'ats_bylplant_{variant:02}',TYPE['utp']][1],'cp1250')
    blank_scripts(active)
    active.fields.update(Tag=string(shoot.upper()),TemplateResRef=ref(shoot),LocName=loc(plant['nazev']),
                         Static=bite(0),Plot=bite(1),HasInventory=bite(0),Useable=bite(1),ItemList=lst([]),
                         OnUsed=ref('k1h_sber'),VarTable=variables(k1h_item=item,k1h_min_yield=plant['davka'][0],k1h_max_yield=plant['davka'][1]))
    encoded(resources,shoot,'utp',active)

    shape=gff_decode(resources['ats_invis_gemcut',TYPE['utp']][1],'cp1250')
    blank_scripts(shape)
    setup={f'k1h_{axis}{i}':float(v) for i,pos in enumerate(plant['polohy']) for axis,v in zip('xyz',pos,strict=True)}
    setup.update(k1h_plant=shoot,k1h_reset=plant['obnova_s'],k1h_count=len(plant['polohy']))
    if len(plant['polohy'])!=6 or len({tuple(p) for p in plant['polohy']})!=6:
        raise ValueError(f'{site} potřebuje šest různých míst.')
    shape.fields.update(Tag=string(manager.upper()),TemplateResRef=ref(manager),LocName=loc('Obnova bylin'),
                        Static=bite(0),Plot=bite(1),Useable=bite(0),HasInventory=bite(0),ItemList=lst([]),
                        OnHeartbeat=ref('k1h_cyklus'),VarTable=variables(**setup))
    encoded(resources,manager,'utp',shape)
    x,y,z=plant['polohy'][0]
    shape.ident=9
    shape.fields.update(X=flt(x),Y=flt(y),Z=flt(z-1.0),Bearing=flt(0.0))
    places=layout.value('Placeable List')
    places.append(shape)
    encoded(resources,site,'git',layout)


def assemble(module, output, compiler, game):
    if output.exists() or output.is_symlink():
        raise FileExistsError(output)
    data=json.loads(MANIFEST.read_text())
    header,local,resources=read_archive(module)
    changes=Counter()
    for site,group in data['tezba'].items():
        if (site,TYPE['git']) in resources:
            changes['ložisek']+=mining(resources,site,group)
    for site,plant in data['byliny'].items():
        if (site,TYPE['git']) in resources:
            herbs(resources,site,plant)
            changes['druhů bylin']+=1
    if not changes:
        raise ValueError('Modul neobsahuje žádnou z připravených oblastí.')
    with TemporaryDirectory(prefix='ats-suroviny-',dir=output.resolve().parent) as work:
        folder=Path(work)
        compile_scripts(resources,script_sources(resources,data),compiler.resolve(),game.resolve(),folder)
        staged=folder/'vystup.mod'
        with staged.open('xb') as f:
            write_archive(f,header,local,resources)
        output.hardlink_to(staged)
    return changes


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('module',type=Path)
    parser.add_argument('output',type=Path)
    parser.add_argument('--compiler',required=True,type=Path,help='NWN Script Compiler')
    parser.add_argument('--game',required=True,type=Path,help='Kořen instalace Neverwinter Nights: EE')
    arguments=parser.parse_args()
    changes=assemble(arguments.module,arguments.output,arguments.compiler,arguments.game)
    print(arguments.output,dict(changes))


if __name__=='__main__':
    main()

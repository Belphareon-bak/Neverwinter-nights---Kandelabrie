"""Vytvoří upravené texty půjčoven a předlohy výstroje pro vydání r19."""

from argparse import ArgumentParser
from copy import deepcopy
from pathlib import Path
import sys

HVD = Path(__file__).resolve().parents[3] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVD / 'zdroje'), str(HVD / 'napojeni')]
from aurora import GameResources, TYPE, Record, bite, dword, erf_encode, gff_decode, gff_encode, integer, loc, lst, ref, string, word
from sestav_k1 import read_archive

KIT = {
    'k1h_gs': ('nw_wswgs001', 'Velký meč půjčovny', False),
    'k1h_ss': ('nw_wswss001', 'Krátký meč půjčovny', False),
    'k1h_hammer': ('nw_wblhw001', 'Válečné kladivo půjčovny', False),
    'k1h_staff': ('nw_wdbqs001', 'Hůl půjčovny', False),
    'k1h_robe': ('nw_cloth023', 'Róba půjčovny', True),
    'k1h_armor': ('nw_maarcl048', 'Šupinová zbroj půjčovny', True),
    'k1h_leather': ('nw_maarcl044', 'Kožená zbroj půjčovny', True),
}


def make_kit(records, game):
    def get(name, extension):
        return gff_decode(records[name, TYPE[extension]][1], 'cp1250')
    stock={}
    for key,(blueprint,name,armor) in KIT.items():
        item=get(blueprint,'uti') if (blueprint,TYPE['uti']) in records else gff_decode(game.read(blueprint,'uti'),'cp1250')
        item.fields.update(TemplateResRef=ref(key),Tag=string(key),LocalizedName=loc(name),
                           Description=loc('Základní výstroj zapůjčená žoldákovi.'),Plot=bite(1))
        if not item.value('PropertiesList',[]):
            bonus=deepcopy(gff_decode(game.read('nw_maarcl048' if armor else 'nw_waxmgr009','uti'),'cp1250').value('PropertiesList')[0])
            bonus.fields['CostValue']=bonus.fields['CostValue'][0],1
            item.fields['PropertiesList']=lst([bonus])
        item.fields['VarTable']=lst([Record(0,Name=string(var),Type=dword(1),Value=integer(1))
                                     for var in ('k1hen_stock','k1hen_kit_stock')])
        stock[key+'.uti']=gff_encode('UTI',item)

    crews=[name for (name,kind) in records if kind==TYPE['utc'] and name.startswith(('hench_drowak_', 'hench_druidy_', 'hench_odpady_', 'hench_straze_', 'hench_undead_', 'hench_zoldak_'))]
    assert len(crews)==24
    for name in crews:
        creature=get(name,'utc')
        original_class=creature.value('ClassList')[0].value('Class')
        caster=original_class in (10,17)
        scout=original_class==8 or name=='hench_straze_02'
        weapon=('k1h_staff' if caster else 'k1h_ss' if scout else 'k1h_gs' if name=='hench_straze_01' else 'k1h_hammer')
        armor='k1h_robe' if caster else 'k1h_leather' if scout else 'k1h_armor'
        equip=creature.value('Equip_ItemList',[])
        if not any(item.ident==16 for item in equip):
            equip.append(Record(16,EquippedRes=ref(weapon),Droppable=bite(0)))
        if not any(item.ident==2 for item in equip):
            equip.append(Record(2,EquippedRes=ref(armor),Droppable=bite(0)))
        creature.fields['Equip_ItemList']=lst(equip)
        feats=creature.value('FeatList')
        existing={feat.value('Feat') for feat in feats}
        required={46} if caster else {45,3} if scout else {45,3,4}
        for feat in sorted(required-existing):
            feats.append(Record(feats[0].ident,Feat=word(feat)))
        stock[name+'.utc']=gff_encode('UTC',creature)
    return stock


def add_recovery(dialog):
    entries=dialog.value('EntryList')
    replies=dialog.value('ReplyList')
    eof=deepcopy(replies[0]); ri=len(replies)
    eof.fields.update(Text=loc('Chci si vyzvednout padlého žoldáka.'),Script=ref(''),EntriesList=lst([
        Record(0,Index=dword(len(entries)),Active=ref(''),IsChild=bite(0))]))
    replies.append(eof)
    confirmation=deepcopy(entries[0])
    closing=deepcopy(replies[0])
    closing.fields.update(Text=loc('Děkuji.'),Script=ref(''),EntriesList=lst([]))
    confirmation.fields.update(Text=loc('Podívám se, koho tu pro tebe máme.'),Script=ref('k1hen_claim'),
                               RepliesList=lst([Record(0,Index=dword(len(replies)),Active=ref(''),IsChild=bite(0))]))
    replies.append(closing)
    start_nodes={x.value('Index') for x in dialog.value('StartingList')}
    for index in start_nodes:
        entry=entries[index]
        links=entry.value('RepliesList', [])
        entry.fields['RepliesList']=lst([Record(0,Index=dword(ri),Active=ref('k1hen_fallen'),IsChild=bite(0)),*links])
    entries.append(confirmation)


def conversations(records):
    results={}
    for name in sorted(name for name,kind in records if kind==TYPE['dlg'] and name.startswith(('merchant_','hench_str_')) and 'hench_' in str(records[name,kind][1])) + ['dia_andelka_buff','andelka']:
        source=gff_decode(records[name,TYPE['dlg']][1],'cp1250')
        if name.startswith('merchant_'):
            entries=source.value('EntryList')
            for i,rate in ((1,1000),(3,800),(5,600),(7,400)):
                entries[i].fields['Text']=loc(f'Záloha je {rate*10:,} zl. Při vrácení odečtu ze zálohy {rate:,} zl. za herní den. Zbytek dostaneš zpět.'.replace(',', ' '))
        add_recovery(source)
        results[name+'.dlg']=gff_encode('DLG',source)
    assert len(results)==14, list(results)
    return results


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul_r18', type=Path)
    parser.add_argument('adresar_hry', type=Path)
    parser.add_argument('vystupni_erf', type=Path)
    args = parser.parse_args()
    _, _, records = read_archive(args.modul_r18)
    resources = conversations(records) | make_kit(records, GameResources(args.adresar_hry))
    with args.vystupni_erf.open('xb') as stream:
        stream.write(erf_encode(resources, 'ERF'))

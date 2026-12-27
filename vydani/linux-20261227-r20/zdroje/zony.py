"""Vytvoří změnu hlídek Bílé Žíly z modulu Kandelábrie r19 a zkompilovaného wbm_enter."""

from argparse import ArgumentParser
from copy import deepcopy
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
HVD = HERE.parents[2] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVD / 'zdroje'), str(HVD / 'napojeni')]
from aurora import TYPE, Record, dword, erf_encode, flt, gff_decode, gff_encode, integer, loc, lst, string
from sestav_k1 import read_archive

# Lokální násobek zkušeností, bojové schopnosti určuje původní předloha.
MAUGS = {
    'wbmg_maugfoot': (233, 19, .50),
    'wbmg_mauglieu': (300, 20, .90),
    'wbmg_maugserg': (375, 24, 1.0),
    'wbmg_maugham': (400, 26, 1.0),
    'wbmg_maugcap': (450, 26, 1.15),
}
CAPTAIN_STATIONS = {
    'wbs_maugserv_m', 'wbs_p1_arch_m', 'wbs_maugarm_m', 'wbs_p0_kom_m',
    'wbs_n1_market_m', 'wbs_n2_kov_m', 'wbs_n3_ze_m', 'wbs_n3_zl_m',
}


def get_locals(record):
    return {entry.value('Name'): entry for entry in record.value('VarTable', [])}


def put_local(entries, name, value, kind, field):
    entries[name] = Record(0, Name=string(name), Type=dword(kind), Value=field(value))


def build(module, compiled):
    _, _, resources = read_archive(module)

    def gff(resref, extension):
        return gff_decode(resources[resref, TYPE[extension]][1], 'cp1250')

    output = {'wbm_enter.ncs': compiled.read_bytes(),
              'wbm_enter.nss': (HERE / 'wbm_enter.nss').read_bytes()}

    for name, (hp, cr, xp) in MAUGS.items():
        creature = gff(name, 'utc')
        for field in ('HitPoints', 'CurrentHitPoints', 'MaxHitPoints'):
            creature.fields[field] = (creature.fields[field][0], hp)
        creature.fields['ChallengeRating'] = flt(cr)
        if xp != 1.0:
            entries = get_locals(creature)
            put_local(entries, 'PWFXP_REWARD_MULTIPLIER', xp, 2, flt)
            creature.fields['VarTable'] = lst(list(entries.values()))
        output[name + '.utc'] = gff_encode('UTC', creature)

    anchors = json.loads((HERE / 'seste-pozice.json').read_text(encoding='utf-8'))
    for area, stations in anchors.items():
        git, gic = gff(area, 'git'), gff(area, 'gic')
        waypoints = git.value('WaypointList')
        waypoints_by_tag = {p.value('Tag'): p for p in waypoints}
        comments = gic.value('WaypointList')
        expected = {
            get_locals(t)['wbd_group'].value('Value')
            for t in git.value('TriggerList') if t.value('TemplateResRef') == 'wbm_trigger'
        }
        if expected != set(stations):
            raise ValueError(f'Chybí pozice pro některou hlídku v oblasti {area}.')
        for tag, (x, y, z) in stations.items():
            group = waypoints_by_tag[tag]
            entries = get_locals(group)
            entries.pop('wbm_loop', None)
            put_local(entries, 'wbd_cap', 6, 1, integer)
            if tag in CAPTAIN_STATIONS:
                put_local(entries, 'wbm_captain', 1, 1, integer)
            group.fields['VarTable'] = lst(list(entries.values()))

            waypoint = deepcopy(waypoints_by_tag[tag + '_4'])
            title = group.value('LocalizedName')[1][0].decode('cp1250')
            waypoint.fields.update(Tag=string(tag + '_5'), LocalizedName=loc(title + ' · 6'),
                                   XPosition=flt(x), YPosition=flt(y), ZPosition=flt(z))
            waypoints.append(waypoint)
            comments.append(Record(waypoint.ident, Comment=string(title)))

        output[area + '.git'] = gff_encode('GIT', git)
        output[area + '.gic'] = gff_encode('GIC', gic)

    return output


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul_r19', type=Path)
    parser.add_argument('wbm_enter_ncs', type=Path)
    parser.add_argument('vystupni_erf', type=Path)
    args = parser.parse_args()
    bundle = build(args.modul_r19, args.wbm_enter_ncs)
    with args.vystupni_erf.open('xb') as stream:
        stream.write(erf_encode(bundle, 'ERF'))

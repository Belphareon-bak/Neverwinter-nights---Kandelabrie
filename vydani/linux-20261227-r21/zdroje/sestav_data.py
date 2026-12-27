"""Připraví zdrojové a binární prostředky finální sestavy Kandelábrie I."""

from argparse import ArgumentParser
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[2]
HVD = PROJECT / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVD / 'zdroje'), str(HVD / 'napojeni')]
from aurora import GameResources, TYPE, Record, dword, erf_encode, flt, gff_decode, gff_encode, integer, lst, ref, string
from sestav_k1 import read_archive
import pokladnice
import zoldaci


def locals_of(record):
    return {entry.value('Name'): entry for entry in record.value('VarTable', [])}


def put(entries, name, value, kind=1):
    entries[name] = Record(0, Name=string(name), Type=dword(kind), Value=(flt if kind == 2 else integer)(value))


def store(record, entries):
    record.fields['VarTable'] = lst(list(entries.values()))


def maugs(get, output):
    for suffix, edged, blunt, xp in (('foot', 5, 0, None), ('lieu', 7, 0, 1.0), ('serg', 10, 0, None),
                                     ('ham', 12, 0, 1.10), ('cap', 20, 10, None)):
        key = 'wbmg_maug' + suffix
        npc = get(key, 'utc')
        variables = locals_of(npc)
        put(variables, 'wbmg_edged_imm', edged)
        if blunt:
            put(variables, 'wbmg_blunt_imm', blunt)
        if xp is not None:
            put(variables, 'PWFXP_REWARD_MULTIPLIER', xp, 2)
        store(npc, variables)
        output[key + '.utc'] = gff_encode('UTC', npc)

    data = get('wbmi_plus1', 'git')
    treasury_waypoint = 'wbs_maugtres_m'
    trigger = next(t for t in data.value('TriggerList') if t.value('Tag') == 'wbs_maugtres')
    lower = (24.2, 24.15)
    upper = (29.8, 30.0)
    trigger.fields.update(XPosition=flt(lower[0]), YPosition=flt(lower[1]), ZPosition=flt(0))
    dx, dy = upper[0] - lower[0], upper[1] - lower[1]
    trigger.fields['Geometry'] = lst([Record(3, PointX=flt(x), PointY=flt(y), PointZ=flt(.025))
                                      for x, y in ((0, 0), (dx, 0), (dx, dy), (0, dy))])
    spots = [(27, 26.8), (25, 27.8), (29.2, 27.8), (25, 30.2), (29.2, 30.2), (27, 30.7)]
    by_tag = {p.value('Tag'): p for p in data.value('WaypointList')}
    waypoint = by_tag[treasury_waypoint]
    waypoint.fields.update(XPosition=flt(27), YPosition=flt(26.8), ZPosition=flt(0))
    variables = locals_of(waypoint)
    for label, value in zip(('fromx', 'fromy', 'tox', 'toy'), (*lower, *upper)):
        put(variables, 'wbd_' + label, value, 2)
    store(waypoint, variables)
    for index, (x, y) in enumerate(spots):
        point = by_tag[f'{treasury_waypoint}_{index}']
        point.fields.update(XPosition=flt(x), YPosition=flt(y), ZPosition=flt(0))

    chest = next(p for p in data.value('Placeable List') if p.value('Tag') == 'wb8_tresloot')
    chest.fields['OnOpen'] = ref('wb8_tres_roll')
    store(chest, {k: v for k, v in locals_of(chest).items() if not k.startswith('wb14_')})
    output['wbmi_plus1.git'] = gff_encode('GIT', data)


def tower_chest(get, output):
    # Osobní podíl se řeší z OnOpen. Původní časovač doplňoval obecnou slabou kořist.
    area = get('zvmag01', 'git')
    chest = next(p for p in area.value('Placeable List') if p.value('Tag') == 'ZVPOKLAD')
    template = get('zvpoklad', 'utp')
    for record in (chest, template):
        record.fields.update(OnClosed=ref(''), OnDeath=ref(''))
    output['zvmag01.git'] = gff_encode('GIT', area)
    output['zvpoklad.utp'] = gff_encode('UTP', template)


def prepare(base, game_dir, book, output):
    _, _, records = read_archive(base)
    game = GameResources(game_dir)

    def get(name, ext):
        key = name, TYPE[ext]
        raw = records[key][1] if key in records else game.read(name, ext)
        return gff_decode(raw, 'cp1250')

    changed = {}
    maugs(get, changed)
    tower_chest(get, changed)
    pokladnice.build(book, get, changed, HERE)
    zoldaci.build(get, records, changed)
    output.write_bytes(erf_encode(changed, 'ERF'))


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul', type=Path)
    parser.add_argument('hra', type=Path)
    parser.add_argument('data_pokladnic', type=Path)
    parser.add_argument('vystupni_erf', type=Path)
    args = parser.parse_args()
    prepare(args.modul, args.hra, json.loads(args.data_pokladnic.read_text(encoding='utf-8')), args.vystupni_erf)

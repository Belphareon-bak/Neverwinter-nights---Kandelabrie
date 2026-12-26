"""Vytvoří prostředky pro rozšířené maugské hlídky Bílé Žíly z modulu r17."""

from argparse import ArgumentParser
from copy import deepcopy
from pathlib import Path
import sys

HVD = Path(__file__).resolve().parents[3] / 'dungeony/hvezdarna-druheho-nebe'
sys.path[:0] = [str(HVD / 'zdroje'), str(HVD / 'napojeni')]
from aurora import TYPE, Record, dword, erf_encode, flt, gff_decode, gff_encode, integer, loc, lst, ref, string
from sestav_k1 import read_archive



def variables(record, **updates):
    variables = {var.value('Name'): var for var in record.value('VarTable', [])}
    for key, value in updates.items():
        kind, field = {int: (1, integer), float: (2, flt), str: (3, string)}[type(value)]
        variables[key] = Record(0, Name=string(key), Type=dword(kind), Value=field(value))
    record.fields['VarTable'] = lst(list(variables.values()))


def find(records, tag):
    return next(record for record in records if record.value('Tag') == tag)


def trigger_group(trigger):
    return next(var.value('Value') for var in trigger.value('VarTable') if var.value('Name') == 'wbd_group')


def position(record, point):
    x, y, z = point
    record.fields.update(XPosition=flt(x), YPosition=flt(y), ZPosition=flt(z))


def add_patrol(git, gic, tag, title, bounds, points, *, guard=False):
    triggers = git.value('TriggerList')
    waypoints = git.value('WaypointList')
    template = next(trigger for trigger in triggers if trigger.value('TemplateResRef') == 'wbm_trigger')
    template_group = trigger_group(template)
    group_tag = tag + '_m'
    left, bottom, right, top, z = bounds

    trigger = deepcopy(template)
    trigger.fields.update(Tag=string(tag), LocalizedName=loc(title))
    position(trigger, (left, bottom, z))
    for vertex, (x, y) in zip(trigger.value('Geometry'), ((left, bottom), (right, bottom), (right, top), (left, top)), strict=True):
        vertex.fields.update(PointX=flt(x - left), PointY=flt(y - bottom), PointZ=flt(0.025))
    variables(trigger, wbd_group=group_tag)
    triggers.append(trigger)
    gic.value('TriggerList').append(Record(trigger.ident, Comment=string(title)))

    group = deepcopy(find(waypoints, template_group))
    group.fields.update(Tag=string(group_tag), LocalizedName=loc(title))
    position(group, points[0])
    variables(group, wbd_fromx=left, wbd_fromy=bottom, wbd_tox=right, wbd_toy=top,
              wbm_guard=int(guard), wbm_loop=int(not guard),
              wbm_elite='wbmg_maugham' if guard else '', wbm_elite_escort='wbmg_maugserg' if guard else '')
    waypoints.append(group)
    gic.value('WaypointList').append(Record(group.ident, Comment=string(title)))
    for index, point in enumerate(points):
        wp = deepcopy(find(waypoints, f'{template_group}_{index}'))
        wp.fields.update(Tag=string(f'{group_tag}_{index}'), LocalizedName=loc(f'{title} · {index + 1}'))
        position(wp, point)
        variables(wp, wbd_parent=group_tag)
        waypoints.append(wp)
        gic.value('WaypointList').append(Record(wp.ident, Comment=string(title)))


def build(module, compiled):
    _, _, resources = read_archive(module)

    def gff(resref, extension):
        return gff_decode(resources[resref, TYPE[extension]][1], 'cp1250')

    output = {'wbm_enter.ncs': compiled.read_bytes(),
              'wbm_enter.nss': Path(__file__).with_name('wbm_enter.nss').read_bytes()}
    for base, name, cr, multiplier in (
        ('wbmg_maugfoot', 'wbmg_maugfxp', 19, .50),
        ('wbmg_mauglieu', 'wbmg_mauglxp', 20, .65),
    ):
        creature = gff(base, 'utc')
        creature.fields.update(TemplateResRef=ref(name), ChallengeRating=flt(cr))
        variables(creature, PWFXP_REWARD_MULTIPLIER=multiplier)
        output[name + '.utc'] = gff_encode('UTC', creature)

    patrols = {
        'wbmi_sestup': ('wbs_p0_hall', 'Vstupní síň · hlídka Maugů', (52.25, 15.6, 95.75, 17.8, 0.),
                       ((73.4, 20.25, 0.), (62.5, 17.2, 0.), (78.6, 18.3, 0.), (67.8, 19.2, 0.), (82.5, 16.8, 0.))),
        'wbmi_mesto': ('wbs_n1_market', 'Kupecká podesta · hlídka Maugů', (56.2, 61.9, 69.8, 66.15, 0.),
                       ((62.7, 62.9, 0.), (60.7, 65.2, 0.), (68.4, 64.9, 0.), (65.8, 62.8, 0.), (67.4, 67.1, 0.))),
        'wbmi_plus2': ('wbs_p2_water', 'Přítok k výtahům · stráž Maugů', (62.2, 73.05, 86.8, 79.9, 2.),
                       ((75.6, 77.0, 3.18), (70.3, 74.4, 2.332), (79.5, 75.7, 3.021),
                        (67.4, 76.2, 2.703), (82.2, 74.3, 1.026))),
    }
    for area, patrol in patrols.items():
        git, gic = gff(area, 'git'), gff(area, 'gic')
        if area == 'wbmi_plus2':
            add_patrol(git, gic, *patrol, guard=True)
        else:
            for trigger in git.value('TriggerList'):
                if trigger.value('TemplateResRef') == 'wbm_trigger':
                    variables(find(git.value('WaypointList'), trigger_group(trigger)), wbm_loop=1)
            add_patrol(git, gic, *patrol)
        output[area + '.git'] = gff_encode('GIT', git)
        output[area + '.gic'] = gff_encode('GIC', gic)

    treasury = gff('wbmi_plus1', 'git')
    variables(find(treasury.value('WaypointList'), 'wbs_maugtres_m'),
              wbm_guard=1, wbm_elite='wbmg_maugcap', wbm_elite_escort='wbmg_maugham')
    output['wbmi_plus1.git'] = gff_encode('GIT', treasury)
    return output


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('modul_r17', type=Path)
    parser.add_argument('wbm_enter_ncs', type=Path)
    parser.add_argument('vystupni_erf', type=Path)
    args = parser.parse_args()
    bundle = build(args.modul_r17, args.wbm_enter_ncs)
    with args.vystupni_erf.open('xb') as stream:
        stream.write(erf_encode(bundle, 'ERF'))

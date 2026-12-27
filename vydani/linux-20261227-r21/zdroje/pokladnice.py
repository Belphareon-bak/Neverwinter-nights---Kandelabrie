"""Převede uložené volby pokladnic na předlohy a tabulky losování NWN."""

from copy import deepcopy
import re

from aurora import TYPE, Record, bite, dword, gff_decode, gff_encode, loc, lst, ref, string, word

KIND = {'Zbraň': 1, 'Zbroj': 2, 'Štít': 3, 'Helma': 4, 'Prsten': 5, 'Amulet': 6}
CRITICAL = {'2k6': 10, '2k8': 11, '2k10': 13}
ELEMENT = {'elektřina': (9, 2), 'oheň': (10, 3), 'kyselina': (6, 0), 'zvuk': (13, 4), 'chlad': (7, 1)}
EXTRAS = {
    'Disciplína +2': (52, 3, 25, 2), 'Odemykání +2': (52, 9, 25, 2),
    'Všímavost +2': (52, 17, 25, 2), 'Naslouchání +2': (52, 6, 25, 2),
    'Skrývání +2': (52, 5, 25, 2), 'Čarozpyt +2': (52, 16, 25, 2),
    'Záchrana na Reflexy +1': (41, 3, 2, 1), 'Záchrana na Vůle +1': (41, 2, 2, 1),
    'Záchrana na Výdrž +1': (41, 1, 2, 1), 'Výdrž proti jedu +2': (40, 13, 2, 2),
    'Mighty +2': (45, 0, 2, 2),
}


def prop(kind, subtype=0, table=0, cost=0):
    return Record(0, PropertyName=word(kind), Subtype=word(subtype), CostTable=bite(table),
                  CostValue=word(cost), Param1=bite(255), Param1Value=bite(255), ChanceAppear=bite(100))


def item(get, source, key, name, desc, props, tag=None, keep_level=False):
    data = get(source, 'uti')
    data.fields.update(TemplateResRef=ref(key), Tag=string(tag or key), LocalizedName=loc(name),
                       Description=loc(desc), DescIdentified=loc(desc), PropertiesList=lst(props),
                       Plot=bite(0), Stolen=bite(0), Identified=bite(1))
    keep = {'k1at_level'} if keep_level else set()
    data.fields['VarTable'] = lst([v for v in data.value('VarTable', []) if v.value('Name') in keep])
    return gff_encode('UTI', data)


def read_rows(book, tab, indices, mincols, approval, comment):
    data = book[tab]
    for row in indices:
        values = {letter: data.get(f'{letter}{row}') for letter in mincols}
        status = (data.get(f'{approval}{row}') or '').strip().upper()
        note = (data.get(f'{comment}{row}') or '').strip()
        if status == 'NE':
            continue
        if status not in ('', 'ANO') or note:
            raise ValueError(f'{tab}, řádek {row} má vlastní pokyn: {status} {note}')
        if values.get('A') is not None:
            yield values


def tower(book, get, out, lines):
    rows = list(read_rows(book, 'Železná Věž', range(5, 57), 'ABCDEFGHIJKLMNOPQRSTU', 'Y', 'Z'))
    desc = 'Výstroj z pokladu pána Železné věže.'
    compiled = []
    for row in rows:
        number, kind, name = row['A'], KIND[row['B']], row['C']
        source_match = re.search(r'ats_[a-z0-9_]+', row['D'])
        source = source_match.group() if source_match else 'nw_wdbqs001'
        staff = source_match is None
        assert not staff or 'Hůl' in name
        original = get(source, 'uti').value('PropertiesList', [])
        order = int(row['F'][0]) if row['F'] and row['F'][0].isdigit() else 0
        if kind == 1:
            combat = 56 if row['E'].startswith('Útok') else 6
            properties = [prop(combat, table=2, cost=4)]
            if not staff:
                properties.extend([prop(43), prop(11, table=10, cost=2),
                                   prop(74, table=4, cost=CRITICAL[row['H']])])
        elif kind in (2, 3):
            properties = [p for p in original if p.value('PropertyName') in (1, 11, 20, 22)]
        elif kind == 4:
            properties = [prop(1, table=2, cost=3), prop(22, 4, 6, 2), prop(51, table=2, cost=1)]
        else:
            properties = [p for p in original if p.value('PropertyName') in (0, 1, 3)]

        extra = row['K']
        if staff:
            properties.append(prop(*EXTRAS['Čarozpyt +2']))
        elif extra not in ('—', '', None):
            properties.append(prop(*EXTRAS[extra]))
        mask = sum(1 << i for i, col in enumerate('MNOPQRSTU') if row[col] == '●')
        if not mask or not properties:
            raise ValueError(f'Chybí skupina nebo vlastnosti předmětu {number}.')
        key = f'k1zv_loot{number:02}'
        out[key + '.uti'] = item(get, source, key, name, desc, properties, keep_level=kind != 4)
        compiled.append((key, kind, mask, order, int(staff)))
    lines.extend(['const int K1_ZV_COUNT = ' + str(len(compiled)) + ';', '',
                  'struct K1ZVReward { string blueprint; int kind; int mask; int elements; int staff; };',
                  '', 'struct K1ZVReward K1ZVDescribe(int index)', '{', '    struct K1ZVReward reward;',
                  '    switch (index)', '    {'])
    for idx, (key, kind, mask, order, staff) in enumerate(compiled):
        lines.extend([f'        case {idx}:',
                      f'            reward.blueprint = "{key}";',
                      f'            reward.kind = {kind};',
                      f'            reward.mask = {mask};',
                      f'            reward.elements = {order};',
                      f'            reward.staff = {staff};',
                      '            break;'])
    lines.extend(['    }', '    return reward;', '}', ''])


def vein(book, get, out, lines):
    rows = list(read_rows(book, 'Bílá Žíla', range(13, 31), 'ABCDEFGHI', 'L', 'M'))
    axe = [('ats_c_w001_e_mit', 'handaxe'), ('wb14_slotbaxe3', 'battleaxe'),
           ('wb8_slotaxe3', 'dwarvenaxe'), ('ats_c_w004_e_mit', 'greataxe'),
           ('nw_wdbax001', 'doubleaxe')]
    armor = ['ats_c_a002_e_mit', 'ats_c_a004_e_mit', 'ats_c_a005_e_mit', 'ats_c_a008_e_mit']
    shields = ['nw_ashsw001', 'ats_c_av0804', 'ats_c_av0792']
    types = {'Sekera': [], 'Zbroj': [], 'Štít': [], 'Kámen': []}
    for row in rows:
        number, kind, name = row['A'], row['B'], row['C']
        key = f'k1bz_loot{number:02}'
        if kind == 'Kámen':
            get(row['I'], 'uti')
            types[kind].append(row['I'])
            continue
        types[kind].append(key)
        if kind == 'Sekera':
            source, suffix = axe[number - 1]
            damage, visual = ELEMENT[row['D'].lower()]
            critical = CRITICAL[re.search(r'2k\d+', row['G']).group()]
            props = [prop(6, table=2, cost=3), prop(16, damage, 4, 8), prop(16, 0, 4, 7),
                     prop(74, table=4, cost=critical), prop(83, visual)]
            for slots in (1, 2):
                out[key + str(slots) + '.uti'] = item(
                    get, source, key + str(slots), name, f'Výjimečná sekera s místem na {slots} slotové kameny.'
                    if slots == 2 else 'Výjimečná sekera s místem na jeden slotový kámen.',
                    props, f'slot_{slots}_0_{suffix}')
        else:
            source = (armor if kind == 'Zbroj' else shields)[number - (6 if kind == 'Zbroj' else 10)]
            _, extra = row['G'].split(' %, ')
            damage, _ = ELEMENT[re.search(r'imunita (.+?) \d', row['F']).group(1)]
            for quality in (1, 2):
                props = [prop(1, table=2, cost=3), prop(20, damage, 5, quality)]
                if kind == 'Zbroj':
                    props.append(prop(22, 2, 6, 3))
                if quality == 2:
                    extra_key = extra[0].upper() + extra[1:]
                    props.append(prop(*EXTRAS[extra_key]))
                out[key + str(quality) + '.uti'] = item(
                    get, source, key + str(quality), name,
                    'Výjimečná cechovní výstroj Bílé Žíly.' if quality == 2 else 'Cechovní výstroj Bílé Žíly.',
                    props)
    for name, kind in zip(('Axe','Armor','Shield','Gem'), types):
        entries = types[kind]
        if len(entries) < (2 if name == 'Axe' else 1):
            raise ValueError(f'Los skupiny {kind} nemá dost předmětů.')
        lines.append(f'const int K1_BZ_{name.upper()}_COUNT = {len(entries)};')
        lines.extend(['', f'string K1BZ{name}(int index)', '{', '    switch (index)', '    {'])
        lines.extend(f'        case {i}: return "{key}";' for i, key in enumerate(entries))
        lines.extend(['    }', '    return "";', '}', ''])


def build(book, get, records, sources):
    overview = book['Přehled']
    parameters = {
        'K1_ZV_SECOND': round(100 * overview['C14']), 'K1_ZV_GOLD_MIN': overview['C15'],
        'K1_ZV_GOLD_MAX': overview['C16'], 'K1_BZ_GOLD_MIN': overview['C21'],
        'K1_BZ_GOLD_MAX': overview['C22'], 'K1_BZ_EXCEPTIONAL': round(100 * overview['C26']),
        'K1_BZ_GEM_CHANCE': round(100 * overview['C27']),
    }
    assert overview['C13'] == 1 and overview['C23'] == 2 and overview['C24'] == 1
    assert overview['C17'] == .05 and overview['C20'] == .20
    lines = [f'const int {key} = {value};' for key, value in parameters.items()] + ['']
    tower(book, get, records, lines)
    vein(book, get, records, lines)
    (sources / 'k1_loot_table.nss').write_text('\n'.join(lines), encoding='cp1250')

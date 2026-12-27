"""Připraví služební výstroj a upraví nabídku půjčoven pro denní žold."""

from copy import deepcopy
from aurora import TYPE, Record, bite, dword, gff_encode, integer, loc, lst, ref, string
from pokladnice import prop

COMPANIES = ('straz', 'zoldak', 'odpadl', 'druid', 'drow', 'undead')


def build_gear(get, out):
    # Základní předlohy dodávají vzhled. Veškeré vlastnosti vycházejí z úrovně služby.
    boots = ('nw_it_mboots001', 'Boty půjčovny')
    ring = ('nw_it_mring001', 'Prsten půjčovny')
    amulet = ('nw_it_mneck001', 'Amulet půjčovny')
    belt = ('nw_it_mbelt001', 'Opasek půjčovny')
    weapon = [
        ('nw_wswgs001', 'Obouruční meč půjčovny'), ('nw_wblhw001', 'Válečné kladivo půjčovny'),
        ('ats_c_w101_e_mit', 'Dýka půjčovny'), ('nw_wdbqs001', 'Bojová hůl půjčovny'),
        ('nw_wdbqs001', 'Bojová hůl půjčovny'),
    ]
    martial_armor = [
        ('ats_c_a001_e_mit', 'Kroužková košile půjčovny'),
        ('ats_c_a003_e_mit', 'Kroužkové brnění půjčovny'),
        ('ats_c_a002_e_mit', 'Šupinové brnění půjčovny'),
        ('ats_c_a004_e_mit', 'Hrudní plát půjčovny'),
        ('ats_c_a005_e_mit', 'Plátové brnění půjčovny'),
        ('ats_c_a005_e_mit', 'Plátové brnění půjčovny'),
        ('ats_c_a008_e_mit', 'Rytířská zbroj půjčovny'),
    ]
    for role, main_hand in enumerate(weapon):
        for tier in range(7):
            enhancement = (0, 1, 1, 2, 2, 3, 3)[tier]
            guard_bonus = (1, 1, 2, 2, 2, 3, 3)[tier]
            skill_bonus = (1, 2, 2, 3, 3, 4, 4)[tier]
            melee = role <= 1
            scout = role == 2
            mage = role == 3
            fey = role == 4
            main_props = [prop(6, table=2, cost=enhancement)] if enhancement else []
            body_props = [prop(1, table=2, cost=enhancement)] if enhancement else []
            if tier >= 4 and (melee or scout) or tier >= 2 and fey or tier == 6 and mage:
                damage = (2, 0, 6, 5, 10)[role]
                dice = 7 if tier == 6 and not mage else 6
                main_props.append(prop(16, damage, 4, dice))
            if mage and tier >= 2:
                main_props.append(prop(52, 16, 25, 2 if tier >= 5 else 1))
            if tier >= 5 and (melee or scout):
                body_props.append(prop(23, (2, 0, 6)[role], 7, 1))

            ring_props = [prop(52, 3 if melee else 17 if scout else 1, 25, skill_bonus)]
            if fey:
                ring_props = [prop(23, 10, 7, 2 if tier >= 5 else 1)] if tier >= 2 else [prop(52, 1, 25, 1)]
            neck_props = [prop(1, table=2, cost=guard_bonus)] if melee else [prop(41, 3 if scout else 2, 2, guard_bonus)]
            belt_props = [prop(0, 0 if melee else 3 if mage else 5, 1, guard_bonus)]
            if scout:
                belt_props = [prop(52, 9, 25, skill_bonus)]
                if tier >= 2:
                    belt_props.append(prop(52, 2, 25, 3 if tier >= 5 else 2 if tier >= 3 else 1))
            feet_props = [prop(1, table=2, cost=enhancement)] if tier else []
            if not tier:
                if melee:
                    feet_props.append(prop(41, 1, 2, 1))
                elif not scout:
                    feet_props.append(prop(52, 16 if mage else 6, 25, 1))
            if scout:
                feet_props.append(prop(52, 8, 25, skill_bonus))
            body = martial_armor[tier] if melee else ('k1h_leather', 'Kožená zbroj půjčovny') if scout else ('k1h_robe', 'Róba půjčovny')
            kit = [(main_hand, main_props), (body, body_props), (ring, ring_props),
                   (amulet, neck_props), (belt, belt_props), (boots, feet_props)]
            for index, ((source, name), properties) in enumerate(kit):
                key = f'k1hg_{role}{tier}{index}'
                desc = 'Služební výstroj žoldáka. Lepší vybavení mu může svěřit jeho najímatel.'
                record = get(source, 'uti')
                record.fields.update(TemplateResRef=ref(key), Tag=string(key), LocalizedName=loc(name),
                                     Description=loc(desc), DescIdentified=loc(desc), PropertiesList=lst(properties),
                                     Plot=bite(1), Stolen=bite(0), Identified=bite(1),
                                     VarTable=lst([Record(0, Name=string('k1hen_stock'), Type=dword(1), Value=integer(1)),
                                                   Record(0, Name=string('k1hen_kit_stock'), Type=dword(1), Value=integer(1))]))
                out[key + '.uti'] = gff_encode('UTI', record)


def link(index, condition=''):
    return Record(0, Index=dword(index), Active=ref(condition), IsChild=bite(0))


def dialogs(get, out):
    for family in COMPANIES:
        for name in ('merchant_' + family, 'hench_str_' + family):
            dialog = get(name, 'dlg')
            entries, replies = dialog.value('EntryList'), dialog.value('ReplyList')
            for entry in entries:
                entry.fields['RepliesList'] = lst([ln for ln in entry.value('RepliesList', [])
                                                   if ln.value('Active') != 'k1hen_fallen'])
            if name.startswith('merchant_'):
                for i, wage in ((1, 2000), (3, 1500), (5, 1000), (7, 500)):
                    entries[i].fields['Text'] = loc(
                        f'První den stojí {wage} zl. Další den se platí podle aktuální úrovně žoldáka.')
            else:
                for entry in entries:
                    if entry.value('Script') == 'hench_payday':
                        entry.fields['Text'] = loc('Žoldák ukončí službu a vrátí ti svěřené věci.')
            out[name + '.dlg'] = gff_encode('DLG', dialog)

    dialog = get('69_hench_conv01', 'dlg')
    entries, replies = dialog.value('EntryList'), dialog.value('ReplyList')
    starter = next(link.value('Index') for link in dialog.value('StartingList')
                   if link.value('Active') == 'x0_d2_hen_master')
    offer, dialog_index = len(replies), len(entries)
    reply = deepcopy(replies[0])
    reply.fields.update(Text=loc('Chci doplatit žold.'), Script=ref(''), EntriesList=lst([link(dialog_index)]))
    replies.append(reply)
    answer = deepcopy(entries[starter])
    answer.fields.update(Text=loc('Podíváme se na výplatu.'), Script=ref('k1hen_settle'), RepliesList=lst([]))
    entries.append(answer)
    entry = entries[starter]
    entry.fields['RepliesList'] = lst([link(offer, 'k1hen_owes'), *entry.value('RepliesList')])
    out['69_hench_conv01.dlg'] = gff_encode('DLG', dialog)


def build(get, _records, out):
    build_gear(get, out)
    dialogs(get, out)

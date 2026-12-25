"""Obnoví Sněhové údolí a propojí existující průchod v Sedle s Rozsedlinou."""

from aurora import TYPE, gff_decode, gff_encode, loc, string


def retarget(resources, area, tag, old_target, target, label):
    key = area, TYPE['git']
    resource_name, raw = resources[key]
    objects = gff_decode(raw, 'latin1')
    gate, = (trigger for trigger in objects.value('TriggerList') if trigger.value('Tag') == tag)
    landing, = (row for row in gate.value('VarTable') if row.value('Name') == 'landing')
    if gate.value('LinkedTo') != old_target or landing.value('Value') != old_target:
        raise ValueError(f'Přechod {tag} má neočekávaný cíl.')
    gate.fields['LinkedTo'] = string(target)
    gate.fields['LocalizedName'] = loc(label.encode('cp1250'))
    landing.fields['Value'] = string(target)
    resources[key] = resource_name, gff_encode('git', objects, 'latin1')


def restore_approach(resources, original):
    retarget(resources, 'sevkanddr', 'kv_s_v', 'kv_v_sedlo', 'kv_a_udoli', 'Výstup k Hvězdárně')
    retarget(resources, 'kv_vystup', 'kv_a_v', 'kv_v_vystup', 'kv_s_udoli', 'Do Sněhového Sedla')
    for extension in ('are', 'git', 'gic'):
        key = 'draudo', TYPE[extension]
        resources[key] = original[key]

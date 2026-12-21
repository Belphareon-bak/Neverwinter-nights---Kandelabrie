"""Reward blueprint and the damage dice used by playable forms."""

from shlex import split

from content import prop, reward_item
from module_io import table


def shape_seal(prototypes):
    key = "hvd_shape_seal"
    name = "Měňavcova božská pečeť"
    prototypes[key] = reward_item(
        key, 24, name,
        "Měňavec ji aktivuje před proměnou. Základní kostky útoku příští podoby přidá také jako božské "
        "zranění. Účinek trvá do konce podoby. Dvě použití za odpočinek, společná pro všechny pečeti.",
        properties=(prop(15, 335, 3, 9),), model=11, plot=1)
    return "prize", key, name


def add_shape_damage_dice(game, columns, rows):
    dice_column, sides_column = (columns.index(name) for name in ("NumDice", "Die"))
    known = {(parts[dice_column], parts[sides_column]) for parts in map(split, rows.values())}
    for name, sides_key in (("iprp_monstcost", "Die"), ("baseitems", "DieToRoll")):
        source_columns, source_rows = table(game.read(name, "2da"))
        for line in source_rows.values():
            fields = dict(zip(source_columns, split(line)))
            count, sides = fields["NumDice"], fields[sides_key]
            if not (count.isdecimal() and sides.isdecimal() and int(count) and int(sides)):
                continue
            if (count, sides) in known:
                continue
            known.add((count, sides))
            label = f"{count}d{sides}"
            rank = int(count) * (int(sides) + 1) * 3 // 4
            rows[max(rows) + 1] = f"**** {label} 1.75 {count} {sides} {rank} **** 0"

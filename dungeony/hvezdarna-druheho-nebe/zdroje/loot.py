"""Reward blueprints and loot on the Observatory's existing furnishings."""

import re
import shlex

from aurora import TYPE, bite, loc, lst, ref, string
from content import item, prop, reward_item
from iounart import stone_assets
from module_io import edit, put, table, table_data
from seal_reward import add_shape_damage_dice, shape_seal
from sejf import BOWS, CRITICAL_COST, ENHANCEMENT, KEEN, MIGHTY, RAINBOW_COST, allow_reward_properties, rewards
from world import variables


WEAPONS = (
    (22, "Dýka"), (0, "Krátký meč"), (42, "Kukri"), (40, "Kama"),
    (38, "Ruční sekera"), (37, "Lehké kladivo"), (9, "Lehký palcát"),
    (60, "Srp"), (1, "Dlouhý meč"), (51, "Rapír"), (53, "Šavle"),
    (41, "Katana"), (3, "Jedenapůlruční meč"), (2, "Bitevní sekera"),
    (108, "Trpasličí válečná sekera"), (5, "Válečné kladivo"), (4, "Lehký cep"),
    (47, "Řemdih"), (28, "Kyj"), (58, "Kopí"), (10, "Halapartna"),
    (13, "Obouruční meč"), (18, "Velká sekera"), (35, "Těžký cep"),
    (55, "Kosa"), (50, "Bojová hůl"),
)
EPIC_BOOKS = (
    (530, "Pekelná koule"), (531, "Prach mumie"), (532, "Dračí rytíř"),
    (533, "Epická mágovská zbroj"), (534, "Velká zkáza"), (535, "Epická ochrana"),
)
STONES = (
    ("Síla +2", 1, 0), ("Obratnost +2", 1, 1), ("Odolnost +2", 1, 2),
    ("Inteligence +2", 1, 3), ("Moudrost +2", 1, 4), ("Charisma +2", 1, 5),
    ("Obranné číslo +2", 2, 0), ("Všechny záchranné hody +5", 3, 0),
    ("Oheň 15", 4, 0), ("Chlad 15", 4, 1), ("Elektřina 15", 4, 2),
    ("Kyselina 15", 4, 3), ("Zvuk 15", 4, 4), ("Fyzické zranění +10", 5, 0),
)
SCROLLS = (
    (30, "Řetězový blesk"), (129, "Velké prolomení kouzel"), (139, "Uzdravení"),
    (257, "Plášť kouzel"), (107, "Ohnivá bouře"), (212, "Předtucha"),
    (309, "Hrozivé vadnutí"), (358, "Sluneční výboj"), (183, "Hromadné uzdravení"),
    (130, "Velký plášť kouzel"), (274, "Zastavení času"),
)

# Additional iprp_damagecost rows used by Observatory equipment.
DICE = ((31, "4d4", 4, 4, 18), (32, "4d6", 4, 6, 24),
        (RAINBOW_COST, "1d3", 1, 3, 2), (CRITICAL_COST, "3d10", 3, 10, 25))

# The stock multipart weapon models start at 011 for design 1, steel finish.
WEAPON_STYLE = {"model": 11, "ModelPart2": 11, "ModelPart3": 11}
ASTRAL_VISUAL = prop(83, 5, 255, 0)  # The same silver-gold effect as the astral spear.
LANTERN_BOW_MIDDLE = 91
LANTERN_AMMO_COST = 16
# The attack and enhancement item properties use the larger bonus to hit.
ITHREN_ATTACK = prop(56, 0, 2, 6)

LOOT_PLACES = {
    "hvd_camp": ((2, "Stůl výpravy pod zadní stěnou"),),
    "hvd_dome": ((2, "Pult měření polohy hvězd"), (1, "Stolec pro kontrolu cejchování okulárů")),
    "hvd_gate": ((2, "Pult pro údržbu výzbroje stráže"), (3, "Koš s čistými knoty"),
                 (3, "Bedna se zásobami"), (0, "Skříň na výstroj")),
    "hvd_halls": ((1, "Police starých protokolů"), (1, "Archiv průchodů a clon"),
                  (2, "Pult s indexem filtrů"), (2, "Výdejní zásuvky obsluhy clon"),
                  (3, "Značené bedny s náhradními rámy"), (0, "Zásuvky starých služebních protokolů"),
                  (0, "Evidenční zásuvky se značkami filtrů")),
    "hvd_steps": ((2, "Stůl obsluhy prvního schodiště"), (1, "Skříň horní hlídky")),
    "hvd_study": ((1, "Police na pracovní svazky"), (1, "Archiv vyřazených map"),
                  (2, "Zásuvky na měření výšek"), (0, "Police na pláště a přikrývky")),
    "hvd_top": ((2, "Zápisový stůl stráže pod schody"), (2, "Pracovní stůl obsluhy záchytu")),
    "hvd_walks": ((2, "Stůl na výměnu knotů a doplnění oleje"),),
    "hvd_works": ((2, "Stůl s přípravkem na kování obrub"), (1, "Skříňky na mapy pro příchozí"),
                  (3, "Bedna s nerozbalenými polotovary"), (0, "Police náhradních okulárů")),
}


def lantern_bow_assets(game):
    assets = {}
    for bow in ("wbwln", "wbwsh"):
        source = f"{bow}_m_011"
        model = f"{bow}_m_{LANTERN_BOW_MIDDLE:03d}"
        if (model, TYPE["mdl"]) in game.index or ("i" + model, TYPE["tga"]) in game.index:
            raise ValueError(f"Lantern bow model slot {model} is already in use")
        # Ranged weapons ship without a holy overlay. Light the middle part itself
        # and preserve the stock grip, bowstring animation and inventory silhouette.
        original = game.read(source, "mdl").decode("ascii")
        lines = []
        for line in re.sub(source, model, original, flags=re.IGNORECASE).splitlines():
            lines.append(line)
            if line.startswith(f"node trimesh g_{model}"):
                lines.append("  selfillumcolor 0.64 0.50 0.28")
            elif line == "node skin BowString":
                lines.append("  selfillumcolor 0.5 0.25 0.8")
        assets[f"{model}.mdl"] = ("\n".join(lines) + "\n").encode("ascii")
        assets[f"i{model}.tga"] = game.read("i" + source, "tga")
    return assets


def lantern_ammo_assets(game, prototypes):
    key = "hvd_lucerna_sip"
    prototypes[key] = item(key, 20, "Šíp Poslední lucerny", "Při zásahu přidává 2k6 božského zranění.",
                           properties=(prop(16, 8, 4, 10),), model=13, plot=1)
    prototypes[key].fields.update(Cursed=bite(1), Dropable=bite(0), Pickpocketable=bite(0))
    columns, rows = table(game.read("iprp_ammocost", "2da"))
    if LANTERN_AMMO_COST in rows:
        raise ValueError(f"Unlimited ammo row {LANTERN_AMMO_COST} is already in use")
    rows[LANTERN_AMMO_COST] = f"1044 Lantern_Arrows 9 {key} **** ****"
    return {"iprp_ammocost.2da": table_data(columns, rows)}


def reward_assets(game, prototypes):
    assets = lantern_bow_assets(game)
    assets.update(lantern_ammo_assets(game, prototypes))
    catalogue = []
    columns, rows = table(game.read("baseitems", "2da"))
    size_column = columns.index("WeaponSize")
    tiers = {1: (10, 11), 2: (10, 11), 3: (10, 13), 4: (11, 32)}
    for base, name in WEAPONS:
        divine, critical = tiers[int(shlex.split(rows[base])[size_column])]
        key = f"hvw_{base}"
        label = f"{name} nebeské hlídky +5"
        prototypes[key] = reward_item(key, base, label, "Celkový předmětový bonus k útoku +6.",
                                     properties=(ENHANCEMENT, ITHREN_ATTACK, prop(16, 8, 4, divine),
                                                 prop(74, 0, 4, critical), ASTRAL_VISUAL),
                                     **WEAPON_STYLE)
        catalogue.append(("prize", key, f"Zbraň · {name} +5"))
    key = "hvw_monk"
    prototypes[key] = reward_item(key, 36, "Rukavice nebeské hlídky +5",
                                 "Celkový předmětový bonus k neozbrojenému útoku +6.",
                                 properties=(ENHANCEMENT, ITHREN_ATTACK, prop(16, 8, 4, 10),
                                                     prop(74, 0, 4, 11), ASTRAL_VISUAL))
    catalogue.append(("prize", key, "Zbraň · Rukavice mnicha +5"))
    for spell, name in EPIC_BOOKS:
        key = f"hvb_{spell}"
        prototypes[key] = item(key, 74, f"Ithrenova kniha · {name}",
                               f"Kniha umožňuje seslat epické kouzlo {name} jednou mezi odpočinky. "
                               "Vyžaduje Čarozpyt 30 včetně bonusů.",
                               model=6, plot=1, properties=(prop(15, spell, 3, 8),))
        catalogue.append(("prize", key, f"Kniha · {name}"))
    for index, (name, kind, value) in enumerate(STONES):
        key = f"hvi_{index}"
        model = 220 + index
        description = ("Od 10. úrovně. Každá postava může aktivovat jeden kámen mezi úspěšnými odpočinky. "
                       "Účinek trvá do dokončení odpočinku.")
        if kind == 2:
            description = "Přidává +2 k úhybnému AC při vyhodnocení útoku i na stropu úhybných bonusů výstroje. " + description
        elif kind == 5:
            description = "Přidává +10 fyzického zranění k zásahům zbraní. " + description
        prototypes[key] = item(key, 29, f"Iounský kámen · {name}", description, model=model,
                               properties=(prop(15, 335, 3, 8),))
        assets.update(stone_assets(game, model, index))
        prototypes[key].fields["VarTable"] = variables(hvd_ioun_kind=kind, hvd_ioun_value=value)
        catalogue.append(("stone", key, name))
    for spell, name in SCROLLS:
        key = f"hvl_sc{spell}"
        prototypes[key] = item(key, 75, f"Svitek · {name}", f"Jednorázový svitek kouzla {name}.",
                               properties=(prop(15, spell, 3, 1),))
        catalogue.append(("scroll", key, name))
    for base, name in BOWS:
        key = f"hvw_{base}"
        label = f"{name} nebeské hlídky +5"
        critical = 13 if base == 8 else 11
        prototypes[key] = reward_item(
            key, base, label, "Luk si vytváří neomezené šípy za 2k6 božského zranění.",
            properties=(ENHANCEMENT, ITHREN_ATTACK, MIGHTY, KEEN,
                        prop(61, 0, 14, LANTERN_AMMO_COST), prop(74, 0, 4, critical), ASTRAL_VISUAL),
            **(WEAPON_STYLE | {"ModelPart2": LANTERN_BOW_MIDDLE}))
        catalogue.append(("prize", key, f"Zbraň · {label}"))
    catalogue.append(shape_seal(prototypes))
    assets.update(rewards(prototypes, WEAPONS, WEAPON_STYLE))

    choices = "\n".join(f'{index} {kind} {key} "{name}"'
                        for index, (kind, key, name) in enumerate(catalogue))
    assets["hvd_odmeny.2da"] = f"2DA V2.0\n\n    Kind Resource Title\n{choices}\n".encode("cp1250")
    columns, rows = table(game.read("iprp_damagecost", "2da"))
    for index, label, dice, sides, rank in DICE:
        if index in rows:
            raise ValueError(f"Damage cost row {index} is already in use")
        rows[index] = f"**** {label} 1.75 {dice} {sides} {rank} **** 1"
    add_shape_damage_dice(game, columns, rows)
    assets["iprp_damagecost.2da"] = table_data(columns, rows)
    assets["itemprops.2da"] = allow_reward_properties(game.read("itemprops", "2da"))
    return assets


def _label(entry):
    return entry.value("LocName", (0, {}))[1].get(0, b"").decode("cp1250")


def _inventory(entry, tag, kind):
    if entry.value("Useable") or entry.value("HasInventory"):
        raise ValueError(f"Already used as an interaction: {_label(entry)}")
    fields = entry.value("VarTable", []) + variables(hvd_loot_kind=kind)[1]
    entry.fields.update(Tag=string(tag), Static=bite(0), Useable=bite(1), HasInventory=bite(1),
                        OnOpen=ref("hvd_loot_open"), ItemList=lst([]),
                        VarTable=lst(fields))


def update_areas(resources):
    """Apply the same furnishing changes to the standalone and Aurora-edited builds."""
    for area, choices in LOOT_PLACES.items():
        git = edit(resources, area, "git")
        props = git.value("Placeable List")
        for index, (kind, name) in enumerate(choices):
            entry = next(prop for prop in props if _label(prop) == name)
            tag = f"hvloot_{area[4:]}_{index}"
            _inventory(entry, tag, kind)
            template = entry.value("TemplateResRef")
            if template and (template, TYPE["utp"]) in resources:
                blueprint = edit(resources, template, "utp")
                _inventory(blueprint, tag, kind)
                put(resources, template, "utp", blueprint)
        if area == "hvd_study":
            safe = next(prop for prop in props if prop.value("Tag") == "hvd_study_cache")
            safe.fields.update(OnOpen=ref("hvd_loot_open"), OnInvDisturbed=ref("hvd_safe_take"))
        put(resources, area, "git", git)
    remove_guard_chests(resources)


def remove_guard_chests(resources):
    git, gic = (edit(resources, "hvd_top", kind) for kind in ("git", "gic"))
    placed = git.value("Placeable List")
    comments = gic.value("Placeable List")
    for index in reversed(range(len(placed))):
        entry = placed[index]
        if entry.value("Tag").startswith("hvd_reward_") or _label(entry).startswith("Výstroj hlídky · "):
            resources.pop((entry.value("TemplateResRef"), TYPE["utp"]), None)
            placed.pop(index)
            comments.pop(index)
    put(resources, "hvd_top", "git", git)
    put(resources, "hvd_top", "gic", gic)

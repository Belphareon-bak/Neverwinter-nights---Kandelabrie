"""The curator's equipment and the choices available to each character."""

from shlex import split

from content import ARMOR, prop, reward_item
from module_io import table, table_data


RAINBOW_COST = 33
CRITICAL_COST = 34
BOWS = ((8, "Dlouhý luk"), (11, "Krátký luk"))
OTHER_WEAPONS = (
    (12, "Dvoučepelový meč"), (32, "Oboustranný palcát"), (33, "Dvojitá sekera"),
    (95, "Trojzubec"), (111, "Bič"),
)
OTHER_RANGED = ((6, "Těžká kuše"), (7, "Lehká kuše"), (61, "Prak"))
ELEMENTS = (6, 7, 9, 10, 13)  # Acid, cold, electricity, fire, sonic.
RAINBOW = tuple(prop(16, damage, 4, RAINBOW_COST) for damage in (*ELEMENTS[:4], 5))
RAINBOW_DAMAGE = "Přidává po 1k3 bodu ohnivého, kyselinového, elektrického, chladového a magického zranění."
CRITICAL_DAMAGE = "Při potvrzeném kritickém zásahu přidává 3k10 bodů zranění."

REGEN = prop(51, 0, 2, 1)
TRUE_SEEING = prop(71, 0, 255, 0)
ENHANCEMENT = prop(6, 0, 2, 5)
MIGHTY = prop(45, 0, 2, 7)
KEEN = prop(43, 0, 255, 0)
MASSIVE_CRITICAL = prop(74, 0, 4, CRITICAL_COST)
BIGBY = tuple(prop(15, spell, 3, uses)
              for spell, uses in ((390, 13), (391, 12), (392, 10), (393, 10), (394, 10)))


def armor(value):
    return prop(1, 0, 2, value)


def ability(score, value=6):
    return prop(0, score, 1, value)


def rewards(prototypes, weapons, weapon_style):
    def prize(key, base, title, *properties, description="", **style):
        prototypes[key] = reward_item(key, base, title, description or "Osobní poklad ze sejfu správkyně.",
                                      properties=properties, **style)

    prize("hvl_gloves", 36, "Bojové duhové rukavice mnicha",
          prop(56, 0, 2, 5), *RAINBOW, model=4, description=RAINBOW_DAMAGE)
    prize("hvl_mbelt", 21, "Opasek hvězdného mnicha", armor(6), ability(1), REGEN, model=4)
    prize("hvl_mamulet", 19, "Amulet hvězdného mnicha", armor(6), ability(4), REGEN, model=4)
    prize("hvl_mhood", 17, "Kápě hvězdného mnicha", armor(6), ability(4), REGEN, TRUE_SEEING, model=21)

    for suffix, score in (("i", 3), ("c", 5)):
        prize(f"hvl_robe_{suffix}", 16, "Róba hvězdopravce", armor(5), ability(score), ability(2, 2),
              ArmorPart_Torso=1)
    for suffix, score in (("i", 3), ("c", 5), ("w", 4)):
        prize(f"hvl_band_{suffix}", 17, "Čelenka nebeského vidění", armor(5), ability(score),
              REGEN, TRUE_SEEING, model=13)

    for profession, max_circle in ((1, 6), (2, 9), (3, 9), (9, 9), (10, 9)):
        slots = tuple(prop(13, profession, 13, circle) for circle in range(1, max_circle + 1))
        prize(f"hvl_ring_{profession}", 52, "Prsten správkyně +5", armor(5), REGEN, *slots, model=7)
    prize("hvl_staff", 50, "Hůl Bigbyho rukou +5", ENHANCEMENT, *BIGBY, **weapon_style)
    prize("hvl_harp", 29, "Harfa Bigbyho rukou +5", *BIGBY, model=4,
          description="Harfou lze sesílat Bigbyho ruce. Použití se obnovují po odpočinku.")
    prize("hvl_amulet", 19, "Amulet nebeské stezky", armor(5), ability(4), REGEN, model=6)

    prize("hvl_drobe", 16, "Lehká zbroj noční hlídky", armor(6), ability(2, 2), ArmorPart_Torso=1)
    prize("hvl_dhood", 17, "Kápě noční hlídky", armor(6), ability(1), REGEN, TRUE_SEEING, model=7)
    prize("hvl_dbelt", 21, "Opasek noční hlídky", armor(6), ability(1), REGEN, model=2)
    prize("hvl_dgloves", 36, "Rukavice noční hlídky", armor(6), ability(2, 2), model=2)

    prize("hvl_plate", 16, "Zbroj hvězdné stráže", armor(6), ability(2, 1), REGEN, **ARMOR)
    prize("hvl_shield", 57, "Pavéza hvězdné stráže", armor(6), ability(2, 1), REGEN, model=11)
    prize("hvl_helm", 17, "Přilbice hvězdné stráže", armor(6), ability(0), TRUE_SEEING, model=2)
    prize("hvl_belt", 21, "Opasek hvězdné stráže", armor(6), ability(0), model=3)
    prize("hvl_dd_shield", 57, "Duhová pavéza trpasličího obránce", armor(6),
          *(prop(23, damage, 7, 1) for damage in ELEMENTS), model=21)

    for base, name in BOWS:
        prize(f"hvl_aa_{base}", base, f"{name} hvězdných lučištníků",
              prop(56, 0, 2, 6), ENHANCEMENT, MIGHTY, MASSIVE_CRITICAL, KEEN,
              description=CRITICAL_DAMAGE, **weapon_style)

    # Keep the feat lookup aligned with the generated weapon blueprints.
    weapon_rows = {}
    for kind, choices in (("Melee", (*weapons, *OTHER_WEAPONS)), ("Bow", BOWS), ("Ranged", OTHER_RANGED)):
        for base, name in choices:
            weapon_rows[base] = kind
            if kind == "Melee":
                prize(f"hvl_holy_{base}", base, f"{name} svatého mstitele",
                      ENHANCEMENT, prop(16, 5, 4, 7), prop(16, 8, 4, 7), prop(74, 0, 4, 13),
                      prop(82, 13, 26, 9), ability(5), **weapon_style)
            prize(f"hvl_as_{base}", base, f"{name} duhového stínu",
                  ENHANCEMENT, *((MIGHTY,) if kind == "Bow" else ()), *RAINBOW, MASSIVE_CRITICAL, ability(3),
                  description=f"{RAINBOW_DAMAGE} {CRITICAL_DAMAGE}", **weapon_style)
            if kind != "Bow":
                prize(f"hvl_rg_{base}", base, f"{name} duhových stop",
                      ENHANCEMENT, *RAINBOW, MASSIVE_CRITICAL, ability(4),
                      description=f"{RAINBOW_DAMAGE} {CRITICAL_DAMAGE}", **weapon_style)

    pools = {
        "monk": ("hvl_gloves", "hvl_mbelt", "hvl_mamulet", "hvl_mhood"),
        "dex": ("hvl_drobe", "hvl_dhood", "hvl_dbelt", "hvl_dgloves"),
        "martial": ("hvl_plate", "hvl_shield", "hvl_helm", "hvl_belt"),
    }
    for profession in (1, 9, 10):
        suffix = "i" if profession == 10 else "c"
        pools[f"arcane{profession}"] = (f"hvl_robe_{suffix}", f"hvl_ring_{profession}",
                                         "hvl_staff", f"hvl_band_{suffix}")
    for profession in (2, 3):
        pools[f"divine{profession}"] = ("hvl_amulet", f"hvl_ring_{profession}", "hvl_band_w")

    pool_rows = {index: f"{group} {key}" for index, (group, key) in
                 enumerate((group, key) for group, items in pools.items() for key in items)}
    return {
        "hvd_studyloot.2da": table_data(("Group", "Resource"), pool_rows),
        "hvd_studyarms.2da": table_data(("BaseItem", "Type"), {
            index: f"{base} {kind}" for index, (base, kind) in enumerate(weapon_rows.items())
        }),
    }


def allow_reward_properties(data):
    columns, rows = table(data)
    for column, properties in (("21_Glove", (6, 74, 83)), ("1_Ranged", (6, 16, 43))):
        for property_id in properties:
            row = split(rows[property_id])
            row[columns.index(column)] = "1"
            rows[property_id] = " ".join(row)
    return table_data(columns, rows)

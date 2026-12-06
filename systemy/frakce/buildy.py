"""Kariéry, výbava a zaklínadla verbovaných postav Kandelábrie."""

from collections import Counter
import re
import shlex

from aurora import SHORT, Record, bite, flt, integer, loc, lst, ref, word


NAMES = ("Mág", "Střelec", "Klerik", "Bojovník", "Zabiják")
MAX_LEVEL = 40
PRICES = {15: 10000, 20: 20000, 25: 30000, 30: 40000}
TIERS = {15: "Řadový", 20: "Silný", 25: "Elitní", 30: "Profesionální"}

# Pořadí bloků odpovídá jednotlivým úrovním od 1 do 40.
CAREERS = (
    (("SORCERER", 12), ("BLACKGUARD", 2), ("SORCERER", 26)),
    (("FIGHTER", 6), ("WIZARD", 1), ("ARCANE_ARCHER", 33)),
    (("FIGHTER", 4), ("CLERIC", 36)),
    (("FIGHTER", 6), ("WEAPON_MASTER", 7), ("ROGUE", 3), ("FIGHTER", 4), ("WEAPON_MASTER", 18), ("FIGHTER", 2)),
    (("ROGUE", 7), ("ASSASSIN", 3), ("SHADOWDANCER", 1), ("ASSASSIN", 20), ("SHADOWDANCER", 9)),
)

ATTRIBUTES = (
    ("Cha", (14, 12, 14, 12, 8, 18)),
    ("Dex", (12, 18, 14, 14, 10, 8)),
    ("Wis", (14, 10, 14, 10, 18, 10)),
    ("Str", (16, 14, 14, 14, 10, 8)),
    ("Dex", (12, 18, 12, 16, 10, 8)),
)

FEATS = (
    ((1, "POWER_ATTACK"), (3, "CLEAVE"), (6, "COMBAT_CASTING"), (9, "SPELL_PENETRATION"),
     (12, "GREATER_SPELL_PENETRATION"), (14, "PRESTIGE_DARK_BLESSING"), (18, "EXTEND_SPELL"),
     (21, "EPIC_SPELL_PENETRATION")),
    ((1, "POINT_BLANK_SHOT"), (1, "WEAPON_FOCUS_LONGBOW"), (2, "RAPID_SHOT"),
     (4, "WEAPON_SPECIALIZATION_LONGBOW"), (6, "IMPROVED_CRITICAL_LONGBOW"), (9, "PRESTIGE_IMBUE_ARROW"),
     (11, "PRESTIGE_SEEKER_ARROW_1"), (15, "PRESTIGE_HAIL_OF_ARROWS"), (21, "EPIC_PROWESS")),
    ((1, "WEAPON_FOCUS_LIGHT_MACE"), (3, "EXTEND_SPELL"), (4, "WEAPON_SPECIALIZATION_LIGHT_MACE"),
     (6, "COMBAT_CASTING"), (9, "EMPOWER_SPELL"), (12, "IMPROVED_CRITICAL_LIGHT_MACE"), (21, "EPIC_PROWESS")),
    ((1, "DODGE"), (1, "WEAPON_FOCUS_LONG_SWORD"), (2, "MOBILITY"), (3, "EXPERTISE"),
     (4, "SPRING_ATTACK"), (6, "WHIRLWIND_ATTACK"), (7, "WEAPON_OF_CHOICE_LONGSWORD"),
     (7, "KI_DAMAGE"), (9, "IMPROVED_CRITICAL_LONG_SWORD"), (13, "KI_CRITICAL"),
     (12, "WEAPON_SPECIALIZATION_LONG_SWORD"), (21, "EPIC_PROWESS")),
    ((1, "DODGE"), (3, "MOBILITY"), (6, "WEAPON_FINESSE"), (9, "WEAPON_FOCUS_SHORT_SWORD"),
     (11, "HIDE_IN_PLAIN_SIGHT"), (15, "IMPROVED_CRITICAL_SHORT_SWORD"), (21, "EPIC_PROWESS")),
)

SKILLS = (
    ("CONCENTRATION", "SPELLCRAFT", "HIDE"),
    ("DISCIPLINE", "SPOT", "LISTEN"),
    ("CONCENTRATION", "SPELLCRAFT", "HEAL"),
    ("DISCIPLINE", "PARRY", "TUMBLE"),
    ("HIDE", "MOVE_SILENTLY", "TUMBLE", "SPOT", "LISTEN"),
)

EQUIPMENT = (
    {2: "nw_aarcl001", 16: "nw_wblml001"},
    {2: "nw_aarcl004", 16: "nw_wbwln001", 1 << 11: "nw_wamar001"},
    {2: "nw_aarcl004", 16: "nw_wblml001", 32: "nw_ashsw001"},
    {2: "nw_aarcl004", 16: "nw_wswls001", 32: "nw_ashsw001"},
    {2: "nw_aarcl001", 16: "nw_wswss001"},
)

# Volby jsou v pořadí, v jakém se naplní knihy kouzel jednotlivých úrovní.
MAGE_BUFFS = (
    "HASTE", "IMPROVED_INVISIBILITY", "STONESKIN", "GREATER_STONESKIN", "PREMONITION",
    "MIND_BLANK", "TRUE_SEEING", "GREATER_MAGIC_WEAPON", "PROTECTION_FROM_ELEMENTS",
    "GHOSTLY_VISAGE", "ENDURANCE", "BULLS_STRENGTH", "CATS_GRACE", "MAGE_ARMOR", "ENDURE_ELEMENTS",
)
CLERIC_BUFFS = (
    "DEATH_WARD", "FREEDOM_OF_MOVEMENT", "SPELL_RESISTANCE", "TRUE_SEEING", "REGENERATE",
    "GREATER_MAGIC_WEAPON", "MAGIC_VESTMENT", "PROTECTION_FROM_ELEMENTS", "AID", "BULLS_STRENGTH",
    "ENDURANCE", "BLESS", "ENDURE_ELEMENTS",
)
MAGE_ATTACK = ("ISAACS_GREATER_MISSILE_STORM", "CHAIN_LIGHTNING", "ISAACS_LESSER_MISSILE_STORM",
               "CONE_OF_COLD", "MAGIC_MISSILE")
CLERIC_ATTACK = ("HARM", "SEARING_LIGHT")
CLERIC_HEAL = ("HEAL", "GREATER_RESTORATION", "CURE_CRITICAL_WOUNDS", "CURE_SERIOUS_WOUNDS",
               "CURE_MODERATE_WOUNDS", "CURE_LIGHT_WOUNDS")


def class_levels(role, level):
    progression = [name for name, count in CAREERS[role - 1] for _ in range(count)]
    if len(progression) != MAX_LEVEL:
        raise ValueError(f"{NAMES[role - 1]} má {len(progression)} úrovní.")
    return Counter(progression[:level])


class Rules:
    def __init__(self, resources):
        source = resources.read("nwscript", "nss").decode("cp1252")
        self.ids = {name: int(number) for name, number in
                    re.findall(r"^\s*int\s+([A-Z][A-Z_0-9]+)\s*=\s*(\d+)\s*;", source, re.M)}
        lines = [line for line in resources.read("spells", "2da").decode("cp1252").splitlines()[1:] if line.strip()]
        columns = lines[0].split()
        self.spells = {}
        for line in lines[1:]:
            row = shlex.split(line, comments=False, posix=True)
            self.spells[int(row[0])] = dict(zip(columns, row[1:]))

    def id(self, category, name):
        return self.ids[category + "_" + name]

    def spell_level(self, name, class_name):
        spell_id = self.id("SPELL", name)
        column = "Cleric" if class_name == "CLERIC" else "Wiz_Sorc"
        value = self.spells[spell_id][column]
        return int(value) if value.isdecimal() else None


def spell_fields(rules, class_name, count):
    if class_name not in ("SORCERER", "CLERIC", "WIZARD"):
        return {}
    if class_name == "CLERIC":
        unlocked = min(9, (count + 1) // 2)
        repertoire = CLERIC_HEAL + CLERIC_BUFFS + CLERIC_ATTACK
    elif class_name == "SORCERER":
        unlocked = min(9, max(1, count // 2))
        repertoire = MAGE_ATTACK + MAGE_BUFFS
    else:
        unlocked, repertoire = 1, ("MAGE_ARMOR", "MAGIC_MISSILE")
    output = {}
    for level in range(1, unlocked + 1):
        spells = [rules.id("SPELL", spell) for spell in repertoire if rules.spell_level(spell, class_name) == level]
        if not spells:
            continue
        if class_name == "SORCERER":
            output[f"KnownList{level}"] = lst([Record(3, Spell=word(spell)) for spell in spells[:6]])
        else:
            capacity = 1 if class_name == "WIZARD" else 6
            ready = [spells[i % len(spells)] for i in range(capacity)]
            output[f"MemorizedList{level}"] = lst([
                Record(3, Spell=word(spell), SpellMetaMagic=bite(0), SpellFlags=bite(1)) for spell in ready
            ])
    return output


def configure(unit, rules, role, level, drow):
    counts = class_levels(role, level)
    stats = dict(zip(("Str", "Dex", "Con", "Int", "Wis", "Cha"), ATTRIBUTES[role - 1][1]))
    stats[ATTRIBUTES[role - 1][0]] += level // 4
    feats = [rules.id("FEAT", feat) for at, feat in FEATS[role - 1] if at <= level]
    proficiencies = ["ARMOR_PROFICIENCY_LIGHT", "WEAPON_PROFICIENCY_SIMPLE"]
    if role != 5:
        proficiencies.extend(("ARMOR_PROFICIENCY_MEDIUM", "ARMOR_PROFICIENCY_HEAVY",
                             "WEAPON_PROFICIENCY_MARTIAL", "SHIELD_PROFICIENCY"))
    else:
        proficiencies.append("WEAPON_PROFICIENCY_ROGUE")
    feats.extend(rules.id("FEAT", feat) for feat in proficiencies)
    if role == 5:
        dice = (counts["ASSASSIN"] + 1) // 2
        if dice:
            feats.append(rules.id("FEAT", f"PRESTIGE_DEATH_ATTACK_{dice}"))
    body = ("LFoot", "RFoot", "LShin", "RShin", "LThigh", "RThigh", "Pelvis", "Torso", "Neck",
            "LFArm", "RFArm", "LBicep", "RBicep", "LHand", "RHand")
    wanted = {rules.id("SKILL", skill): level + 3 for skill in SKILLS[role - 1]}
    if role == 1:
        wanted[rules.id("SKILL", "HIDE")] = 5
    hp = 8 + sum(count * ({"SORCERER": 4, "WIZARD": 4, "FIGHTER": 10, "WEAPON_MASTER": 10}
                          .get(cl, 8)) for cl, count in counts.items()) + level * (stats["Con"] - 10) // 2
    unit.fields.update(
        FirstName=loc(NAMES[role - 1].encode("cp1250")),
        ClassList=lst([Record(2, Class=integer(rules.id("CLASS_TYPE", cl)), ClassLevel=(SHORT, count),
                              **spell_fields(rules, cl, count)) for cl, count in counts.items()]),
        FeatList=lst([Record(1, Feat=word(feat)) for feat in feats]),
        SkillList=lst([Record(0, Rank=bite(wanted.get(i, 0))) for i in range(28)]),
        Equip_ItemList=lst([Record(slot, EquippedRes=ref(item)) for slot, item in EQUIPMENT[role - 1].items()]),
        HitPoints=(SHORT, hp), MaxHitPoints=(SHORT, hp), CurrentHitPoints=(SHORT, hp),
        Plot=bite(0), Conversation=ref("kf_paid_dlg"),
        LawfulChaotic=bite(50), GoodEvil=bite(15 if role in (1, 5) else 50),
        NaturalAC=bite(min(7, level // 5)), ChallengeRating=flt(float(level)),
        ScriptDeath=ref("kf_paid_death"), ScriptDialogue=ref("kf_talk"),
        ScriptAttacked=ref("kf_paid_attk"), ScriptSpellAt=ref("kf_paid_attk"),
        **{ability: bite(score) for ability, score in stats.items()},
    )
    unit.fields.update({f"BodyPart_{part}": bite(1) for part in body})
    if role == 2 and not drow:
        unit.fields.update(Race=bite(1), Appearance_Type=word(1), Appearance_Head=bite(13))
    return unit

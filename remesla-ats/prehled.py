"""Vypočti a ověř pokrytí výrobků ze vzácných kovů v návrhu ATS."""

import argparse
import csv
import re
from collections import Counter, defaultdict
from pathlib import Path


MATICE = Path(__file__).with_name("pokryti-vzacnych-kovu.csv")
KOVY = ("Mithril", "Adamantin", "Myrkandit")
STAVY = ("V KATALOGU", "JEN VÝJIMEČNÁ", "V ARCHIVU", "CHYBÍ")
VELIKOST_RADY = {
    "Těžba": 1,
    "Tavení": 1,
    "Zbroje": 16,
    "Helmy": 16,
    "Štíty": 6,
    "Zbraně": 62,
    "Nástroje": 9,
    "Střelivo": 3,
    "Zlatnictví": 112,
}
VARIANTY_SPERKU = {
    (brus, kvalita)
    for brus in ("Běžný", "Ideální")
    for kvalita in ("Běžná", "Výjimečná")
}


def nacti_matici():
    with MATICE.open(encoding="utf-8", newline="") as soubor:
        return list(csv.DictReader(soubor, delimiter=";"))


def over_matici(radky):
    rozsah = Counter((r["Kov"], r["Obor"]) for r in radky)
    cil = {(kov, obor): pocet for kov in KOVY for obor, pocet in VELIKOST_RADY.items()}
    if rozsah != cil:
        raise ValueError("Chybí nebo přebývá výrobek ve skupině kovu a řemesla.")

    podle_resrefu = {r["ResRef"]: r for r in radky}
    if len(podle_resrefu) != len(radky):
        raise ValueError("ResRef se v matici opakuje.")

    sperky = defaultdict(set)
    for r in radky:
        resref = r["ResRef"]
        if not resref or not re.fullmatch(r"[a-z0-9_]{1,16}", resref) or r["Stav"] not in STAVY:
            raise ValueError(f"Neplatný ResRef nebo stav u {resref}.")
        for pole in ("Minimum ATS", "Triviální od"):
            if r[pole] and not r[pole].isdecimal():
                raise ValueError(f"Neplatná hodnota {pole} u {resref}.")

        if r["Obor"] == "Zlatnictví":
            sperky[r["Kov"], r["Výrobek"]].add((r["Brus"], r["Kvalita"]))
        if "_e_" in resref:
            normalni = podle_resrefu.get(resref.replace("_e_", "_n_", 1))
            if normalni is None:
                raise ValueError(f"Chybí řádek běžného protějšku pro {resref}.")
            pouze_vyjimecna = r["Stav"] != "CHYBÍ" and normalni["Stav"] == "CHYBÍ"
            if pouze_vyjimecna != (r["Stav"] == "JEN VÝJIMEČNÁ"):
                raise ValueError(f"Stav výjimečné předlohy neodpovídá běžnému kusu u {resref}.")

    for (kov, vyrobek), varianty in sperky.items():
        if varianty != VARIANTY_SPERKU:
            raise ValueError(f"Chybí brus nebo kvalita u {kov}, {vyrobek}.")
    vyrobky = {vyrobek for _, vyrobek in sperky}
    prsteny = {v.removeprefix("Prsten · ") for v in vyrobky if v.startswith("Prsten · ")}
    amulety = {v.removeprefix("Amulet · ") for v in vyrobky if v.startswith("Amulet · ")}
    ocekavane_sperky = {(kov, vyrobek) for kov in KOVY for vyrobek in vyrobky}
    if len(vyrobky) != 28 or len(prsteny) != 14 or prsteny != amulety or set(sperky) != ocekavane_sperky:
        raise ValueError("Každý kov potřebuje prsten a amulet pro všech 14 kamenů.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--kov", choices=KOVY, help="Omezí součty na vybraný kov.")
    parser.add_argument("--obor", choices=VELIKOST_RADY, help="Omezí součty na vybraný obor.")
    volby = parser.parse_args()

    try:
        radky = nacti_matici()
        over_matici(radky)
    except (OSError, ValueError, KeyError) as chyba:
        parser.exit(1, f"{chyba}\n")

    soucty = defaultdict(Counter)
    for r in radky:
        if (volby.kov and r["Kov"] != volby.kov) or (volby.obor and r["Obor"] != volby.obor):
            continue
        soucty[r["Kov"], r["Obor"]][r["Stav"]] += 1

    print("Kov;Obor;" + ";".join(STAVY) + ";Celkem")
    celkem = Counter()
    for (kov, obor), po_stavech in sorted(soucty.items()):
        celkem.update(po_stavech)
        zobraz(kov, obor, po_stavech)
    zobraz("CELKEM", "", celkem)


def zobraz(kov, obor, po_stavech):
    hodnoty = [str(po_stavech[stav]) for stav in STAVY]
    print(";".join((kov, obor, *hodnoty, str(sum(po_stavech.values())))))


if __name__ == "__main__":
    main()

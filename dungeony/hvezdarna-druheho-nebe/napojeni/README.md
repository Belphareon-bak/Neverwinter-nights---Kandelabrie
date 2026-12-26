# Hvězdná hora v Kandelábrii I

## Finální sestava s výlohami

Sestavovač `sestav_final.py` spojí původní Kandelábrii I, ověřený horský přístup, poslední samostatnou Hvězdárnu a revizi městských výloh. Vedle samostatného modulu potřebuje `hvd_obs_v24.hak` a `hvd_optika.hak` ze stejné revize. Vytvoří `Kandelabrie - Finalni sestava.mod`, sloučený HAK `kand_hvezdarna.hak` a soupis kontrolních součtů. Používá původní vstupní lokaci, světové události a českou textovou tabulku Kandelábrie. V profilu potřebuje původní HAKy a čtyři HAKy horského přístupu. Výsledný modul používá původní HAKy, tři terénní HAKy horského přístupu a sloučený HAK prostředků Hvězdárny.

Oblasti dungeonu mají předponu **Hvězdárna -** a schválené načítací ilustrace. Na prahy navazují kamenné a mosazné vložky. Ze stávajícího výstupu v Sněhovém Sedle se jde původní horní stezkou přes Sněhové Údolí a Rozsedlinu k lávce před Horským táborem. [Kompletní vydání r10 a ověření původního přístupu](../../../vydani/linux-20261226-r10/README.md)

V Horském táboře se u ohniště odpočívá klávesou **R** s přikrývkou a zásobami. Vlož syrové maso do ohniště, zavři jeho inventář a zvol **Upéci maso**. Odbočku k Hvězdárně v táboře označuje Kámen vyvolených.

V Rozsedlině střeží odbočku pod ledem prastarý ledový drak. Objeví se v doupěti při vstupu prvního hráče do Rozsedliny a po porážce se obnoví až při restartu modulu. Základní vlastnosti, životy a přirozené obranné číslo vycházejí z Arg’Kraha v Dračí jeskyni na Blatech. Drak používá mrazivý dech, Kužel mrazu, Ledovou bouři a ledový štít. Z postav přítomných v dosahu při jeho porážce si každá může jednou z ostatků vyzvednout 2 000–4 000 zl., jednu kovovou zbraň +4 a zbraň se třemi sloty. Každý podíl má vlastní 20% šanci na silný slotový kámen ze sady K1.

Větrov, přístav v Kandaháru a Předměstí Yue mají po šesti veřejných výlohách. Nabídky a potvrzené tržby využívají databázi výloh a stávající bankovní účet postavy. Provozní data hlavní Kandelábrie dodává její serverový profil. [Rozmístění výloh](../../../verejne-vylohy/README.md)

```bash
python3 sestav_final.py \
  --base "/cesta/Kandelabrie201126.mod" \
  --mountain "/cesta/Kandelabrie - Hvezdna hora.mod" \
  --market "/cesta/Kandelabrie - Trziste revize.mod" \
  --observatory "../moduly/Hvezdarna druheho nebe.mod" \
  --profile "/cesta/profilu NwN" \
  --game "/cesta/ke hre/game" \
  --compiler "/cesta/nwn_script_comp" \
  --output "/cesta/k/nove-slozce"
```

## Samostatné vydání Hvězdné hory

Napojení přidává Hvězdárnu s jedenácti oblastmi a horský výstup. Přístup vede přes **Hvězdná hora - Rozsedlina** a **Hvězdná hora - Tábor**. Oblasti dungeonu začínají předponou **Hvězdárna -**. Horní stezka je ověřená od horního nástupu. Z původních dolních příchodů v Sedle a Údolí na ni ještě chybí schůdný svah. [Mapa přístupu a popisky](../podklady/README.md#přístup-z-kandelábrie-i)

## Potřebné soubory

| Soubor nebo sada | Použití |
| --- | --- |
| **Neverwinter Nights: Enhanced Edition** | Spuštění modulu |
| **`Kandelabrie201126.mod`** | Původní vstup pro sestavení. SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66` |
| **20 původních HAKů** | Pět souborů Kandelábrie I a patnáct souborů Community Expansion Packu 2 |
| **Čtyři HAKy Hvězdné hory** | Součást ZIPu napojení. Obsahují prostředky dungeonu, horský terén a návaznosti. |
| **`kand_002.tlk`** | Původní česká textová tabulka Kandelábrie |
| **Původní databáze Kandelábrie** | Plné chování serverových funkcí. Čistá lokální instalace bez ní při startu hlásí chybějící tabulky, například `module_variables` a `IBS_PRICE`. |

[Stáhnout napojení a čtyři přiložené HAKy](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/latest/download/napojeni-hvezdna-hora.zip) · [Strojový soupis závislostí a kontrolních součtů](obsah.json)

## HAKy a CEP 2

Pořadí uvnitř modulu je dané. Při běžné instalaci stačí mít všechny soubory uvedených názvů ve složce `hak/`. Následující skupiny jdou v pořadí z modulu.

| Pořadí | Sada | Soubory |
| --- | --- | --- |
| 1–4 | Hvězdná hora z vydání | `kxh_hvezdna_hora.hak`, `kxh_hora_spoje.hak`, `kxh_hora_rimsy.hak`, `kxh_vez_v1.hak` |
| 5–8 | Kandelábrie I | `kand_patch_1_71.hak`, `kandelabrie_pl.hak`, `kand_horses01.hak`, `kandelabrie_tl.hak` |
| 9–10 | CEP 2 · hlavní tabulky | `cep2da.hak`, `cep2_top_v21.hak` |
| 11–16 | CEP 2 · doplňky | `cep2_add_phenos5.hak`, `cep2_add_phenos4.hak`, `cep2_add_phenos3.hak`, `cep2_add_phenos2.hak`, `cep2_add_phenos1.hak`, `cep2_add_sb_v1.hak` |
| 17–23 | CEP 2 · jádro | `cep2_core6.hak`, `cep2_core5.hak`, `cep2_core4.hak`, `cep2_core3.hak`, `cep2_core2.hak`, `cep2_core1.hak`, `cep2_core0.hak` |
| 24 | Kandelábrie I | `kandelabrie12.hak` |

## Sestavení a instalace

1. Rozbal ZIP. Ve složce s jeho obsahem spusť pomocí Pythonu 3.10 nebo novějšího sestavení z odpovídající místní kopie Kandelábrie.

   ```bash
   python3 sestav_k1.py "/cesta/ke/Kandelabrie201126.mod"
   ```

2. Výsledný **`Kandelabrie - Hvezdna hora.mod`** vlož do `modules/`, všechny HAKy do `hak/` a `kand_002.tlk` do `tlk/` aktivního profilu.
3. Založ novou hru přes **New → Local → Kandelábrie · Hvězdná hora**.

Sestavovač ověří kontrolní součet vstupu, archivu úprav a výsledku. Balíček obsahuje úpravy Hvězdné hory a čtyři vlastní HAKy. Původní modul, serverové HAKy, TLK a databázi poskytuje místní instalace Kandelábrie. [Sestavovací skript](sestav_k1.py) · [Skripty napojení](skripty/) · [Samostatná Hvězdárna](../moduly/README.md)

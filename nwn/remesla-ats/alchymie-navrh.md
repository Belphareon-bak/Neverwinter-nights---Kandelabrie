# Alchymie K1 · síla lektvarů, jedy a nové recepty

Kouzelná dávka má jednu předem známou úroveň. **Běžný strop návrhu je CL 20**, samostatná léčivá řada má **5 / 10 / 15 / 20**. Sílu jedů určí stoupající TO a dva vrcholné přípravky s ověřením typu cíle. Nové byliny slouží hlavně k cílené výrobě a čtyři běžné várky k učení. [Průchod alchymií a náklady](pruchod-remesly.md#alchymie)

## 1. Úroveň sesilatele

Z 90 současných výstupů je **51 lektvarů s konkrétním kouzlem**. V instalovaných zdrojích má všech 90 předloh označení běžné kvality `_n_`. Obecný ATS umí vybrat výjimečný výrobek jen při existenci odpovídající předlohy `_e_`. Pro alchymii současně chybí přiřazená dovednost pro hod o výjimečnost. V dnešním K1 se tedy rozlišují **recepty a jejich pevně určené účinky**, například čtyři stupně léčení nebo léčitelské výbavy +1/+3/+6/+10. Kvalitativní varianta jednoho receptu by vyžadovala doplnit předlohu a pravidlo kvality. Jedna pevná dávka dává pro lektvary čitelnější výsledek. Podklad je `ats_inc_cr_begin.nss:243–259`, `ats_inc_skill.nss:185–201` a účinné předlohy `ats_c_x…`.

**CL 20 je společný návrhový strop,** účinek dál určuje konkrétní kouzlo. První tři dávky uzdrav využijí existující řádky 67, 71 a 74. Kritické léčení CL 20 a Silnější obnova CL 20 potřebují vlastní řádky v `iprp_spells.2da`. Pro všech 51 hodnot se tři řádky znovu použijí a pro zbývajících 48 navržených úrovní jsou potřeba nové. Mají patřit řemeslným předlohám, se stejným `SpellIndex` a s popisem nové doby nebo síly. [Definice úrovně sesilatele u předmětu](https://nwn.wiki/spaces/NWN1/pages/38175869/iprp_spells.2da)

| Lektvar v K1 | ATS min.–triv. | CL dnes → návrh | Praktický rozdíl u běžné dávky |
| --- | ---: | ---: | --- |
| Uzdrav Lehká Zranění | 0–30 | **2 → 5** | 1k8 + 5. Průměr 9,5 ŽB. |
| Uzdrav Střední Zranění | 18–52 | **6 → 10** | 2k8 + 10. Průměr 19 ŽB. |
| Uzdrav Vážná Zranění | 36–70 | **10 → 15** | 3k8 + 15. Průměr 28,5 ŽB. |
| Uzdrav Kritická Zranění | 54–88 | **12 → 20** | 4k8 + 20. Průměr 38 ŽB. Skript už dovoluje bonus do +20. |
| Silnější obnova | 234–268 | **13 → 20** | Na živém cíli doplní všechny chybějící ŽB a odstraní účinky podle seznamu kouzla. Skript nepoužívá CL k síle očisty ani léčení. |
| Léčení | 252–286 | **11 → 20** | V běžném použití na živém cíli roste maximum z 220 na **300 ŽB**, kde je strop skriptu. |
| Ochrana před zlem | 94–118 | **1 → 20** | Trvání z 1 na 20 herních hodin. |
| Zbroj smrti | 206–230 | **3 → 20** | Odplata **1k4 + 5** magického zranění po 20 kol. Velikost bonusu zastaví vlastní strop. |
| Slabší sféra nezranitelnosti | 372–391 | **7 → 20** | Ochrana před kouzly do III. kruhu po 20 kol. |
| Elementární štít | 462–481 | **12 → 20** | Při běžném skriptu 20 kol a odplata 20 + 1k6. Pro řemeslný pilot otestovat zvlášť dříve navrženou imunitu 25 % a zachování odplaty 12 + 1k6. |

Uzdrav zranění je počítáno podle běžného hodu na obtížnosti Core a vyšší. Rozptýlení s vyšším CL má stále svůj strop ověření, například **+15 u Silnějšího rozptýlení**. U vlastních aktivací Živé vody, Mrtvé vody, jedů, výbav a bomb se upravuje daný účinek. Jejich technický řádek aktivace není škálou třídy lektvaru. Ověřit také požadovanou úroveň postavy k použití, protože vyšší parametr předmětového kouzla může ovlivnit cenu a požadavek při výbavě s ILR.

<details><summary>Úplný přehled CL pro 51 současných lektvarů</summary>

| Lektvar | Předloha | Řádek a CL dnes | Navržené CL | Předmětový řádek pro návrh |
| --- | --- | ---: | ---: | --- |
| Uzdrav Lehká Zranění | `ats_c_x101_n_b01` | 66 · CL 2 | 5 | Použít 67 |
| Uzdrav Střední Zranění | `ats_c_x101_n_b02` | 70 · CL 6 | 10 | Použít 71 |
| Uzdrav Vážná Zranění | `ats_c_x101_n_b03` | 73 · CL 10 | 15 | Použít 74 |
| Uzdrav Kritická Zranění | `ats_c_x101_n_b04` | 64 · CL 12 | 20 | Přidat CL 20 |
| Lektvar proti Chorobě | `ats_c_x101_n_b05` | 231 · CL 5 | 20 | Přidat CL 20 |
| Lektvar proti Kletbě | `ats_c_x101_n_b06` | 230 · CL 5 | 20 | Přidat CL 20 |
| Lektvar proti Hluchotě/Slepotě | `ats_c_x101_n_b07` | 229 · CL 5 | 20 | Přidat CL 20 |
| Protijed | `ats_c_x101_n_b08` | 204 · CL 5 | 20 | Přidat CL 20 |
| Lektvar Slabší Obnovy | `ats_c_x101_n_b09` | 159 · CL 3 | 20 | Přidat CL 20 |
| Lektvar Slabšího Rozptýlení | `ats_c_x101_n_b10` | 156 · CL 5 | 20 | Přidat CL 20 |
| Lektvar Rozptýlení Kouzel | `ats_c_x101_n_b11` | 85 · CL 10 | 20 | Přidat CL 20 |
| Lektvar Obnovy | `ats_c_x101_n_b12` | 238 · CL 7 | 20 | Přidat CL 20 |
| Lektvar Vyčištění Mysli | `ats_c_x101_n_b13` | 188 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Silnější Obnovy | `ats_c_x101_n_b14` | 127 · CL 13 | 20 | Přidat CL 20 |
| Lektvar Léčení | `ats_c_x101_n_b15` | 139 · CL 11 | 20 | Přidat CL 20 |
| Lektvar Požehnání | `ats_c_x102_n_b01` | 11 · CL 2 | 20 | Přidat CL 20 |
| Lektvar Pomoci | `ats_c_x102_n_b02` | 1 · CL 3 | 20 | Přidat CL 20 |
| Lektvar Motlitby | `ats_c_x102_n_b03` | 211 · CL 5 | 20 | Přidat CL 20 |
| Lektvar Ochrany | `ats_c_x102_n_b04` | 218 · CL 1 | 20 | Přidat CL 20 |
| Lektvar Býčí Síly | `ats_c_x102_n_b05` | 17 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Kočičí Elegance | `ats_c_x102_n_b06` | 27 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Liščí Mazanosti | `ats_c_x102_n_b07` | 296 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Soví Moudrosti | `ats_c_x102_n_b08` | 293 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Orlí Nádhery | `ats_c_x102_n_b09` | 290 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Vytrvalosti | `ats_c_x102_n_b10` | 97 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Proměny | `ats_c_x102_n_b11` | 208 · CL 7 | 20 | Přidat CL 20 |
| Lektvar Obrazu | `ats_c_x102_n_b12` | 389 · CL 9 | 20 | Přidat CL 20 |
| Lektvar Prohlédnutí Neviditelnosti | `ats_c_x102_n_b13` | 243 · CL 3 | 20 | Přidat CL 20 |
| Lektvar Jasnozřivosti | `ats_c_x102_n_b14` | 45 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Pravdivého Vidění | `ats_c_x102_n_b15` | 275 · CL 9 | 20 | Přidat CL 20 |
| Lektvar Rozjasnění | `ats_c_x103_n_b01` | 46 · CL 3 | 20 | Přidat CL 20 |
| Lektvar Železného Žaludku | `ats_c_x103_n_b02` | 460 · CL 2 | 20 | Přidat CL 20 |
| Lektvar Kůry | `ats_c_x103_n_b03` | 7 · CL 12 | 20 | Přidat CL 20 |
| Lektvar Ultravidění | `ats_c_x103_n_b04` | 306 · CL 6 | 20 | Přidat CL 20 |
| Lektvar Zbroje Smrti | `ats_c_x103_n_b08` | 457 · CL 3 | 20 | Přidat CL 20 |
| Lektvar Rychlosti | `ats_c_x103_n_b09` | 138 · CL 10 | 20 | Přidat CL 20 |
| Lektvar Ochrany před Elementy | `ats_c_x103_n_b11` | 217 · CL 10 | 20 | Přidat CL 20 |
| Lektvar Vzhledu Ducha | `ats_c_x103_n_b14` | 194 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Neviditelnosti | `ats_c_x103_n_b15` | 151 · CL 3 | 20 | Přidat CL 20 |
| Lektvar Určení | `ats_c_x104_n_b01` | 147 · CL 3 | 20 | Přidat CL 20 |
| Lektvar Kamenné kůže | `ats_c_x104_n_b02` | 260 · CL 7 | 20 | Přidat CL 20 |
| Lektvar Soví Intuice | `ats_c_x104_n_b03` | 369 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Hrdinství | `ats_c_x104_n_b04` | 360 · CL 7 | 20 | Přidat CL 20 |
| Slabý Lektvar Nezranitelnosti | `ats_c_x104_n_b05` | 190 · CL 7 | 20 | Přidat CL 20 |
| Slabý Lektvar Pláště | `ats_c_x104_n_b06` | 161 · CL 9 | 20 | Přidat CL 20 |
| Lektvar Volnosti | `ats_c_x104_n_b07` | 118 · CL 7 | 20 | Přidat CL 20 |
| Lektvar Elementárního štítu | `ats_c_x104_n_b10` | 93 · CL 12 | 20 | Přidat CL 20 |
| Lektvar proti Negativní Energii | `ats_c_x104_n_b12` | 203 · CL 15 | 20 | Přidat CL 20 |
| Lektvar proti Smrti | `ats_c_x104_n_b13` | 77 · CL 7 | 20 | Přidat CL 20 |
| Lektvar Nadpozemskosti | `ats_c_x104_n_b14` | 196 · CL 15 | 20 | Přidat CL 20 |
| Lektvar Útočiště | `ats_c_x104_n_b15` | 374 · CL 18 | 20 | Přidat CL 20 |

</details>

Zdroje hlavních účinků jsou `nw_s0_curlgtw`, `nw_s0_curmodw`, `nw_s0_curserw`, `nw_s0_curcrwn`, `nw_s0_grrestore`, `nw_s0_heal`, `nw_s0_previl`, `nw_s0_minglobe`, `x2_s0_dtharm` a `nw_s0_fireshld`. [Úplný inventář v K1](postup-ats-a-alchymie.md#příloha-všech-90-alchymistických-výstupů) · [Čtení CL při aktivaci předmětu](https://www.nwnlexicon.com/GetCasterLevel)

## 2. Jedy podle síly

Slabý jed z meduňky dnes má **TO 26**, silný z vraního oka **TO 20**. Navržená řada oba obrátí na **17 a 25**. První číslo je záchrana **Výdrží cíle**, druhé je **TO nanesení**. Stupeň zvyšuje obě hodnoty. Vedle účinku má každý jed na předloze uvedenou sílu a TO, například **Slabý jed zpomalení · 17/12**.

| Výrobek určený bylinou | Stupeň | Řádek `poison.2da` K1 | Dnes Výdrž / nanesení | Návrh Výdrž / nanesení | Účinek návrhu |
| --- | --- | ---: | ---: | ---: | --- |
| Jitrocel | Velmi slabý | 3 | 13 / 10 | **13 / 10** | Snížení ODL |
| Kopřiva | Slabý | 100 | 20 / 16 | **16 / 11** | Oslepení 1k4 kol |
| Meduňka | Slabý | 101 | 26 / 21 | **17 / 12** | Zpomalení 1k6 kol |
| Mateřídouška | Mírný | 9 | 18 / 14 | **19 / 13** | Snížení OBR |
| Podběl | Mírný | 102 | 26 / 21 | **20 / 14** | Dvě fáze kyselinového účinku |
| Heřmánek | Průměrný | 12 | 20 / 16 | **22 / 15** | Snížení ODL ve dvou fázích |
| Pampeliška | Průměrný | 103 | 28 / 23 | **23 / 16** | Paralýza 1k3 kol |
| Vraní oko | Silný | 19 | 20 / 16 | **25 / 17** | Silnější snížení ODL ve dvou fázích |
| Borůvky | Silný | 31 | 21 / 17 | **26 / 18** | Snížení ODL, ve druhé fázi 3k6 kyselinového zranění |
| Chmel | Velmi silný | 104 | 28 / 23 | **28 / 19** | Snížení SÍL a OBR |
| Šalvěj | Velmi silný | 105 | 28 / 23 | **29 / 20** | Sražení na 1 kolo |
| Třezalka | Velmi silný | 15 | 26 / 21 | **30 / 21** | Snížení SÍL |
| Tymián | Mistrovský | 39 | 36 / 29 | **32 / 22** | Snížení SÍL ve dvou fázích |
| Meskalito | Mistrovský | 106 | 33 / 28 | **34 / 23** | Dvě silné kyselinové fáze |
| Konopí | Mistrovský | 107 | 36 / 30 | **36 / 24** | Kuraře. Živý cíl při nezdařené Výdrži zůstane na 1 ŽB. |

**Nanášení má ve hře vlastní hod.** K1 používá `1k10 + 10 + modifikátor OBR`. S OBR 18 má postava u TO 19 šanci 60 %, u TO 24 10 %. Dovednost pro bezpečné používání jedu (feat 960) dává automatický úspěch. Dopad se zbraní spotřebuje dávku při prvním platném zásahu. Čísla pro nanášení umožní postavě s OBR 18 pracovat s celou řadou a specialistovi dají výhodu u drahých jedů.

### Dvojice účinků TO 36

| Přípravek | Správný cíl | Výsledek při neúspěšné Výdrži TO 36 | Recept a spotřeba na pokus |
| --- | --- | --- | --- |
| **Kuraře** · upravený `ats_c_x202_n_b15` | Živý tvor | Po zásahu nastaví aktuální ŽB na **1**. U nemrtvého je dopad **0**. | Dnešních 292–316 ATS. 5× konopí a 1× lihovina. |
| **Nátěr proti nemrtvým** · nová předloha | Nemrtvý tvor | Po zásahu nastaví aktuální ŽB na **1**. U živého tvora je dopad **0**. | Návrh 292–316 ATS. 2× popelavý lišejník, 3× třezalka a 1× lihovina. |

Obě dávky mají TO nanesení **24** a rozhoduje první platný zásah. Při správném typu a neúspěšné záchraně se účinek použije jednou. Cíl s jedním nebo méně ŽB se ponechá v jeho stavu. Na nesprávném typu proběhne současná spotřeba dávky a výsledek je nula. U živé větve se respektuje imunita k jedu. Větev pro nemrtvé potřebuje vlastní aplikaci a explicitní hod Výdrže v obsluze zásahu, protože běžný `EffectPoison` narazí na jejich imunitu.

K1 `Harm` živému odečítá negativní zranění s běžným stropem 300 a nemrtvého léčí. Požadovaný přesný výsledek na jednom ŽB proto použije samostatnou funkci nad aktuálním stavem HP, například `SetCurrentHitPoints(cíl, 1)` po záchraně a ověření cíle. Jde o návrh pro NWN:EE. Při zkoušce zkontrolovat pořadí vyhodnocení zbraně a dávky, oba druhy cíle, úspěšný save, imunitu živého cíle, zasaženého tvora s 1 ŽB a cíl se stovkami ŽB. [Nastavení aktuálních životů v NWScriptu](https://nwnlexicon.com/SetCurrentHitPoints)

Při **304 ATS** mají obě dávky stejný receptový hod **54,15 % na úspěch a 28,41 % na bod**. Po ztrátách vychází Kuraře na **17,60 konopí a 1,91 lihoviny na bod**. Nátěr při plné ztrátě bylin na nezdar potřebuje **7,04 popelavého lišejníku, 10,56 třezalky a 1,91 lihoviny na bod**. Lihovina se spotřebuje při úspěchu. Hlavní učební cesta počítá s běžnějšími látkami a bylinami. [Přepočet spotřeby](suroviny-a-zasobovani.md#alchymie-a-byliny)

Borůvkový jed sahá v K1 do `nw_s0_2pitfiend` s `EffectDeath()`. Pro běžnou silnou variantu je v tabulce navržená druhá fáze s kyselinovým zraněním. TO a účinky řady vycházejí z `x2_s2_poisonwp.nss:37–41`, `poison_appl_weap.nss:38–85`, `poison_wpn_onhit.nss:7–19` a `poison.2da` z `kand_patch_1_71.hak`. Samostatné řádky jedů se mají přiřadit pouze předlohám ATS.

## 3. Pět lektvarů pro rozšířené lokace

Vybraná kouzla mají použitelnou předmětovou aktivaci v instalaci a chybí mezi 90 výstupy ATS. Nabídka je zaměřená na přípravu družiny a řešení stavu v boji. Názvy bylin a stanoviště níže jsou nové autorské návrhy pro oblasti ověřené v místních modulech. Předmětová kouzla a stávající logika sklizně dávají základ pro první pilot. Jednoúčelová aktivace určí cíl u ochrany a rozptýlení. [Pravidla výrobních várek](postup-ats-a-alchymie.md#várky-pro-postup-k-800-ats)

| Nový lektvar | ATS min.–triv. | Účinek první zkoušky | Suroviny na 1 dávku a kandidát na stanoviště |
| --- | ---: | --- | --- |
| **Odvar odvahy** | 515–635 | `Remove Fear` CL **20** (nový řádek odvozený z 232). Odstranění strachu a +4 k Vůli proti strachu podle dosahu kouzla. Skript dává 100 kol. | **2× útesová mateřídouška**, 2× jitrocel, flakon. Horní Mžil – Pramenné terasy (`wbad_horni`) |
| **Lektvar Arkánního štítu** | 550–670 | `Shield` CL **20** (nový řádek odvozený z 348). Na 20 tahů +4 AC z odklonění a imunita vůči kouzlu `Magic Missile`. IGMS používá vlastní identifikátor kouzla. | **3× stříbrná rosnatka**, 2× meduňka, flakon. Horská Vesnice – Vykácené údolí (`wbmi_sedlo`) na přístupu k Bílé Žíle |
| **Lektvar Magické odolnosti** | 610–735 | `Spell Resistance` CL **20** (nový řádek odvozený z 256). **SR 32** na 20 tahů. Zkouška s myrkanditovým setem má potvrdit výsledných **35/40** u nositele setu. | **3× popelavý lišejník**, 2× třezalka, flakon. Černý kráter – II. Dobývky černé brekcie (`wbad_dobyvky`) |
| **Lektvar Silnějšího rozptýlení** | 685–780 | `Greater Dispelling` CL **20** (nový řádek odvozený z 124). Rozptýlení na pijícím s limitem ověření +15. Zkouška změří odstranění škodlivých i příznivých efektů. | **4× puklinový mech**, 2× šalvěj, flakon. Krvavá puklina – II. Přerušené galerie (`wbmy_pukl2`) |
| **Lektvar Ochrany před kouzly** | 730–800 | `Protection from Spells` CL **20** (ř. 225). Cíl pilotu je **+8 k záchranám proti kouzlům** na 20 tahů na pijícím. Základní skript umí chránit další spojence, proto je pro tento cíl potřeba vlastní jednoúčelová aktivace. | **4× hvězdný tymián**, 2× tymián, flakon. Hvězdárna – Horský tábor (`hvd_camp`) nebo Dílny a servisní lávka (`hvd_works`) |

U všech pěti návrh počítá s plnou ztrátou bylin a zachováním flakonu při nezdařeném pokusu. Útesová mateřídouška a rosnatka mohou v pilotu růst ve **čtyřech až šesti místech** s návratem po 20–25 minutách a výnosem 2–5. Každá ze tří vzácných bylin může začít ve **třech až čtyřech místech** s návratem po 35–45 minutách a výnosem 2–4. Sběr jde odzkoušet na jedné nové rostlině podle už používaných sběrných objektů. Pro výrobu stačí nový identifikátor byliny, recept s pevnými přísadami a přiřazená aktivace. Pro prahy nových receptů použít jednotlivé rozsahy ATS v tabulce.

Porovnání podle `SpellIndex` a předloh ATS vychází z instalovaných `spells.2da` a `iprp_spells.2da`. Výši, druh a trvání účinků dokládají `nw_s0_rmvfear`, `x0_s0_shield`, `nw_s0_splresis`, `nw_s0_grdispel` a `nw_s0_prspells`. [Pole předmětového kouzla](https://nwn.fandom.com/wiki/Iprp_spells.2da)

### Další varianty k rozhodnutí

- **Postup s bylinami ze starého K1.** Várka Uzdrav Střední Zranění, olej na kůže, várka Uzdrav Vážná Zranění a várka proti kletbě pokryjí mistrovskou část. Ta jde zkoušet souběžně s výrobou různých dávek při stejné postavě. [Várky a výpočet průchodu](pruchod-remesly.md#alchymie)
- **Druhý pilot pro těžší boj.** Ochrana před kouzly může začít na **+4 místo +8** při stejných 20 tazích a vlastním účinku. Ochrana před kouzly a SR jsou dvě rozdílné obrany, proto se při zkoušce měří zvlášť a ve společné výbavě.
- **Olej pro slabší zbraně.** K pozdějšímu pilotu se hodí `Greater Magic Weapon` v předmětové variantě s CL 5 (ř. 125) nebo vlastní olej s dočasným vylepšením **+2 pro zbraně se slabším vylepšením** po dobu 10 tahů. Jeho účelem je pomoc levnější výzbroji. Ověřit, že při nasazení na zbraň +3 až +5 zůstane její vyšší vylepšení.

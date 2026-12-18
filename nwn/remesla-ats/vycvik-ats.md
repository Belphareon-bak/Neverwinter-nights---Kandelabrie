# Výcvik ATS od vyučení ke stropu

Návrh pokrývá všech **11 řemesel**. Každý platný pokus může přidat **jeden ATS** podle hodu o zručnost. Tabulky uvádějí průměry pro nové hranice a recepty. Rozpis slouží k posouzení před herním pilotem. [Současný K1 a dřívější srovnávací model](pruchod-remesly.md)

## Pravidla postupu

1. **Vyber recept nebo žílu.** Minimum ATS dovoluje vstoupit do následujícího pásma o 10 bodů dřív, u koželužství a broušení o 15. Rozpočty používají přechod na konci uvedeného úseku. Konec úseku je současně hranicí učení na daném receptu. Další recept má vlastní minimum, výstup a spotřebu.
2. **Samostatný hod o jeden ATS.** Hody o úspěch a o zručnost vycházejí z oboru K1, vlastností postavy a vzdálenosti od triviální hodnoty. Na úspěšný pokus se v pilotní variantě použije stávající šance na bod s minimem **25 %**. Po neúspěchu uvnitř pásma zůstává šance na bod **10 %**. Při 359 ATS má tavba myrkanditu na velkém plameni úspěšnost 94,05 % a celkovou šanci 24,11 % na poslední bod (94,05 % × 0,25 + 5,95 % × 0,10). Dosažením 360 pásmo končí.
3. **Započti spotřebu.** Těžba bere jednu výdrž a tavba jednu rudu při každém platném pokusu. Návrhový rozpočet dílny počítá při úspěchu s plnou sadou přísad a při neúspěchu se ztrátou jednoho kusu první položky. Stávající recepty K1 mají vlastní ztráty uvedené v [rozpisu současného craftu](postup-ats-a-alchymie.md#současný-craft-pro-všech-11-řemesel). Uvedená pravidla spotřeby a počty kusů jsou parametry výcvikových receptů.
4. **Plánuj podle průměru a zdroje.** Šanci na bod v jednom pokusu tvoří `P(úspěch) × P(bod po úspěchu) + P(neúspěch) × 0,10`. Spotřebu i výstupy sčítáme za každý ATS zvlášť. Na jeden bod je potřeba v průměru `1 / P(bodu)` pokusů. Rozmezí v tabulce ukazuje nejnižší a nejvyšší šanci na bod uvnitř daného úseku.

Model používá Sílu 17 u horníka, Sílu 18 u kovářů, Obratnost 18 u krejčího, lukaře a výrobce střeliva, Moudrost 18 a Odolnost 15 u alchymisty a Inteligenci 18 u zlatníka, jinak 10. U taviče se počítá s velkým plamenem. Sloupec **Hod K1 na nové trase** odpovídá stejným receptům, hranicím a plameni s původním výpočtem bodu po úspěchu. Pilotních 25 % dává testovací hodnotu pro zkrácení pomalých závěrů pásem.

| Řemeslo | Start → strop ATS | Úseků | K1 dosažitelný ATS · Ø pokusů | Hod K1 na nové trase · Ø pokusů | Pilot · Ø pokusů | Pilot · Ø kusů |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [Těžba](#těžba) | 0 → 360 | 12 | 320 · 1 794 | 2 650 | **1 683** | 1 218 |
| [Tavení](#tavení) | 5 → 360 | 12 | 500 · 30 290 | 2 521 | **1 566** | 2 521 |
| [Koželužství](#koželužství) | 5 → 210 | 7 | 175 · 772 | 1 443 | **795** | 534 |
| [Broušení](#broušení) | 5 → 330 | 11 | 215 · 962 | 2 335 | **1 356** | 869 |
| [Výroba zbrojí](#výroba-zbrojí) | 5 → 800 | 8 | 515 · 2 368 | 6 558 | **3 201** | 1 825 |
| [Výroba zbraní](#výroba-zbraní) | 5 → 800 | 8 | 490 · 2 239 | 6 558 | **3 201** | 1 825 |
| [Zlatnictví](#zlatnictví) | 5 → 800 | 8 | 380 · 1 495 | 4 420 | **3 274** | 1 851 |
| [Výroba luků a kuší](#výroba-luků-a-kuší) | 5 → 800 | 8 | 570 · 2 544 | 6 558 | **3 201** | 1 825 |
| [Výroba střeliva](#výroba-střeliva) | 5 → 800 | 8 | 460 · 2 281 | 6 558 | **3 201** | 12 002 |
| [Krejčovství](#krejčovství) | 5 → 800 | 8 | 735 · 2 757 | 6 558 | **3 201** | 2 030 |
| [Alchymie](#alchymie) | 5 → 800 | 8 | 571 · 2 375 | 6 558 | **3 201** | 2 983 |

Dnešní cesta taviče do 500 využívá i řídké body z neúspěchu po trivialitě. Obě varianty nové trasy ukončí učení z receptu na jeho triviální hranici. Počty výstupů u střeliva jsou kusy v dávkách a u zásobních receptů zahrnují polotovary.

## Pomocná řemesla

### Těžba

Jeden úder stojí jednu výdrž krumpáče. Devět kovů vede do 270 ATS. Na další tři stupně navazují mithril v Bílé Žíle, adamantin v Černém kráteru a myrkandit v Krvavé puklině. Výcvik na celé trase při Síle 17 spotřebuje v průměru 1 683 bodů výdrže a přinese 1 218 rud. Na jeden kov vychází přibližně 101 rud. Do výnosu jsou zahrnuty neúspěšné údery.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 0–30 | Měď | 0 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 30–60 | Bronz | 20 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 60–90 | Železo | 50 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 90–120 | Stříbro | 80 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 120–150 | Zlato | 110 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 150–180 | Magnetit | 140 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 180–210 | Verdicit | 170 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 210–240 | Rubicit | 200 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 240–270 | Syenit | 230 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 270–300 | Mithril | 260 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 300–330 | Adamantin | 290 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |
| 330–360 | Myrkandit | 320 | 1× bod výdrže krumpáče | 19,1–24,9 % | 140,2 | 4,67× bod výdrže krumpáče | 140× bod výdrže krumpáče | 101,5 |

### Tavení

Každý pokus spotřebuje jednu rudu a při úspěchu vytvoří ingoty stejného kovu. Pro získávání ATS je v tabulce **velký plamen**. V K1 zvyšuje hod o úspěch o deset bodů a na úspěch dává 1k3 ingotů. Celá pilotní trasa má spotřebu v průměru 1 566 rud a výnos 2 521 ingotů.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–30 | Tavení měděné rudy | 5 | 1× měděná ruda | 20,7–24,1 % | 109,6 | 4,39× měděná ruda | 110× měděná ruda | 185,0 |
| 30–60 | Tavení bronzové rudy | 20 | 1× bronzová ruda | 20,7–24,1 % | 132,4 | 4,41× bronzová ruda | 132× bronzová ruda | 212,4 |
| 60–90 | Tavení železné rudy | 50 | 1× železná ruda | 20,7–24,1 % | 132,4 | 4,41× železná ruda | 132× železná ruda | 212,4 |
| 90–120 | Tavení stříbrné rudy | 80 | 1× stříbrná ruda | 20,7–24,1 % | 132,4 | 4,41× stříbrná ruda | 132× stříbrná ruda | 212,4 |
| 120–150 | Tavení zlaté rudy | 110 | 1× zlatá ruda | 20,7–24,1 % | 132,4 | 4,41× zlatá ruda | 132× zlatá ruda | 212,4 |
| 150–180 | Tavení magnetitové rudy | 140 | 1× magnetitová ruda | 20,7–24,1 % | 132,4 | 4,41× magnetitová ruda | 132× magnetitová ruda | 212,4 |
| 180–210 | Tavení verdicitové rudy | 170 | 1× verdicitová ruda | 20,7–24,1 % | 132,4 | 4,41× verdicitová ruda | 132× verdicitová ruda | 212,4 |
| 210–240 | Tavení rubicitové rudy | 200 | 1× rubicitová ruda | 20,7–24,1 % | 132,4 | 4,41× rubicitová ruda | 132× rubicitová ruda | 212,4 |
| 240–270 | Tavení syenitové rudy | 230 | 1× syenitová ruda | 20,7–24,1 % | 132,4 | 4,41× syenitová ruda | 132× syenitová ruda | 212,4 |
| 270–300 | Tavení mithrilové rudy | 260 | 1× mithrilová ruda | 20,7–24,1 % | 132,4 | 4,41× mithrilová ruda | 132× mithrilová ruda | 212,4 |
| 300–330 | Tavení adamantinové rudy | 290 | 1× adamantinová ruda | 20,7–24,1 % | 132,4 | 4,41× adamantinová ruda | 132× adamantinová ruda | 212,4 |
| 330–360 | Tavení myrkanditové rudy | 320 | 1× myrkanditová ruda | 20,7–24,1 % | 132,4 | 4,41× myrkanditová ruda | 132× myrkanditová ruda | 212,4 |

#### Myrkandit 330–360 ATS

V instalovaném K1 je obtížnost myrkanditu **420** a rozdíl proti zručnosti smí být nejvýš 50. Tavení je tak dnes dostupné od 370 ATS. Následující srovnání dosazuje **navrženou hranici 360** do herních hodů při Inteligenci 10. K dokončení pásma je potřeba získat 30 jednotlivých bodů. Výsledky zahrnují neúspěchy.

| Plamen | Hod K1 · Ø rud a pokusů | Pilot s minimem po úspěchu 25 % · Ø rud a pokusů | Pilot · Ø myrkanditových ingotů |
| --- | ---: | ---: | ---: |
| Malý | 227,1 | 150,6 | 380,1 |
| Střední | 219,3 | 140,2 | 304,3 |
| Velký | 212,0 | 132,4 | 212,4 |

Na velkém plameni vychází v pilotu Ø **4,41 pokusu na bod**. Podle výpočtu dokončí 90 % průchodů tento úsek do **160 tavicích pokusů**. Přechod už při 320 ATS znamená 40 bodů a v průměru 177,6 myrkanditových rud. Při nižším testovacím minimu 15 % po úspěchu vychází velký plamen v pásmu 330–360 na Ø 173,0 rud. Malý plamen má vyšší výnos ingotů na rudu a hodí se pro doplnění zásoby po výcviku.

### Koželužství

Všechna tři běžná tvrzení používají jeden vosk a jeden olej. Používej výstupy vydělávání do tvrzení. Tabulka počítá hrubou spotřebu dílny před započtením takto znovu použitých výstupů.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–30 | Zpracování malé kožešiny | 5 | 1× jezevčí kožešina · 1× sůl · 1× dubová kůra | 14,3–30,7 % | 102,4 | 4,09× jezevčí kožešina · 2,05× sůl · 2,05× dubová kůra | 102× jezevčí kožešina · 51× sůl · 51× dubová kůra | 51,2 |
| 30–60 | Vydělání malé kůže | 15 | 1× zpracovaná malá kožešina · 1× sůl · 1× kyselina | 21,7–30,7 % | 115,4 | 3,85× zpracovaná malá kožešina · 2,68× sůl · 2,68× kyselina | 115× zpracovaná malá kožešina · 80× sůl · 80× kyselina | 80,5 |
| 60–90 | Tvrzení malé kůže | 45 | 1× malá vydělaná kůže · 1× včelí vosk · 1× olej na kůže | 21,7–30,7 % | 115,4 | 3,85× malá vydělaná kůže · 2,68× včelí vosk · 2,68× olej na kůže | 115× malá vydělaná kůže · 80× včelí vosk · 80× olej na kůže | 80,5 |
| 90–120 | Vydělání střední kůže | 75 | 1× zpracovaná střední kožešina · 2× sůl · 1× kyselina | 21,7–30,7 % | 115,4 | 3,85× zpracovaná střední kožešina · 5,36× sůl · 2,68× kyselina | 115× zpracovaná střední kožešina · 161× sůl · 80× kyselina | 80,5 |
| 120–150 | Tvrzení střední kůže | 105 | 1× střední vydělaná kůže · 1× včelí vosk · 1× olej na kůže | 21,7–30,7 % | 115,4 | 3,85× střední vydělaná kůže · 2,68× včelí vosk · 2,68× olej na kůže | 115× střední vydělaná kůže · 80× včelí vosk · 80× olej na kůže | 80,5 |
| 150–180 | Vydělání velké kůže | 135 | 1× zpracovaná velká kožešina · 2× sůl · 2× kyselina | 21,7–30,7 % | 115,4 | 3,85× zpracovaná velká kožešina · 5,36× sůl · 5,36× kyselina | 115× zpracovaná velká kožešina · 161× sůl · 161× kyselina | 80,5 |
| 180–210 | Tvrzení velké kůže | 165 | 1× velká vydělaná kůže · 1× včelí vosk · 1× olej na kůže | 21,7–30,7 % | 115,4 | 3,85× velká vydělaná kůže · 2,68× včelí vosk · 2,68× olej na kůže | 115× velká vydělaná kůže · 80× včelí vosk · 80× olej na kůže | 80,5 |

### Broušení

Na pokus je jeden surový kámen. Pro závěr je v rozpočtu přesný výbrus běžného opálu. Stejný výcvikový stupeň může pokrýt i ohnivý opál za stejný počet surových kamenů. Výsledek odpovídá vstupu. Celková průměrná spotřeba je 1 356 kamenů.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–30 | Malachit | 5 | 1× surový malachit | 13,7–27,6 % | 110,7 | 4,43× surový malachit | 111× surový malachit | 52,2 |
| 30–60 | Ametyst | 15 | 1× surový ametyst | 20,7–27,6 % | 124,5 | 4,15× surový ametyst | 124× surový ametyst | 81,7 |
| 60–90 | Lapis lazuli | 45 | 1× surový lapis lazuli | 20,7–27,6 % | 124,5 | 4,15× surový lapis lazuli | 124× surový lapis lazuli | 81,7 |
| 90–120 | Tyrkys | 75 | 1× surový tyrkys | 20,7–27,6 % | 124,5 | 4,15× surový tyrkys | 124× surový tyrkys | 81,7 |
| 120–150 | Jadeit | 105 | 1× surový jadeit | 20,7–27,6 % | 124,5 | 4,15× surový jadeit | 124× surový jadeit | 81,7 |
| 150–180 | Opál | 135 | 1× surový opál | 20,7–27,6 % | 124,5 | 4,15× surový opál | 124× surový opál | 81,7 |
| 180–210 | Onyx | 165 | 1× surový onyx | 20,7–27,6 % | 124,5 | 4,15× surový onyx | 124× surový onyx | 81,7 |
| 210–240 | Perla | 195 | 1× surová perla | 20,7–27,6 % | 124,5 | 4,15× surová perla | 124× surová perla | 81,7 |
| 240–270 | Safír | 225 | 1× surový safír | 20,7–27,6 % | 124,5 | 4,15× surový safír | 124× surový safír | 81,7 |
| 270–300 | Černý safír | 255 | 1× surový černý safír | 20,7–27,6 % | 124,5 | 4,15× surový černý safír | 124× surový černý safír | 81,7 |
| 300–330 | Přesný výbrus běžného opálu | 285 | 1× surový opál | 20,7–27,6 % | 124,5 | 4,15× surový opál | 124× surový opál | 81,7 |

## Hlavní řemesla

### Výroba zbrojí

Nýty, lemování a kování tvoří přípravu výstroje. Spony a rámy lze použít v běžném receptu místo přesně stejných vstupů, které byly spotřebovány při výrobě polotovaru.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–100 | Měděné cvočky | 5 | 1× měděný ingot | 15,3–29,2 % | 395,2 | 4,16× měděný ingot | 395× měděný ingot | 204,7 |
| 100–200 | Bronzové spony na zbroj | 90 | 1× bronzový ingot | 20,1–29,2 % | 400,8 | 4,01× bronzový ingot | 401× bronzový ingot | 231,5 |
| 200–300 | Zpevněný řemen s přezkou | 190 | 1× železný ingot · 1× malá ztvrzená kůže | 20,1–29,2 % | 400,8 | 4,01× železný ingot · 2,32× malá ztvrzená kůže | 401× železný ingot · 232× malá ztvrzená kůže | 231,5 |
| 300–400 | Železná výztuha štítu | 290 | 1× železný ingot · 1× dubové prkno na štít | 20,1–29,2 % | 400,8 | 4,01× železný ingot · 2,32× dubové prkno na štít | 401× železný ingot · 232× dubové prkno na štít | 231,5 |
| 400–500 | Železná obroučka helmy | 390 | 1× železný ingot | 20,1–29,2 % | 400,8 | 4,01× železný ingot | 401× železný ingot | 231,5 |
| 500–600 | Stříbrné kování štítu | 490 | 1× stříbrný ingot | 20,1–29,2 % | 400,8 | 4,01× stříbrný ingot | 401× stříbrný ingot | 231,5 |
| 600–700 | Dvoudílné železné kování zbroje | 590 | 2× železný ingot | 20,1–29,2 % | 400,8 | 6,32× železný ingot | 632× železný ingot | 231,5 |
| 700–800 | Sada nýtů pro mistrovské zbroje | 690 | 2× železný ingot | 20,1–29,2 % | 400,8 | 6,32× železný ingot | 632× železný ingot | 231,5 |

### Výroba zbraní

Dýky a hřebíky jsou existující snadné výrobky. Železná koule je vstup alchymistických bomb. Čepel, záštita a závaží mají po sestavení nahradit odpovídající kov ve výrobě zbraně.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–100 | Měděná dýka | 5 | 2× měděný ingot · 1× malá dubová násada | 15,3–29,2 % | 395,2 | 6,31× měděný ingot · 2,15× malá dubová násada | 600× měděný ingot · 205× malá dubová násada | 204,7 |
| 100–200 | Bronzová dýka | 90 | 2× bronzový ingot · 1× malá dubová násada | 20,1–29,2 % | 400,8 | 6,32× bronzový ingot · 2,32× malá dubová násada | 632× bronzový ingot · 232× malá dubová násada | 231,5 |
| 200–300 | Železné hřebíky | 190 | 1× železný ingot | 20,1–29,2 % | 400,8 | 4,01× železný ingot | 401× železný ingot | 231,5 |
| 300–400 | Železná koule na bombu | 290 | 3× železný ingot | 20,1–29,2 % | 400,8 | 8,64× železný ingot | 864× železný ingot | 231,5 |
| 400–500 | Kování železné násady | 390 | 1× železný ingot · 1× malá dubová násada | 20,1–29,2 % | 400,8 | 4,01× železný ingot · 2,32× malá dubová násada | 401× železný ingot · 232× malá dubová násada | 231,5 |
| 500–600 | Železná záštita | 490 | 1× železný ingot | 20,1–29,2 % | 400,8 | 4,01× železný ingot | 401× železný ingot | 231,5 |
| 600–700 | Polotovar železné čepele | 590 | 2× železný ingot | 20,1–29,2 % | 400,8 | 6,32× železný ingot | 632× železný ingot | 231,5 |
| 700–800 | Sada závaží na vyvážení zbraně | 690 | 2× železný ingot | 20,1–29,2 % | 400,8 | 6,32× železný ingot | 632× železný ingot | 231,5 |

### Zlatnictví

Používá se obyčejný brus. Obruby zásobují výrobu prstenů a amuletů. Polotovar vždy nahradí odpovídající kov a případný již osazený kámen v hotovém šperku.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–100 | Měděný prsten s malachitem | 5 | 2× měděný ingot · 1× broušený malachit · 1× forma na prsteny | 14,8–28,0 % | 404,8 | 6,45× měděný ingot · 2,19× broušený malachit · 2,19× forma na prsteny | 612× měděný ingot · 208× broušený malachit · 208× forma na prsteny | 207,7 |
| 100–200 | Měděný amulet s lapisem | 90 | 3× měděný ingot · 1× broušený lapis lazuli · 1× forma na amulety | 19,4–28,0 % | 409,9 | 8,79× měděný ingot · 2,35× broušený lapis lazuli · 2,35× forma na amulety | 879× měděný ingot · 235× broušený lapis lazuli · 235× forma na amulety | 234,8 |
| 200–300 | Stříbrné očko pro osazení | 190 | 1× stříbrný ingot | 19,4–28,0 % | 409,9 | 4,10× stříbrný ingot | 410× stříbrný ingot | 234,8 |
| 300–400 | Jemná stříbrná obruba | 290 | 1× stříbrný ingot | 19,4–28,0 % | 409,9 | 4,10× stříbrný ingot | 410× stříbrný ingot | 234,8 |
| 400–500 | Zlatá obruba s lapisem | 390 | 1× zlatý ingot · 1× broušený lapis lazuli | 19,4–28,0 % | 409,9 | 4,10× zlatý ingot · 2,35× broušený lapis lazuli | 410× zlatý ingot · 235× broušený lapis lazuli | 234,8 |
| 500–600 | Vícedílné stříbrné osazení | 490 | 2× stříbrný ingot | 19,4–28,0 % | 409,9 | 6,45× stříbrný ingot | 645× stříbrný ingot | 234,8 |
| 600–700 | Zlatý závěs amuletu | 590 | 2× zlatý ingot | 19,4–28,0 % | 409,9 | 6,45× zlatý ingot | 645× zlatý ingot | 234,8 |
| 700–800 | Mistrovské zlaté osazení | 690 | 2× zlatý ingot | 19,4–28,0 % | 409,9 | 6,45× zlatý ingot | 645× zlatý ingot | 234,8 |

### Výroba luků a kuší

Dub zásobuje zbrojíře a výrobce zbraní. Závěr tvoří akát a javor. Dlouhá buková větev je použitelná pro běžný luk při doložené dodávce.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–100 | Malá dubová násada | 5 | 1× krátká dubová větev | 15,3–29,2 % | 395,2 | 4,16× krátká dubová větev | 395× krátká dubová větev | 204,7 |
| 100–200 | Dubové prkno na štít | 90 | 1× krátká dubová větev | 20,1–29,2 % | 400,8 | 4,01× krátká dubová větev | 401× krátká dubová větev | 231,5 |
| 200–300 | Jasanový krátký luk | 190 | 1× krátká jasanová větev · 1× konopný provaz | 20,1–29,2 % | 400,8 | 4,01× krátká jasanová větev · 2,32× konopný provaz | 401× krátká jasanová větev · 232× konopný provaz | 231,5 |
| 300–400 | Javorová lehká kuše | 290 | 1× krátká javorová větev · 1× konopný provaz | 20,1–29,2 % | 400,8 | 4,01× krátká javorová větev · 2,32× konopný provaz | 401× krátká javorová větev · 232× konopný provaz | 231,5 |
| 400–500 | Akátový krátký luk | 390 | 1× krátká akátová větev · 1× konopný provaz | 20,1–29,2 % | 400,8 | 4,01× krátká akátová větev · 2,32× konopný provaz | 401× krátká akátová větev · 232× konopný provaz | 231,5 |
| 500–600 | Opracované akátové tělo kuše | 490 | 1× dlouhá akátová větev · 1× konopný provaz | 20,1–29,2 % | 400,8 | 4,01× dlouhá akátová větev · 2,32× konopný provaz | 401× dlouhá akátová větev · 232× konopný provaz | 231,5 |
| 600–700 | Javorový základ těžké kuše | 590 | 1× dlouhá javorová větev | 20,1–29,2 % | 400,8 | 4,01× dlouhá javorová větev | 401× dlouhá javorová větev | 231,5 |
| 700–800 | Vyvážená javorová ramena | 690 | 1× dlouhá javorová větev · 1× konopný provaz | 20,1–29,2 % | 400,8 | 4,01× dlouhá javorová větev · 2,32× konopný provaz | 401× dlouhá javorová větev · 232× konopný provaz | 231,5 |

### Výroba střeliva

Výcviková dávka základního střeliva má deset kusů. Hroty ve vyšších pásmech jsou po jednom svazku a mohou nahradit daný ingot a proutí v následné výrobě střeliva.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–100 | Měděné střely do praku | 5 | 1× měděný ingot | 15,3–29,2 % | 395,2 | 4,16× měděný ingot | 395× měděný ingot | 2 047,0 |
| 100–200 | Bronzové šipky | 90 | 1× bronzový ingot · 1× proutí na šípy a šipky · 1× pírko | 20,1–29,2 % | 400,8 | 4,01× bronzový ingot · 2,32× proutí na šípy a šipky · 2,32× pírko | 401× bronzový ingot · 232× proutí na šípy a šipky · 232× pírko | 2 315,1 |
| 200–300 | Železné střely do praku | 190 | 1× železný ingot | 20,1–29,2 % | 400,8 | 4,01× železný ingot | 401× železný ingot | 2 315,1 |
| 300–400 | Železné šípy | 290 | 1× železný ingot · 1× proutí na šípy a šipky · 1× pírko | 20,1–29,2 % | 400,8 | 4,01× železný ingot · 2,32× proutí na šípy a šipky · 2,32× pírko | 401× železný ingot · 232× proutí na šípy a šipky · 232× pírko | 2 315,1 |
| 400–500 | Stříbrné střely do praku | 390 | 1× stříbrný ingot | 20,1–29,2 % | 400,8 | 4,01× stříbrný ingot | 401× stříbrný ingot | 2 315,1 |
| 500–600 | Vyvážený svazek železných hrotů | 490 | 1× železný ingot | 20,1–29,2 % | 400,8 | 4,01× železný ingot | 401× železný ingot | 231,5 |
| 600–700 | Tříděný svazek železných hrotů | 590 | 1× železný ingot · 1× proutí na šípy a šipky | 20,1–29,2 % | 400,8 | 4,01× železný ingot · 2,32× proutí na šípy a šipky | 401× železný ingot · 232× proutí na šípy a šipky | 231,5 |
| 700–800 | Mistrovský svazek železných hrotů | 690 | 1× železný ingot · 1× proutí na šípy a šipky | 20,1–29,2 % | 400,8 | 4,01× železný ingot · 2,32× proutí na šípy a šipky | 401× železný ingot · 232× proutí na šípy a šipky | 231,5 |

### Krejčovství

První stupeň dává dvě barvy na úspěch. Světlemodrá látka slouží dalším řádkům. Lehkou podšívku a řezaný lem lze zhotovit z vydělané kůže. Mistrovská podšívka vyžaduje jednu střední ztvrzenou. Žlutý plášť s petrklíčem a kovové barvy patří do běžné výroby. Při výcviku lze pro světlemodrou řadu použít také stejný černý střih či velikost z černé růže v téže dávce.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–100 | Světlemodrá barva | 5 | 1× kosatec | 15,3–29,2 % | 395,2 | 4,16× kosatec | 395× kosatec | 409,4 |
| 100–200 | Malá světlemodrá látka | 90 | 1× světlemodrá barva · 1× malá ztvrzená kůže | 20,1–29,2 % | 400,8 | 4,01× světlemodrá barva · 2,32× malá ztvrzená kůže | 401× světlemodrá barva · 232× malá ztvrzená kůže | 231,5 |
| 200–300 | Střední světlemodrá látka | 190 | 1× světlemodrá barva · 1× střední ztvrzená kůže | 20,1–29,2 % | 400,8 | 4,01× světlemodrá barva · 2,32× střední ztvrzená kůže | 401× světlemodrá barva · 232× střední ztvrzená kůže | 231,5 |
| 300–400 | Světlemodrý lehký pásek | 290 | 1× střední světlemodrá látka | 20,1–29,2 % | 400,8 | 4,01× střední světlemodrá látka | 401× střední světlemodrá látka | 231,5 |
| 400–500 | Světlemodré lehké rukavice | 390 | 2× malá světlemodrá látka | 20,1–29,2 % | 400,8 | 6,32× malá světlemodrá látka | 632× malá světlemodrá látka | 231,5 |
| 500–600 | Lehká podšívka z vydělané kůže | 490 | 1× střední vydělaná kůže | 20,1–29,2 % | 400,8 | 4,01× střední vydělaná kůže | 401× střední vydělaná kůže | 231,5 |
| 600–700 | Řezaný kožený lem na oděv | 590 | 1× malá vydělaná kůže | 20,1–29,2 % | 400,8 | 4,01× malá vydělaná kůže | 401× malá vydělaná kůže | 231,5 |
| 700–800 | Mistrovská podšívka | 690 | 1× střední ztvrzená kůže | 20,1–29,2 % | 400,8 | 4,01× střední ztvrzená kůže | 401× střední ztvrzená kůže | 231,5 |

### Alchymie

Dávky používají účinky z návrhu alchymie, včetně Uzdrav 5/10/15/20 podle druhu léčiva. Pro novou bylinu nebo silný jed slouží výroba na zakázku. V této cestě stačí běžné byliny.

| Průchod ATS | Recept nebo žíla | Minimum ATS | Na jeden pokus | Šance na +1 ATS | Ø pokusů za úsek | Ø spotřeby na ATS | Ø spotřeby za úsek | Ø kusů za úsek |
| --- | --- | ---: | --- | ---: | ---: | --- | --- | ---: |
| 5–100 | Uzdrav Lehká Zranění | 5 | 5× jitrocel · 1× flakon | 15,3–29,2 % | 395,2 | 12,78× jitrocel · 2,15× flakon | 1 214× jitrocel · 205× flakon | 204,7 |
| 100–200 | Uzdrav Střední Zranění | 90 | 5× kopřiva · 1× flakon | 20,1–29,2 % | 400,8 | 13,27× kopřiva · 2,32× flakon | 1 327× kopřiva · 232× flakon | 231,5 |
| 200–300 | Uzdrav Vážná Zranění | 190 | 5× meduňka · 1× flakon | 20,1–29,2 % | 400,8 | 13,27× meduňka · 2,32× flakon | 1 327× meduňka · 232× flakon | 231,5 |
| 300–400 | Lektvar proti kletbě | 290 | 5× heřmánek · 1× flakon | 20,1–29,2 % | 400,8 | 13,27× heřmánek · 2,32× flakon | 1 327× heřmánek · 232× flakon | 231,5 |
| 400–500 | Várka oleje na kůže | 390 | 3× třezalka · 3× flakon | 20,1–29,2 % | 400,8 | 8,64× třezalka · 6,95× flakon | 864× třezalka · 695× flakon | 694,5 |
| 500–600 | Várka Uzdrav Střední Zranění | 490 | 6× kopřiva · 4× jitrocel · 2× flakon | 20,1–29,2 % | 400,8 | 15,58× kopřiva · 9,26× jitrocel · 4,63× flakon | 1 558× kopřiva · 926× jitrocel · 463× flakon | 463,0 |
| 600–700 | Várka Uzdrav Vážná Zranění | 590 | 6× meduňka · 4× jitrocel · 2× flakon | 20,1–29,2 % | 400,8 | 15,58× meduňka · 9,26× jitrocel · 4,63× flakon | 1 558× meduňka · 926× jitrocel · 463× flakon | 463,0 |
| 700–800 | Várka proti kletbě | 690 | 4× heřmánek · 4× jitrocel · 2× flakon | 20,1–29,2 % | 400,8 | 10,95× heřmánek · 9,26× jitrocel · 4,63× flakon | 1 095× heřmánek · 926× jitrocel · 463× flakon | 463,0 |

## Rozpočet před zahájením práce

Množství v tabulkách jsou očekávaná hrubá spotřeba. Výstupy lze použít v dalších stupních nebo je prodat. Přesné kombinace přísad pro každý pokus jsou v řádcích u oborů.

| Řemeslo | Největší položky hrubé spotřeby za celou trasu |
| --- | --- |
| Těžba | 1 683× bod výdrže krumpáče |
| Tavení | Ø 109,6 ks měděné rudy a 132,4 ks rudy od každého z dalších 11 kovů |
| Koželužství | 454× sůl · 322× kyselina · 241× včelí vosk · 241× olej na kůže · 115× zpracovaná malá kožešina |
| Broušení | 249× surový opál · 124× surový ametyst · 124× surový lapis lazuli · 124× surový tyrkys · 124× surový jadeit |
| Výroba zbrojí | 2 467× železný ingot · 401× bronzový ingot · 401× stříbrný ingot · 395× měděný ingot · 232× malá ztvrzená kůže |
| Výroba zbraní | 3 331× železný ingot · 668× malá dubová násada · 632× bronzový ingot · 600× měděný ingot |
| Zlatnictví | 1 699× zlatý ingot · 1 492× měděný ingot · 1 465× stříbrný ingot · 470× broušený lapis lazuli · 235× forma na amulety |
| Výroba luků a kuší | 1 158× konopný provaz · 802× dlouhá javorová větev · 796× krátká dubová větev · 401× krátká jasanová větev · 401× krátká javorová větev |
| Výroba střeliva | 2 004× železný ingot · 926× proutí na šípy a šipky · 463× pírko · 401× bronzový ingot · 401× stříbrný ingot |
| Krejčovství | 802× světlemodrá barva · 632× střední ztvrzená kůže · 632× malá světlemodrá látka · 401× střední světlemodrá látka · 401× střední vydělaná kůže |
| Alchymie | 3 992× jitrocel · 2 983× flakon · 2 885× kopřiva · 2 885× meduňka · 2 422× heřmánek |

### Kontrola skutečné dostupnosti

| Surovina | Ø potřeby a vlastní výstup v pilotu | Zásobování |
| --- | --- | --- |
| Mithril, adamantin, myrkandit | Ø 132,4 ks rudy každého kovu pro tavení. Výcvik těžby dodá Ø 101,5 kusů každého. | Zbývá doplnit zhruba 31 kusů každé rudy. Plná obnova připravených dolů při vysoké zručnosti má kapacitu Ø 61, 46 a 37 rud. |
| Vosk a olej | 241 vosků a 241 olejů v koželužské trase. | Osm úlů dává Ø 56 pláství za hodinu při úplném sběru. Vosk tak odpovídá 4,3 h obnovy. Olej lze vyrábět z třezalky nebo brát od alchymisty. |
| Surové kameny | 1 356 celkem. Přesný závěrečný výbrus spotřebuje Ø 124 opálů. | Běžný opál má kapacitu Ø 262 kusů při úplné obnově a vysoké zručnosti. Černý safír v předcházejícím pásmu má potřebu Ø 124 a kapacitu Ø 84. |
| Dlouhé větve | 401 akátových a 802 javorových větví. | Kapacita všech stromů činí až 135 akátových a 180 javorových větví za hodinu. Potřeba odpovídá 3,0 h a 4,5 h obnovy. |
| Světlemodrá barva | 395 kosatců ve výcviku barvení. Získáš Ø 409 barev proti spotřebě 802. | Osm kosatců dává až 80 květů za úplnou obnovu. Přibližně 392 barev je třeba dodělat běžnou výrobou nebo využít černou růži pro stejné střihy. |
| Byliny | 2 422 heřmánků, 2 885 meduněk a 2 885 kopřiv. | U 34 heřmánkových rostlin odpovídá potřeba 6,8 h obnovy při společné kapacitě 357 ks/h. |

Kapacity znamenají úplný sběr osazených zdrojů. Těžební okruh i sběr bylin a dřeva přidávají přesuny a vlastní práci. U surovin pro výrobu jsou přepočty orientační do měření herního okruhu. [Osazené suroviny a intervaly obnovy](suroviny-a-zasobovani.md)

Konopný provaz, pírka a základní proutí jsou v zásobách lukaře v Kandahárské dřevařské dílně a v dílnách Druidského hájku. Formy prodává kandahárský zlatník. Předlohy zásob `ats_store_mfletc` a `ats_store_mjewel` mají pro tyto položky příznak `Infinite`. Otevírá je `ats_at_openstore.nss` podle značky obchodníka.

### Meziprodukty při kombinaci řemesel

- **Kovy.** Zbrojíř, výrobce zbraní a výrobce střeliva dohromady spotřebují přibližně 7 802 železných ingotů. Tavič při výcviku získá Ø 212 železných ingotů. Rozdíl odpovídá asi 2 018 dalším železným rudám při výnosu 3,762 ingotu za rudu na malém plameni po trivialitě.
- **Dřevo.** Lukař při výcviku vyrobí Ø 205 malých dubových násad. Výrobce zbraní jich potřebuje Ø 668. Přibližně 463 dalších vznikne běžným receptem z krátkých větví.
- **Kůže a látka.** Po započtení vlastních výstupů potřebuje krejčí v průměru ještě 401 malých a 169 středních látek. Vlastní výroba těchto látek zvýší hrubou potřebu na přibližně 632 malých a 802 středních ztvrzených kůží a rozdíl v barvě na 992 dodatečných kusů. Výpočet počítá u běžné látky s úspěchem 95 %, se spotřebou barvy při nezdařené výrobě a se ztrátou kůže při úspěchu. Koželuh při výcviku vyrobí Ø 80 ztvrzených kůží od každé velikosti.

## Přidělení bodů v K1

1. Výcvikový recept určuje obor, materiál, vstup, minimum, triviální hranici a dávku. Na platném pokusu provést hod o výstup a potom jeden podmíněný hod o jeden ATS. Úprava šance po úspěchu patří do zkoušeného pásma. Při 360 ATS u taviče nebo na hranici konkrétní rudy končí přidělování bodů z její tavby.
2. Body se přidělují v již používané větvi `BeginCrafting`, `ats_mrock_atk` a `ATS_CalculateSmeltingSuccess`. Při dávkové obsluze číst aktuální ATS před dalším pokusem. Při testování změřit jednotlivé pokusy, úspěchy, body a spotřebu a zkontrolovat chybějící vstup, opakovaný klik, dávku při přechodu a uložený ATS nad novým stropem.
3. Polotovary se zařadí jako alternativní vstup. Jeden polotovar nahradí množství materiálu uvedené při výrobě. Dávka z výcvikového receptu je podklad pro výpočet. Běžné střelivo má vlastní dávku 33 a léčitelské výbavy vlastní dávku deset.
4. Tavení pro kontrolu kvality zbraní a zbrojí použít v poměru k novému stropu, aby tavič 360 dosáhl kvalitativní hodnoty dnešního maxima 500. Ověřit i informaci o stropu a hodnosti v řemeslném deníku.

### Předlohy a zkouška přechodů

Podklad je instalovaný `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Bodové podmínky jsou v `ats_inc_cr_begin.nss:216–289`, `ats_inc_skill_mn.nss:99–138`, `ats_mrock_atk.nss:36–57` a `ats_forge_smelt.nss:48–84`. Úpravy šancí udává `ats_config.nss:39–72` a plameny s výstupem `ats_forge_smelt.nss:95–114,159–177`. Vstupní předlohy a ingoty všech tří vzácných kovů jsou přímo v modulu. `ATS_SmeltOre` vybírá ingot podle materiálu vstupní rudy.

<details><summary>Přiřazení předloh a navržených receptů pro dílnu</summary>

| Řemeslo | Doporučený úsek ATS | Recept | Základ předlohy | Výstup na úspěch |
| --- | ---: | --- | --- | --- |
| Těžba | 0–30 | Měď | `ats_r_ore1_n_cop` | 1× měděná ruda |
| Těžba | 30–60 | Bronz | `ats_r_ore1_n_bro` | 1× bronzová ruda |
| Těžba | 60–90 | Železo | `ats_r_ore1_n_iro` | 1× železná ruda |
| Těžba | 90–120 | Stříbro | `ats_r_ore1_n_sil` | 1× stříbrná ruda |
| Těžba | 120–150 | Zlato | `ats_r_ore1_n_gol` | 1× zlatá ruda |
| Těžba | 150–180 | Magnetit | `ats_r_ore1_n_bla` | 1× magnetitová ruda |
| Těžba | 180–210 | Verdicit | `ats_r_ore1_n_ver` | 1× verdicitová ruda |
| Těžba | 210–240 | Rubicit | `ats_r_ore1_n_rub` | 1× rubicitová ruda |
| Těžba | 240–270 | Syenit | `ats_r_ore1_n_sye` | 1× syenitová ruda |
| Těžba | 270–300 | Mithril | `ats_r_ore1_n_mit` | 1× mithrilová ruda |
| Těžba | 300–330 | Adamantin | `ats_r_ore1_n_ada` | 1× adamantinová ruda |
| Těžba | 330–360 | Myrkandit | `ats_r_ore1_n_myr` | 1× myrkanditová ruda |
| Tavení | 5–30 | Tavení měděné rudy | `ats_c_b001_n_cop` | 1k3 · měděný ingot |
| Tavení | 30–60 | Tavení bronzové rudy | `ats_c_b001_n_bro` | 1k3 · bronzový ingot |
| Tavení | 60–90 | Tavení železné rudy | `ats_c_b001_n_iro` | 1k3 · železný ingot |
| Tavení | 90–120 | Tavení stříbrné rudy | `ats_c_b001_n_sil` | 1k3 · stříbrný ingot |
| Tavení | 120–150 | Tavení zlaté rudy | `ats_c_b001_n_gol` | 1k3 · zlatý ingot |
| Tavení | 150–180 | Tavení magnetitové rudy | `ats_c_b001_n_bla` | 1k3 · magnetitový ingot |
| Tavení | 180–210 | Tavení verdicitové rudy | `ats_c_b001_n_ver` | 1k3 · verdicitový ingot |
| Tavení | 210–240 | Tavení rubicitové rudy | `ats_c_b001_n_rub` | 1k3 · rubicitový ingot |
| Tavení | 240–270 | Tavení syenitové rudy | `ats_c_b001_n_sye` | 1k3 · syenitový ingot |
| Tavení | 270–300 | Tavení mithrilové rudy | `ats_c_b001_n_mit` | 1k3 · mithrilový ingot |
| Tavení | 300–330 | Tavení adamantinové rudy | `ats_c_b001_n_ada` | 1k3 · adamantinový ingot |
| Tavení | 330–360 | Tavení myrkanditové rudy | `ats_c_b001_n_myr` | 1k3 · myrkanditový ingot |
| Koželužství | 5–30 | Zpracování malé kožešiny | `ats_c_l001_n_slh` | 1× zpracovaná malá kožešina |
| Koželužství | 30–60 | Vydělání malé kůže | `ats_c_l101_n_slh` | 1× malá vydělaná kůže |
| Koželužství | 60–90 | Tvrzení malé kůže | `ats_c_l201_n_slh` | 1× malá ztvrzená kůže |
| Koželužství | 90–120 | Vydělání střední kůže | `ats_c_l101_n_mlh` | 1× střední vydělaná kůže |
| Koželužství | 120–150 | Tvrzení střední kůže | `ats_c_l201_n_mlh` · jeden vosk | 1× střední ztvrzená kůže |
| Koželužství | 150–180 | Vydělání velké kůže | `ats_c_l101_n_llh` | 1× velká vydělaná kůže |
| Koželužství | 180–210 | Tvrzení velké kůže | `ats_c_l201_n_llh` · jeden vosk | 1× velká ztvrzená kůže |
| Broušení | 5–30 | Malachit | `ats_c_g001_n_mal` | 1× broušený malachit |
| Broušení | 30–60 | Ametyst | `ats_c_g001_n_amy` | 1× broušený ametyst |
| Broušení | 60–90 | Lapis lazuli | `ats_c_g001_n_laz` | 1× broušený lapis lazuli |
| Broušení | 90–120 | Tyrkys | `ats_c_g001_n_trq` | 1× broušený tyrkys |
| Broušení | 120–150 | Jadeit | `ats_c_g001_n_jde` | 1× broušený jadeit |
| Broušení | 150–180 | Opál | `ats_c_g001_n_opl` | 1× broušený opál |
| Broušení | 180–210 | Onyx | `ats_c_g001_n_oyx` | 1× broušený onyx |
| Broušení | 210–240 | Perla | `ats_c_g001_n_prl` | 1× broušená perla |
| Broušení | 240–270 | Safír | `ats_c_g001_n_sap` | 1× broušený safír |
| Broušení | 270–300 | Černý safír | `ats_c_g001_n_bsp` | 1× broušený černý safír |
| Broušení | 300–330 | Přesný výbrus běžného opálu | Předloha či úprava receptu pro pilot | 1× broušený opál |
| Výroba zbrojí | 5–100 | Měděné cvočky | `ats_c_a901_n_cop` | 1× Měděné cvočky |
| Výroba zbrojí | 100–200 | Bronzové spony na zbroj | Předloha či úprava receptu pro pilot | 1× Bronzové spony na zbroj |
| Výroba zbrojí | 200–300 | Zpevněný řemen s přezkou | Předloha či úprava receptu pro pilot | 1× Zpevněný řemen s přezkou |
| Výroba zbrojí | 300–400 | Železná výztuha štítu | Předloha či úprava receptu pro pilot | 1× Železná výztuha štítu |
| Výroba zbrojí | 400–500 | Železná obroučka helmy | Předloha či úprava receptu pro pilot | 1× Železná obroučka helmy |
| Výroba zbrojí | 500–600 | Stříbrné kování štítu | Předloha či úprava receptu pro pilot | 1× Stříbrné kování štítu |
| Výroba zbrojí | 600–700 | Dvoudílné železné kování zbroje | Předloha či úprava receptu pro pilot | 1× Dvoudílné železné kování zbroje |
| Výroba zbrojí | 700–800 | Sada nýtů pro mistrovské zbroje | Předloha či úprava receptu pro pilot | 1× Sada nýtů pro mistrovské zbroje |
| Výroba zbraní | 5–100 | Měděná dýka | `ats_c_w101_n_cop` | 1× Měděná dýka |
| Výroba zbraní | 100–200 | Bronzová dýka | `ats_c_w101_n_bro` | 1× Bronzová dýka |
| Výroba zbraní | 200–300 | Železné hřebíky | `ats_c_w834_n_iro` | 1× Železné hřebíky |
| Výroba zbraní | 300–400 | Železná koule na bombu | `ats_c_w833_n_iro` | 1× Železná koule na bombu |
| Výroba zbraní | 400–500 | Kování železné násady | Předloha či úprava receptu pro pilot | 1× Kování železné násady |
| Výroba zbraní | 500–600 | Železná záštita | Předloha či úprava receptu pro pilot | 1× Železná záštita |
| Výroba zbraní | 600–700 | Polotovar železné čepele | Předloha či úprava receptu pro pilot | 1× Polotovar železné čepele |
| Výroba zbraní | 700–800 | Sada závaží na vyvážení zbraně | Předloha či úprava receptu pro pilot | 1× Sada závaží na vyvážení zbraně |
| Zlatnictví | 5–100 | Měděný prsten s malachitem | `ats_c_j000_n_mal` | 1× Měděný prsten s malachitem |
| Zlatnictví | 100–200 | Měděný amulet s lapisem | `ats_c_j100_n_laz` | 1× Měděný amulet s lapisem |
| Zlatnictví | 200–300 | Stříbrné očko pro osazení | Předloha či úprava receptu pro pilot | 1× Stříbrné očko pro osazení |
| Zlatnictví | 300–400 | Jemná stříbrná obruba | Předloha či úprava receptu pro pilot | 1× Jemná stříbrná obruba |
| Zlatnictví | 400–500 | Zlatá obruba s lapisem | Předloha či úprava receptu pro pilot | 1× Zlatá obruba s lapisem |
| Zlatnictví | 500–600 | Vícedílné stříbrné osazení | Předloha či úprava receptu pro pilot | 1× Vícedílné stříbrné osazení |
| Zlatnictví | 600–700 | Zlatý závěs amuletu | Předloha či úprava receptu pro pilot | 1× Zlatý závěs amuletu |
| Zlatnictví | 700–800 | Mistrovské zlaté osazení | Předloha či úprava receptu pro pilot | 1× Mistrovské zlaté osazení |
| Výroba luků a kuší | 5–100 | Malá dubová násada | `ats_c_c902_n_oak` | 1× malá dubová násada |
| Výroba luků a kuší | 100–200 | Dubové prkno na štít | `ats_c_c901_n_oak` | 1× dubové prkno na štít |
| Výroba luků a kuší | 200–300 | Jasanový krátký luk | `ats_c_c001_n_ash` | 1× Jasanový krátký luk |
| Výroba luků a kuší | 300–400 | Javorová lehká kuše | `ats_c_c201_n_jav` | 1× Javorová lehká kuše |
| Výroba luků a kuší | 400–500 | Akátový krátký luk | `ats_c_c001_n_aka` | 1× Akátový krátký luk |
| Výroba luků a kuší | 500–600 | Opracované akátové tělo kuše | Předloha či úprava receptu pro pilot | 1× Opracované akátové tělo kuše |
| Výroba luků a kuší | 600–700 | Javorový základ těžké kuše | Předloha či úprava receptu pro pilot | 1× Javorový základ těžké kuše |
| Výroba luků a kuší | 700–800 | Vyvážená javorová ramena | Předloha či úprava receptu pro pilot | 1× Vyvážená javorová ramena |
| Výroba střeliva | 5–100 | Měděné střely do praku | `ats_c_f201_n_cop` · výcviková dávka | 10× Měděné střely do praku |
| Výroba střeliva | 100–200 | Bronzové šipky | `ats_c_f101_n_bro` · výcviková dávka | 10× Bronzové šipky |
| Výroba střeliva | 200–300 | Železné střely do praku | `ats_c_f201_n_iro` · výcviková dávka | 10× Železné střely do praku |
| Výroba střeliva | 300–400 | Železné šípy | `ats_c_f001_n_iro` · výcviková dávka | 10× Železné šípy |
| Výroba střeliva | 400–500 | Stříbrné střely do praku | `ats_c_f201_n_sil` · výcviková dávka | 10× Stříbrné střely do praku |
| Výroba střeliva | 500–600 | Vyvážený svazek železných hrotů | Předloha či úprava receptu pro pilot | 1× Vyvážený svazek železných hrotů |
| Výroba střeliva | 600–700 | Tříděný svazek železných hrotů | Předloha či úprava receptu pro pilot | 1× Tříděný svazek železných hrotů |
| Výroba střeliva | 700–800 | Mistrovský svazek železných hrotů | Předloha či úprava receptu pro pilot | 1× Mistrovský svazek železných hrotů |
| Krejčovství | 5–100 | Světlemodrá barva | `ats_c_t901_n_c01` · dvojitá barva | 2× světlemodrá barva |
| Krejčovství | 100–200 | Malá světlemodrá látka | `ats_c_t997_n_c01` | 1× malá světlemodrá látka |
| Krejčovství | 200–300 | Střední světlemodrá látka | `ats_c_t998_n_c01` | 1× střední světlemodrá látka |
| Krejčovství | 300–400 | Světlemodrý lehký pásek | `ats_c_t002_n_c01` | 1× Světlemodrý lehký pásek |
| Krejčovství | 400–500 | Světlemodré lehké rukavice | `ats_c_t202_n_c01` | 1× Světlemodré lehké rukavice |
| Krejčovství | 500–600 | Lehká podšívka z vydělané kůže | Předloha či úprava receptu pro pilot | 1× Lehká podšívka z vydělané kůže |
| Krejčovství | 600–700 | Řezaný kožený lem na oděv | Předloha či úprava receptu pro pilot | 1× Řezaný kožený lem na oděv |
| Krejčovství | 700–800 | Mistrovská podšívka | Předloha či úprava receptu pro pilot | 1× podšívka |
| Alchymie | 5–100 | Uzdrav Lehká Zranění | `ats_c_x101_n_b01` | 1× Uzdrav Lehká Zranění |
| Alchymie | 100–200 | Uzdrav Střední Zranění | `ats_c_x101_n_b02` | 1× Uzdrav Střední Zranění |
| Alchymie | 200–300 | Uzdrav Vážná Zranění | `ats_c_x101_n_b03` | 1× Uzdrav Vážná Zranění |
| Alchymie | 300–400 | Lektvar proti kletbě | `ats_c_x101_n_b06` | 1× Lektvar proti kletbě |
| Alchymie | 400–500 | Várka oleje na kůže | Předloha či úprava receptu pro pilot | 3× olej na kůže |
| Alchymie | 500–600 | Várka Uzdrav Střední Zranění | Předloha či úprava receptu pro pilot | 2× Uzdrav Střední Zranění |
| Alchymie | 600–700 | Várka Uzdrav Vážná Zranění | Předloha či úprava receptu pro pilot | 2× Uzdrav Vážná Zranění |
| Alchymie | 700–800 | Várka proti kletbě | Předloha či úprava receptu pro pilot | 2× Lektvar proti kletbě |

</details>

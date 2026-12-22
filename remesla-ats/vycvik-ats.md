# Výcvik ATS od vyučení ke stropu

Návrh pokrývá všech **11 řemesel**. V dílnách může jeden platný pokus přidat jeden ATS podle hodu o zručnost. U těžby a tavení vycházím ze stávajících prahů a skutečné dostupnosti. Po syenitu navazují tři vzácné rudy s postupně nižší šancí na bod v tavení. Tabulky uvádějí průměry pro posouzení před herní zkouškou. [Současný K1 a srovnání řemesel](pruchod-remesly.md)

## Pravidla postupu

Pravidla v tomto oddílu popisují pilot koželužství, broušení a sedmi hlavních řemesel. U těžby a tavení platí rozpisy podle skutečných herních skriptů níže.

1. **Vyber recept.** Minimum ATS dovoluje vstoupit do následujícího pásma o 10 bodů dřív, u koželužství a broušení o 15. Rozpočty používají přechod na konci uvedeného úseku. Konec úseku je současně hranicí učení na daném receptu. Další recept má vlastní minimum, výstup a spotřebu.
2. **Samostatný hod o jeden ATS.** Hody o úspěch a o zručnost vycházejí z oboru K1, vlastností postavy a vzdálenosti od triviální hodnoty. Na úspěšný pokus se v pilotní variantě použije stávající šance na bod s minimem **25 %**. Po neúspěchu uvnitř pásma zůstává šance na bod **10 %**. Dosažením triviální hodnoty daného receptu jeho učební pásmo končí.
3. **Započti spotřebu.** Návrhový rozpočet dílny počítá při úspěchu s plnou sadou přísad a při neúspěchu se ztrátou jednoho kusu první položky. Stávající recepty K1 mají vlastní ztráty uvedené v [rozpisu současného craftu](postup-ats-a-alchymie.md#současný-craft-pro-všech-11-řemesel). Uvedená pravidla spotřeby a počty kusů jsou parametry výcvikových receptů.
4. **Plánuj podle průměru a zdroje.** Šanci na bod v jednom pokusu tvoří `P(úspěch) × P(bod po úspěchu) + P(neúspěch) × 0,10`. Spotřebu i výstupy sčítáme za každý ATS zvlášť. Na jeden bod je potřeba v průměru `1 / P(bodu)` pokusů. Rozmezí v tabulce ukazuje nejnižší a nejvyšší šanci na bod uvnitř daného úseku.

Model používá Sílu 17 u horníka, Sílu 18 u kovářů, Obratnost 18 u krejčího, lukaře a výrobce střeliva, Moudrost 18 a Odolnost 15 u alchymisty a Inteligenci 18 u zlatníka, jinak 10. Tavičský rozpočet používá velký plamen, těžba od 320 ATS účinnou Sílu 30. Sloupec **Hod K1 na nové trase** odpovídá stejným receptům, hranicím a zdrojům s původním výpočtem bodu. U nových rud znamená pilot relativní zpomalení o 5 % za stupeň. U dílenských oborů slouží 25 % po úspěchu jako samostatná testovací hodnota.

| Řemeslo | Start → konec trasy ATS | Úseků | K1 dosažitelný ATS · Ø pokusů | Hod K1 na nové trase · Ø pokusů | Pilot · Ø pokusů | Pilot · Ø kusů |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [Těžba](#těžba) | 0 → 510 | 17 | 320 · 1 794 při Síle 17 | 2 989 | **2 989** | 1 761 |
| [Tavení](#tavení) | 5 → 500 | 12 | 330 · 1 718 | 2 539 | **2 676** | 3 127 |
| [Koželužství](#koželužství) | 5 → 210 | 7 | 175 · 772 | 1 443 | **795** | 534 |
| [Broušení](#broušení) | 5 → 330 | 11 | 215 · 962 | 2 335 | **1 356** | 869 |
| [Výroba zbrojí](#výroba-zbrojí) | 5 → 800 | 8 | 515 · 2 368 | 6 558 | **3 201** | 1 825 |
| [Výroba zbraní](#výroba-zbraní) | 5 → 800 | 8 | 490 · 2 239 | 6 558 | **3 201** | 1 825 |
| [Zlatnictví](#zlatnictví) | 5 → 800 | 8 | 380 · 1 495 | 4 420 | **3 274** | 1 851 |
| [Výroba luků a kuší](#výroba-luků-a-kuší) | 5 → 800 | 8 | 570 · 2 544 | 6 558 | **3 201** | 1 825 |
| [Výroba střeliva](#výroba-střeliva) | 5 → 800 | 8 | 460 · 2 281 | 6 558 | **3 201** | 12 002 |
| [Krejčovství](#krejčovství) | 5 → 800 | 8 | 735 · 2 757 | 6 558 | **3 201** | 2 030 |
| [Alchymie](#alchymie) | 5 → 800 | 8 | 571 · 2 375 | 6 558 | **3 201** | 2 983 |

Běžná tavičská cesta z dostupných rud končí syenitem na 330 ATS. Rozšíření ji dovede do 500 ATS. U těžby platí pro dohrání celé trasy účinná Síla 30 od 320 ATS a přístup do připravených dolů. Počty výstupů u střeliva jsou kusy v dávkách a u zásobních receptů zahrnují polotovary.

## Možnosti na každém bodu

Jednou cestou projdeš podle listu **Výcvik ATS**. Má **103 navazujících pásem**. U každého uvidíš recept, zručnost od a do, spotřebu na pokus a na bod, očekávaný výstup a nejmenší i největší počet dostupných možností pro bod uvnitř pásma. Běžný a výjimečný výstup jednoho receptu se započítají společně. U horníka je možností druh suroviny a tabulka od 320 ATS předpokládá účinnou Sílu 30. Počty zahrnují recepty, které potřebují doplnit. [Filtrovatelný list Výcvik ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

| Řemeslo | Trasa ATS | Výstupních variant | Výrobních možností | Možností na bod · min.–max. |
| --- | ---: | ---: | ---: | ---: |
| Výroba zbraní | 5–800 | 804 | 444 | 1–119 |
| Výroba zbrojí | 5–800 | 516 | 264 | 2–66 |
| Výroba luků a kuší | 5–800 | 212 | 112 | 1–16 |
| Výroba střeliva | 5–800 | 44 | 44 | 1–11 |
| Zlatnictví | 5–800 | 1 068 | 538 | 1–99 |
| Krejčovství | 5–800 | 660 | 660 | 5–56 |
| Alchymie | 5–800 | 107 | 107 | 2–11 |
| Těžba | 0–510 | 26 | 26 | 1–5 |
| Tavení | 5–500 | 12 | 12 | 1–2 |
| Broušení | 5–330 | 39 | 25 | 1–5 |
| Koželužství | 5–210 | 46 | 46 | 1–19 |

## Pomocná řemesla

### Těžba

S účinnou Silou 17 vede [průchod dnešním K1](pruchod-remesly.md#těžba) od 0 do 320 ATS přes rudy a drahokamy. Při 320 ATS je třeba účinná Síla 30 pro přechod na rubicit s dnešními prahy. Rubicit a syenit jsou osazené v K1. Od 400 ATS navazují žíly v připravovaných dolech. Jeden úder stojí jednu výdrž krumpáče. [Těžební vzorec a kapacity dolů](taveni-ats.md#dostupnost-rud-a-návaznost-těžby)

| Průchod ATS | Žíla | Minimum ATS při Síle 30 | Triviální od ATS | Ø úderů | Ø vytěžených rud |
| --- | --- | ---: | ---: | ---: | ---: |
| 320–358 | Rubicit | 320 | 380 | 206,7 | 64,1 |
| 358–400 | Syenit | 340 | 400 | 263,4 | 212,5 |
| 400–450 | Mithril | 390 | 450 | 304,6 | 223,1 |
| 450–480 | Adamantin | 420 | 480 | 210,2 | 188,2 |
| 480–510 | Myrkandit | 450 | 510 | 210,2 | 188,2 |

### Tavení

Dnešní cesta z dostupných rud končí syenitem na 330 ATS a stojí Ø 1 718 rud. V návrhu pokračuje do 500 ATS. Jeden platný pokus stojí jednu rudu a dává nejvýš jeden ATS. Při širším pásmu používáme normalizovanou vzdálenost, hod K1 a u vzácné rudy relativní zpomalení o 5 % vůči předchozí.

| Ruda | Min. / triv. ATS | Průchod ATS | Faktor učení | Ø rud s hodem K1 | Ø rud v návrhu | Ø ingotů |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Syenit | 260 / 330 | 263–312 | 100 % | 239,4 | 239,4 | 260,7 |
| Mithril | 310 / 390 | 312–357 | 95 % | 213,6 | 224,9 | 202,6 |
| Adamantin | 340 / 420 | 357–400 | 90,25 % | 208,7 | 231,2 | 293,8 |
| Myrkandit | 400 / 500 | 400–500 | 85,7375 % | 617,8 | 720,6 | 998,4 |

Při INT 10 a velkém plameni potřebují tři vzácné úseky Ø **1 177 rud**. [Všechny prahy, výpočet a kapacita dolů](taveni-ats.md)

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
| 5–100 | Měděný prsten s malachitem | 5 | 2× měděný ingot · 1× broušený malachit · 1× forma na prsteny · 1× Esence odolnosti | 14,8–28,0 % | 404,8 | 6,45× měděný ingot · 2,19× broušený malachit · 2,19× forma na prsteny · 2,19× Esence odolnosti | 612× měděný ingot · 208× broušený malachit · 208× forma na prsteny · 208× Esence odolnosti | 207,7 |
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
| Těžba | Ø 2 989 bodů výdrže krumpáče po celé trase do 510 ATS |
| Tavení | Ø 1 499 běžných rud do 312 ATS, potom 224,9 mithrilových, 231,2 adamantinových a 720,6 myrkanditových rud |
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
| Mithril, adamantin, myrkandit | Tavení spotřebuje Ø 225 mithrilových, 231 adamantinových a 721 myrkanditových rud. | Z toho závěrečný myrkanditový úsek odpovídá asi 23 úplným obnovám pilotních zdrojů. [Rozpočet po ložiscích](taveni-ats.md#dostupnost-rud-a-návaznost-těžby) |
| Vosk a olej | 241 vosků a 241 olejů v koželužské trase. | Osm úlů dává Ø 56 pláství za hodinu při úplném sběru. Vosk tak odpovídá 4,3 h obnovy. Olej lze vyrábět z třezalky nebo brát od alchymisty. |
| Surové kameny | 1 356 celkem. Přesný závěrečný výbrus spotřebuje Ø 124 opálů. | Běžný opál má kapacitu Ø 262 kusů při úplné obnově a vysoké zručnosti. Černý safír v předcházejícím pásmu má potřebu Ø 124 a kapacitu Ø 84. |
| Dlouhé větve | 401 akátových a 802 javorových větví. | Kapacita všech stromů činí až 135 akátových a 180 javorových větví za hodinu. Potřeba odpovídá 3,0 h a 4,5 h obnovy. |
| Světlemodrá barva | 395 kosatců ve výcviku barvení. Získáš Ø 409 barev proti spotřebě 802. | Osm kosatců dává až 80 květů za úplnou obnovu. Přibližně 392 barev je třeba dodělat běžnou výrobou nebo využít černou růži pro stejné střihy. |
| Byliny | 2 422 heřmánků, 2 885 meduněk a 2 885 kopřiv. | U 34 heřmánkových rostlin odpovídá potřeba 6,8 h obnovy při společné kapacitě 357 ks/h. |

Kapacity znamenají úplný sběr osazených zdrojů. Těžební okruh i sběr bylin a dřeva přidávají přesuny a vlastní práci. U surovin pro výrobu jsou přepočty orientační do měření herního okruhu. [Osazené suroviny a intervaly obnovy](suroviny-a-zasobovani.md)

Konopný provaz, pírka a základní proutí jsou v zásobách lukaře v Kandahárské dřevařské dílně a v dílnách Druidského hájku. Formy prodává kandahárský zlatník. Předlohy zásob `ats_store_mfletc` a `ats_store_mjewel` mají pro tyto položky příznak `Infinite`. Otevírá je `ats_at_openstore.nss` podle značky obchodníka.

### Meziprodukty při kombinaci řemesel

- **Kovy.** Tavič z přirozeného železného úseku 70–103 získá na velkém plameni Ø 153 železných ingotů. Další výstroj lze zásobit výrobou na malém plameni po trivialitě s výnosem Ø 3,762 ingotu za rudu. Pro zbrojíře, zbrojního kováře a výrobu střeliva dohromady vychází hrubý rozpočet Ø 7 802 železných ingotů, tedy asi 2 033 dalších rud na malém plameni.
- **Dřevo.** Lukař při výcviku vyrobí Ø 205 malých dubových násad. Výrobce zbraní jich potřebuje Ø 668. Přibližně 463 dalších vznikne běžným receptem z krátkých větví.
- **Kůže a látka.** Po započtení vlastních výstupů potřebuje krejčí v průměru ještě 401 malých a 169 středních látek. Vlastní výroba těchto látek zvýší hrubou potřebu na přibližně 632 malých a 802 středních ztvrzených kůží a rozdíl v barvě na 992 dodatečných kusů. Výpočet počítá u běžné látky s úspěchem 95 %, se spotřebou barvy při nezdařené výrobě a se ztrátou kůže při úspěchu. Koželuh při výcviku vyrobí Ø 80 ztvrzených kůží od každé velikosti.

## Přidělení bodů v K1

1. Výcvikový recept určuje obor, materiál, vstup, minimum, triviální hranici a dávku. Na platném pokusu provést hod o výstup a potom jeden podmíněný hod o jeden ATS. Úprava šance po úspěchu patří do zkoušeného pásma. Tavičské větve používají postup popsaný v [pravidle pro nové rudy](taveni-ats.md#pravidlo-pro-herní-zkoušku).
2. Body se přidělují v již používané větvi `BeginCrafting`, `ats_mrock_atk` a `ATS_CalculateSmeltingSuccess`. Při dávkové obsluze číst aktuální ATS před dalším pokusem. Při testování změřit jednotlivé pokusy, úspěchy, body a spotřebu a zkontrolovat chybějící vstup, opakovaný klik, dávku při přechodu a uložený ATS nad novým stropem.
3. Polotovary se zařadí jako alternativní vstup. Jeden polotovar nahradí množství materiálu uvedené při výrobě. Dávka z výcvikového receptu je podklad pro výpočet. Běžné střelivo má vlastní dávku 33 a léčitelské výbavy vlastní dávku deset.
4. U taviče ověřit, že aktuální zručnost mezi 330 a 420 vstupuje do hodu o výjimečnou zbroj či zbraň přes stávající násobek podle oboru.

### Předlohy a zkouška přechodů

Podklad je instalovaný `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Bodové podmínky jsou v `ats_inc_cr_begin.nss:216–289`, `ats_inc_skill_mn.nss:99–138`, `ats_mrock_atk.nss:36–57` a `ats_forge_smelt.nss:48–84`. Úpravy šancí udává `ats_config.nss:39–72` a plameny s výstupem `ats_forge_smelt.nss:95–114,159–177`. Vstupní předlohy a ingoty všech tří vzácných kovů jsou přímo v modulu. `ATS_SmeltOre` vybírá ingot podle materiálu vstupní rudy.

List **Výcvik ATS** uvádí u každé z 103 položek výchozí předlohu, potřebnou úpravu a výstup při úspěchu. U 31 úseků je potřeba připravit předlohu nebo upravit recept. Při zkoušce projít minimum, střed a poslední bod každého pásma. Ověřit i převod starší postavy, probíhající dávku a vyčerpanou surovinu. [Sešit řemesel ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

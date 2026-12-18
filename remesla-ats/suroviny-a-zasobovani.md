# Suroviny a zásobování řemesel

Rozpočet rozlišuje vstup na pokus, spotřebu včetně neúspěchů na kus a spotřebu až do zisku dalšího ATS. Spotřebu za jednotlivá pásma uvádí [plán výcviku](vycvik-ats.md#rozpočet-před-zahájením-práce). Kapacity jsou součty dostupných zdrojů bez přesunů, boje a soupeření o sběr.

## Pomocná řemesla po třiceti ATS

| Řemeslo | Stupně a strop | Úseky navazujícího výcviku |
| --- | --- | --- |
| Koželužství | 7 do **210 ATS** | Triviální hranice každých 30 ATS. Další stupeň dostupný 15 ATS před koncem předchozího. |
| Broušení | 11 do **330 ATS** | Triviální hranice každých 30 ATS. Stejný překryv 15 ATS. |

### Koželužství do 210 ATS

Celá cesta vychází na Ø **795 pokusů a 534 výstupů**. Spotřebuje přibližně 241 vosků, 241 olejů, 322 kyselin a 454 solí. Běžné tvrzení má po jednom vosku a oleji. Osm úlů dává 2–5 pláství za 30 minut, tedy Ø 56 vosků za hodinu při plném sběru. Potřeba odpovídá 4,3 hodinám obnovy. Jeden olej stojí třezalku a flakon, kyselina síru a flakon. [Vstupy podle velikosti kůže](vycvik-ats.md#koželužství)

### Broušení do 330 ATS

Celá cesta potřebuje Ø **1 356 surových kamenů**. Závěrečný přesný výbrus spotřebuje Ø 124 běžných opálů z kapacity Ø 262 za plnou obnovu K1. Předchozí stupeň potřebuje asi 124 černých safírů oproti Ø 84 za obnovu. Ohnivý opál může být další možnost stejného stupně podle zásob. Pět mušlí a bedna dávají při jedné plné obnově dohromady Ø 32,5 perly. [Jednotlivé druhy výbrusu](vycvik-ats.md#broušení)

## Těžba a tavení podle velikosti ložisek

Přibližná **kapacita jedné obnovy** znamená součet výstupů z celého soupisu bodů. Započtena je velikost shluku, váha materiálu, životnost horniny a 99% úspěch zkušeného těžaře. Je to očekávaná hodnota při úplném vytěžení všech zdrojů, dostupných oblastech a nově zrozené hornině. Začínající horník a jednotlivý těžební okruh dostanou méně.

| Kov | Body pro kov | Obnova po vytěžení | Ø rud ze všech bodů za obnovu | Triviální tavba od ATS | Ø rud pro průchod na velkém plameni |
| --- | ---: | ---: | ---: | ---: | ---: |
| Měď | 12 | 5–10 min | 253 | 40 | 127,2 |
| Bronz | 14 | 5–10 min | 348 | 80 | 201,9 |
| Železo | 32 | 5–10 min | 614 | 120 | 159,3 |
| Stříbro | 37 | 5–10 min | 544 | 150 | 142,4 |
| Zlato | 18 | 5–10 min | 371 | 180 | 185,0 |
| Magnetit | 5 | 5–10 min | 139 | 220 | 159,3 |
| Verdicit | 4 | 5–10 min | 317 | 250 | 142,4 |
| Rubicit | 2 | 5–10 min | 59 | 280 | 292,0 |
| Syenit | 3 | 5–10 min | 89 | 330 | 308,9 |
| Mithril | 21 | 8–12 min | 61 | 360 | 223,1 |
| Adamantin | 18 | 12–18 min | 46 | 390 | 234,9 |
| Myrkandit | 21 | 18–25 min | 37 | 420 | 247,2 |

Prvních devět řádků je zásobování pro doložený průchod do syenitu. Poslední tři vycházejí z navazujícího výcviku, který snižuje šanci na jeden ATS o 5 % na další kov. Ve stejné míře klesá pravděpodobnost zisku bodu při stejné vzdálenosti od triviality. Při vlastní těžbě od 400 do 510 ATS zbývá doplnit v průměru asi 47 adamantinových a 59 myrkanditových rud. [Srovnání těžby a spotřeby po dolech](taveni-ats.md#dostupnost-rud-a-návaznost-těžby)

| Drahokam | Body v K1 / v nových dolech | Ø kusů za celou obnovu K1 / nové doly při 99 % |
| --- | ---: | ---: |
| Opál | 12 / 9 | 262 / 4 |
| Safír | 3 / 9 | 89 / 9 |
| Černý safír | 6 / 8 | 84 / 5 |
| Ohnivý opál | 2 / 20 | 40 / 12 |
| Rubín | 0 / 8 | 0 / 8 |
| Smaragd | 0 / 12 | 0 / 16 |
| Diamant | 0 / 2 | 0 / 2 |

Počet bodů je počet značek `ATS_MSP_WP`, kde materiál skutečně připadá v úvahu. Jedna značka může vypsat více materiálů. Místní exporty jsou Bílá Žíla, Černý kráter a Krvavá puklina. Výpočet čte konkrétní konfigurace `MSP_MST…_XST…_CLU…` a odpovídá větvi `ats_inc_msp.nss:30–85,147–215` a obnově `ats_mrock_die.nss:38–58`. Po nasazení změřit skutečné výsledky jednoho okruhu, včetně času na úder, přesun a čištění oblasti.

Na běžných rudách se spotřebuje v průměru **1 718 rud** do 330 ATS a vznikne přibližně **2 075 ingotů** při velkém plameni. Pokračování spotřebuje Ø **705 vzácných rud** do 420 ATS. Pro výrobu zásob z triviální rudy dává malý plamen průměrně `0,9405 × 4 = 3,762` ingotu na rudu.

## Žluté krejčovství

Petrklíč je v instalovaném K1 na **Větrově – Cestě na sever** a v **Rudých Dolech – Větrací šachtě**. Jedna rostlina dá 10 květů po jednom a obnoví se 20 minut po vyčerpání. Dvě rostliny proto odpovídají horní kapacitě **60 květů za hodinu** při úplném sběru. Při jediné dostupné rostlině je to 30. Podklady jsou objekty `ats_flwrplantc18` v `vetsevcest` a `ar_vetracisachta`, `ats_flwr_use.nss`, `ats_flwr_atk.nss:19–36` a `ats_flwr_dies.nss:15–16`.

Jedna barva stojí jeden petrklíč. Jedna velká látka stojí jednu barvu a jednu velkou ztvrzenou kůži. Při zručnosti přes 330 má výroba barvy i látky úspěch 95 %. Květ a barva se spotřebují i při neúspěchu. Kůže se spotřebuje po úspěšné výrobě látky. Na látku tak vychází **1,11 petrklíče a jedna velká ztvrzená kůže**. Šití pláště spotřebuje šest látek i při neúspěchu.

| Recept | Zručnost | Úspěch | Bod z jednoho pokusu | Průměr pokusů na bod | Průměr látek na bod | Petrklíče na bod |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Velký žlutý plášť | 706 | 8,55 % | 16,58 % | 6,03 | 36,18 | 40,09 |
| Velký žlutý plášť | 720 | 52,25 % | 28,29 % | 3,54 | 21,21 | 23,50 |
| Velký žlutý plášť | 730 | 84,55 % | 14,23 % | 7,03 | 42,17 | 46,73 |
| Velký žlutý plášť | 734 | 95,00 % | 3,35 % | 29,85 | 179,10 | 198,45 |

| Rozsah při výrobě stejného pláště | Ø pokusů | Velká žlutá látka | Ø petrklíčů | Ekvivalent času obnovy obou keřů |
| --- | ---: | ---: | ---: | ---: |
| 706–735 ATS | 173,8 | 1 043 | 1 156 | 19,3 h |
| 725–735 ATS | 97,5 | 585 | 648 | 10,8 h |
| 730–735 ATS | 72,4 | 434 | 481 | 8,0 h |

Dnešní cesta do 735 ATS spotřebuje přibližně 1 300 žlutých látek všech velikostí, tedy Ø 1 441 petrklíčů. Pro výrobu v novém návrhu zkusit dvojitou dávku barvy z květu, která snižuje potřebu květů přibližně na polovinu. Výcvik může využívat podšívky z běžné kůže. Kovové barvy vznikají z úlomků a přidávají dva kvalitativní stupně. [Kovové látky](postup-ats-a-alchymie.md#krejčovský-pilot-s-kovovou-barvou) · [Výcvik krejčího](vycvik-ats.md#krejčovství)

## Alchymie a byliny

| Bylina | Stanovišť K1 | Obnova | Kapacita bez přesunů | Ø spotřeby v navržené trase |
| --- | ---: | ---: | ---: | ---: |
| Jitrocel | 112 | 15 min | 2 016 / h | 3 992 |
| Kopřiva | 50 | 15 min | 700 / h | 2 885 |
| Meduňka | 37 | 15 min | 814 / h | 2 885 |
| Heřmánek | 34 | 20 min | 357 / h | 2 422 |
| Třezalka | 18 | 30 min | 234 / h | 864 |

Heřmánek odpovídá Ø 6,8 h úplné obnovy. Vzácnější meskalito a konopí dávají dohromady po druzích 81 a 45 kusů za hodinu, proto je vhodné je využívat zejména na cílené výrobky. Kapacity vychází ze skriptů `ats_byl_01/02/03/06/12/13/15.nss` a osazení v GIT. [Várky a spotřeba](vycvik-ats.md#alchymie) · [Návrh nových bylin](alchymie-navrh.md#3-pět-lektvarů-pro-rozšířené-lokace)

## Dřevo pro lukaře

Čtyři dlouhé javory a tři akáty dávají 15 větví na strom a obnovují se po 20 minutách. Výcvik potřebuje Ø 802 dlouhých javorových a 401 akátových větví, tedy Ø 4,5 a 3,0 h při plném sběru. K1 má doložený krátký buk. Cesta přes dlouhý buk předpokládá samostatnou dodávku. Podkladem jsou `ats_tree_atk.nss` a `ats_flwr_dies.nss`. [Průchod lukaře](vycvik-ats.md#výroba-luků-a-kuší)

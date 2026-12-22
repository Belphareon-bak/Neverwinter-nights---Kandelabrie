# Tavení v Kandelábrii I a pokračování po syenitu

**Dnešní K1 vede od 5 do 330 ATS po devíti běžně dostupných rudách.** Při Inteligenci 10 a velkém plameni vychází na Ø 1 718 rud. Nová řada otevírá syenit na 260 ATS a pokračuje přes mithril, adamantin a myrkandit až ke stropu 500 ATS. Hod na bod má u každé ze tří vzácných rud o 5 % nižší pravděpodobnost než u předchozí při srovnatelné obtížnosti.

## Jak funguje dnešní K1

1. **Vyučení a minimum.** Pec je dostupná po vyučení, které nastaví tavení na 5 ATS. Ruda má triviální hranici `T`. Vyučený tavič může rudu zkoušet od `T − 50`. Při větším rozdílu skript nepřidělí bod ani neodebere rudu. Hranice všech dvanácti rud i jejich přiřazení už existují. [Skriptové podklady](#zdroje-a-ověření)
2. **Hod o ingoty.** Skript dělí d100 dvěma celočíselně. Nenulový výsledek s bonusem plamene musí překonat `T − ATS`. Samostatných 5 % pokusů selže bez ohledu na výsledek. Každý kvalifikovaný pokus odebere jednu rudu při úspěchu i neúspěchu.
3. **Hod o jeden ATS.** Po úspěchu pod hranicí `T` vychází základ v procentech z `5 + T − ATS + modifikátor INT`. K němu skript přičte `FloatToInt(−0,1 × základ)`, tedy úpravu se zaokrouhlením k nule. Po neúspěchu je 10% šance na bod. Výsledná šance z jednoho pokusu je `P(úspěch) × P(bod po úspěchu) + P(neúspěch) × 10 %`.

| Plamen | Bonus k hodu o ingoty | Ingoty při úspěchu | Ø ingotů na úspěch |
| --- | ---: | --- | ---: |
| Malý | 0 | 1k3 + 2 | 4 |
| Střední | +5 | 1k3 + 1 | 3 |
| Velký | +10 | 1k3 | 2 |

Při Inteligenci 10 a rozdílu 30 ATS vychází na velkém plameni 56,05% šance na ingoty a 22,331% šance na bod, tedy Ø 4,48 pokusu na další bod. Jeden ATS před trivialitou vychází při stejném plameni 94,05% šance na ingoty a 6,238% šance na bod, tedy Ø 16,03 pokusu. Jak roste zručnost, výroba je spolehlivější a učení se zpomaluje.

U **syenitu při 330 ATS** končí zisk bodu z úspěšné tavby. V dnešním skriptu může bod ještě padnout v 10 % ze zbývajících 5,95 % neúspěchů, tedy v **0,595 % všech pokusů**. Z této větve vychází Ø 168 rud na jeden bod. Běžný výcvik do 330 ATS počítá s přechody mezi jednotlivými rudami podle tabulky. Hodnota **500 ATS** je uložený strop oboru.

### Běžná cesta v K1 do 330 ATS

Pro každý současný bod vybírám z dostupných rud tu s nejvyšší šancí na bod na velkém plameni. Výpočet počítá s připravenou zásobou. Minimum slouží k prvnímu pokusu, zatímco průchod ukazuje, kdy dává smysl vyměnit předchozí rudu. Jeden pokus stojí jednu rudu.

| Ruda | Tavit od ATS | Triviální od ATS | Průchod ATS | Ø rud na bod | Ø rud v úseku | Ø ingotů |
| --- | --- | --- | --- | --- | --- | --- |
| Měď | 5 po vyučení | 40 | 5–30 | 5,09 | 127,2 | 180,9 |
| Bronz | 30 | 80 | 30–70 | 5,05 | 201,9 | 226,8 |
| Železo | 70 | 120 | 70–103 | 4,83 | 159,3 | 152,8 |
| Stříbro | 100 | 150 | 103–133 | 4,75 | 142,4 | 146,1 |
| Zlato | 130 | 180 | 133–170 | 5,00 | 185,0 | 220,1 |
| Magnetit | 170 | 220 | 170–203 | 4,83 | 159,3 | 152,8 |
| Verdicit | 200 | 250 | 203–233 | 4,75 | 142,4 | 146,1 |
| Rubicit | 230 | 280 | 233–280 | 6,21 | 292,0 | 421,3 |
| Syenit | 280 | 330 | 280–330 | 6,18 | 308,9 | 428,0 |
| **Celkem** | | | **5–330** | **5,29** | **1 718,3** | **2 074,8** |

Velký plamen v celé tabulce usnadňuje srovnání. Přechod na malý plamen v posledních pěti bodech rubicitu a syenitu snižuje průměr celého průchodu jen asi o dvě tavby, zato zvyšuje výnos ingotů. Při výpočtu nejdřív spočítám šanci na bod v každém ATS, pak sečtu `1 / P(bodu)` za celý úsek. Průměr ingotů zohledňuje úspěch a velikost dávky.

## Pokračování s mithrilem, adamantinem a myrkanditem

U osmi prvních rud zůstává hod i minimum K1. U širších pásem se místo rozdílu `T − ATS` používá `ceil(50 × (T − ATS) / (T − M))`, kde M je minimum a T triviální hodnota. Pravděpodobnost zisku jednoho bodu se násobí 0,95 u mithrilu, 0,95² u adamantinu a 0,95³ u myrkanditu. Pravděpodobnost úspěchu a výnos ingotů závisí na plameni podle K1. Z každého pokusu může přibýt nejvýš jeden ATS. Syenit a vzácné rudy přestanou učit na triviální hranici. Plán u běžných rud také přechází do dalšího pásma do jejich triviální hodnoty.

| Ruda | Min. / triv. ATS | Průchod ATS | Faktor učení | Ø rud s hodem K1 | Ø rud v návrhu | Ø ingotů |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Syenit | 260 / 330 | 263–312 | 100 % | 239,4 | 239,4 | 260,7 |
| Mithril | 310 / 390 | 312–357 | 95 % | 213,6 | 224,9 | 202,6 |
| Adamantin | 340 / 420 | 357–400 | 90,25 % | 208,7 | 231,2 | 293,8 |
| Myrkandit | 400 / 500 | 400–500 | 85,7375 % | 617,8 | 720,6 | 998,4 |

Minimum dovoluje zkoušet rudu. Sloupec **Průchod ATS** přechází na další kov v bodě, kde dává alespoň stejnou šanci na zlepšení jako předchozí. Od 5 do 500 ATS plán spotřebuje **2 675,9 rudy** a dá Ø **3 127,1 ingotu**. Bez zpomalení o 5 % na další kov by při stejných nových prazích stál **2 539,4 rudy**. Ze tří vzácných rud spotřebuje Ø **1 176,7 kusu**, z toho Ø **720,6 myrkanditu**. Výcvik 400–500 ATS má sto bodů a na jeden bod vychází Ø 7,21 pokusu. [Všech dvanáct rud a pokusy po úsecích](vycvik-ats.md#tavení)

## Dostupnost rud a návaznost těžby

Horník dokončí s účinnou Silou 17 souvislý postup ke 320 ATS. Účinná Síla 30 otevře v tomto bodě rubicit. Syenit je triviální na 400 ATS a navazuje na něj mithril do 450, adamantin do 480 a myrkandit do 510 ATS. U drahokamů odpovídají prahy jejich dolům.

| Kov nebo kámen | Min. při Síle 17 / 30 | Triviální ATS | Hlavní výskyt |
| --- | ---: | ---: | --- |
| Rubín | 378 / 370 | 430 | Bílá Žíla II |
| Mithril | 398 / 390 | 450 | Bílá Žíla II |
| Smaragd | 408 / 400 | 460 | Černý kráter |
| Adamantin | 428 / 420 | 480 | Černý kráter |
| Diamant | 443 / 435 | 495 | Krvavá puklina |
| Myrkandit | 458 / 450 | 510 | Krvavá puklina II–IV |

| Ruda | Ø rud k výcviku tavby | Ø rud na plnou obnovu | Ekvivalent úplných obnov |
| --- | ---: | ---: | ---: |
| Mithril | 224,9 | 48,9 | 4,6 |
| Adamantin | 231,2 | 52,6 | 4,4 |
| Myrkandit | 720,6 | 30,7 | 23,4 |

Kapacita je vážený součet všech pilotních ložisek dostupných pro příslušnou rudu při 99% úspěchu. Každé ložisko po obnově vybírá jednu surovinu. Výlet do části dolu i nižší zručnost sníží reálný výnos. Úzké hrdlo je závěrečných sto bodů tavení, kde příprava Ø 721 myrkanditových rud odpovídá zhruba **23 plným obnovám** pilotních zdrojů. Tato spotřeba se do rovnováhy promítne silněji než samotné zpomalení šance o 5 %. [Váhy nalezišť po patrech](suroviny-a-zasobovani.md#osazení-patrových-dolů)

## Zdroje a ověření

Výpočet používá instalovaný modul `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Jde o výpočet ze skriptů a osazených zdrojů. Tři pokračovací doly jsou podklad z místních exportů K1.

- Vyučení a stropy jsou v `ats_at_train_bs.nss:24`, `ats_sc_forgelock.nss:27` a `ats_const_skill.nss:4–5`. Hranice a přiřazení rud jsou v `ats_const_skill.nss:146–157` a `ats_inc_skill_bs.nss:14–37`.
- Výpočet úspěchu a bodu je v `ats_forge_smelt.nss:48–84` a `ats_config.nss:39–63`. Spotřebu, výstup kovu a účinek plamene řídí `ats_forge_smelt.nss:95–145,159–177`. Počítám jednotlivé zpracované rudy, pec může v jednom spuštění zpracovat celý zásobník.
- Těžba vychází z `ats_const_skill.nss:117–128`, `ats_inc_skill_mn.nss:99–138` a `ats_mrock_atk.nss:31–57`. Kapacity používají značky `ATS_MSP_WP` v osazených oblastech a jejich konfigurace `MST`, `XST`, materiálové váhy a `DUR`.
- Ověřená kapacita rozšíření vychází ze souborů `Kandelabrie - Bila Zila.mod`, `Kandelabrie - Cerny krater.mod` a `Kandelabrie - Krvava puklina.mod`. Existující předlohy rud mají koncovky `ats_r_ore1_n_mit`, `_ada`, `_myr`, ingoty `ats_c_b001_n_mit`, `_ada`, `_myr`.

Změny tavení a těžby jsou zkompilované v pilotu pěti kopií modulů. Úspěch v peci, okamžik zisku bodu a počet rud z celého okruhu je třeba změřit ve hře. [Sestavení a konfigurace pilotu](suroviny-a-zasobovani.md#sestavení-zkušební-kopie)

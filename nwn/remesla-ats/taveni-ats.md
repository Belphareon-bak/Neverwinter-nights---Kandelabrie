# Tavení v Kandelábrii I a pokračování po syenitu

**Běžná cesta v K1 vede od 5 do 330 ATS po devíti dostupných rudách.** Při Inteligenci 10 a velkém plameni vychází na průměrně **1 718 rud**. Skript už zná tři další rudy a jejich triviální hranice **360, 390 a 420 ATS**. Návrh využívá tyto hodnoty a u každé další rudy snižuje šanci na zisk jednoho bodu relativně o 5 % při stejné vzdálenosti od její triviální hranice.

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

U **syenitu při 330 ATS** končí zisk bodu z úspěšné tavby. V dnešním skriptu může bod ještě padnout v 10 % ze zbývajících 5,95 % neúspěchů, tedy v **0,595 % všech pokusů**. Předchozí srovnání chybně připočetlo 170 bodů z této větve při tavení triviální mědi, což dalo zhruba **28 571 dodatečných rud**. Rozpočet běžného výcviku končí na syenitu při 330 ATS. Hodnota **500 ATS** je uložený strop oboru.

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

Při stejné vzdálenosti od triviální hranice, stejně silném plameni a stejné Inteligenci mají dnes všechny rudy **stejný výpočet šance**. Vyšší rudy mají posunuté hranice, což samo o sobě nezpomalí srovnatelných 30 bodů učení. Proto počítám snížení šance až u tří nových rud a navazuji na **posledních 30 bodů syenitu (300–330)**. Úplný úsek syenitu má o 20 bodů víc.

Navržených **−5 % je relativní změna šance na jeden ATS oproti předchozí rudě**. Násobky vůči syenitu jsou 0,95 pro mithril, 0,95² pro adamantin a 0,95³ pro myrkandit. U každé rudy se násobí pravděpodobnost získání bodu bez ohledu na úspěch výroby. Při rozdílu 30 ATS a velkém plameni vychází z původních 22,331 % zaokrouhleně 21,21 %, 20,15 % a 19,15 %. Šanci na úspěšnou tavbu stále určuje K1 podle plamene a ATS.

| Ruda | Tavit od ATS | Triviální od ATS | Srovnatelných 30 ATS | Šance vůči syenitu | Ø rud bez úpravy | Ø rud po úpravě | Ø ingotů po úpravě |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Syenit, posledních 30 ATS | 280 | 330 | 300–330 | 100 % | 212,0 | 212,0 | 359,7 |
| Mithril | 310 | 360 | 330–360 | 95 % | 212,0 | 223,1 | 378,7 |
| Adamantin | 340 | 390 | 360–390 | 90,25 % | 212,0 | 234,9 | 398,6 |
| Myrkandit | 370 | 420 | 390–420 | 85,7375 % | 212,0 | 247,2 | 419,6 |
| **Celkem za tři nové rudy** | | | **330–420** | | **635,9** | **705,2** | **1 196,8** |

Každých 5 % nižší šance znamená přibližně **o 5,26 % víc pokusů na stejných 30 bodů**. Celá doporučená cesta 5–420 ATS tak vychází na Ø **2 424 rud**, z toho Ø **705 vzácných rud** od 330 ATS. S pouhým zpřístupněním dolů a původním hodem by pokračování stálo Ø **636 vzácných rud**. Tabulka používá přechody 330, 360 a 390. Díky skutečným překryvům lze přejít i dřív, což přesouvá část spotřeby na vzácnější kov.

Na velkém plameni s Inteligencí 10 vychází v devíti z deseti modelových průchodů nejvýše **278 mithrilových**, **293 adamantinových** a **309 myrkanditových rud**, vždy pro příslušný úsek zvlášť. Na malém plameni vychází myrkandit průměrně na **264,9 rud** a **737,7 ingotů**. Při Inteligenci 18 se stejný myrkanditový úsek na velkém plameni zkrátí na Ø **198,8 rud**.

### Pravidlo pro herní zkoušku

Do obou míst, která v `ATS_CalculateSmeltingSuccess` předávají jeden bod do `ATS_RaiseTradeskill`, patří pro nové rudy stejná podmínka. Ruda může dát bod pod vlastní triviální hranicí. Když už původní hod bod přidělil, druhý hod s pravděpodobností 95 %, 90,25 % nebo 85,7375 % rozhodne o potvrzení tohoto jediného bodu. Běžné rudy mají faktor 1. Kvalita zbraní a zbrojí používá tavičskou zručnost podle K1.

V pilotu zkontrolovat stejné ATS a plamen po jednotlivých rudách, spotřebu při nezdaru, bodový přírůstek a výstup v dávce. Na hranicích 360, 390 a 420 zkontrolovat konec učení z dané nové rudy. Základní kontrola po spuštění dolů má ověřit první tavbu všech tří kovů v peci.

## Dostupnost rud a návaznost těžby

Soupis v instalovaném K1 dává dvě značky s rubicitem, tři se syenitem a **nula** pro každou ze tří vzácných rud. Rubicit má kapacitu Ø 59 a syenit Ø 89 rud za úplnou obnovu při 99% úspěchu. Běžný tavičský průchod tak spotřebuje přibližně pět úplných obnov rubicitu a tři a půl obnovy syenitu. Zdroje mithrilu, adamantinu a myrkanditu mají tři místní exporty připravovaných dolů.

Pro horníka je syenit triviální při **400 ATS**. S účinnou Silou 17 se souvislá těžba zastaví na verdicitu při 320 ATS, protože rubicit při této Síle připustí první bod až od 327. Účinná Síla 30 otevře rubicit už při 320 ATS. První možnost získat bod je tam z neúspěchu, první možnost získat rudu od 321. Místní zdroje pro most jsou rubicit v Rudých Dolech u Jezera Lávy a následně syenit ve Sněhové Hoře. Tavič může vstupy získat také od jiného horníka.

Následující rozpočet používá stávající těžební hody a už dosažených 400 ATS s účinnou Silou 30 a Inteligencí 10. U vysoké zručnosti je kapacita úplné obnovy počítaná pro všechny zdroje dané rudy. Skutečné získávání rudy při učení má nižší úspěšnost.

| Kov a zdroj | Pásmo těžby | Značek | Obnova po vyčerpání | Ø rud z plné obnovy při 99 % | Ø úderů / rud při výcviku těžby | Ø rud pro tavbu | Rozdíl z vlastního výcviku |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Mithril · Bílá Žíla | 400–450 | 21 | 8–12 min | 60,9 | 304,6 / 223,1 | 223,1 | zhruba pokryto v průměru |
| Adamantin · Černý kráter | 450–480 | 18 | 12–18 min | 45,5 | 210,2 / 188,2 | 234,9 | 46,7 ks |
| Myrkandit · Krvavá puklina | 480–510 | 21 | 18–25 min | 37,4 | 210,2 / 188,2 | 247,2 | 59,1 ks |

Kdyby tavič pořizoval všechny tři rudy mimo vlastní výcvik těžby, odpovídají průměrné náklady asi **3,7 / 5,2 / 6,6 úplným obnovám** na mithril, adamantin a myrkandit při vysoké zručnosti. Při výcviku obou řemesel na jedné postavě vychází navíc přibližně **47 adamantinových a 59 myrkanditových rud**. Dostupnost v dolech tak ovlivňuje celkovou dobu víc než samotný pětiprocentní rozdíl v učení. Časy obnovy zahrnují čekání po vyčerpání ložiska. Přesuny, boj a délku skutečné obchůzky je potřeba změřit v herní zkoušce.

Další zdroje a jejich kapacity podává [rozpočet zásobování](suroviny-a-zasobovani.md#těžba-a-tavení-podle-velikosti-ložisek).

## Zdroje a ověření

Výpočet používá instalovaný modul `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Jde o výpočet ze skriptů a osazených zdrojů. Tři pokračovací doly jsou podklad z místních exportů K1.

- Vyučení a stropy jsou v `ats_at_train_bs.nss:24`, `ats_sc_forgelock.nss:27` a `ats_const_skill.nss:4–5`. Hranice a přiřazení rud jsou v `ats_const_skill.nss:146–157` a `ats_inc_skill_bs.nss:14–37`.
- Výpočet úspěchu a bodu je v `ats_forge_smelt.nss:48–84` a `ats_config.nss:39–63`. Spotřebu, výstup kovu a účinek plamene řídí `ats_forge_smelt.nss:95–145,159–177`. Počítám jednotlivé zpracované rudy, pec může v jednom spuštění zpracovat celý zásobník.
- Těžba vychází z `ats_const_skill.nss:117–128`, `ats_inc_skill_mn.nss:99–138` a `ats_mrock_atk.nss:31–57`. Kapacity používají značky `ATS_MSP_WP` v osazených oblastech a jejich konfigurace `MST`, `XST`, materiálové váhy a `DUR`.
- Ověřená kapacita rozšíření vychází ze souborů `Kandelabrie - Bila Zila.mod`, `Kandelabrie - Cerny krater.mod` a `Kandelabrie - Krvava puklina.mod`. Existující předlohy rud mají koncovky `ats_r_ore1_n_mit`, `_ada`, `_myr`, ingoty `ats_c_b001_n_mit`, `_ada`, `_myr`.

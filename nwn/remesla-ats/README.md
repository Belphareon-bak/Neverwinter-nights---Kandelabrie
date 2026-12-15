# Řemesla ATS v Kandelábrii I

Návrh sjednocuje vlastnosti výrobků v existujícím ATS. Hráč si vybírá **účel výrobku, materiál a případně drahokam**. Kvalitnější materiál nebo lepší zpracování zlepší příslušnou vlastnost. Těžba, zpracování surovin i výroba mají své zavedené recepty, přísady, nástroje a dovednosti ATS.

| Podklad | Obsah |
| --- | --- |
| [Řemesla ATS k potvrzení](<Kandelábrie I – Řemesla ATS k potvrzení.xlsx>) | Aktuální návrh. Rozhodnutí 1–10, Esence odolnosti pro prsteny, amulety, kumulativní safír, stupnice aktivních kamenů, mapa dovedností, sety a srovnání receptů |
| [První Excelový návrh](<Kandelábrie I – Návrh řemesel ATS.xlsx>) | 3 153 řádků podle řemesel, vstupy, prahy ATS a vlastnosti K1 vedle prvního návrhu. Obsahuje roletky, filtry a srovnání výrobků |
| [Návrh jednotlivých řemesel](remesla.md) | Výrobky, návaznost surovin, pravidla kvality, atributové kameny, kouzlící povolání a vzácné kovy |
| [Dovednosti a jejich výrobky](dovednosti.md) | 28 dovedností K1, krejčovská stupnice +5 / +10 / +15 a limit +45 z celé výbavy |
| [Kovy a setové bonusy](kovy-a-sety.md) | Materiálové profily, helma + štít + zbroj, tři varianty syenitového setu a zkouška ochrany |
| [Matice vzácných kovů](pokryti-vzacnych-kovu.csv) | Výstupy pro mithril, adamantin a myrkandit včetně vstupů, prahů ATS, kvalit a dostupnosti předloh v místní sestavě |

V sešitu **Řemesla ATS k potvrzení** jsou na listu **Rozhodnutí** odkazy na podrobnosti a pole pro verdikt nebo vlastní hodnotu. Kontrola prahů ATS pokrývá všech 598 záznamů šperků K1, 336 kovových výstupů podle obecných receptů a 584 krejčovských výstupů se světle modrým protějškem.

## Společná pravidla

1. **Druh výrobku určí, jak se používá.** Tichý krok patří botám, otevírání zámků rukavicím a záchrana proti elektřině zlatu. U šperku přidává kámen atribut nebo zvláštní účel. Stejná dovednost má pro běžnou výrobu vlastní pojmenovaný výrobek.
2. **Materiál určí stupeň a druh ochrany nebo zranění.** Rubicit, verdicit a syenit jsou stejně vysoko a mají vlastní specializace. U prstenu určí kov typ imunity a každá z jedné až pěti stejných Esencí odolnosti přidá 2 procentní body. Typ materiálového efektu odpovídá kovu v dané skupině výrobků. Zbraň může používat tentýž živel jako zbroj, ale uplatní jej jako zranění.
3. **Brus a kvalita práce mají vlastní přínos.** Ideální brus přidává +1 k hlavnímu atributu. Výjimečná práce zlepší kovový účinek nebo užitnou vlastnost daného výrobku. U stejného kovu, kamene a brusu musí být výhoda výjimečnosti měřitelná při použití předmětu. U krejčího lze stejný účel škálovat například řadou lehký, střední a velký.
4. **Sílu měřit na celé postavě.** Sečíst jednotlivé sloty, kouzla a dočasné účinky. Čísla pro AC, bodovou odolnost, procentní imunitu a průnik kouzla vyhodnotit jejich vlastními pravidly. Pozdější typ výrobku má nabídnout lepší výsledek ve své roli při odpovídající minimální úrovni postavy.

## Automatický přehled pro vzácné kovy

Matice obsahuje **678 výstupů a kandidátů**, po 226 na kov. Z toho je **125 předloh popsaných v katalogu**, **2 výjimečné předlohy jsou v archivu k dispozici bez běžného protějšku** a **551 předloh chybí**. Číslo zahrnuje také rudy a ingoty. Řádky zlatnictví popisují kombinace kovu, typu šperku, kamene, brusu a kvality. Počet případných samostatných variant safíru pro jednotlivá povolání je uveden v návrhu řemesla.

| Obor | Cíl pro tři kovy | V katalogu | Jen výjimečná | Chybí |
| --- | ---: | ---: | ---: | ---: |
| Rudy a ingoty | 6 | 6 | 0 | 0 |
| Zbroje | 48 | 6 | 1 | 41 |
| Helmy | 48 | 48 | 0 | 0 |
| Štíty | 18 | 18 | 0 | 0 |
| Zbraně | 186 | 2 | 0 | 184 |
| Nástroje | 27 | 0 | 0 | 27 |
| Střelivo | 9 | 0 | 0 | 9 |
| Zlatnictví | 336 | 45 | 1 | 290 |
| **Celkem** | **678** | **125** | **2** | **551** |

CSV používá středník a UTF-8. Přehled ověří pokrytí všech kovů a obou brusů i kvalit šperků, porovná stav běžných a výjimečných předloh a vypočte součty přímo z matice. Nula v poli triviální hranice u rud a ingotů je hodnota převzatá z katalogu. Tyto dva obory vyhodnocují úspěch vlastním postupem ATS.

```sh
python3 nwn/remesla-ats/prehled.py
python3 nwn/remesla-ats/prehled.py --kov Myrkandit --obor Zlatnictví
```

Stav **Jen výjimečná** označuje existující výjimečnou předlohu, jejíž běžný protějšek v kontrolovaných archivech chybí. ATS nabízí kombinaci až po nalezení běžné předlohy. Jde o výjimečnou myrkanditovou rytířskou zbroj `ats_c_a008_e_myr` a výjimečný mithrilový prsten s obyčejným ametystem `ats_c_j009_e_amy`.

## Podklady a ověření

- Katalog `Kandelábrie I – Řemesla ATS.xlsx`, 2 600 řádků, SHA-256 `004eb19993117a8045ca996b1985cc9ca6c6172d82983ad4957c1c6820628243`. Vlastnosti jsou z místního `Kandelabrie201126.mod` a jeho HAKů. Kontrolovaný instalovaný modul má SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`.
- Obecné recepty a práhy vzácných kovů navazují na místní audit `vyrobky-vzacnych-kovu-ats.csv`. U zlatnictví se minimum a triviální hranice vypočtou ze základu receptu a příplatku za typ kamene. Příplatky souhlasí ve všech 598 řádcích zlatnictví. Matice používá 12 registrovaných receptů pro tři vzácné kovy a všech 14 typů kamene z katalogu.
- Inspirace z K2 vychází z doložených příkladů výroby. U zlatníka jsou doložené atributové prsteny a kouzelnické specializace, u krejčího kombinace střihu, kůže a esence a u truhláře hudební nástroje s bonusem k Umění. [Manuál K2](http://kandelabrie.hopto.org/files/Manual_K2_final.pdf#page=31) · [Novinky K2 o rukavicích a nástrojích](http://kandelabrie.hopto.org/chat/index.php?topic=4781.msg95849#msg95849) · [Zlatnictví K2](http://kandelabrie.hopto.org/chat/index.php?topic=6412.0)

Tato složka popisuje herní návrh a výpočet pokrytí. Hodnoty nových výrobků a setů jsou kandidáti ke zkoušce. Naměřené výsledky původní zkušebny a výpočty pro nový návrh jsou uvedené u jednotlivých ochranných efektů.

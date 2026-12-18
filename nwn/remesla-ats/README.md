# Řemesla ATS v Kandelábrii I

Návrh sjednocuje vlastnosti výrobků v existujícím ATS. Hráč si vybírá **účel výrobku, materiál a případně drahokam**. Kvalitnější materiál nebo lepší zpracování zlepší příslušnou vlastnost. Těžba, zpracování surovin i výroba mají své zavedené recepty, přísady, nástroje a dovednosti ATS.

| Podklad | Obsah |
| --- | --- |
| [Řemesla ATS k potvrzení](<Kandelábrie I – Řemesla ATS k potvrzení.xlsx>) | Výrobkový sešit. Rozhodnutí 1–10, šperky, dovednosti, sety a 1 325 položek kovářských výrobků, nástrojů, tavení a střeliva |
| [První Excelový návrh](<Kandelábrie I – Návrh řemesel ATS.xlsx>) | 3 153 řádků podle řemesel, vstupy, prahy ATS a vlastnosti K1 vedle prvního návrhu. Obsahuje roletky, filtry a srovnání výrobků |
| [Návrh jednotlivých řemesel](remesla.md) | Výrobky, návaznost surovin, pravidla kvality, atributové kameny, kouzlící povolání a vzácné kovy |
| [Dovednosti a jejich výrobky](dovednosti.md) | 28 dovedností K1, krejčovská stupnice +3 / +6 / +9 / +12 / +15 a limit +45 z celé výbavy |
| [Postup v ATS a návrh úprav alchymie](postup-ats-a-alchymie.md) | Trénink všech 11 řemesel, prahy kovových látek, spotřeba na bod a přehled všech 90 alchymistických výstupů |
| [Doporučený výcvik od vyučení ke stropu](vycvik-ats.md) | Pásma všech 11 oborů, hod o jeden ATS, výnos a spotřeba podle šance a dostupnosti surovin |
| [Tavení K1 a pokračování po syenitu](taveni-ats.md) | Současné prahy do 330 ATS, náklad na bod, tři vzácné rudy do 420 ATS a rozpočet podle ložisek |
| [Průchod všemi 11 řemesly](pruchod-remesly.md) | Současný K1 a propočty výcviku při stejném dosaženém ATS. Pokusy, úspěchy, vyrobené kusy, počet variant a spotřeba po jednotlivých krocích |
| [Suroviny a zásobování](suroviny-a-zasobovani.md) | Spotřeba na pokus, kus a ATS, skutečné zdroje, žluté látky a kratší stropy pomocných řemesel |
| [Návrh alchymie](alchymie-navrh.md) | Léčení 5/10/15/20, přehled všech CL, dvojice přípravků TO 36 a nové byliny |
| [Kovy a setové bonusy](kovy-a-sety.md) | Ochrana podle kovu, zbroj se štítem a helmou, róba s korunkou a součet se šperky |
| [Matice vzácných kovů](pokryti-vzacnych-kovu.csv) | Výstupy pro mithril, adamantin a myrkandit včetně vstupů, prahů ATS, kvalit a dostupnosti předloh v místní sestavě |

V sešitu **Řemesla ATS k potvrzení** jsou na listu **Rozhodnutí** odkazy na podrobnosti a pole pro verdikt nebo vlastní hodnotu. Kontrola prahů v sešitu pokrývá všech 598 záznamů šperků K1, 336 kovových výstupů podle obecných receptů a 584 krejčovských výstupů se světle modrým protějškem. Nové tréninkové rozsahy a kandidáty alchymie popisuje [analýza postupu](postup-ats-a-alchymie.md).

## Společná pravidla

1. **Druh výrobku určí, jak se používá.** Tichý krok patří botám a otevírání zámků rukavicím. U šperku přidává kámen atribut nebo zvláštní účel. Stejná dovednost má pro běžnou výrobu vlastní pojmenovaný výrobek.
2. **Materiál určí stupeň a druh ochrany nebo zranění.** Rubicit, verdicit a syenit jsou stejně vysoko a mají vlastní specializace. U prstenu určí kov typ imunity a každá z jedné až pěti stejných Esencí odolnosti přidá 2 procentní body. Typ materiálového efektu odpovídá kovu v dané skupině výrobků. Zbraň může používat tentýž živel jako zbroj, ale uplatní jej jako zranění.
3. **Brus a kvalita práce mají vlastní přínos.** Ideální brus přidává +1 k hlavnímu atributu. Výjimečná práce zlepší kovový účinek nebo užitnou vlastnost daného výrobku. U stejného kovu, kamene a brusu musí být výhoda výjimečnosti měřitelná při použití předmětu. U krejčího mají lehký, střední a velký střih z rostlinné látky stupně I–III. Kovové barvy otevírají stupně IV a V.
4. **Sílu měřit na celé postavě.** Sečíst jednotlivé sloty, kouzla a dočasné účinky. Čísla pro AC, bodovou odolnost, procentní imunitu a průnik kouzla vyhodnotit jejich vlastními pravidly. Pozdější typ výrobku má nabídnout lepší výsledek ve své roli při odpovídající minimální úrovni postavy.

## Kovářské výrobky v sešitu

Odkazy na listu **Rozhodnutí** otevírají čtyři filtrovatelné přehledy. Každý řádek uvádí konkrétní kov a kvalitu, účinky K1 vedle návrhu, suroviny na pokus, hranice ATS, úroveň postavy a zdrojový i cílový ResRef. Čísla ve sloupci **Cíl. úroveň** jsou návrhové cíle pro předlohy, které K1 teprve dostane nebo se upraví.

| List | Položky | Rozsah |
| --- | ---: | --- |
| Kovářské zbraně | 722 | 31 původních receptů včetně vrhacích zbraní a mithrilové kosy |
| Zbroje, helmy a štíty | 480 | 8 typů zbrojí, 8 helem, 3 štíty a 24 provedení róby s kovovým lemem |
| Nástroje a polotovary | 75 | 9 nástrojů, měděné cvočky, železné hřebíky a základ na bombu |
| Tavení a střelivo | 48 | Ingoty všech 12 kovů a šípy, šipky do kuše a kameny do praku |
| **Celkem** | **1 325** | **1 034 položek z katalogu K1, 262 dalších položek z matice vzácných kovů, 5 oprav běžných kovů a 24 variant nové róby** |

Na listu **Kovářské zbraně** vede odkaz ke srovnání ručních seker. Na listu **Zbroje, helmy a štíty** uvádějí dva číselné sloupce základní AC typu a bonus kovu a kvality.

Na listu **Sety podle kovu** lze změnit vybavení, kvalitu a počet esencí v obou prstenech. Běžný a výjimečný komplet dávají **20/35 %** imunity, stříbrný **30/45 %**. Myrkanditový komplet dává také **SR 35/40**. Komplet může tvořit i róba s korunkou stejného kovu. [Pravidla kompletů a ochrany](kovy-a-sety.md#co-se-do-setu-počítá)

Obecné recepty dávají ve vzácných kovech stejné množství surovin na pokus jako výchozí kov. Minimum a triviální hranice ATS jsou základy receptu s příplatkem za materiál. U tavení platí vlastní hodnoty a výnos podle plamene. Výrobek bez předlohy má v přehledu vypsané receptové údaje a navržené účinky.

Kontrola instalovaného modulu našla syenitové hrudní pláty pod příponou `ser`, výjimečnou verdicitovou rytířskou helmu pod `ats_c_a111_e_001` a rubicitový srp i myrkanditovou rytířskou zbroj pouze ve výjimečném provedení. Sešit uvádí správné identifikátory a účinky běžných protějšků. Kovářské polotovary vycházejí z registrovaných receptů na kovadlině. Formy na šperky se v ATS zadávají jako vstup zlatnictví. [Pravidla kovářství a vzácných kovů](remesla.md#kovářství-a-navazující-střelivo)

### Vylepšení zbraní podle kovu

| Kov | Běžná kvalita | Výjimečná kvalita |
| --- | ---: | ---: |
| Syenit, rubicit a verdicit | +2 | +3 |
| **Mithril** | **+3** | **+4** |
| Adamantin a myrkandit | +4 | +5 |

Běžná mithrilová ruční sekera přidává 1k8 sečného zranění a 1k8 při kritickém zásahu. Výjimečná má obě kostky 1k10. Obě mají 60 % hmotnosti. Klasická mithrilová kosa používá stejnou stupnici a stávající recept `ats_c_w407`. [Srovnání zbraní podle kovu](remesla.md#srovnání-zbraní-podle-kovu)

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

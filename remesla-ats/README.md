# Řemesla ATS v Kandelábrii I

První list **Výrobky po úpravách** uvádí **7 045 výrobních variant** všech 11 řemesel. Přímo z něj se otevřou listy **Mithril**, **Adamantin** a **Myrkandit**. Každý obsahuje 341 základních variant a 677 řádků po rozepsání všech pěti dávek esence. Přehledy začínají výrobky, které potřebují vlastní předlohu. [Kompletní sešit ATS](<Kandelábrie I – Kompletní výroba ATS.xlsx>)

## Co se upravuje

| Oblast | Dohodnuté pravidlo nebo stav návrhu |
| --- | --- |
| Těžba a tavení | Těžba používá prahy K1. Běžné tavení do syenitu při 330 ATS zůstává podle K1. Po něm pokračují mithril, adamantin a myrkandit do 420 ATS. Každý sníží šanci na bod o 5 % relativně vůči předchozí rudě. [Rozbor tavení](taveni-ats.md) |
| Výcvik a zásoby | Sedm hlavních oborů míří k 800 ATS. Pomocné koželužství má sedm stupňů do 210 ATS a broušení jedenáct do 330 ATS. Rozpočet pokrývá 103 navazujících úseků, z nichž 31 potřebuje předlohu či úpravu receptu. [Výcvik](vycvik-ats.md) · [Dostupnost surovin](suroviny-a-zasobovani.md) |
| Zlatnictví | Kov určuje ochranu, kámen atribut nebo zvláštní účel. Ideální brus přidává +1 k atributu. Jeden až pět stejných Esencí odolnosti dává prstenu 2 až 10 % imunity. Amulet používá kovovou záchranu nebo specializované AC. Safír dává kumulativní sloty I až V. Paladin a hraničář dostanou místo V. druhý slot IV. kruhu. [Šperky a příklady](remesla.md#zlatnictví) |
| Krejčovství a dovednosti | Střih určuje dovednost. Stupně dávají +3 / +6 / +9 / +12 / +15. Na každém z nových kovů je 30 barevných receptů, 16 pojmenovaných střihů a pět vstupů do výroby. Součet výbavy je +45 k jednotlivé dovednosti, bardova píseň má místo do společného stropu +50. [Mapa dovedností](dovednosti.md) · [Výroba látky a prahy ATS](postup-ats-a-alchymie.md#krejčovský-pilot-s-kovovou-barvou) |
| Výzbroj | Druh zbroje určuje základní AC. Kov a kvalita určují bonusy. Úplný set dává 20/35 % imunity, stříbrný 30/45 % a myrkanditový také SR 35/40. Róba s korunkou stejného kovu má při volném slotu štítu nárok na stejnou ochranu jako tři díly. [Kovy a sety](kovy-a-sety.md) |
| Alchymie | Uzdrav zranění a Silnější obnova mají čtyři recepty CL 5/10/15/20. Ostatní lektvary s kouzlem míří na CL 20. Jedy mají rostoucí TO a dva přípravky TO 36 pro různé typy cíle. [Alchymie](alchymie-navrh.md) |

## Jak číst sešit

- Na listu **Výrobky po úpravách** lze filtrovat podle řemesla, kovu, kvality a stavu dohody. **Schválené pravidlo** označuje dohodnutý účinek nebo stupnici. U těchto řádků se při herní zkoušce ověří předloha, prahy ATS a případný požadavek na úroveň postavy. **Převzato z K1** uvádí konkrétní dnešní vlastnosti. **Návrh k ověření** a **Výcvikový pilot** označují pracovní varianty. Sloupec **Podklad v sešitu** vede na přesný zdrojový řádek.
- Jedna až pět esencí má u prstenu pět samostatných výrobních řádků. Safír má každé povolání, brus a kvalitu zvlášť. Účinek celého setu je na listu **Sety podle kovu** a platí po sestavení kompletu.
- **Katalog K1** uvádí účinky, vstupy, ztráty, prahy ATS a identifikátory všech doložených výrobků. **Průchod v K1** má 255 úseků dostupného výcviku a **Hod a spotřeba v K1** obsahuje 7 037 vzorků šance a spotřeby všech oborů. [Souhrnné srovnání](pruchod-remesly.md)
- Na listu **Rozhodnutí** jsou schválené hodnoty a zbývající volby. **Výcvik ATS**, **Tavení ATS**, **Kovové látky** a **Alchymie ATS** popisují změny po receptech. Listy šperků, dovedností a setů uvádějí podrobné příklady a výpočty.

### Kovářské výrobky v sešitu

Přehled obsahuje **1 325 položek**. U každé uvádí vlastnosti K1 a cílový stav, vstupy, prahy a předlohy. Z toho je 722 zbraní, 480 zbrojí, helem, štítů a variant rób, 75 nástrojů a polotovarů a 48 položek tavení a střeliva. Cílová úroveň postavy je návrh pro zkoušku. [Kovářské recepty](remesla.md#kovářství-a-navazující-střelivo)

#### Vylepšení zbraní podle kovu

| Kov | Běžná / výjimečná |
| --- | ---: |
| Rubicit, verdicit, syenit | +2 / +3 |
| Mithril | +3 / +4 |
| Adamantin, myrkandit | +4 / +5 |

Mithril přidává 1k8/1k10 fyzického zranění, stejnou kostku při kritice a hmotnost 60 %. Klasická kosa používá stávající recept `ats_c_w407`. [Srovnání ručních seker](remesla.md#srovnání-zbraní-podle-kovu)

## Co zbývá před nasazením

Matice vzácných kovů pokrývá 678 základních položek. V místních podkladech je 125 katalogových položek a dvě ojedinělé výjimečné předlohy bez běžného protějšku. **551 předloh chybí**. Jde o 290 šperků, 184 zbraní, 41 zbrojí, 27 nástrojů a 9 druhů střeliva. Třídní předlohy safíru mohou toto číslo rozšířit podle způsobu implementace. [Matice předloh](pokryti-vzacnych-kovu.csv)

Připravit chybějící předlohy a ověřit herní hody, dostupnost vstupů a součty účinků. Odvozené prahy kovových střihů a konkrétní nižší dávky Silnější obnovy jsou návrhové hodnoty pro zkoušku. K zavedení zbývá určit cenu esence a převod vybavení starších postav. [Rozpis zkoušek](vycvik-ats.md#předlohy-a-zkouška-přechodů) · [Zkouška výstroje](remesla.md#zkouška-návrhu-před-zavedením)

```sh
python3 remesla-ats/prehled.py
python3 remesla-ats/prehled.py --kov Myrkandit --obor Zlatnictví
```

## Podklady

- Stav K1 vychází z místního `Kandelabrie201126.mod` a jeho HAKů. SHA-256 modulu je `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Zdrojový katalog s 2 600 záznamy má SHA-256 `004eb19993117a8045ca996b1985cc9ca6c6172d82983ad4957c1c6820628243`. Audit kontroloval také materiálové prahy 598 šperků, 336 kovových výstupů a 584 krejčovských variant.
- K2 poskytla vzor pro atributové šperky, kouzelnické specializace, význam střihu a zdroje dovedností. [Manuál K2](http://kandelabrie.hopto.org/files/Manual_K2_final.pdf#page=31) · [Zlatnictví K2](http://kandelabrie.hopto.org/chat/index.php?topic=6412.0) · [Rukavice a nástroje v K2](http://kandelabrie.hopto.org/chat/index.php?topic=4781.msg95849#msg95849)

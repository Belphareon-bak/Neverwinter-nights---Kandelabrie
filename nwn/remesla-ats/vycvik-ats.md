# Výcvik ATS od vyučení ke stropu

**Každé řemeslo má jednu souvislou cestu.** Při přechodu na nový recept už je několik bodů otevřený. Poslední pokus přidá přesný zbytek bodů do konce pásma. Pro hlavní řemesla počítá plán s **270 zaplacenými úkony od 5 do 800 ATS**. Koželuh má 103 a brusič 163 úkonů. Je to návrh výcviku v dílnách K1 se stávajícími nástroji a s parametry níže. [Dnešní K1 a srovnávací model dosavadního návrhu](pruchod-remesly.md)

## Společné pravidlo

1. **Vyrobit věc nebo vykonat práci.** Vyber uvedený recept ve své ATS dílně. Do inventáře připrav celé množství z tabulky a vezmi běžný nástroj. U těžby zpracuj uvedenou žílu, u tavení vlož jednu rudu.
2. **Přičíst body za placený pokus.** Výcvik dává +3 ATS u hlavní výroby a +2 u těžby, tavení, koželužství a broušení. Výsledek se zastaví na horní hranici vybraného receptu a na stropu oboru. Jeden úkon připíše body pouze jednou. Pokus s chybějícím nástrojem nebo vstupem přidá 0.
3. **Vytvořit výstup při úspěchu.** Dílenský výcvik má 80 % na uvedený běžný výstup. Po úspěchu se spotřebuje celý recept. Při neúspěchu se spotřebuje právě jeden kus první uvedené suroviny a ostatní vstupy se vrátí. Každý platný úder čerpá výdrž krumpáče a každá tavba spotřebuje rudu. Šance na získání rudy a ingotů se vyhodnotí stávajícím hodem s obtížností nového stupně.
4. **Přejít na navazující práci.** Tabulka uvádí doporučený odchod na konci pásma a skutečné minimum výcvikového receptu. Nový recept je otevřený deset bodů před koncem předchozího. U koželuha a brusiče je překryv 15 bodů. Dlouhé bukové větve, petrklíč, šperkařské esence a vzácné byliny patří do běžné výroby podle skutečné potřeby.

Výpočet je `zaokrouhlit nahoru ((konec − začátek) / body na pokus)` pro každý řádek. Příklad při 698 ATS. Pokus v pásmu 600–700 přidá dva body. Při 700 už další práce začne v pásmu 700–800. Rozsah a šance u výcviku patří označenému nácviku. Katalog skutečné výroby dál řídí prahy a kvalitu volně vyráběné výstroje.

| Řemeslo | Start → strop ATS | Úseků | Placených úkonů | Dnešní dosažitelný ATS · Ø pokusů |
| --- | ---: | ---: | ---: | ---: |
| [Těžba](#těžba) | 0 → 360 | 12 | **180** | 320 · 1 794 |
| [Tavení](#tavení) | 5 → 360 | 12 | **178** | 500 · 30 290 |
| [Koželužství](#koželužství) | 5 → 210 | 7 | **103** | 175 · 772 |
| [Broušení](#broušení) | 5 → 330 | 11 | **163** | 215 · 962 |
| [Výroba zbrojí](#výroba-zbrojí) | 5 → 800 | 8 | **270** | 515 · 2 368 |
| [Výroba zbraní](#výroba-zbraní) | 5 → 800 | 8 | **270** | 490 · 2 239 |
| [Zlatnictví](#zlatnictví) | 5 → 800 | 8 | **270** | 380 · 1 495 |
| [Výroba luků a kuší](#výroba-luků-a-kuší) | 5 → 800 | 8 | **270** | 570 · 2 544 |
| [Výroba střeliva](#výroba-střeliva) | 5 → 800 | 8 | **270** | 460 · 2 281 |
| [Krejčovství](#krejčovství) | 5 → 800 | 8 | **270** | 735 · 2 757 |
| [Alchymie](#alchymie) | 5 → 800 | 8 | **270** | 571 · 2 375 |

U tavení je dnešních 500 ATS dostupných i přes ojedinělý bod z neúspěchu po trivialitě. Uvedené dnešní počty jsou očekávané hodnoty ze skriptů. Nové počty úkonů jsou přesné při doporučeném přepínání. Ku příkladu 34 úkonů v hlavním stobodovém pásmu znamená v dílně průměrně 27,2 úspěšných dávek. Počet kusů se řídí velikostí dávky.

## Pomocná řemesla

### Těžba

Každé pásmo má vlastní kov. Platný úder do jeho žíly spotřebuje jeden bod výdrže krumpáče a přidá dva ATS do stropu pásma. Devět kovů vede do 270 ATS. Na další tři stupně navazují mithril v Bílé Žíle, adamantin v Černém kráteru a myrkandit v Krvavé puklině.

| Doporučený průchod ATS | Žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Spotřeba za úsek | Výstup za úsek |
| --- | --- | ---: | --- | ---: | --- | --- | --- |
| 0–30 | Měď | 0 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Měděná ruda (Ø 10,9 ks) |
| 30–60 | Bronz | 20 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Bronzová ruda (Ø 10,9 ks) |
| 60–90 | Železo | 50 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Železná ruda (Ø 10,9 ks) |
| 90–120 | Stříbro | 80 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Stříbrná ruda (Ø 10,9 ks) |
| 120–150 | Zlato | 110 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Zlatá ruda (Ø 10,9 ks) |
| 150–180 | Magnetit | 140 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Magnetitová ruda (Ø 10,9 ks) |
| 180–210 | Verdicit | 170 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Verdicitová ruda (Ø 10,9 ks) |
| 210–240 | Rubicit | 200 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Rubicitová ruda (Ø 10,9 ks) |
| 240–270 | Syenit | 230 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Syenitová ruda (Ø 10,9 ks) |
| 270–300 | Mithril | 260 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Mithrilová ruda (Ø 10,9 ks) |
| 300–330 | Adamantin | 290 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Adamantinová ruda (Ø 10,9 ks) |
| 330–360 | Myrkandit | 320 | 1× bod výdrže krumpáče | 15 | 0,50× bod výdrže krumpáče | 15× bod výdrže krumpáče | Myrkanditová ruda (Ø 10,9 ks) |

Při Síle 17 vychází celý výcvik na **180 platných úderů** a průměrně **131 rud**, zhruba 11 od každého kovu.

### Tavení

Pořadí kovů je stejné jako při těžbě. Na malém plameni spotřebuje každý pokus jednu rudu z příslušného stupně, připíše dva ATS do stropu pásma a při úspěchu vyrobí 1k3 + 2 ingoty stejného kovu. Po dosažení hranice pásma pokračuje výcvik tavbou následujícího kovu.

| Doporučený průchod ATS | Recept | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Spotřeba za úsek | Výstup za úsek |
| --- | --- | ---: | --- | ---: | --- | --- | --- |
| 5–30 | Tavení měděné rudy | 5 | 1× měděná ruda | 13 | 0,52× měděná ruda | 13× měděná ruda | Měděné ingoty (Ø 36,1 ks) |
| 30–60 | Tavení bronzové rudy | 20 | 1× bronzová ruda | 15 | 0,50× bronzová ruda | 15× bronzová ruda | Bronzové ingoty (Ø 38,2 ks) |
| 60–90 | Tavení železné rudy | 50 | 1× železná ruda | 15 | 0,50× železná ruda | 15× železná ruda | Železné ingoty (Ø 38,2 ks) |
| 90–120 | Tavení stříbrné rudy | 80 | 1× stříbrná ruda | 15 | 0,50× stříbrná ruda | 15× stříbrná ruda | Stříbrné ingoty (Ø 38,2 ks) |
| 120–150 | Tavení zlaté rudy | 110 | 1× zlatá ruda | 15 | 0,50× zlatá ruda | 15× zlatá ruda | Zlaté ingoty (Ø 38,2 ks) |
| 150–180 | Tavení magnetitové rudy | 140 | 1× magnetitová ruda | 15 | 0,50× magnetitová ruda | 15× magnetitová ruda | Magnetitové ingoty (Ø 38,2 ks) |
| 180–210 | Tavení verdicitové rudy | 170 | 1× verdicitová ruda | 15 | 0,50× verdicitová ruda | 15× verdicitová ruda | Verdicitové ingoty (Ø 38,2 ks) |
| 210–240 | Tavení rubicitové rudy | 200 | 1× rubicitová ruda | 15 | 0,50× rubicitová ruda | 15× rubicitová ruda | Rubicitové ingoty (Ø 38,2 ks) |
| 240–270 | Tavení syenitové rudy | 230 | 1× syenitová ruda | 15 | 0,50× syenitová ruda | 15× syenitová ruda | Syenitové ingoty (Ø 38,2 ks) |
| 270–300 | Tavení mithrilové rudy | 260 | 1× mithrilová ruda | 15 | 0,50× mithrilová ruda | 15× mithrilová ruda | Mithrilové ingoty (Ø 38,2 ks) |
| 300–330 | Tavení adamantinové rudy | 290 | 1× adamantinová ruda | 15 | 0,50× adamantinová ruda | 15× adamantinová ruda | Adamantinové ingoty (Ø 38,2 ks) |
| 330–360 | Tavení myrkanditové rudy | 320 | 1× myrkanditová ruda | 15 | 0,50× myrkanditová ruda | 15× myrkanditová ruda | Myrkanditové ingoty (Ø 38,2 ks) |

Celý výcvik spotřebuje **178 rud** a dá průměrně **456 ingotů**. Výnos v tabulce počítá i s neúspěšnými tavbami. Poslední pásmo od 330 ATS zabere 15 pokusů. Při dřívějším přechodu už ve 320 ATS stoupne spotřeba do 360 ATS na 20 myrkanditových rud.

### Koželužství

Všechna tři běžná tvrzení používají jeden vosk a jeden olej. Používej výstupy vydělávání do tvrzení. Tabulka počítá hrubou spotřebu dílny před započtením takto znovu použitých výstupů.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–30 | Zpracování malé kožešiny | 5 | 1× jezevčí kožešina · 1× sůl · 1× dubová kůra | 13 | 0,52× jezevčí kožešina · 0,42× sůl · 0,42× dubová kůra | 13× jezevčí kožešina · 10× sůl · 10× dubová kůra |
| 30–60 | Vydělání malé kůže | 15 | 1× zpracovaná malá kožešina · 1× sůl · 1× kyselina | 15 | 0,50× zpracovaná malá kožešina · 0,40× sůl · 0,40× kyselina | 15× zpracovaná malá kožešina · 12× sůl · 12× kyselina |
| 60–90 | Tvrzení malé kůže | 45 | 1× malá vydělaná kůže · 1× včelí vosk · 1× olej na kůže | 15 | 0,50× malá vydělaná kůže · 0,40× včelí vosk · 0,40× olej na kůže | 15× malá vydělaná kůže · 12× včelí vosk · 12× olej na kůže |
| 90–120 | Vydělání střední kůže | 75 | 1× zpracovaná střední kožešina · 2× sůl · 1× kyselina | 15 | 0,50× zpracovaná střední kožešina · 0,80× sůl · 0,40× kyselina | 15× zpracovaná střední kožešina · 24× sůl · 12× kyselina |
| 120–150 | Tvrzení střední kůže | 105 | 1× střední vydělaná kůže · 1× včelí vosk · 1× olej na kůže | 15 | 0,50× střední vydělaná kůže · 0,40× včelí vosk · 0,40× olej na kůže | 15× střední vydělaná kůže · 12× včelí vosk · 12× olej na kůže |
| 150–180 | Vydělání velké kůže | 135 | 1× zpracovaná velká kožešina · 2× sůl · 2× kyselina | 15 | 0,50× zpracovaná velká kožešina · 0,80× sůl · 0,80× kyselina | 15× zpracovaná velká kožešina · 24× sůl · 24× kyselina |
| 180–210 | Tvrzení velké kůže | 165 | 1× velká vydělaná kůže · 1× včelí vosk · 1× olej na kůže | 15 | 0,50× velká vydělaná kůže · 0,40× včelí vosk · 0,40× olej na kůže | 15× velká vydělaná kůže · 12× včelí vosk · 12× olej na kůže |

### Broušení

Na pokus je jeden surový kámen. V závěrečném stupni můžeš stejný postup provést na běžném opálu nebo na ohnivém opálu. Výstup odpovídá použitému kameni.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–30 | Malachit | 5 | 1× surový malachit | 13 | 0,52× surový malachit | 13× surový malachit |
| 30–60 | Ametyst | 15 | 1× surový ametyst | 15 | 0,50× surový ametyst | 15× surový ametyst |
| 60–90 | Lapis lazuli | 45 | 1× surový lapis lazuli | 15 | 0,50× surový lapis lazuli | 15× surový lapis lazuli |
| 90–120 | Tyrkys | 75 | 1× surový tyrkys | 15 | 0,50× surový tyrkys | 15× surový tyrkys |
| 120–150 | Jadeit | 105 | 1× surový jadeit | 15 | 0,50× surový jadeit | 15× surový jadeit |
| 150–180 | Opál | 135 | 1× surový opál | 15 | 0,50× surový opál | 15× surový opál |
| 180–210 | Onyx | 165 | 1× surový onyx | 15 | 0,50× surový onyx | 15× surový onyx |
| 210–240 | Perla | 195 | 1× surová perla | 15 | 0,50× surová perla | 15× surová perla |
| 240–270 | Safír | 225 | 1× surový safír | 15 | 0,50× surový safír | 15× surový safír |
| 270–300 | Černý safír | 255 | 1× surový černý safír | 15 | 0,50× surový černý safír | 15× surový černý safír |
| 300–330 | Přesný výbrus běžného opálu / ohnivý opál ve stejném pásmu | 285 | 1× surový opál | 15 | 0,50× surový opál | 15× surový opál |

Celá řada má **163 úkonů a 163 surových kamenů**. Každý platný výbrus spotřebuje právě jeden kámen. Závěrečný výbrus je 15 běžných opálů nebo 15 ohnivých opálů.

## Hlavní řemesla

### Výroba zbrojí

Nýty, lemování a kování tvoří přípravu výstroje. Spony a rámy lze použít v běžném receptu místo přesně stejných vstupů, které byly spotřebovány při výrobě polotovaru.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–100 | Měděné cvočky | 5 | 1× měděný ingot | 32 | 0,34× měděný ingot | 32× měděný ingot |
| 100–200 | Bronzové spony na zbroj | 90 | 1× bronzový ingot | 34 | 0,34× bronzový ingot | 34× bronzový ingot |
| 200–300 | Zpevněný řemen s přezkou | 190 | 1× železný ingot · 1× malá ztvrzená kůže | 34 | 0,34× železný ingot · 0,27× malá ztvrzená kůže | 34× železný ingot · 27× malá ztvrzená kůže |
| 300–400 | Železná výztuha štítu | 290 | 1× železný ingot · 1× dubové prkno na štít | 34 | 0,34× železný ingot · 0,27× dubové prkno na štít | 34× železný ingot · 27× dubové prkno na štít |
| 400–500 | Železná obroučka helmy | 390 | 1× železný ingot | 34 | 0,34× železný ingot | 34× železný ingot |
| 500–600 | Stříbrné kování štítu | 490 | 1× stříbrný ingot | 34 | 0,34× stříbrný ingot | 34× stříbrný ingot |
| 600–700 | Dvoudílné železné kování zbroje | 590 | 2× železný ingot | 34 | 0,61× železný ingot | 61× železný ingot |
| 700–800 | Sada nýtů pro mistrovské zbroje | 690 | 2× železný ingot | 34 | 0,61× železný ingot | 61× železný ingot |

### Výroba zbraní

Dýky a hřebíky jsou existující snadné výrobky. Železná koule je vstup alchymistických bomb. Čepel, záštita a závaží mají po sestavení nahradit odpovídající kov ve výrobě zbraně.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–100 | Měděná dýka | 5 | 2× měděný ingot · 1× malá dubová násada | 32 | 0,61× měděný ingot · 0,27× malá dubová násada | 58× měděný ingot · 26× malá dubová násada |
| 100–200 | Bronzová dýka | 90 | 2× bronzový ingot · 1× malá dubová násada | 34 | 0,61× bronzový ingot · 0,27× malá dubová násada | 61× bronzový ingot · 27× malá dubová násada |
| 200–300 | Železné hřebíky | 190 | 1× železný ingot | 34 | 0,34× železný ingot | 34× železný ingot |
| 300–400 | Železná koule na bombu | 290 | 3× železný ingot | 34 | 0,88× železný ingot | 88× železný ingot |
| 400–500 | Kování železné násady | 390 | 1× železný ingot · 1× malá dubová násada | 34 | 0,34× železný ingot · 0,27× malá dubová násada | 34× železný ingot · 27× malá dubová násada |
| 500–600 | Železná záštita | 490 | 1× železný ingot | 34 | 0,34× železný ingot | 34× železný ingot |
| 600–700 | Polotovar železné čepele | 590 | 2× železný ingot | 34 | 0,61× železný ingot | 61× železný ingot |
| 700–800 | Sada závaží na vyvážení zbraně | 690 | 2× železný ingot | 34 | 0,61× železný ingot | 61× železný ingot |

### Zlatnictví

Používá se obyčejný brus. Obruby zásobují výrobu prstenů a amuletů. Polotovar vždy nahradí odpovídající kov a případný již osazený kámen v hotovém šperku.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–100 | Měděný prsten s malachitem | 5 | 2× měděný ingot · 1× broušený malachit · 1× forma na prsteny | 32 | 0,61× měděný ingot · 0,27× broušený malachit · 0,27× forma na prsteny | 58× měděný ingot · 26× broušený malachit · 26× forma na prsteny |
| 100–200 | Měděný amulet s lapisem | 90 | 3× měděný ingot · 1× broušený lapis lazuli · 1× forma na amulety | 34 | 0,88× měděný ingot · 0,27× broušený lapis lazuli · 0,27× forma na amulety | 88× měděný ingot · 27× broušený lapis lazuli · 27× forma na amulety |
| 200–300 | Stříbrné očko pro osazení | 190 | 1× stříbrný ingot | 34 | 0,34× stříbrný ingot | 34× stříbrný ingot |
| 300–400 | Jemná stříbrná obruba | 290 | 1× stříbrný ingot | 34 | 0,34× stříbrný ingot | 34× stříbrný ingot |
| 400–500 | Zlatá obruba s lapisem | 390 | 1× zlatý ingot · 1× broušený lapis lazuli | 34 | 0,34× zlatý ingot · 0,27× broušený lapis lazuli | 34× zlatý ingot · 27× broušený lapis lazuli |
| 500–600 | Vícedílné stříbrné osazení | 490 | 2× stříbrný ingot | 34 | 0,61× stříbrný ingot | 61× stříbrný ingot |
| 600–700 | Zlatý závěs amuletu | 590 | 2× zlatý ingot | 34 | 0,61× zlatý ingot | 61× zlatý ingot |
| 700–800 | Mistrovské zlaté osazení | 690 | 2× zlatý ingot | 34 | 0,61× zlatý ingot | 61× zlatý ingot |

### Výroba luků a kuší

Dub zásobuje zbrojíře a výrobce zbraní. Závěr tvoří akát a javor. Dlouhá buková větev je použitelná pro běžný luk při doložené dodávce.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–100 | Malá dubová násada | 5 | 1× krátká dubová větev | 32 | 0,34× krátká dubová větev | 32× krátká dubová větev |
| 100–200 | Dubové prkno na štít | 90 | 1× krátká dubová větev | 34 | 0,34× krátká dubová větev | 34× krátká dubová větev |
| 200–300 | Jasanový krátký luk | 190 | 1× krátká jasanová větev · 1× konopný provaz | 34 | 0,34× krátká jasanová větev · 0,27× konopný provaz | 34× krátká jasanová větev · 27× konopný provaz |
| 300–400 | Javorová lehká kuše | 290 | 1× krátká javorová větev · 1× konopný provaz | 34 | 0,34× krátká javorová větev · 0,27× konopný provaz | 34× krátká javorová větev · 27× konopný provaz |
| 400–500 | Akátový krátký luk | 390 | 1× krátká akátová větev · 1× konopný provaz | 34 | 0,34× krátká akátová větev · 0,27× konopný provaz | 34× krátká akátová větev · 27× konopný provaz |
| 500–600 | Opracované akátové tělo kuše | 490 | 1× dlouhá akátová větev · 1× konopný provaz | 34 | 0,34× dlouhá akátová větev · 0,27× konopný provaz | 34× dlouhá akátová větev · 27× konopný provaz |
| 600–700 | Javorový základ těžké kuše | 590 | 1× dlouhá javorová větev | 34 | 0,34× dlouhá javorová větev | 34× dlouhá javorová větev |
| 700–800 | Vyvážená javorová ramena | 690 | 1× dlouhá javorová větev · 1× konopný provaz | 34 | 0,34× dlouhá javorová větev · 0,27× konopný provaz | 34× dlouhá javorová větev · 27× konopný provaz |

### Výroba střeliva

Výcviková dávka základního střeliva má deset kusů. Hroty ve vyšších pásmech jsou po jednom svazku a mohou nahradit daný ingot a proutí v následné výrobě střeliva.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–100 | Měděné střely do praku | 5 | 1× měděný ingot | 32 | 0,34× měděný ingot | 32× měděný ingot |
| 100–200 | Bronzové šipky | 90 | 1× bronzový ingot · 1× proutí na šípy a šipky · 1× pírko | 34 | 0,34× bronzový ingot · 0,27× proutí na šípy a šipky · 0,27× pírko | 34× bronzový ingot · 27× proutí na šípy a šipky · 27× pírko |
| 200–300 | Železné střely do praku | 190 | 1× železný ingot | 34 | 0,34× železný ingot | 34× železný ingot |
| 300–400 | Železné šípy | 290 | 1× železný ingot · 1× proutí na šípy a šipky · 1× pírko | 34 | 0,34× železný ingot · 0,27× proutí na šípy a šipky · 0,27× pírko | 34× železný ingot · 27× proutí na šípy a šipky · 27× pírko |
| 400–500 | Stříbrné střely do praku | 390 | 1× stříbrný ingot | 34 | 0,34× stříbrný ingot | 34× stříbrný ingot |
| 500–600 | Vyvážený svazek železných hrotů | 490 | 1× železný ingot | 34 | 0,34× železný ingot | 34× železný ingot |
| 600–700 | Tříděný svazek železných hrotů | 590 | 1× železný ingot · 1× proutí na šípy a šipky | 34 | 0,34× železný ingot · 0,27× proutí na šípy a šipky | 34× železný ingot · 27× proutí na šípy a šipky |
| 700–800 | Mistrovský svazek železných hrotů | 690 | 1× železný ingot · 1× proutí na šípy a šipky | 34 | 0,34× železný ingot · 0,27× proutí na šípy a šipky | 34× železný ingot · 27× proutí na šípy a šipky |

### Krejčovství

První stupeň dává dvě barvy na úspěch. Světlemodrá látka slouží dalším řádkům. Lehkou podšívku a řezaný lem lze zhotovit z vydělané kůže. Mistrovská podšívka vyžaduje jednu střední ztvrzenou. Žlutý plášť s petrklíčem a kovové barvy patří do běžné výroby. Při výcviku lze pro světlemodrou řadu použít také stejný černý střih či velikost z černé růže v téže dávce.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–100 | Světlemodrá barva | 5 | 1× kosatec | 32 | 0,34× kosatec | 32× kosatec |
| 100–200 | Malá světlemodrá látka | 90 | 1× světlemodrá barva · 1× malá ztvrzená kůže | 34 | 0,34× světlemodrá barva · 0,27× malá ztvrzená kůže | 34× světlemodrá barva · 27× malá ztvrzená kůže |
| 200–300 | Střední světlemodrá látka | 190 | 1× světlemodrá barva · 1× střední ztvrzená kůže | 34 | 0,34× světlemodrá barva · 0,27× střední ztvrzená kůže | 34× světlemodrá barva · 27× střední ztvrzená kůže |
| 300–400 | Světlemodrý lehký pásek | 290 | 1× střední světlemodrá látka | 34 | 0,34× střední světlemodrá látka | 34× střední světlemodrá látka |
| 400–500 | Světlemodré lehké rukavice | 390 | 2× malá světlemodrá látka | 34 | 0,61× malá světlemodrá látka | 61× malá světlemodrá látka |
| 500–600 | Lehká podšívka z vydělané kůže | 490 | 1× střední vydělaná kůže | 34 | 0,34× střední vydělaná kůže | 34× střední vydělaná kůže |
| 600–700 | Řezaný kožený lem na oděv | 590 | 1× malá vydělaná kůže | 34 | 0,34× malá vydělaná kůže | 34× malá vydělaná kůže |
| 700–800 | Mistrovská podšívka | 690 | 1× střední ztvrzená kůže | 34 | 0,34× střední ztvrzená kůže | 34× střední ztvrzená kůže |

### Alchymie

Dávky používají účinky z návrhu alchymie, včetně Uzdrav 5/10/15/20 podle druhu léčiva. Pro novou bylinu nebo silný jed slouží výroba na zakázku. V této cestě stačí běžné byliny.

| Doporučený průchod ATS | Recept nebo žíla | Výcvik povolen od ATS | Na jeden pokus | Pokusů v úseku | Ø spotřeby na ATS | Ø spotřeby za úsek |
| --- | --- | ---: | --- | ---: | --- | --- |
| 5–100 | Uzdrav Lehká Zranění | 5 | 5× jitrocel · 1× flakon | 32 | 1,41× jitrocel · 0,27× flakon | 134× jitrocel · 26× flakon |
| 100–200 | Uzdrav Střední Zranění | 90 | 5× kopřiva · 1× flakon | 34 | 1,43× kopřiva · 0,27× flakon | 143× kopřiva · 27× flakon |
| 200–300 | Uzdrav Vážná Zranění | 190 | 5× meduňka · 1× flakon | 34 | 1,43× meduňka · 0,27× flakon | 143× meduňka · 27× flakon |
| 300–400 | Lektvar proti kletbě | 290 | 5× heřmánek · 1× flakon | 34 | 1,43× heřmánek · 0,27× flakon | 143× heřmánek · 27× flakon |
| 400–500 | Várka oleje na kůže | 390 | 3× třezalka · 3× flakon | 34 | 0,88× třezalka · 0,82× flakon | 88× třezalka · 82× flakon |
| 500–600 | Várka Uzdrav Střední Zranění | 490 | 6× kopřiva · 4× jitrocel · 2× flakon | 34 | 1,70× kopřiva · 1,09× jitrocel · 0,54× flakon | 170× kopřiva · 109× jitrocel · 54× flakon |
| 600–700 | Várka Uzdrav Vážná Zranění | 590 | 6× meduňka · 4× jitrocel · 2× flakon | 34 | 1,70× meduňka · 1,09× jitrocel · 0,54× flakon | 170× meduňka · 109× jitrocel · 54× flakon |
| 700–800 | Várka proti kletbě | 690 | 4× heřmánek · 4× jitrocel · 2× flakon | 34 | 1,16× heřmánek · 1,09× jitrocel · 0,54× flakon | 116× heřmánek · 109× jitrocel · 54× flakon |

## Rozpočet před zahájením práce

**Průběžný nákup.** Sloupec spotřeby počítá s vrácením přísad při neúspěchu. Pro plný sklad na celý úsek je strop množství na pokus krát počet pokusů. Před startem si lze také nachystat materiál na deset ATS. To jsou nejvýš čtyři pokusy v hlavní výrobě nebo pět v pomocné, pokud práce zůstane uvnitř pásma.

| Řemeslo | Hlavní vstupy v celé trase · očekávaná hrubá spotřeba |
| --- | --- |
| Těžba | 180× bod výdrže krumpáče |
| Tavení | 13× měděná ruda a 15 rud od každého z dalších 11 kovů |
| Koželužství | 70× sůl · 48× kyselina · 36× včelí vosk · 36× olej na kůže · 15× zpracovaná malá kožešina |
| Broušení | 30× surový opál · 15× surový ametyst · 15× surový lapis lazuli · 15× surový tyrkys · 15× surový jadeit |
| Výroba zbrojí | 224× železný ingot · 34× bronzový ingot · 34× stříbrný ingot · 32× měděný ingot · 27× malá ztvrzená kůže |
| Výroba zbraní | 313× železný ingot · 80× malá dubová násada · 61× bronzový ingot · 58× měděný ingot |
| Zlatnictví | 156× zlatý ingot · 146× měděný ingot · 129× stříbrný ingot · 54× broušený lapis lazuli · 27× forma na amulety |
| Výroba luků a kuší | 136× konopný provaz · 68× dlouhá javorová větev · 66× krátká dubová větev · 34× krátká jasanová větev · 34× krátká javorová větev |
| Výroba střeliva | 170× železný ingot · 109× proutí na šípy a šipky · 54× pírko · 34× bronzový ingot · 34× stříbrný ingot |
| Krejčovství | 68× světlemodrá barva · 61× střední ztvrzená kůže · 61× malá světlemodrá látka · 34× střední světlemodrá látka · 34× střední vydělaná kůže |
| Alchymie | 461× jitrocel · 352× flakon · 313× kopřiva · 313× meduňka · 258× heřmánek |

Výrobky z jednoho řádku můžeš použít v dalším řádku. Při nákupu se mají odečíst kusy, které už máš na skladě. Detail po všech surovinách je v tabulkách nahoře.

### Kontrola skutečné dostupnosti

| Kritický vstup | Nový rozpočet | Doložený zdroj nebo náhrada |
| --- | --- | --- |
| Ruda pro výcvik tavení | **178 celkem**, z toho 15 mithrilových, 15 adamantinových a 15 myrkanditových | Cesta od 270 do 360 ATS vyžaduje připojení Bílé Žíly, Černého kráteru a Krvavé pukliny. |
| Vosk a olej pro koželuha | Ø **36 vosků a 36 olejů** | Osm úlů dává úplnou sklizeň v průměru 28 pláství. Olej lze objednat od alchymisty. |
| Kameny pro brusiče | **163 celkem** a 15 za poslední pásmo | Černý safír má přibližně 84 kusů v úplné obnově při vysoké zručnosti. Posledních 15 lze vzít z běžného opálu. |
| Dlouhé dřevo pro lukaře | **34 akátových a 68 javorových větví** | Tři akáty a čtyři javory dají až 45 a 60 dlouhých větví na úplnou obnovu. Na celý výcvik tak stačí přibližně jedna obnova u akátu a dvě u javoru. |
| Světlemodrá barva | **32 kosatců** ve výcviku. Barva na dvě fáze má spotřebu 68, vlastní výcvik dodá Ø 51 | Osm kosatců má dohromady až 80 květů za úplnou obnovu. Přibližně 17 barev dodat z běžné výroby. |
| Byliny pro alchymistu | Ø **258 heřmánků**, 313 meduněk a 313 kopřiv | 34, 37 a 50 doložených sběrných objektů. Závěr používá zásobu běžných bylin. |

Počty úplné obnovy se týkají všech osazených zdrojů daného materiálu. Skutečná obchůzka přidá cestu, soupeření a čas sběru. [Osazené suroviny a intervaly obnovy](suroviny-a-zasobovani.md)

Konopný provaz, pírka a základní proutí jsou v zásobách lukaře v Kandahárské dřevařské dílně a v dílnách Druidského hájku. Formy prodává kandahárský zlatník. Předlohy zásob `ats_store_mfletc` a `ats_store_mjewel` mají pro tyto položky příznak `Infinite`. Otevírá je `ats_at_openstore.nss` podle značky obchodníka.

Pokud děláš těžbu i tavení na jedné postavě, výcvik těžby dodá v průměru 10,9 rudy od každého kovu. Pro tavení si připrav 13 měděných a 15 od každého dalšího kovu. Z výcviku těžby tak v rozpočtu vychází rozdíl přibližně dvou měděných rud a čtyř od každého dalšího kovu. Zbytek můžeš vytěžit v příslušné žíle běžným způsobem nebo získat obchodem.

Při vlastní výrobě meziproduktů počítej i s běžnými pokusy mezi učebními stupni.

- **Kovy.** Zbrojíř, výrobce zbraní a výrobce střeliva dohromady spotřebují přibližně 707 železných ingotů. Tavič při výcviku získá průměrně 38,2 železného ingotu. Rozdíl vychází na přibližně 178 dalších železných rud při výnosu 3,762 ingotu za rudu na malém plameni po dosažení triviální hranice železa.
- **Dřevo.** Lukař při výcviku vyrobí v průměru 26 malých dubových násad. Výrobce zbraní jich potřebuje 80. Přibližně 54 dalších vznikne běžným receptem z krátkých větví.
- **Kůže a látka.** Krejčí po využití vlastních látek potřebuje přibližně 34 dalších malých a 7 středních látek. Při vlastní výrobě včetně těchto kusů spotřebuje asi 61 malých a 68 středních ztvrzených kůží a potřebuje dodělat přibližně 60 barev po započtení 95% úspěchu běžné výroby látek. Koželuh dodá ve svém výcviku průměrně 12 ztvrzených kůží od každé velikosti. Jezevec dává jednu malou kožešinu, jelen dvě střední a puma tři podle tagů předloh. Velkou kožešinu poskytne medvěd nebo buvol.

### Když má být výcvik delší

Cíle a recepty mohou zůstat stejné. Varianta **+2 u hlavních oborů** znamená 398 placených pokusů a přibližně o 47 % více surovin. Jako první bych ověřil +3 na hlavních a +2 na pomocných. Měřit deset ATS i celý závěrečný úsek u koželuha, brusiče a krejčího.

## Přidělení bodů v K1

1. U výcviku uložit obor, recept a materiál, minimum, konec, vstup, dávku a body. Při zahájení načíst zručnost a ověřit kompletní recept. Hotový pokus ověří spotřebu prvního vstupu, zapíše jeden přírůstek a použije strop. Předmět vznikne jednou podle hodu.
2. Označený pokus přidělí body u výroby v `BeginCrafting`, u těžby v `ats_mrock_atk` a u tavby v `ATS_SmeltOre`. Počítadlo a uložený ATS musí při dávkové obsluze číst aktuální hodnotu před dalším pokusem. Test zahrne chybějící surovinu, opakovaný klik, dávku při změně pásma a postavu, která už má starou uloženou zručnost nad novým stropem.
3. Polotovary se zařadí jako alternativní vstup. Jeden polotovar nahradí právě množství materiálu uvedené při jeho výrobě. Střelivo a alchymistické várky mají velikost dávky z receptu, výcvikové označení se nesmí splést s výchozí dávkou 33 u střeliva ani s dávkou deset u léčitelských výbav.
4. Tavení pro kontrolu kvality zbraní a zbrojí použít v poměru k novému stropu, aby tavič 360 dosáhl kvalitativní hodnoty dnešního maxima 500. Ověřit i informaci o stropu a hodnosti v řemeslném deníku.

### Předlohy a zkouška přechodů

Podklad je instalovaný `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Obory a hranice vycházejí z `ats_const_skill`, přidělení bodu z `ats_inc_cr_begin`, `ats_inc_skill_mn` a `ats_forge_smelt`, výstupy dávek z `ats_inc_common`. Předlohy rud a ingotů všech tří vzácných kovů jsou přímo v modulu. `ATS_SmeltOre` vybírá předlohu ingotu podle materiálu vstupní rudy. Všechna pásma se při výpočtu prošla po jednotlivých bodech i po krocích +2 a +3.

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
| Tavení | 5–30 | Tavení měděné rudy | `ats_c_b001_n_cop` | 1k3 + 2 · měděný ingot |
| Tavení | 30–60 | Tavení bronzové rudy | `ats_c_b001_n_bro` | 1k3 + 2 · bronzový ingot |
| Tavení | 60–90 | Tavení železné rudy | `ats_c_b001_n_iro` | 1k3 + 2 · železný ingot |
| Tavení | 90–120 | Tavení stříbrné rudy | `ats_c_b001_n_sil` | 1k3 + 2 · stříbrný ingot |
| Tavení | 120–150 | Tavení zlaté rudy | `ats_c_b001_n_gol` | 1k3 + 2 · zlatý ingot |
| Tavení | 150–180 | Tavení magnetitové rudy | `ats_c_b001_n_bla` | 1k3 + 2 · magnetitový ingot |
| Tavení | 180–210 | Tavení verdicitové rudy | `ats_c_b001_n_ver` | 1k3 + 2 · verdicitový ingot |
| Tavení | 210–240 | Tavení rubicitové rudy | `ats_c_b001_n_rub` | 1k3 + 2 · rubicitový ingot |
| Tavení | 240–270 | Tavení syenitové rudy | `ats_c_b001_n_sye` | 1k3 + 2 · syenitový ingot |
| Tavení | 270–300 | Tavení mithrilové rudy | `ats_c_b001_n_mit` | 1k3 + 2 · mithrilový ingot |
| Tavení | 300–330 | Tavení adamantinové rudy | `ats_c_b001_n_ada` | 1k3 + 2 · adamantinový ingot |
| Tavení | 330–360 | Tavení myrkanditové rudy | `ats_c_b001_n_myr` | 1k3 + 2 · myrkanditový ingot |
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
| Broušení | 210–240 | Perla | `ats_c_g001_n_prl` | 1× broušený perla |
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

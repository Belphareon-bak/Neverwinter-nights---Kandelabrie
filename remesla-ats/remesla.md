# Návrh řemesel K1

Základ je stávající řetězec ATS. Hráč postupuje od suroviny k výrobku a může si cíleně zvolit jeho využití. Nové hodnoty níže jsou určeny pro zkoušku na současných předlohách a jejich doplněních.

Pracovní čísla k potvrzení jsou v sešitu s porovnáním současné K1. Zlatnické listy uvádějí všech 14 kamenů a všechna pojmenovaná dovednostní provedení mají konkrétní vzory z dostupných receptů. [Sešit řemesel ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

## Výroba od surovin k výstroji

| Obor v K1 | Řádků v katalogu | Výchozí pravidlo návrhu |
| --- | ---: | --- |
| **Těžba** | 26 | Žíla určuje rudu a těžební práh. U drahokamů určuje surovina druh výsledného kamene. Výdrž krumpáče určuje počet možných použití nástroje. Dostupnost rudy se měří za celý cyklus výprava, těžba a návrat k výhni. |
| **Kovařina a tavení** | 12 | Výheň převádí rudu na ingoty téhož kovu. U tří vzácných kovů je z jednoho kusu rudy při úspěchu podle fáze malého, středního a velkého plamene **3–5 / 2–4 / 1–3** ingotů. Recyklace se posuzuje spolu s výnosem těžby. |
| **Broušení** | 28 | Ze surového kamene vzniká běžný nebo ideální brus podle existující výroby. Ideální brus zesiluje účinek příslušného kamene ve zlatnictví. |
| **Koželužství** | 39 | Velikost, druh a tvrzení kůže určují, ke kterému střihu, podšívce nebo zbroji se polotovar hodí. Oběhovou spotřebu testovat i u zbrojí z nových kovů. |
| **Výroba zbroje** | 412 | Typ zbroje určuje základní AC, omezení DEX a nároky na nošení. Typ helmy určuje dovednost. Zbroj, róba, helma i štít stejného kovu a kvality mají stejnou imunitu. [Ochrana jednotlivých kusů a kompletů](kovy-a-sety.md) |
| **Výroba zbraní** | 583 | Tvar určuje základ zranění, kritický zásah a použití. Kov určuje doplňkové zranění nebo užitnou vlastnost. Srovnávat normální a výjimečný kus stejného typu. U vrhacích zbraní ověřit i počet kusů a přetavení rozdělené zásoby. |
| **Výroba luků a dřevěných polotovarů** | 196 | Dřevo určuje výchozí třídu luku nebo kuše a šňůra jejich konkrétní provedení. Prkna, násady a štítové základy zásobují kováře. Kovová vlastnost se ke střelbě připojuje zejména střelivem. Testovat spolu útok, skutečné zranění vystřelené střely a existující průzkumné bonusy zbraně. |
| **Výroba střeliva** | 27 | Tři skupiny šarží jsou šípy, šipky a střely do praku. Kov určuje doplňkové zranění. Dnešní výrobní skript K1 používá dávku 33 kusů. |
| **Zlatnictví** | 598 | Kámen určuje atribut nebo účel. Kov určuje jeho stupeň a druh ochrany. Dovednostní šperk má vlastní účel v názvu a popisu. |
| **Krejčovství** | 589 | Zaměření oděvu určuje dovednost. Tři střihy z rostlinných látek doplní čtvrtý a pátý stupeň z látek barvených kovem. |
| **Alchymie** | 90 | Léčivé sady, lektvary, jedy, bomby, alkohol a polotovary. [Celý rozpis a návrh úprav](postup-ats-a-alchymie.md#alchymie-v-k1) |

Řemeslné nástroje tvoří vlastní skupinu receptů v kovařině. Pila a další pomůcky podporují dřevařské práce a polotovary. Místní ATS eviduje 11 řemeslných dovedností. Nástrojařství je zde výrobní skupina pro devět existujících kovových receptů.

Zlatý, rubicitový, verdicitový a syenitový dlouhý meč už mají v K1 společnou stupnici **vylepšení +2 a 1k4 živlu** v běžné kvalitě a **+3 a 1k8 živlu** ve výjimečné. Výjimečný kus přidává také 1k6 kritického zranění. Další typy zbraní lze porovnat stejným způsobem v obou kvalitách. U zbrojí se při stejném porovnání sleduje skutečné AC, záchrany a úbytek životů.

U alchymie jsou výchozím měřítkem léčitelské sady **+1 / +3 / +6 / +10** po deseti dávkách z úspěšného pokusu. Rozšíření postupu nad 571 ATS stojí na mistrovských várkách běžných přípravků. Změny účinků se zkouší samostatně, včetně CL 5/10/15/20 u Uzdrav zranění, cíle jedů TO 36 a elementární ochrany s kompletní výbavou. [Návrh alchymie](alchymie-navrh.md) · [Spotřeba a stropy pomocných řemesel](suroviny-a-zasobovani.md)

## Zlatnictví

### Atribut a ochrana

| Kámen | Vlastnost | Kámen | Vlastnost |
| --- | --- | --- | --- |
| Malachit | STR | Ametyst | CHA |
| Lapis lazuli | DEX | Tyrkys | CON |
| Jadeit | INT | Opál | WIS |

Na atributovém šperku dává běžný kámen bonus podle stupně kovu. Ideální kámen přidá **+1 k témuž atributu**. Kov určuje typ imunity prstenu a ochranu amuletu. Výjimečnost zdvojnásobí přírůstek imunity z esence a posílí případnou další ochranu určenou kovem. Měděný prsten prodlouží dosah světla a myrkanditový posílí magickou imunitu. Amulet používá záchranu, specializované AC nebo SR. Čarozpyt patří pojmenované specializaci amuletu, která používá jadeit. [Vlastnosti všech dvanácti kovů](kovy-a-sety.md#materiálové-profily)

Zlatník nabízí jeden druh **Esence odolnosti**. K ingotům, kameni a formě přidá hráč **jednu až pět esencí** v jediném výrobním pokusu. Zvolený počet určí spotřebu podle pravidel ATS a ochranu na hotovém kusu. Při výrobě série se stejný počet použije na každý pokus. Vyšší imunita stojí více esencí. Sešit zobrazuje jeden řádek na kov, kámen, brus a kvalitu s celým rozsahem imunity.

| Esencí na prsten | Běžný prsten | Výjimečný prsten |
| ---: | ---: | ---: |
| 1 | 1 % | 2 % |
| 2 | 2 % | 4 % |
| 3 | 3 % | 6 % |
| 4 | 4 % | 8 % |
| 5 | 5 % | 10 % |

| Varianta ametystového prstenu při čtyřech esencích | Zlato II | Rubicit III |
| --- | --- | --- |
| Běžný | CHA +2, imunita 4 % vůči elektřině | CHA +3, imunita 4 % vůči ohni |
| Výjimečný | CHA +2, imunita 8 % a záchrany +3 proti elektřině | CHA +3, imunita 8 % a záchrany +3 proti ohni |
| Ideální běžný | CHA +3, imunita 4 % vůči elektřině | CHA +4, imunita 4 % vůči ohni |
| Ideální výjimečný | CHA +3, imunita 8 % a záchrany +3 proti elektřině | CHA +4, imunita 8 % a záchrany +3 proti ohni |

Ideální zlato a obyčejný rubicit se potkají u CHA +3. K odlišení slouží kovová ochrana a odpovídající výstroj pro další činnosti. **Spot v hlavní nabídce patří průzkumnému plášti.** Stávající zlatý ametyst se Spotem je součástí srovnávací sestavy při rozhodování o převodu starších řad.

### Náročnost podle výsledku šperku

Bonus k atributu stanoví pásmo a úroveň postavy. Vyšší kámen, náročnější kov, amulet, ideální brus a výjimečná práce zvyšují minimum i trivialitu uvnitř pásma. Ideální brus, který zvedne atribut o jeden, přejde do dalšího pásma. Účelové šperky používají stejnou stupnici podle síly výsledku.

| Bonus k atributu | Pásmo celkem (ATS) | Rozmezí min. ATS | Rozmezí triv. ATS | Úroveň |
| ---: | ---: | ---: | ---: | ---: |
| +1 | 50–100 | 50–74 | 85–100 | 3 |
| +2 | 95–180 | 95–132 | 150–180 | 6 |
| +3 | 165–280 | 165–216 | 231–280 | 10 |
| +4 | 255–400 | 255–322 | 340–400 | 16 |
| +5 | 405–600 | 405–515 | 520–600 | 22 |
| +6 | 610–800 | 610–740 | 725–800 | 28 |

Zlatý malachitový prsten STR +2 má v běžné kvalitě **95/150 ATS a úroveň 6**. Ideální myrkanditový malachit STR +6 má **642/743 ATS** v běžné kvalitě a **653/750 ATS** ve výjimečné. Oba mají úroveň **28**. Příklad odpovídá listu **Zlatník**. V dílně zůstává stejná volba tvaru, kovu a brusu. Výjimečný výsledek má vlastní práh pro vyrolování kvality, který potřebuje v ATS zavést. [Sešit řemesel ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

### Účelové kameny

| Kámen | Pracovní doporučení pro hlavní řadu | Posun ideálního brusu |
| --- | --- | --- |
| **Onyx** | Prsten používá AC z odklonění a amulet přirozené AC. Základ je +1 ve stupni I, +2 ve II a +3 od III. Výjimečná práce přidá +1 AC oproti stejnému brusu. | +1 AC. Ve stupních III–V vychází běžný, výjimečný, ideální běžný a ideální výjimečný na +3/+4/+4/+5. |
| **Perla** | I–III postupují od lehkého po kritické léčení. Mithril sesílá Heal (11), adamantin Mass Heal (15) a myrkandit Greater Restoration (13). Perlový amulet přidává Léčení +3/+6/+9/+12/+15. | Jedno použití navíc při stejném CL. Výjimečná práce také přidá jedno použití. V pořadí B/V/IB/IV má prsten 1/2/2/3 a amulet 2/3/3/4 použití. |
| **Safír** | Magie zvoleného povolání. Základní řada přidává slot v každém kruhu po stupeň kovu. | Ideální brus přidává Soustředění +1. Ideální výjimečný myrkanditový šperk dává bardovi a plným sesilatelům vyšší kruhy. |

Z běžné nabídky hráč vybere prsten nebo amulet, kov a brus. Před spotřebou vstupů zvolí **barda, klerika, druida, paladina, hraničáře, zaklínače nebo čaroděje**.

| Stupeň kovu | Kruhy bonusových slotů |
| --- | --- |
| I | I |
| II | I, II |
| III | I, II, III |
| IV | I, II, III, IV |
| V, adamantin | I–V. Paladin a hraničář mají po jednom slotu I–III a dva sloty IV. |
| V, myrkandit | Paladin a hraničář mají ve všech variantách 2× I, 2× II, 2× III a 2× IV. Ostatní mají I–V. Ideální výjimečný šperk rozšíří barda na I–VI a klerika, druida, zaklínače a čaroděje na I–VIII. |

Ideální výjimečný myrkanditový prsten vyžaduje **700/777 ATS a úroveň 28**. Při pěti esencích má **10 % magické imunity** vedle slotů. Bonusový slot IX. kruhu patří vybavení z Hvězdárny. Kruhy vycházejí z `cls_spgn_*.2da` K1. Zvláštní stříbrná obranná varianta dává `Extra Turning`. Stříbrný amulet má AC proti nemrtvým +2/+5 a ideální brus přidá Soustředění +1. Stříbrný prsten chrání podle počtu esencí proti negativní energii a ve výjimečné kvalitě má AC +3 proti nemrtvým.

Dnešní výběr předlohy čte deset znaků identifikátoru receptu, příponu kvality a kód kamene nebo materiálu. Volba povolání proto potřebuje vlastní určení výsledku. Sedm samostatných receptů pro každý z deseti odstupňovaných kovů a dva brusy by dalo 140 receptů pro prsteny a 140 pro amulety. Každá dnešní kategorie používá čísla 00–99. Imunitu prstenu přidá ATS na vyrobený kus podle kovu a skutečně použitých esencí. U safírového prstenu se před výrobou stanoví počet esencí i povolání. Podklady jsou `ats_inc_menu_cr.nss:71–112` a `ats_inc_recipe_f.nss:47–81`.

Matice pokrývá všechny tři vzácné kovy, 2 druhy šperku, 14 kamenů, 2 brusy a 2 kvality. To je **336 kombinací**, z nichž 216 tvoří šest atributových a tři účelové kameny. **24** z kombinací patří safíru. Při realizaci samostatnou šablonou pro každé povolání odpovídají **168 výstupům** a celkem **480 šperkovým výstupům** u těchto tří kovů. Tabulka CSV eviduje výchozí ResRefy K1 kompatibilní s dnešními recepty. Rozšíření o třídní varianty vyžaduje samostatně rozpoznatelnou volbu povolání.

### Rozšířené kameny

Tyto kameny tvoří konkrétní alternativy k hlavním atributovým řadám. Silnější obranné vlastnosti nebo kouzla se porovnávají s analogickým šperkem stejného kovu. Výchozí účel je návrh pro K1.

| Kámen | Účel |
| --- | --- |
| **Smaragd** | Mestilův kyselinový plášť CL 9. K1 vrací 1k6 + 18 kyselinového zranění při zásahu na blízko po dobu devíti kol. |
| **Rubín** | Návrh k potvrzení je Ohnivá koule CL 10 pro plošné poškození 10k6. |
| **Ohnivý opál** | Elemental Shield má maximální dostupné předmětové CL 12 a 1/2/3/4/5 použití za odpočinek podle stupně. Ideální brus přidá jedno použití. |
| **Diamant** | Návrh k potvrzení je Silnější rozptýlení CL 15 pro odstranění aktivních kouzel. |
| **Černý safír** | Death Armor má maximální dostupné předmětové CL 3 a 1/2/3/4/5 použití podle stupně. Ideální brus přidá jedno použití. Mithril mohou použít všechna přesvědčení, ostatní provedení používají zlé postavy. |

Smaragd, rubín a diamant mají ve stupních I–V **1/1/2/2/3 použití** za odpočinek. Ideální brus přidá jedno. Výjimečnost mění kovovou ochranu. Aktivní účinky mají stejnou úroveň sesilatele u všech kovů. Podkladem jsou řádky 462, 109 a 124 účinné `iprp_spells.2da` a `x2_s0_acidshth.nss` pro kyselinový plášť.

| Varianta rubínu | Herní použití | Předmětový řádek K1 |
| --- | --- | --- |
| **Ohnivá koule CL 10** | Plošný útok 10k6 při aktivaci. V sešitu je pracovní volbou. | 109 |
| **Plamenná zbraň CL 17** | Dočasné posílení zbraně pro více útoků během souboje. | 515 |
| **Vznícení CL 3** | Efekt na jediný cíl vhodný pro střídmější variantu. | 456 |

V `iprp_spells.2da` jsou nejvyšší řádky **93** pro Elemental Shield, **457** pro Death Armor, **139** pro Heal, **183** pro Mass Heal a **127** pro Greater Restoration. `iprp_chargecost.2da` nabízí jedno až pět použití. Šesté použití u ideálního šperku V potřebuje počítadlo na konkrétním kusu. Mass Heal léčí skupinu, Greater Restoration má silnější očistu jednoho živého cíle. Vyšší stupeň perly rozšiřuje účel léčby. [Předmětová kouzla v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/38175869/iprp_spells.2da)

Death Armor má pro předmět jediný dostupný řádek CL 3. Skript `x2_s0_dtharm.nss` dává jedno kolo trvání za úroveň a při odvetě 1k4 magického zranění plus jeden bod za každé dvě úrovně, nejvýš +5 od CL 10. Vyšší předmětové CL vyžaduje vlastní řádek. [Kouzlo Death Armor](https://nwnlexicon.com/SPELL)

Měděné prsteny jsou přístupná světelná nebo dovednostní výroba. Bronz přidává jednodušší dovednostní šperky a ve vybrané atributové řadě první bod atributu z ideálního kamene. U světelného prstenu lze výjimečnost vyjádřit například o 5 m delším dosahem.

## Krejčovství a běžné dovednostní řady

Výrobek získá název podle použití. Střih **pláště Všímavosti** určí hlavní dovednost. Lehký, střední a velký střih z rostlinných látek tvoří první tři stupně. Kovový úlomek přidaný místo květu vytvoří barvu na látky pro stupně IV a V. [Suroviny a tréninkové prahy](postup-ats-a-alchymie.md#krejčovský-pilot-s-kovovou-barvou)

Pojmenované dovednostní střihy mají stupnici **+3 / +6 / +9 / +12 / +15**. Součet přímých vlastností celé výbavy se pro každou dovednost omezí na **+45** před bardovou písní a jinými dočasnými účinky. [Krejčovská stupnice a součty výbavy](dovednosti.md#jednotná-krejčovská-stupnice)

| Látka | Lehký střih | Střední střih | Velký střih | Kožená zbroj |
| --- | ---: | ---: | ---: | ---: |
| K1 | I | II | III | Žlutá má základ 3, bonus +2 a AC 5. |
| Mithril | II | III | IV | Základ 3, bonus +3 a AC 6. |
| Adamantin | III | IV | V | Základ 3, bonus +4 a AC 7. |
| Myrkandit | III | IV | V | Základ 3, bonus +5 a AC 8. |

Boty mají AC z uhýbání, pláště z odklonění a róby bonus AC zbroje. Boty a pláště stejné látky a střihu mají shodnou hodnotu bonusu. Například střední adamantinové Tiché boty mají +4 z uhýbání při 615/713 ATS a Maskovací plášť +4 z odklonění při 625/720 ATS. Obojí je od úrovně 20.

| Látka | AC pláště L/S/V | AC bot L/S/V | Min. úroveň doplňku L/S/V |
| --- | ---: | ---: | ---: |
| Rostlinná | +1/+2/+3 | +1/+2/+3 | 4/8/16 u běžné dovednostní výstroje |
| Mithril | +2/+3/+4 | +2/+3/+4 | 12/16/20 |
| Adamantin | +3/+4/+5 | +3/+4/+5 | 16/20/24 |
| Myrkandit | +3/+4/+5 | +3/+4/+5 | 20/24/28 |

Běžné rostlinné doplňky s aktivními kouzly, bonusovými sloty nebo silnějšími vedlejšími účinky mají úroveň 6/12/18 podle velikosti. Barevné třídní boty přidají podle velikosti sloty I, I–II nebo I–III. Kovové zbroje a třídní róby mají úrovně 20/24/28 podle látky. [AC odklonění a pravidla skládání v NWN](https://www.nwnlexicon.com/Ac)

**Velký tyrkysový diplomatický plášť** vyžaduje 670/699 ATS a úroveň 16. Dává Přesvědčování +9 a AC odklonění +3. Vyšší kovové střihy dávají Přesvědčování +12/+15/+15. Kryt patří šermířským rukavicím, Otevírání zámků zámečnickým, Odstraňování pastí a Pokládání pastí vlastním střihům. Jemné rukavice rozvíjejí Okrádání a rudé Použití kouzelných předmětů. Opasky mají oddělené Hledání a Výcvik. Boty mají oddělený Tichý pohyb a Akrobacii.

Kovový plášť, boty, dovednostní rukavice a opasek mají po 2 % imunity podle materiálu. Mithril chrání proti bodnému, sečnému a drtivému zranění, adamantin proti zvuku a myrkandit proti magii. Čtyři doplňky stejného kovu mohou k ochraně proti témuž typu přidat 8 procentních bodů. Výrobky se stejným herním účinkem byly v návrhu sloučeny. Původní barevné předlohy jsou v katalogu K1. Bardova róba Umění má vlastní dovednost Umění.

### Sloty třídních rouch podle látky

| Látka | Klerik, druid, čaroděj, zaklínač | Hraničář | Minimální úroveň |
| --- | --- | --- | --- |
| Základní barevná | I–II | I–II | podle výchozího střihu K1 |
| Žlutá | I–III | I–III | podle výchozího střihu K1 |
| Mithril | I–IV | I–IV | nejméně 20 |
| Adamantin | I–V | I–III a 2× IV | 24 |
| Myrkandit | I–VIII, celkem 8 | 2× I až IV, celkem 8 | 28 |

Čarodějova róba z myrkanditu potřebuje **727/788 ATS** a úroveň 28. Paladin má plátové brnění i rytířskou zbroj v řadě zbrojíře. Na listu **Výbava podle tříd** jsou hodnoty všech třídních střihů a paladinských zbrojí.

### Paladinské plátové brnění a rytířská zbroj

Plátový recept `ats_c_a010` má základní AC 6 a stojí 26 ingotů a jednu podšívku. Rytířská varianta `ats_c_a011` má základní **AC 8**, stojí **40 ingotů a dvě ztvrzené velké kůže**. Oba zachovávají obranu kovu a zvyšují cenu zpracování proti výchozí zbroji. Pro plátový střih je to +10 ATS a pro rytířský +15 ATS. Obě kvality mají podle kovu stejné kruhy a rozdílnou požadovanou úroveň.

| Kov | Plátové min. / triv. ATS | Rytířské min. / triv. ATS | Úroveň B/V | Bonusové sloty obou zbrojí |
| --- | ---: | ---: | ---: | --- |
| Železo | 180 / 215 | 225 / 260 | 2 / 4 | I |
| Zlato | 295 / 325 | 340 / 370 | 8 / 12 | I–II |
| Syenit | 363 / 485 | 408 / 530 | 10 / 14 | I–III |
| Mithril | 489 / 616 | 550 / 665 | 14 / 18 | I–IV |
| Adamantin | 589 / 701 | 645 / 735 | 18 / 22 | I, II, III, 2× IV |
| Myrkandit | 683 / 771 | 730 / 800 | 22 / 24 | 2× I, 2× II, 2× III, 2× IV |

Obě kvality a oba střihy jsou na listech **Výbava podle tříd** a **Zbrojíř**. [Sešit řemesel ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

Bojové rukavice upravují neozbrojený zásah mnicha. Světlemodrý základ dává podle velikosti 1k4/1k6/1k8 drtivého zranění. Žlutý střih má vyšší útok a velké provedení dává 2k6 drtivého. Mithril dává 2k8 drtivého, adamantin 2k6 zvukového a myrkandit 2k6 magického. Velikost určuje zvláštní bonus při kritice 2k4/2k6/2k8. K1 v `itemprops.2da` nepovoluje `Massive Criticals` pro rukavice. Tento návrhový kritický bonus potřebuje herní zkoušku a podporu v implementaci. [Typy předmětových vlastností v NWN](https://nwn.wiki/pages/viewpage.action?pageId=38175936)

Vzácné bojové rukavice používají stejnou úrovňovou stupnici podle velikosti a kovu jako ostatní doplňky. Běžné vzácné střelivo přebírá úrovně 14/18/22 podle materiálu.

| Pilotní výrobek | Účel | Východisko z K1 |
| --- | --- | --- |
| Bílý průzkumný plášť | Všímavost vůči tvorům | K1 dává Spot, Listen i Search **+6 / +9 / +13**. Střih Všímavosti rozvíjí Spot v pěti stupních. |
| Tmavě modrý opasek průzkumníka | Hledání pastí a průchodů | K1 dává Search, Spot i Listen **+5 / +10 / +15**. Opasek průzkumníka má hlavní bonus Search. |
| Tiché boty | Tichý pohyb | Modré boty mají v K1 Move Silently **+5 / +12 / +20** a stejně vysoký Hide. Nový střih má hlavní dovednost Move Silently. Při zkoušce se počítá i maskovací plášť a postihy větších bot. |
| Rukavice zámečníka nebo na odstraňování pastí | Práce se zámky nebo pastmi | Černé rukavice mají v K1 Open Lock i Disable Trap **+6 / +10 / +15**. Pojmenovaný střih určí jednu hlavní dovednost. |

Každý nový dovednostní vzor vychází z [mapy dovedností](dovednosti.md). U třídních rouch například bardova róba poskytuje Perform a hraničářský oděv Animal Empathy. Třídu, vlastnosti a barvu popsat jako čitelnou součást výrobku.

## Kovářství a navazující střelivo

### Úroveň a ATS napříč výrobními obory

Úroveň pro použití zbraní, zbrojí a kovového střeliva se řídí kovem. Pro železo je běžná/výjimečná **2/4**, pro stříbro **4/6**, pro zlato **8/12**, pro magnetit **9/13**, pro rubicit, syenit a verdicit **10/14**, pro mithril **14/18**, pro adamantin **18/22** a pro myrkandit **22/24**. Pracovní nástroje mají původní hranici. U třídních rouch a silných šperků zůstává vrchol úrovně 28. Pomocné obory používají prahy ATS a případně zvláštní podmínku dovednosti.

| Řemeslo | Příklad | Dřívější návrh · ATS a úroveň | Nově · ATS a úroveň |
| --- | --- | --- | --- |
| Kovář zbraní | Výjimečný dlouhý meč z myrkanditu | 365/565 · 28 | 671/759 · 24 |
| Zbrojíř | Výjimečná rytířská zbroj z myrkanditu | 415/620 · 23 | 715/785 · 24 |
| Lukař | Výjimečný dlouhý luk s mithrilovým vyztužením | 515/585 · 20 | 715/800 · 18 |
| Výrobce střeliva | Šípy z myrkanditu | 365/565 · 24 | 715/785 · 22 |
| Zlatník | Ideální výjimečný prsten z myrkanditu s malachitem +6 | 130/140 · 23 | 653/750 · 28 |
| Krejčí | Čarodějova róba z myrkanditu | 390/425 · 28 | 727/788 · 28 |
| Alchymista | Silnější obnova CL 20 | 234/268 · 3 podle předlohy K1 | 680/790 · 22 |
| Alchymista | Lektvar Ochrany před kouzly | 730/800 · neurčeno | 730/800 · 24 |

Lukař získává víc prostoru mezi javorem, akátem a bukem a v závěru dosáhne na mithrilové vyztužení. Alchymista má navazující léčivé a podpůrné řady a koncové jedy na 695–790 a 710–800 ATS. U všech hlavních řemesel existuje cesta až do 800 ATS přes spotřební výrobky nebo meziprodukty. [Recepty, pokusy a spotřeba po pásmech](vycvik-ats.md#možnosti-na-každém-bodu)

### Srovnání zbraní podle kovu

Kritické zranění navíc vychází z `WeaponSize` tvaru zbraně v `baseitems.2da` K1. Vlastní rozsah a násobitel kritiky zachovává typ zbraně. [Úplný soupis v sešitu](<Kandelábrie I – Finální návrh ATS.xlsx>)

| Velikost | Příklad z K1 | Běžná | Výjimečná |
| --- | --- | ---: | ---: |
| Malá | Ruční sekera, dýka, lehká kuše | 2k4 | 2k6 |
| Střední | Dlouhý meč, krátký luk, těžká kuše | 2k6 | 2k8 |
| Velká | Obouruční meč, kosa, dlouhý luk | 2k8 | 2k10 |

| Ruční sekera běžná / výjimečná | Vylepšení | Zranění navíc | Kritický bonus | Cílová úroveň |
| --- | ---: | --- | --- | ---: |
| Syenit v K1 | +2/+3 | 1k4/1k8 chladu | 0/1k6 | 10/16 |
| Syenit po úpravě | +2/+3 | 1k4/1k8 chladu | 2k4/2k6 | 10/14 |
| Mithril | +3/+4 | 1k10/1k12 sečného | 2k4/2k6 | 14/18 |
| Adamantin | +4/+5 | 1k8/1k10 zvuku | 2k4/2k6 | 18/22 |
| Myrkandit | +4/+5 | 1k8/1k10 magie | 2k4/2k6 | 22/24 |

Mithril má 60 % hmotnosti a výjimečně Ostrost. Klasická kosa používá `ats_c_w407` za 10 ingotů a dvě dubové násady. Mithril je dostupný všem přesvědčením. Základ ruční sekery je 1k6 a kritika 20/×3. Při ověřování přídavku je potřeba počítat s překryvem bonusů stejného typu. To se týká zejména fyzického vylepšení a kostky mithrilu, dvojitých zbraní a mithrilového luku s bodnými šípy. [Pravidla zranění v NWN](https://nwn.fandom.com/wiki/Damage_bonus)

Pro dva luky a dvě kuše je v sešitu osm mithrilových variant. Bukové konopné předlohy určují výchozí náklady a mithrilové provedení patří do závěrečných pásem lukaře. Mithril přidává jeden ingot u krátkého luku a lehké kuše a dva u dlouhého luku a těžké kuše. Luky používají bonus k útoku +3/+4. K1 má u dálkových zbraní v `itemprops.2da` vypnutou Ostrost a přímý běžný bonus zranění. Návrh oba účinky vyžaduje, v herní zkoušce se musí ověřit s běžnými i mithrilovými šípy. [Vlastnosti dálkových zbraní v NWN:EE](https://nwn.wiki/spaces/NWNOP/pages/178192386/Overhaul%2BItem%2BProperties)

Výdrž nástroje řídí ATS. Přípona `_DUR` má přednost před materiálovým základem. Zlatý krumpáč má 135 bodů, zlaté kladívko 100 a zlatý nůž na šípy 50. Mithril, adamantin a myrkandit mají v `ats_const_mat.nss` 200/250/300 bodů. Zlatnická hůl může mít vedle výdrže vlastní nabití.

Bojové opotřebení v K1 používá základ podle typu zbraně z `IBS_DAMAGE`. `ibs_inc.nss` ukládá maximum v `IBS_MAX_DAMAGE` na kusu. Zjištěné body výdrže řemeslných nástrojů patří k mechanismu ATS popsanému výše.

### Příklady kovářských receptů

| Příklad | Suroviny na pokus | Minimum / triviální ATS | Návrh |
| --- | --- | ---: | --- |
| Výjimečný mithrilový dlouhý meč | 6 ingotů, malá dubová násada, ztvrzená malá černá kůže | 477 / 603 | Úroveň 18, vylepšení +4, 1k12 sečného, 2k8 při kritice, Ostrost a 60 % hmotnosti |
| Výjimečná myrkanditová rytířská zbroj | 40 ingotů, 2 ztvrzené velké kůže | 715 / 785 | Úroveň 24, základní AC 8, bonus AC +6, SR 32 a imunita 10 % vůči magickému zranění |
| Výjimečná myrkanditová kovaná róba | 2 velké žluté látky, 2 ingoty | 662 / 754 | Úroveň 24, základní AC 0, bonus AC +6, SR 32 a imunita 10 % vůči magickému zranění |
| Myrkanditové šipky do kuše | 1 ingot, násada střeliva, letky | 668 / 758 | 2k8 magického zranění. Dávku 33 kusů určuje výrobní skript. |
| Myrkanditový krumpáč | 5 ingotů | 352 / 550 | Výdrž 300 bodů ATS |

Róba s kovovým lemem má jeden navržený recept `ats_c_a009` na kovadlině, dostupný ve všech 12 kovech. Dvě velké žluté látky dodá krejčí. Dva ingoty určí kov výsledku. Základ 40/50 vychází ze žlutých rouch, u vzácných kovů platí vyšší cílové pásmo zbrojíře. Róba má základní AC 0 a obsazuje trup. S korunkou stejného kovu a při volném slotu štítu dosáhne stejné imunity a setového SR jako úplný třídílný komplet. [Základní AC a materiálové ochrany](kovy-a-sety.md#základní-ac-a-bonus-kovu)

Kovářské prahy a spotřeba pocházejí z registrovaných receptů. U střeliva se cílové zranění srovnává se syenitovým vzorem stejného typu. [Zdroje a rozsah kovářského přehledu](README.md#kovářské-výrobky-v-sešitu)

## Vzácné kovy ve všech příslušných řadách

| Vstup nebo výrobek | Mithril | Adamantin | Myrkandit |
| --- | --- | --- | --- |
| Minimum těžby | 398 ATS | 428 ATS | 458 ATS |
| Minimum / triviální tavba | 310/390 ATS | 340/420 ATS | 400/500 ATS |
| Zbraň běžná / výjimečná | Úroveň 14/18, vylepšení +3/+4, 1k10/1k12 fyzického zranění, 60 % hmotnosti, výjimečně Ostrost | Úroveň 18/22, vylepšení +4/+5, 1k8/1k10 zvuku | Úroveň 22/24, vylepšení +4/+5, 1k8/1k10 magie |
| Střelivo · šíp / šipka / prak | 2k10 bodného / 2k10 bodného / 2k6 drtivého | 2k8 / 2k8 / 2k6 zvuku | 2k8 / 2k8 / 2k8 magie |
| Výdrž nástroje při výrobě | 200 bodů | 250 bodů | 300 bodů |
| Atribut šperku obyčejný / ideální kámen | +4/+5 | +5/+6 | +5/+6 a kovová ochrana proti magickému zranění |

Jako zdroj materiálů návrh počítá s Bílou Žílou pro mithril, Černým kráterem pro adamantin a Krvavou puklinou pro myrkandit. Tabulka minima vychází z konfigurace ATS. Skutečná dostupnost se proměří v sestavě s těmito nalezišti, včetně času na zpracování a ztrát při výrobě.

U luku nebo kuše se porovnává útok a vlastnosti střeliva. Referenční zkouška porovná zbraně různých rychlostí včetně obouruční zbraně a dvojice zbraní. U střeliva měřit šarži, shodné zásahy a různá cílová zranění proti skutečným syenitovým šípům s 2k8 chladu.

U nástrojů znamená vyšší výdrž delší používání jedné pomůcky. Výtěžnost suroviny nadále vychází z těžební nebo výrobní mechaniky. Pro adamantin a myrkandit je zvolený atributový vrchol **+6 s ideálním kamenem**. Dva takové kusy už samy vyčerpají ověřený magický strop **+12 na atribut**. Zkouška proto zahrnuje celý inventář postavy a působení kouzel. Přímý bonus řemeslného kusu k jednotlivé dovednosti má ve stupni V strop +15.

Do rozšíření patří **31 typů zbraní, 8 zbrojí, 8 helem, 3 štíty, 9 nástrojů, 3 typy střeliva a šperky z matice**. Vedle matice se v sešitu rozepisuje obranný střih róby ve všech dvanácti kovech a obou kvalitách. Koželuh, zpracování dřeva, krejčí, brusič a alchymista poskytují související suroviny, polotovary a spotřební předměty. Tím vzniká společný řetězec bez potřeby stavět recept na ingotu u každého druhu práce. [Pokrytí vzácných kovů](pokryti-vzacnych-kovu.csv)

## Zkouška návrhu před zavedením

1. Připravit zlatý a rubicitový atributový prsten se všemi čtyřmi kombinacemi. Ověřit 1, 4 a 5 esencí v obou kovech, správný počet odebraných esencí při výrobě a součet dvou prstenů stejného typu.
2. Srovnat průzkumníka a plížící se postavu v celé výbavě. Vzít původní výrobky, nové vzory, helmu, luk a kouzla. U mága porovnat konkrétní kusy s Čarozpytem. Třídní sloty ověřit po nasazení, sejmutí a odpočinku, včetně paladinského brnění a maxima VIII u plných sesilatelů.
3. Vybavit syenitovou zbroj, helmu a štít a ověřit 0 až 3 díly, smíšené kvality i dva prsteny. Porovnat róbu s korunkou stejného kovu před a po nasazení štítu. U stříbra změřit negativní energii, u mithrilu fyzické zásahy různě vylepšenou zbraní a u myrkanditu průnik kouzla i zranění po průniku. Spárovat měření se zkouškou výroby.
4. Pro další řady vycházet z matice, kde jsou vidět chybějící běžné protějšky a přesné kandidátní ResRefy. U vybavení uloženého u postav navrhnout cílenou obnovu u mistra. Zkouška převodu zahrnuje zachování jména, osazených kamenů, podporovaných individuálních úprav a opotřebení.

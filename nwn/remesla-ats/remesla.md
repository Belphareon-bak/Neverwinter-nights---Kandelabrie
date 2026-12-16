# Návrh řemesel K1

Základ je stávající řetězec ATS. Hráč postupuje od suroviny k výrobku a může si cíleně zvolit jeho využití. Nové hodnoty níže jsou určeny pro zkoušku na současných předlohách a jejich doplněních.

Pracovní čísla k potvrzení jsou v sešitu s porovnáním současné K1. Zlatnické listy uvádějí všech 14 kamenů a všechna pojmenovaná dovednostní provedení mají konkrétní vzory z dostupných receptů. [Řemesla ATS k potvrzení](<Kandelábrie I – Řemesla ATS k potvrzení.xlsx>)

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
| **Výroba střeliva** | 27 | Tři skupiny šarží jsou šípy, šipky a střely do praku. Použít stejný recept a velikost šarže odpovídajícího typu. Kov určuje doplňkové zranění. |
| **Zlatnictví** | 598 | Kámen určuje atribut nebo účel. Kov určuje jeho stupeň a druh ochrany. Dovednostní šperk má vlastní účel v názvu a popisu. |
| **Krejčovství** | 589 | Střih a zpracovaná látka nebo kůže určují vlastnosti. Zaměření oděvu určuje dovednost. Stávající stupně typu lehký, střední a velký tvoří přirozenou stupnici. |
| **Alchymie** | 90 | Léčivé sady, lektvary, jedy, bomby a alkohol mají vlastní stupnice dávky, počtu použití, účinnosti nebo trvání. Při zkoušce zlepšovat příslušnou vlastnost stejného přípravku. Léčivé sady se posuzují se skutečným výsledkem ověření Heal. |

Řemeslné nástroje tvoří vlastní skupinu receptů v kovařině. Pila a další pomůcky podporují dřevařské práce a polotovary. Místní ATS eviduje 11 řemeslných dovedností. Nástrojařství je zde výrobní skupina pro devět existujících kovových receptů.

Zlatý, rubicitový, verdicitový a syenitový dlouhý meč už mají v K1 společnou stupnici **vylepšení +2 a 1k4 živlu** v běžné kvalitě a **+3 a 1k8 živlu** ve výjimečné. Výjimečný kus přidává také 1k6 kritického zranění. Další typy zbraní lze porovnat stejným způsobem v obou kvalitách. U zbrojí se při stejném porovnání sleduje skutečné AC, záchrany a úbytek životů.

U alchymie jsou výchozím měřítkem léčitelské sady **+1 / +3 / +6 / +10**. Skript K1 přičítá jejich kvalitu k hodu na počet vyléčených životů a vyhodnocuje Heal. Lehká léčivá sada patří do dostupné výroby, vyšší použije svůj stávající recept. U lektvarů se stejným účelem porovnat sílu nebo trvání, u jedu úspěšnost vůči cílové záchraně a u bomb účinek jedné šarže na reprezentativního protivníka. Alchymistický bonus k vlastnosti se při zkoušce počítá se šperkem do stejného hráčského stropu.

## Zlatnictví

### Atribut a ochrana

| Kámen | Vlastnost | Kámen | Vlastnost |
| --- | --- | --- | --- |
| Malachit | STR | Ametyst | CHA |
| Lapis lazuli | DEX | Tyrkys | CON |
| Jadeit | INT | Opál | WIS |

Na standardním atributovém šperku dává obyčejný kámen bonus podle stupně kovu. Ideální kámen přidá **+1 k témuž atributu**. Kov určuje typ imunity prstenu a počet Esencí odolnosti její výši. Amulet má kovovou záchranu nebo specializované AC. Výjimečná práce přidává prstenu +1 ke kovové záchraně či specializovanému AC. U mědi přidává dosah světla. Výjimečný amulet přidává +1 ke své ochraně. Pojmenovaný dovednostní amulet může poskytovat přímý bonus ke konkrétní dovednosti. [Materiálové profily](kovy-a-sety.md#materiálové-profily)

Zlatník nabízí jeden druh **Esence odolnosti**. K ingotům, kameni a formě přidá hráč **jednu až pět esencí** v jediném výrobním pokusu. Zvolený počet určí spotřebu podle pravidel ATS a ochranu na hotovém kusu. Při výrobě série se stejný počet použije na každý pokus. Vyšší imunita stojí více esencí. Do ceny výrobku se promítá také samotný kov a ostatní vstupy.

| Esencí na prsten | Imunita podle typu kovu |
| ---: | ---: |
| 1 | 2 % |
| 2 | 4 % |
| 3 | 6 % |
| 4 | 8 % |
| 5 | 10 % |

| Varianta ametystového prstenu při čtyřech esencích | Zlato II | Rubicit III |
| --- | --- | --- |
| Běžný | CHA +2, imunita 8 % vůči elektřině | CHA +3, imunita 8 % vůči ohni |
| Výjimečný | CHA +2, imunita 8 % a záchrany +1 proti elektřině | CHA +3, imunita 8 % a záchrany +1 proti ohni |
| Ideální běžný | CHA +3, imunita 8 % vůči elektřině | CHA +4, imunita 8 % vůči ohni |
| Ideální výjimečný | CHA +3, imunita 8 % a záchrany +1 proti elektřině | CHA +4, imunita 8 % a záchrany +1 proti ohni |

Ideální zlato a obyčejný rubicit se potkají u CHA +3. K odlišení slouží kovová ochrana a odpovídající výstroj pro další činnosti. **Spot v hlavní nabídce patří průzkumnému plášti.** Stávající zlatý ametyst se Spotem je součástí srovnávací sestavy při rozhodování o převodu starších řad.

### Účelové kameny

| Kámen | Pracovní doporučení pro hlavní řadu | Posun ideálního brusu |
| --- | --- | --- |
| **Onyx** | Obrana podle slotu. Prsten používá AC z odklonění a amulet přirozené AC. Základ před zkouškou je +1 ve stupni I, +2 ve II a +3 od III. | +1 ke stejnému typu AC. Porovnat skutečný účinek s Kůrou a dalším prstenem. |
| **Perla** | Prsten má slabší léčivé kouzlo. Perlový amulet je hlavní šperk pro léčení a Heal. U pásma III začít dovedností **+4 / +4 / +4 / +6** podle syenitu. | Silnější seslání téhož kouzla. U III je v K1 sesilatelská úroveň 7 / 7 / 12 / 12 a počet použití 1 / 3 / 3 / 5. |
| **Safír** | Magie zvoleného povolání. Jeden slot v každém kruhu od prvního do stupně kovu. | Soustředění +1. Kovový účinek závisí na slotu a kvalitě šperku. |

Z běžné nabídky hráč vybere prsten nebo amulet, kov a brus. Před spotřebou vstupů zvolí **barda, klerika, druida, paladina, hraničáře, zaklínače nebo čaroděje**. Počet slotů roste od jednoho po pět.

| Stupeň kovu | Kruhy bonusových slotů |
| --- | --- |
| I | I |
| II | I, II |
| III | I, II, III |
| IV | I, II, III, IV |
| V | I, II, III, IV, V. Paladin a hraničář dostanou I, II, III a dva sloty IV. kruhu. |

Paladin a hraničář mají v `cls_spgn_pal.2da` a `cls_spgn_rang.2da` nejvýše IV. kruh. Druhý slot IV. kruhu u stupně V je schválený. Herní zkouška ověří oba sloty IV. kruhu z jednoho šperku, kombinaci prstenů a amuletu, odpočinek, sejmutí i vícetřídní postavu. Stříbrný safír má i zvláštní řadu s obranným účelem a schopností `Extra Turning`.

Dnešní výběr předlohy čte deset znaků identifikátoru receptu, příponu kvality a kód kamene nebo materiálu. Volba povolání proto potřebuje vlastní určení výsledku. Sedm samostatných receptů pro každý z deseti odstupňovaných kovů a dva brusy by dalo 140 receptů pro prsteny a 140 pro amulety. Každá dnešní kategorie používá čísla 00–99. Imunitu prstenu přidá ATS na vyrobený kus podle kovu a skutečně použitých esencí. U safírového prstenu se před výrobou stanoví počet esencí i povolání. Podklady jsou `ats_inc_menu_cr.nss:71–112` a `ats_inc_recipe_f.nss:47–81`.

Matice pokrývá všechny tři vzácné kovy, 2 druhy šperku, 14 kamenů, 2 brusy a 2 kvality. To je **336 kombinací**, z nichž 216 tvoří šest atributových a tři účelové kameny. **24** z kombinací patří safíru. Při realizaci samostatnou šablonou pro každé povolání odpovídají **168 výstupům** a celkem **480 šperkovým výstupům** u těchto tří kovů. Tabulka CSV eviduje výchozí ResRefy K1 kompatibilní s dnešními recepty. Rozšíření o třídní varianty vyžaduje samostatně rozpoznatelnou volbu povolání.

### Rozšířené kameny

Tyto kameny tvoří konkrétní alternativy k hlavním atributovým řadám. Silnější obranné vlastnosti nebo kouzla se porovnávají s analogickým šperkem stejného kovu. Výchozí účel je návrh pro K1.

| Kámen | Účel |
| --- | --- |
| **Smaragd** | Atributový šperk s DEX pro vybranou průzkumnou řadu. Zvažuje se malý doplněk k Reflexům ve specializovaném amuletu. Lapis je běžná atributová řada. |
| **Rubín** | Bodová odolnost proti ohni. Pracovní limit s kompletním rubicitovým setem je 5 bodů. Výši bez kompletu určuje stupeň kovu a brus. |
| **Ohnivý opál** | Elemental Shield má úroveň sesilatele 7 / 7 / 7 / 12 / 12 a 1 / 2 / 3 / 3 / 4 použití za odpočinek ve stupních I–V. Ideální brus přidá jedno použití. |
| **Diamant** | Bodová odolnost proti chladu. Pracovní limit s kompletním syenitovým setem je 5 bodů. Výši bez kompletu určuje stupeň kovu a brus. |
| **Černý safír** | Death Armor má úroveň sesilatele 3 a 1 / 2 / 3 / 4 / 5 použití za odpočinek ve stupních I–V. Ideální brus přidá jedno použití. Šperk používají postavy zlého přesvědčení. |

V účinné tabulce `iprp_spells.2da` má Death Armor jedinou předlohu na úrovni sesilatele 3 na řádku 457. `iprp_chargecost.2da` nabízí 1 až 5 použití. Ideální V má šest použití na šperk s počítadlem, které se obnoví odpočinkem a sleduje konkrétní kus při výměně výstroje nebo přihlášení.

Měděné prsteny jsou přístupná světelná nebo dovednostní výroba. Bronz přidává jednodušší dovednostní šperky a ve vybrané atributové řadě první bod atributu z ideálního kamene. U světelného prstenu lze výjimečnost vyjádřit například o 5 m delším dosahem.

## Krejčovství a běžné dovednostní řady

Výrobek získá název podle použití. Bílá látka ve stávající řadě plášťů může prostřednictvím receptu vybrat **plášť Všímavosti**. Střih a velikost vstupů určí příslušný stupeň. U výstupu, který má jen běžnou šablonu, tvoří růst existující rozdíl lehký, střední a velký.

Pojmenované dovednostní střihy mají jednu stupnici **+5 / +10 / +15**. Součet přímých vlastností celé výbavy se pro každou dovednost omezí na **+45** před bardovou písní a jinými dočasnými účinky. [Krejčovská stupnice a součty výbavy](dovednosti.md#součet-výbavy-a-písně)

| Pilotní výrobek | Účel | Východisko z K1 |
| --- | --- | --- |
| Bílý průzkumný plášť | Všímavost vůči tvorům | K1 dává Spot, Listen i Search **+6 / +9 / +13**. Plášť Všímavosti má hlavní bonus Spot **+5 / +10 / +15**. |
| Tmavě modrý opasek průzkumníka | Hledání pastí a průchodů | K1 dává Search, Spot i Listen **+5 / +10 / +15**. Opasek průzkumníka má hlavní bonus Search. |
| Tiché boty | Tichý pohyb | Modré boty mají v K1 Move Silently **+5 / +12 / +20** a stejně vysoký Hide. Návrhový hlavní bonus je Move Silently **+5 / +10 / +15**. Zkoušet s maskovacím pláštěm a započítat postihy větších bot. |
| Rukavice zámečníka nebo na odstraňování pastí | Práce se zámky nebo pastmi | Černé rukavice mají v K1 Open Lock i Disable Trap **+6 / +10 / +15**. Pojmenovaný střih má **+5 / +10 / +15** k hlavní dovednosti. |

Každý nový dovednostní vzor vychází z [mapy dovedností](dovednosti.md). U třídních rouch například bardova róba poskytuje Perform a hraničářský oděv Animal Empathy. Třídu, vlastnosti a barvu popsat jako čitelnou součást výrobku.

## Kovářství a navazující střelivo

### Srovnání zbraní podle kovu

Přehled porovnává vlastnosti každé kvality v K1 s návrhem. Běžná a výjimečná kvalita mají v základní živelné řadě rubicitu, verdicitu a syenitu vylepšení +2/+3. Mithril navazuje +3/+4 a adamantin i myrkandit mají +4/+5. Kvalita zvyšuje kostku zranění a přídavek ke kritickému zásahu. Kov určuje typ zranění a případnou další vlastnost. [Úplný soupis v sešitu](<Kandelábrie I – Řemesla ATS k potvrzení.xlsx>)

| Ruční sekera | Vylepšení | Zranění navíc | Navíc na kritický zásah | Další účinek |
| --- | ---: | --- | --- | --- |
| Syenit, výjimečná v K1 | +3 | 1k8 chladu | 1k6 |  |
| Mithril, běžná | +3 | 1k8 sečného | 1k8 | 60 % hmotnosti |
| Mithril, výjimečná | +4 | 1k10 sečného | 1k10 | 60 % hmotnosti |
| Adamantin, běžná / výjimečná | +4/+5 | 1k8/1k10 zvuku | 1k8/1k10 |  |
| Myrkandit, běžná / výjimečná | +4/+5 | 1k8/1k10 magie | 1k8/1k10 | Vůle +1 |

Základ ruční sekery je 1k6 a kritika 20/×3. U ostatních tvarů platí jejich vlastní základ. Při běžném zásahu bez dalších bonusů a odolností dává výjimečná syenitová i běžná mithrilová sekera průměrně 11 zranění, pokud se u mithrilu uplatní vylepšení i fyzická kostka. Běžný mithril má vyšší bonus na kritický zásah a 60 % hmotnosti. NWN započítává vylepšení i jako zranění základního typu a bonusy stejného typu se překrývají. Předloha mithrilu proto dostane přídavek pod jiným fyzickým typem. U ruční sekery se použije drtivý přídavek, který má hra při zásahu přepočítat na sečné zranění sekery. U zbraní se dvěma fyzickými typy použije předloha třetí fyzický typ. Ověřit kontrolním útokem v K1, včetně dvojitých a vrhacích zbraní. [Pravidla zranění v NWN](https://nwn.fandom.com/wiki/Damage_bonus) · [Dokumentace vlastnosti zranění](https://www.nwnlexicon.com/ItemPropertyDamageBonus)

Pracovní cíle úrovní postavy jsou 19/22 pro nové mithrilové a adamantinové zbraně a 20/23 pro myrkandit. Vrhací zbraně používají šarži 50 kusů podle typu. Mithrilová kosa má jeden recept `ats_c_w407` za 10 ingotů, jednu velkou a jednu malou dubovou násadu. Obě kvality se řídí obecnou stupnicí mithrilu. Běžná má vylepšení +3, výjimečná +4. Zbraň je dostupná všem přesvědčením.

### Příklady kovářských receptů

| Příklad | Suroviny na pokus | Minimum / triviální ATS | Návrh |
| --- | --- | ---: | --- |
| Výjimečný mithrilový dlouhý meč | 6 ingotů, malá dubová násada, ztvrzená malá černá kůže | 350 / 513 | Vylepšení +4, 1k10 sečného zranění, 1k10 na kritický zásah a 60 % hmotnosti |
| Výjimečná myrkanditová rytířská zbroj | 40 ingotů, 2 ztvrzené velké kůže | 415 / 620 | Základní AC 8, bonus AC +5, SR 32 a imunita 10 % vůči magickému zranění |
| Výjimečná myrkanditová róba | 2 velké žluté látky, 2 ingoty | 365 / 550 | Základní AC 0, bonus AC +5, SR 32 a imunita 10 % vůči magickému zranění |
| Myrkanditové šipky do kuše | 1 ingot, násada střeliva, letky | 345 / 545 | Šarže 99, 2k10 magického zranění |
| Myrkanditový krumpáč | 5 ingotů | 352 / 550 | Výdrž 155 bodů |

Róba s kovovým lemem má jeden navržený recept `ats_c_a009` na kovadlině, dostupný ve všech 12 kovech. Dvě velké žluté látky dodá krejčí. Dva ingoty určí kov výsledku a jeho příplatek ATS k základu 40/50 podle žlutých rouch. Róba má základní AC 0 a obsazuje trup. S korunkou stejného kovu a při volném slotu štítu dosáhne stejné imunity a setového SR jako úplný třídílný komplet. [Základní AC a materiálové ochrany](kovy-a-sety.md#základní-ac-a-bonus-kovu)

Kovářské prahy a spotřeba pocházejí z registrovaných receptů. Vzácné nástroje mají v návrhu vlastní nastavenou výdrž hotového kusu. Modul má pro tyto kovy obecné konstanty 200 / 250 / 300 bodů. Zlatnická hůl má vedle výdrže vlastní nabití. U střeliva se cílové zranění srovnává se syenitovým vzorem stejného typu. Střely do praku mají nižší kostku než šípy a šipky. [Zdroje a rozsah kovářského přehledu](README.md#kovářské-výrobky-v-sešitu)

## Vzácné kovy ve všech příslušných řadách

| Vstup nebo výrobek | Mithril | Adamantin | Myrkandit |
| --- | --- | --- | --- |
| Minimum těžby | 398 ATS | 428 ATS | 458 ATS |
| Minimum tavení | 310 ATS | 340 ATS | 370 ATS |
| Zbraň běžná / výjimečná | Vylepšení +3/+4, 1k8/1k10 fyzického zranění, 1k8/1k10 na kritiku a 60 % hmotnosti | Vylepšení +4/+5, 1k8/1k10 zvuku a 1k8/1k10 na kritiku | Vylepšení +4/+5, 1k8/1k10 magie, 1k8/1k10 na kritiku a Vůle +1 |
| Střelivo · šíp a šipka / prak | 2k8 bodného / 2k6 drtivého | 2k8 / 2k6 zvuku | 2k10 / 2k8 magie |
| Výdrž nástroje při výrobě · zlatý vzor má 135 bodů | 148 bodů | 148 bodů | 155 bodů |
| Atribut šperku obyčejný / ideální kámen | +4/+5 | +5/+6 | +5/+6 a kovová ochrana proti magickému zranění |

Jako zdroj materiálů návrh počítá s Bílou Žílou pro mithril, Černým kráterem pro adamantin a Krvavou puklinou pro myrkandit. Tabulka minima vychází z konfigurace ATS. Skutečná dostupnost se proměří v sestavě s těmito nalezišti, včetně času na zpracování a ztrát při výrobě.

U luku nebo kuše se porovnává útok a vlastnosti střeliva. Referenční zkouška porovná zbraně různých rychlostí včetně obouruční zbraně a dvojice zbraní. U střeliva měřit šarži, shodné zásahy a různá cílová zranění proti skutečným syenitovým šípům s 2k8 chladu.

U nástrojů znamená vyšší výdrž delší používání jedné pomůcky. Výtěžnost suroviny nadále vychází z těžební nebo výrobní mechaniky. Pro adamantin a myrkandit je zvolený atributový vrchol **+6 s ideálním kamenem**. Dva takové kusy už samy vyčerpají ověřený magický strop **+12 na atribut**. Zkouška proto zahrnuje celý inventář postavy a působení kouzel. Dovednostní myrkanditový amulet s bonusem +20 by byl samostatná zkouška zaměřeného výrobku a jeho sestavy.

Do rozšíření patří **31 typů zbraní, 8 zbrojí, 8 helem, 3 štíty, 9 nástrojů, 3 typy střeliva a šperky z matice**. Vedle matice se v sešitu rozepisuje obranný střih róby ve všech dvanácti kovech a obou kvalitách. Koželuh, zpracování dřeva, krejčí, brusič a alchymista poskytují související suroviny, polotovary a spotřební předměty. Tím vzniká společný řetězec bez potřeby stavět recept na ingotu u každého druhu práce. [Pokrytí vzácných kovů](pokryti-vzacnych-kovu.csv)

## Zkouška návrhu před zavedením

1. Připravit zlatý a rubicitový atributový prsten se všemi čtyřmi kombinacemi. Ověřit 1, 4 a 5 esencí v obou kovech, správný počet odebraných esencí při výrobě a součet dvou prstenů stejného typu.
2. Srovnat průzkumníka a plížící se postavu v celé výbavě. Vzít původní výrobky, nové vzory, helmu, luk a kouzla. Totéž udělat pro mága a dva výstupy s Čarozpytem. Porovnat výslednou dovednost, minimální úroveň hotového kusu a skutečný hod.
3. Vybavit syenitovou zbroj, helmu a štít a ověřit 0 až 3 díly, smíšené kvality i dva prsteny. Porovnat róbu s korunkou stejného kovu před a po nasazení štítu. U stříbra změřit negativní energii, u mithrilu fyzické zásahy různě vylepšenou zbraní a u myrkanditu průnik kouzla i zranění po průniku. Spárovat měření se zkouškou výroby.
4. Pro další řady vycházet z matice, kde jsou vidět chybějící běžné protějšky a přesné kandidátní ResRefy. U vybavení uloženého u postav navrhnout cílenou obnovu u mistra. Zkouška převodu zahrnuje zachování jména, osazených kamenů, podporovaných individuálních úprav a opotřebení.

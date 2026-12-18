# Suroviny a zásobování řemesel

Spotřebu v aktuálním návrhu s hodem o jeden ATS uvádí [plán všech 11 řemesel](vycvik-ats.md). Níže jsou doložené zdroje, jejich obnovy a srovnávací náklady z dřívější varianty výcviku.

Každý rozpočet rozlišuje tři množství. **Na pokus** je zásoba v inventáři před kliknutím. **Na jeden hotový kus** se počítají i neúspěchy. **Na jeden ATS** se bere v úvahu druhý, samostatný hod o zručnost. Velký žlutý plášť při 730 ATS stojí **6 látek na pokus, 7,10 látky na hotový plášť a 42,17 látky na bod**. [Suroviny po jednotlivých krocích všech 11 řemesel](pruchod-remesly.md#rozpis-cesty-po-řemeslech)

## Pomocná řemesla po třiceti ATS

| Řemeslo | Počet stupňů | Triviální hranice | Vstup do dalšího stupně |
| --- | ---: | --- | --- |
| Koželužství | 7 | 30, 60, 90, 120, 150, 180, **210** | Od 15, 45, 75, 105, 135, 165. Překryv je 15 bodů. |
| Broušení | 11 | Po 30 až do **330** | Od 15 a pak po 30. Překryv je 15 bodů. |
| Těžba | 9 v dnešních lokalitách plus 3 nové kovy | Běžné kovy do **270**, po připojení tří dolů **360** | Výcvik na další žíle se otevírá 10 ATS před koncem předchozího pásma. |
| Tavení | 12 kovů, jeden kov na stupeň | Běžné kovy do **270**, po připojení tří dolů **360** | Výcvik tavby dalšího kovu se otevírá 10 ATS před koncem předchozího pásma. |

**Srovnávací model s losem** počítá s přechodem deset bodů před trivialitou. Příklad koželuha má první pásmo 0–30, druhé 15–60 a třetí 45–90. Ve 20 ATS může přejít na druhé a v 50 na třetí. Následující recept lze začít zkoušet i dřív podle zásoby. U posledního stupně koželuha a brusiče je návrhové minimum 5 % na bod po úspěchu uvnitř pásma, aby závěr zbytečně nespotřeboval velké množství vstupů.

Čísla počítají stupeň podle **samostatné tréninkové role**, jednotlivé barvy kůží a později i vzácné výbrusy mohou obsadit stejný stupeň. Výroba střeliva patří mezi sedm hlavních oborů podle `ats_const_skill.nss:31–47`. Snížení pomocného stropu se má projevit i názvem dosažené odbornosti. Při nasazení u starších postav je vhodné zachovat záznam získané zručnosti a pro výpočet použít nejvýš nový strop.

Tavení ovlivňuje šanci na výjimečnou zbroj i zbraň. Současný skript pro hod o kvalitu násobí jeho hodnotu dvěma. Po změně stropu by **360 ATS odpovídalo staré kvalitativní hodnotě 500**, tedy po násobku 1 000. Přepočet patří do hodu o kvalitu, nikoli do cen či prahů receptů. V pilotu ověřit stejný úspěch výjimečné kvality při dosaženém maximu a srovnat tři hodnoty během růstu. Podklad je `ats_inc_skill.nss:185–201` a `ats_inc_cr_begin.nss:243–259`.

### Koželužství do 210 ATS

| Recept | Minimum–triviální ATS | Cesta ATS od–do | Vstupy na pokus | Ø vstupů na bod v úseku | Ø spotřeby v úseku |
| --- | ---: | ---: | --- | --- | --- |
| Zpracovaná Malá Kožešina | 0–30 | 5–20 | 1× Kožešina z Jezevce · 1× Sůl · 1× Dubová Kůra | 3,50× Kožešina z Jezevce · 2,50× Sůl · 3,50× Dubová Kůra | 52× Kožešina z Jezevce · 38× Sůl · 52× Dubová Kůra |
| Vydělaná Malá Kůže | 15–60 | 20–50 | 1× Zpracovaná Malá Kožešina · 1× Sůl · 1× Kyselina | 3,74× Zpracovaná Malá Kožešina · 2,73× Sůl · 3,74× Kyselina | 112× Zpracovaná Malá Kožešina · 82× Sůl · 112× Kyselina |
| Ztvrzená Malá Kůže | 45–90 | 50–80 | 1× Vydělaná Malá Kůže · 1× Včelí Vosk · 1× Olej na Kůže | 3,74× Vydělaná Malá Kůže · 2,73× Včelí Vosk · 2,73× Olej na Kůže | 112× Vydělaná Malá Kůže · 82× Včelí Vosk · 82× Olej na Kůže |
| Vydělaná Střední Kůže | 75–120 | 80–110 | 1× Zpracovaná Střední Kožešina · 2× Sůl · 1× Kyselina | 3,74× Zpracovaná Střední Kožešina · 5,46× Sůl · 3,74× Kyselina | 112× Zpracovaná Střední Kožešina · 164× Sůl · 112× Kyselina |
| Ztvrzená Střední Kůže | 105–150 | 110–140 | 1× Vydělaná Střední Kůže · 1× Včelí Vosk · 1× Olej na Kůže | 3,74× Vydělaná Střední Kůže · 2,73× Včelí Vosk · 2,73× Olej na Kůže | 112× Vydělaná Střední Kůže · 82× Včelí Vosk · 82× Olej na Kůže |
| Vydělaná Velká Kůže | 135–180 | 140–170 | 1× Zpracovaná Velká Kožešina · 2× Sůl · 2× Kyselina | 3,74× Zpracovaná Velká Kožešina · 5,46× Sůl · 7,47× Kyselina | 112× Zpracovaná Velká Kožešina · 164× Sůl · 224× Kyselina |
| Ztvrzená Velká Kůže | 165–210 | 170–210 | 1× Vydělaná Velká Kůže · 1× Včelí Vosk · 1× Olej na Kůže | 5,55× Vydělaná Velká Kůže · 4,69× Včelí Vosk · 4,69× Olej na Kůže | 222× Vydělaná Velká Kůže · 188× Včelí Vosk · 188× Olej na Kůže |

**Celý koželužský postup** vyžaduje průměrně 835 pokusů, 435 výstupů, 352 vosků, 352 olejů, 448 kyselin a 447 solí. Stejná trasa s dnešní spotřebou při tvrzení vyžaduje **809 vosků a 446 olejů**. Proto má běžné tvrzení u každé velikosti po jednom vosku a oleji na pokus, oba s 50% ztrátou při nezdaru.

V K1 je **8 úlů**. Jeden dá 2–5 pláství s obnovou za 30 minut. Při 1 plástvi na vosk je součet kapacit všech úlů přibližně **56 vosků za hodinu** a popsaná cesta odpovídá nejméně **6,3 hodinám takového přísunu**. Kyselina stojí jednu síru a flakon, olej jednu třezalku a flakon. Úspěšný výstup z rané fáze lze hned použít v další. Množství kožešin z lovu vychází z druhu a tagu konkrétního zvířete. Počet zabití proto závisí na zvolené trase a velikosti potřebné kožešiny.

Podklady jsou `ats_ul_open.nss:12–19`, `ats_recipes_alch.nss:68–85`, `ats_sira_atk.nss:10–36` a `ats_inc_skill_lc.nss:49–61`. Rozpis ukazuje meziprodukty jako vstupy do dílny, takže se po vlastní výrobě mají proti výstupům započítat jen jednou.

### Broušení do 330 ATS

| Kámen | Minimum–triviální ATS | Cesta ATS od–do | Surových na pokus | Surových na bod v úseku | Surových za úsek |
| --- | ---: | ---: | ---: | ---: | ---: |
| Malachit | 0–30 | 5–20 | 1 | 3,89 | 58 |
| Ametyst | 15–60 | 20–50 | 1 | 4,15 | 124 |
| Lapis Lazuli | 45–90 | 50–80 | 1 | 4,15 | 124 |
| Tyrkys | 75–120 | 80–110 | 1 | 4,15 | 124 |
| Jade | 105–150 | 110–140 | 1 | 4,15 | 124 |
| Opál | 135–180 | 140–170 | 1 | 4,15 | 124 |
| Onyx | 165–210 | 170–200 | 1 | 4,15 | 124 |
| Perla | 195–240 | 200–230 | 1 | 4,15 | 124 |
| Safír | 225–270 | 230–260 | 1 | 4,15 | 124 |
| Černý Safír | 255–300 | 260–290 | 1 | 4,15 | 124 |
| Ohnivý Opál | 285–330 | 290–330 | 1 | 5,89 | 236 |

Celkem je to asi **1 414 surových kamenů**. Poslední pásmo 290–330 samo vyžaduje zhruba **236 ohnivých opálů** z pouhých dvou běžných těžebních bodů se smíšenou horninou. Proto navrhuji do stejného tréninkového pásma přidat přesný výbrus běžného opálu se spotřebou jednoho surového opálu. Výstupem předlohy je broušený opál příslušného druhu. V Černém kráteru a Krvavé puklině se dají přidat ke sběru i vzácnější kameny, jejich předpokládanou kapacitu ukazuje další tabulka.

Perly mají **pět mušlí a jednu bednu**. Mušle dá v průměru 4,5 perly za 30 minut. Bedna posílá 5k10 + 5 perel jedním vytvořením s limitem zásobníku 10. Celé doložené kolo odpovídá přibližně **32,5 perly**, tedy až 65 za hodinu bez cest. Úsek potřebuje asi 124 perel. [Limit počtu vytvořených kusů v NWScriptu](https://nwnlexicon.com/CreateItemOnObject)

## Těžba a tavení podle velikosti ložisek

Přibližná **kapacita jedné obnovy** znamená součet výstupů z celého soupisu bodů. Započtena je velikost shluku, váha materiálu, životnost horniny a 99% úspěch zkušeného těžaře. Je to očekávaná hodnota při úplném vytěžení všech zdrojů, dostupných oblastech a nově zrozené hornině. Začínající horník a jednotlivý těžební okruh dostanou méně.

| Kov | Body pro kov | Obnova po vytěžení | Ø rud ze všech bodů za obnovu | Konec stupně ATS | Ø rud pro pilotní výcvik na velkém plameni | Ø rud v dřívějším scénáři |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| Měď | 12 | 5–10 min | 253 | 30 | 109,6 | 92 · 6,15 na bod |
| Bronz | 14 | 5–10 min | 348 | 60 | 132,4 | 172 · 5,72 na bod |
| Železo | 32 | 5–10 min | 614 | 90 | 132,4 | 172 · 5,72 na bod |
| Stříbro | 37 | 5–10 min | 544 | 120 | 132,4 | 172 · 5,72 na bod |
| Zlato | 18 | 5–10 min | 371 | 150 | 132,4 | 172 · 5,72 na bod |
| Magnetit | 5 | 5–10 min | 139 | 180 | 132,4 | 172 · 5,72 na bod |
| Verdicit | 4 | 5–10 min | 317 | 210 | 132,4 | 172 · 5,72 na bod |
| Rubicit | 2 | 5–10 min | 59 | 240 | 132,4 | 172 · 5,72 na bod |
| Syenit | 3 | 5–10 min | 89 | 270 | 132,4 | 172 · 5,72 na bod |
| Mithril | 21 | 8–12 min | 61 | 300 | 132,4 | 172 · 5,72 na bod |
| Adamantin | 18 | 12–18 min | 46 | 330 | 132,4 | 172 · 5,72 na bod |
| Myrkandit | 21 | 18–25 min | 37 | 360 | 132,4 | 279 · 6,97 na bod |

Rozšíření dolů má podle podkladů při horní šanci 99 % kapacitu řádově **61 mithrilových, 46 adamantinových a 37 myrkanditových rud na celou obnovu**. Pilotní výcvik tavby potřebuje od každého z těchto kovů průměrně **132,4 ks rudy**. U myrkanditu to odpovídá 3,5 úplné obnovy při horní šanci. S výstupem z výcviku vlastní těžby Ø 101,5 myrkanditové rudy zbývá v průměru doplnit 30,9 kusu. Závěr trasy počítá s připojením všech tří dolů.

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

V dřívějším srovnávacím scénáři s přechody o deset ATS dřív potřebuje tavič průměrně **2 087 rud** a do 360 ATS vytvoří přibližně **4 161 ingotů**. Samotná hornická cesta do téhož ATS dá asi 1 178 rud. Proto z jednoho průchodu horníka přibližně 900 rud v úhrnu chybí a při nákupu se musí srovnat také druh rudy. Zkušený tavič s malým plamenem získá z triviální rudy průměrně `0,9405 × 4 = 3,762` ingotu. Například 6 559 železných ingotů v cestě zbrojíře do 800 znamená asi **1 744 železných rud** při tomto výnosu.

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

Celá dnešní cesta do 735 v modelu střídá výrobky a spotřebuje přibližně **1 300 žlutých látek všech velikostí**, asi **1 441 petrklíčů**. Naproti tomu alternativní cesta s mistrovskou podšívkou používá kolem **2 008 bílých látek**. Bílých zdrojů jsou čtyři a bez dalších změn může sám tento objem zabrat asi **18,5 hodiny obnovy**. Pouhé převedení šití na bílou tedy část zásobovacího problému přesune.

| Úprava pro pilot | Dopad na posledních pět ATS 730–735 | Dopad na výrobu |
| --- | --- | --- |
| **Podšívka jako učební výrobek** | Při 730 je jeden bod přibližně za 1,22 ztvrzené střední kůže. V průchodu 715–800 je všech 85 bodů za asi 361 kůží. | Jeden ztvrzený polotovar v receptu 700–800. Výstroj se může dále šít v běžných i vzácných barvách. |
| **Dvě dávky barvy z jednoho květu** | Z 481 na přibližně 241 petrklíčů. Počet potřebných kůží a látek odpovídá dnešnímu střihu. | První změna u žluté a bílé, kde je vidět náklad. Stejnou výtěžnost lze po zkoušce rozšířit i na málo osazené barvy. |
| **Doplnit dvě místa růstu petrklíče** | Se čtyřmi rostlinami až 120 květů za hodinu. S dvojitou barvou vychází konec 730–735 na přibližně 2 hodiny obnovy. | Jako kandidáti slouží Vykácené údolí a Pramenné terasy. Výběr oznámit krejčímu ukazatelem v dialogu nebo názvem receptu. |

Pro první zkoušku stačí **podšívka a dvojitá dávka barvy**. Vypočtený čas je ekvivalent obnovy. První plná obsádka ušetří jeden cyklus, přesuny a samotný sběr přidají čas. Potom z obchůzky vyjde, zda potřebuje další rostliny také žlutá nebo bílá. Při naučeném mistrovství se náklady na dokončený žlutý plášť mají posuzovat zvlášť od tréninku na poslední bod.

## Alchymie a byliny

| Surovina | Míst v K1 | Kusů při otevření | Obnova | Součet kapacity bez přesunů | Ø spotřeby v příslušné trase |
| --- | ---: | ---: | ---: | ---: | --- |
| Jitrocel | 112 | 2–7 | 15 min | 2 016 / h | 4 645 · 2,3 h · pilot |
| Kopřiva | 50 | 2–5 | 15 min | 700 / h | 1 773 · 2,5 h · pilot |
| Meduňka | 37 | 3–8 | 15 min | 814 / h | 1 896 · 2,3 h · pilot |
| Heřmánek | 34 | 2–5 | 20 min | 357 / h | 2 522 · 7,1 h · pilot |
| Třezalka | 18 | 5–8 | 30 min | 234 / h | 1 303 · 5,6 h · pilot |
| Meskalito | 9 | 2–7 | 30 min | 81 / h | 2 039 · 25,2 h · K1 |
| Konopí | 10 | 2–7 | 60 min | 45 / h | 1 900 · 42,2 h · K1 |

Výnos vychází z `ats_byl_01/02/03/06/12/13/15.nss` a osazení v GIT. Jde o součet celé mapy. Při jednom hráči se do skutečné obchůzky promítnou vzdálenosti, opětovné vstupy, soupeření a dostupnost oblastí. Pro závěr je proto vhodnější běžná várka a pro nové byliny výrobek s dobře viditelným efektem.

## Dřevo pro lukaře

Osazené kácené stromy dají podle `ats_tree_atk.nss` 15 větví a obnovují se po 20 minutách podle přiřazeného `ats_flwr_dies.nss`. Dlouhé větve dávají **čtyři javory a tři akáty**, tedy při okamžitém sběru až 180 a 135 větví za hodinu. Trasa k 800 spotřebuje kolem **1 349 dlouhých javorových a 885 dlouhých akátových větví**. To znamená přibližně 7,5 a 6,6 hodiny takto zajištěné obnovy. Původní postup přes 931 dlouhých bukových větví stojí na předpokládané dodávce. Pro větší objem výroby je hlavním nákladem zásoba dřeva a provazu, kterou lze plánovat společně s obchůzkou nebo ji nakupovat.

Pro první vyhodnocení stačí zdokumentovat jeden skutečný cyklus v každé zvolené oblasti a porovnat tři čísla: reálný výnos okruhu, suroviny na deset nových ATS a podíl použitelných výrobků. Tato trojice umožní ladit praktickou obtížnost. [Konkrétní rozpis všech řemesel](pruchod-remesly.md#rozpis-cesty-po-řemeslech)

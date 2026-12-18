# Postup v ATS a návrh úprav alchymie

[Doporučený plán výcviku](vycvik-ats.md) uvádí všechny recepty a konkrétní přechody až ke stropu. Níže jsou podklady k dosavadnímu výrobnímu hodu a návrhu alchymie.

U všech 11 řemesel je důležité rozlišit **vstup do receptu, získávání řemeslných bodů a sílu výrobku**. Krejčovství se dnes dá z receptů rozvíjet do 735 ATS. U alchymie končí dohledané recepty na 571 ATS. Hlavní výrobní řemesla dál míří k 800 ATS. Pomocná mají cíle podle počtu dostupných stupňů, koželužství 210 a broušení 330. U výpočtu postupu rozhodují i počty zdrojů a jejich obnova. [Spotřeba a kapacita surovin](suroviny-a-zasobovani.md)

Stav K1 pochází z instalovaného `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`, jeho 20 HAKů a instalačních tabulek NWN:EE. Kontrola spojila registrované recepty s 1 697 běžnými výstupy a prošla těžební body ve 322 oblastech. Navržené prahy, změny účinků a náklady jsou podklad pro herní zkoušku.

## Jak ATS přidává řemeslné body

1. Recept má vstupní hodnotu **M** a triviální hranici **T**. U receptů podle materiálu se k oběma přičte příslušný materiálový příplatek. Hráč si může zvolit recept od M. Dosažením T končí u běžné výroby šance na bod z tohoto receptu.
2. Šance uspět roste mezi M a T. Skript vypočte cílovou hodnotu hodu z `100 × (T − dovednost) / (T − M + 1)` a na hod d100 přidá modifikátor vlastnosti řemesla. U krejčího je to Obratnost, u alchymisty Moudrost. U obou proběhne i samostatná 5% šance na selhání.
3. Na úspěšný pokus navazuje vlastní hod o bod. Výchozí šanci tvoří cílová hodnota výrobního hodu plus modifikátor Inteligence a úprava oboru. U krejčovství a alchymie je úprava −10 %. Při neúspěchu pod T je šance na bod 10 %. Blízko T proto může být výroba levná na úspěch a současně drahá na jeden bod.
4. Každý vstup má vlastní ztrátu při neúspěchu. Například všech šest látek velkého pláště má ztrátu 100 %. Alchymistické byliny mají ve stávajících receptech také 100 %, flakony a většina pevných přísad 0 %. Na úspěch se spotřebuje celý recept. [Převod hodu na celé číslo v NWScriptu](https://nwnlexicon.com/FloatToInt)

Podklady jsou `ats_inc_cr_begin.nss:177–289`, `ats_inc_menu_cr.nss:22–58`, `ats_config.nss:41–72` a `ats_inc_cr_comp.nss:134–196,250–263`. Těžba a tavení mají vlastní hody. Při tavení může výjimečně vzniknout bod i při neúspěchu nad triviální hranicí. Stabilní postup posuzuji podle úspěšného tavení.

### Současný craft pro všech 11 řemesel

[Průchod všech 11 řemesel](pruchod-remesly.md) srovnává cestu od vyučení k dosažitelné hranici K1 a k profesnímu stropu po doplnění receptů. Vychází z auditu 1 697 výrobních variant a 63 variant těžby, sběru síry a tavení. Níže jsou příklady šance a spotřeby na jeden bod pro jednotlivá řemesla.

Referenční výrobce má **Inteligenci 10**, u zlatnictví **18**, protože tam ovlivňuje úspěch i učení. Výrobce výstroje má Sílu 18, krejčí, výrobce luků a střeliva Obratnost 18 a alchymista Moudrost 18. Horník má Sílu 17. Koželuhovi a brusiči základní hod výrobní vlastnost nezvyšuje. U těžby a tavení počítám přímo jejich hod `d100 / 2` a u tavení bonus konkrétního plamene. [Hod d100 v NWScriptu](https://nwnlexicon.com/D100)

**Průměr spotřeby na bod** je očekávaná hrubá spotřeba každého vstupu do zisku dalšího bodu při uvedené zručnosti. Započítává celý recept po úspěchu a ztrátu každé položky podle její vlastní pravděpodobnosti při nezdaru. Případné využitelné zbytky se do spotřeby neodečítají. U těžby sloupec uvádí opotřebení krumpáče. Pomlčka označuje stav, kdy pokus nemůže přidělit bod.

| Recept | Zručnost | Úspěch | Bod z jednoho pokusu | Průměr pokusů na bod | Průměr spotřeby na bod |
| --- | ---: | ---: | ---: | ---: | --- |
| Těžba · měděná ruda | 25 | 55,00 % | 19,35 % | 5,17 | 5,17 bodu výdrže krumpáče |
| Těžba · syenit | 380 | 65,00 % | 18,45 % | 5,42 | 5,42 bodu výdrže krumpáče |
| Těžba · sběr síry | 10 | 100,00 % | 0,00 % | — | — |
| Tavení · železo, velký plamen | 95 | 65,55 % | 21,14 % | 4,73 | 4,73 železné rudy |
| Tavení · syenit, velký plamen | 305 | 65,55 % | 21,14 % | 4,73 | 4,73 syenitové rudy |
| Tavení · syenit na triviální hranici, velký plamen | 330 | 94,05 % | 0,60 % | 168,07 | 168,07 syenitové rudy |
| Zbrojíř · měděné cvočky | 6 | 56,05 % | 27,94 % | 3,58 | 3,58 měděného ingotu |
| Zbrojíř · syenitová rytířská zbroj | 454 | 53,20 % | 28,62 % | 3,49 | 107,06 syenitového ingotu, 4,04 velké ztvrzené kůže |
| Zbrojní kovář · měděná dýka | 7 | 52,25 % | 28,29 % | 3,54 | 5,38 měděného ingotu, 1,85 malé dubové násady |
| Zbrojní kovář · syenitová katana | 434 | 53,20 % | 28,62 % | 3,49 | 16,06 syenitového ingotu, 1,86 malé dubové násady, 1,86 malé černé ztvrzené kůže |
| Koželuh · zpracování jezevčí kožešiny | 10 | 54,00 % | 29,98 % | 3,34 | 3,34 kožešiny, 2,57 soli, 3,34 dubové kůry |
| Koželuh · velká ztvrzená bílá kůže | 150 | 52,00 % | 30,28 % | 3,30 | 3,30 vydělané bílé kůže, 7,53 vosku, 6,61 oleje |
| Brusič · malachit | 12 | 48,45 % | 26,96 % | 3,71 | 3,71 surového malachitu |
| Brusič · ohnivý opál | 202 | 48,45 % | 26,96 % | 3,71 | 3,71 surového ohnivého opálu |
| Zlatník · měděný prsten s malachitem | 5 | 57,00 % | 27,10 % | 3,69 | 5,00 měděného ingotu, 3,29 malachitu, 3,69 formy |
| Zlatník · zlatý prsten s lapisem lazuli | 95 | 54,15 % | 27,33 % | 3,66 | 5,64 zlatého ingotu, 3,24 lapisu, 3,66 formy |
| Lukař · dubové prkno na štít | 5 | 57,00 % | 27,67 % | 3,61 | 3,61 krátké dubové větve |
| Lukař · vyřezávaný bukovohedvábný dlouhý luk | 575 | 53,20 % | 28,62 % | 3,49 | 6,17 dlouhé bukové větve, 3,49 hedvábného provazu, 2,27 měděného hoblíku |
| Výroba střeliva · měděné střely do praku | 12 | 52,25 % | 28,29 % | 3,54 | 2,69 měděného ingotu |
| Výroba střeliva · syenitové šípy | 401 | 52,25 % | 28,29 % | 3,54 | 2,69 syenitového ingotu, 3,54 proutí, 3,54 pírka |
| Krejčí · velký tmavě modrý opasek | 500 | 71,25 % | 22,11 % | 4,52 | 13,57 střední látky |
| Krejčí · velký žlutý plášť | 730 | 84,55 % | 14,23 % | 7,03 | 42,17 velké žluté látky |
| Krejčí · velký žlutý plášť na triviální hranici | 735 | 95,00 % | 0,00 % | — | — |
| Alchymista · léčitelská výbava +1 | 25 | 54,15 % | 28,41 % | 3,52 | 35,20 jitrocele, 1,91 obinadla |
| Alchymista · lektvar Útočiště | 561 | 52,25 % | 28,29 % | 3,54 | 28,28 konopí, 1,85 flakonu, 3,69 netopýřího křídla, 1,85 muchomůrky |

Tavení syenitu při 330 ATS přidá bod pouze přes větev neúspěchu. Pravděpodobnost před zaokrouhlením je 0,595 %. Výpočet tak dává přibližně 168 rud na jeden bod. U výroby, kde je další bod dostupný, se průměr pokusů počítá jako převrácená hodnota šance na bod. Podklady pro speciální hody jsou `ats_inc_skill_mn.nss:99–138`, `ats_mrock_atk.nss:36–57`, `ats_sira_atk.nss:10–39` a `ats_forge_smelt.nss:48–84,136–145,164–177`.

### Co znamená širší rozpětí v praxi

Při Obratnosti 18 a Inteligenci 10 vychází tento přepočet. Počet pokusů a látek je průměr na **jeden bod při uvedené zručnosti**, pokud se vždy používá tentýž recept se ztrátou všech šesti látek při neúspěchu.

| Recept | Zručnost | Úspěch | Bod z jednoho pokusu | Průměr pokusů na bod | Průměr látek na bod |
| --- | ---: | ---: | ---: | ---: | ---: |
| Žlutý velký plášť, 706–735 | 730 | 84,55 % | 14,23 % | 7,03 | 42,17 |
| Mithrilový pilot, 706–785 | 730 | 35,15 % | 28,28 % | 3,54 | 21,22 |
| Žlutý velký plášť, 706–735 | 735 | 95 % | 0 % | — | — |
| Mithrilový pilot, 706–785 | 735 | 40,85 % | 28,79 % | 3,47 | 20,84 |
| Mithrilový pilot, 706–785 | 760 | 70,30 % | 22,65 % | 4,41 | 26,49 |
| Mithrilový pilot, 706–785 | 780 | 94,05 % | 6,24 % | 16,03 | 96,18 |
| Navazující střih, 750–800 | 799 | 95 % | 1,45 % | 68,97 | 413,79 |

Mithril otevře dalších 50 bodů při stejném minimu jako žlutá. Poslední body je vhodné získávat i výrobou levného užitečného polotovaru. Jako první bych zkusil u **vybraných mistrovských učebních receptů** spodní hranici 5 % na bod po úspěchu uvnitř jejich pásma. Při 95 % úspěšnosti a 10% šanci na bod z neúspěchu vychází poslední bod přibližně na **19 pokusů**. Praktický test má měřit celkovou spotřebu, dostupnost vstupů a herní čas na deset bodů. Výrobky z málo dostupných surovin mají hlavně odměňovat dosažené mistrovství.

Výrobní větev dnes zvyšuje dovednost přímým zápisem v `Direct_RaiseCraftSkill`. Při zavedení mistrovských receptů patří kontrola profesního stropu přímo k přidělení bodu. Tréninkové pásmo a případná minimální šance na bod platí do dosažení stropu oboru.

## Pokrytí 11 řemesel

Dosažitelná hranice závisí na tom, zda recepty navazují a zda mají dostupnou surovinu. Při Síle 17 souvislá těžba v instalovaném K1 končí na **320 ATS**. Rubicit a ohnivý opál otevřou první bod při 327 ATS. Běžné učení z dostupných rud končí u syenitu při 330 ATS. Navázáním mithrilu, adamantinu a myrkanditu se cesta prodlouží do 420 ATS. Technický strop tavení podle K1 je 500. [Současná cesta taviče a tři navazující kovy](taveni-ats.md) · [Průchod všemi řemesly](pruchod-remesly.md)

### Návrh navazujících pásem

[Konkrétní vstupy, tréninková pásma a rozpis výrobků](pruchod-remesly.md#nové-recepty-pro-dosažení-stropu) zahrnují nové kovové zdroje, levné polotovary, alchymistické várky a samostatný návrh pěti nových lektvarů. Průměrný počet úspěšných dávek a kusů se liší podle výrobního skriptu. U vrhacích zbraní předává skript dávku 10 a u střeliva 33. [Množství vytvořeného předmětu v NWScriptu](https://nwnlexicon.com/CreateItemOnObject)

### Krejčovský pilot s kovovou barvou

**Střih určuje hlavní dovednost, látka určuje stupeň.** Lehký, střední a velký střih z rostlinné barvy dávají +3, +6 a +9. Stupeň IV z mithrilu dává +12. Adamantin i myrkandit ve stupni V dávají +15. Celá výbava přispívá nejvýš +45 k jednotlivé dovednosti. [Mapa dovedností a součet s písní](dovednosti.md)

Kovář může pro první zkoušku z jednoho ingotu vyrobit tři úlomky. Krejčí použije jeden úlomek místo květu na jednu dávku kovové barvy. K této barvě přidá jednu ztvrzenou kůži příslušné velikosti. Šití používá už hotovou kovovou látku ve stejném počtu jako příslušný střih. Kov je v nákladech započtený při výrobě barvy.

| Výrobek | Žlutá v K1 | Mithrilový pilot |
| --- | ---: | ---: |
| Barva | 306–320 | 306–370 |
| Látka všech velikostí | 306–330 | 306–380 |
| Velký opasek | 606–635 | 606–685 |
| Velké rukavice | 656–685 | 656–735 |
| Velké boty | 686–710 | 686–760 |
| Velký plášť | 706–735 | 706–785 |
| Mistrovská podšívka | Podšívka 0–20 | 700–800, jedna střední ztvrzená kůže |
| Velký plášť ve stupni V | Dnešní koncová látka je žlutá | 750–800, šest velkých adamantinových či myrkanditových látek |

Výběr krejčího prochází `C01–C18`. Pro tři nové barvy je potřeba seznam rozšířit a přidat tři recepty na kovovou barvu a devět předloh látek. Interní čísla 53–55 už patří javoru, akátu a buku. Podkladem jsou `ats_recipes_tail.nss:148–171`, `ats_const_mat.nss:52–67,299–302` a `ats_inc_menu_cr.nss:161–172`.

## Alchymie v K1

Alchymista potřebuje vyučení, **Odolnost a Moudrost alespoň 15** a univerzální pracovní dýku. Moudrost pomáhá úspěchu výroby, Inteligence hodu o bod. Bylina vybírá předlohu a přidává obtížnost k základu receptu. Alchymista běžně spotřebuje bylinu v plném počtu i při nezdaru. Pokročilý přípravek se proto vyplatí hodnotit spolu s cestou ke sběru a dávkou na jeden úspěch. Podklady jsou `ats_adesk_use.nss:28–35`, `ats_recipes_alch.nss:7–90` a `ats_inc_cr_begin.nss:216–289`.

| Řada | Výstupů | Dnešní rozsah ATS | Vstupy na jeden pokus | Dávka při úspěchu |
| --- | ---: | ---: | --- | ---: |
| Léčitelské výbavy | 4 | 10–206 | 10 bylin, obinadlo | **10 sad** |
| Léčivé a očistné lektvary | 15 | 0–286 | 5 bylin, flakon | 1 |
| Lektvary vlastností a vnímání | 15 | 40–316 | 5 bylin, flakon | 1 |
| Ostatní lektvary | 9 | 80–356 | 6 bylin, flakon, netopýří křídlo | 1 |
| Pokročilé lektvary | 15 | 300–571 | 8 bylin, flakon, 2 netopýří křídla, mochomůrka | 1 |
| Alkohol | 8 | 20–296 | 3 byliny, flakon | 1 |
| Jedy | 15 | 40–316 | 5 bylin, základní lihovina | 1 |
| Bomby a vrhací přípravky | 5 | 122–318 | 10 bylin, železný základ na bombu | 1 |
| Polotovary | 4 | 10–55 | Podle výrobku v samostatných receptech níže | 1 |

Násobek u sad vyplývá z `ats_inc_common.nss:38–60`, který předává deset kusů pro `ATS_C_X0…`. U ostatních alchymistických řad předává jeden kus. Výchozí nastavení UTI pro zásobu v inventáři je samostatný údaj. [Tvorba dávky v inventáři](https://nwnlexicon.com/CreateItemOnObject)

### Sběr a návaznost na ostatní řemesla

V osazených oblastech je 416 míst sběru 15 druhů bylin. Počty jsou umístěné objekty a vyjadřují rozložení v modulu. Skutečný výnos na cestě ovlivní obnova, dostupnost oblastí a další hráči.

| Bylina | Objektů | Výnos na otevření podle skriptu | Doba do dalšího sběru | Příklad použití |
| --- | ---: | ---: | ---: | --- |
| Jitrocel | 112 | 2–7 | 15 min | Základní léčitelská sada a lihovina |
| Meduňka | 37 | 3–8 | 15 min | Léčitelská sada +3, Kůra a Modlitba |
| Heřmánek | 34 | 2–5 | 20 min | Sada +6 a odstranění kletby |
| Vraní oko | 13 | 2–5 | 25 min | Protijed a kyselinový flakon |
| Třezalka | 18 | 5–8 | 30 min | Olej pro koželužství a silnější ohnivý přípravek |
| Meskalito | 9 | 2–7 | 30 min | Silnější obnova a velká kyselinová bomba |
| Konopí | 10 | 2–7 | 60 min | Léčení, Útočiště a esence pro výrobu luku |

Vosk, olej a kyselina zásobují koželuha, jehož ztvrzené kůže vstupují do krejčovských látek. Konopná esence navazuje na výrobu luků a železný základ na bombu dodává výrobce zbraní. Nízké prahy těchto vstupů jsou důležité pro začátečníky v navazujících oborech. Vysoké alchymistické pásmo využívá přidané várky s dostupnějšími bylinami z běžných cest. Nejnáročnější konopné recepty slouží k výrobě konkrétních přípravků.

### Co upravit jako první

| Oblast | Dnešní účinek | Doporučená první změna |
| --- | --- | --- |
| Léčitelské výbavy | +1/+3/+6/+10 k množství léčby. Základ je další hod k20 + Léčení + kvalita sady. První k20 s Léčením ověřuje TO 5/15 mimo boj/v boji, 20 pro jed a 25 pro nemoc. Kritická dvacítka pro léčbu ztrojnásobí výsledek, hláška říká dvojnásobek. | Uvést v popisu deset dávek, správné TO a kritické **×3**. Zachovat rostoucí velikost léčení +1/+3/+6/+10 a vyzkoušet náklad a čas na vyléčený život. |
| Přímé léčení z lahviček | Čtyři postupné verze Uzdrav zranění používají CL 2/6/10/12. Lektvar Léčení CL 11 má v K1 základ **220 ŽB** pro živý cíl. | Přepnout čtyři dávky na **CL 5/10/15/20** a Silnější obnovu na CL 20. [Přehled úrovní všech 51 kouzelných lektvarů](alchymie-navrh.md#1-úroveň-sesilatele). |
| Slabší Živá voda a Živá voda | Slabší vrátí mrtvého, plná po oživení doplní životy. Obě větve vyberou nejbližšího tvora, přestože aktivace předává vybraný cíl. | Použít zvolený mrtvý platný cíl a u obou ověřit spotřebu dávky. Zkouška má zahrnout scénu se dvěma těly a živým spojencem vedle sesilatele. |
| Mrtvá voda | Nemrtvému léčí až 300, živému připíše až 300 negativního zranění omezeného aktuálními životy mínus jeden. | Přidat jednoznačný popis pro živého a nemrtvého. Zůstává specialitou podle typu postavy. |
| Běžné posilující lektvary | Vlastnostní lektvary mají CL 15. Soví intuice má WIS +7, Hrdinství spouští Auru slávy s CHA +4 a Útočiště spouští Éteričnost na 18 tahů. | Pojmenovat podle skutečného účinku. U vyšších várek zlepšit dostupnost nebo počet stejných dávek. Sílu ověřit s atributovými šperky a stropem atributů. |
| Elementární štít | Při CL 12 dává 12 kol odplaty 12 + 1k6 ohně a 50 % imunity k ohni i chladu. K řemeslným 55 % může součet jedné imunity dosáhnout 105 %. | První kandidát lektvarové verze je **25 %** při stejném trvání a stejné odplatě. S řemeslnými 55 % je součet 80 % před jinými účinky. Současné použití dvou dávek nebo stejného kouzla má použít jediný štít. |
| Ochrana před elementy | K1 používá bodovou odolnost 30 s kapacitou 40 pro každý z pěti živlů, 24 herních hodin. | Popsat kapacitu na jeden typ a ověřit skutečné odečty na malé zásahy i vyčerpání. Společný rozpočet s výstrojí posuzovat podle ztracených ŽB. |
| Řemeslný alkohol | Dávky opilosti jsou od 1 u pampeliškového vína po 8 u tequily a konopné pálenky. Základní lihovina vstupuje do všech jedů. | Popisovat sílu dávky a dostupnost přísady. Lihovina tvoří levný trénink v rané části. |

Podklady jsou `sl_heal_kit.nss:34–51,71–127,164–223`, `_ev_onactivate.nss:141–219`, `nw_s0_heal.nss:99–111`, `x0_s0_owlins.nss:46–61`, `x0_s0_auraglory.nss:45–53`, `x0_s0_ether.nss:39–57`, `nw_s0_fireshld.nss:40–69` a `nw_s0_proele.nss:40–75`. Hodnota CL je úroveň sesilatele konkrétní aktivace v `iprp_spells.2da`. [Aktivace kouzla z předmětu](https://nwnlexicon.com/ItemPropertyCastSpell) · [Sčítání imunity v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects)

### Jedy a vrhací přípravky

**Jedy.** Slabý jed z meduňky má dnes TO 26 a silný jed z vraního oka TO 20. [Přehled všech 15 jedů](alchymie-navrh.md#2-jedy-podle-síly) navrhuje stoupající TO Výdrže 13–36 a TO nanesení 10–24, pojmenování podle účinku a dvojici přípravků s TO 36 podle typu cíle. [Kuraře a nátěr proti nemrtvým](alchymie-navrh.md#dvojice-účinků-to-36).

**Vrhací přípravky.** Dusivá bomba vytváří zónu kontroly na pět kol. Malý kyselinový flakon a Alchymistický oheň používají 6k6 přímého a 3k6 plošného zranění. Alchymistický oheň má při použití na zbraň vlastní aktivaci na 300 kol. Velké bomby používají 15k6 přímého a 10k6 plošného zranění a pětikolovou zónu. Přímý cíl může dostat obě dávky. Při běžném úspěšném přímém zásahu to dává v průměru **87,5 bodu před imunitou a účinkem zóny**. Kritický zásah zdvojnásobí přímou část.

U velkých bomb bych jako první zkoušel **12k6 přímo, 6k6 plošně a tříkolovou zónu**, tedy v průměru 63 bodů na přímém cíli v prostém zásahu před ochranami a zónou. Dusivá bomba zůstává kontrolní přípravek a malá varianta levnější jednorázová dávka. Ve zkoušce oddělit přímý zásah, hod na zem, opakování zón a použití ohně na otrávenou zbraň. Podklady jsou `x0_s3_choke.nss:19–26`, `x0_s3_acid.nss:28`, `x0_s3_alchem.nss:39–76`, `x2_s3_bomb.nss:25–32` a `x0_i0_spells.nss:263–359`.

### Várky pro postup k 800 ATS

| Minimum–triviální ATS | Výstup várky | Návrh vstupů |
| --- | --- | --- |
| 405–555 | 2× Uzdrav Střední Zranění | 6 kopřiv, 4 jitrocele, 2 flakony |
| 535–650 | 3× olej na kůže | 3 třezalky, 3 flakony |
| 620–740 | 2× Uzdrav Vážná Zranění | 6 meduněk, 4 jitrocele, 2 flakony |
| 710–800 | 2× lektvar proti kletbě | 4 heřmánky, 4 jitrocele, 2 flakony |

Várky využívají stávající předlohy. Při neúspěchu podléhá každý bylinný vstup 50% ztrátě a flakony zůstávají hráči. Úspěch spotřebuje celý recept. Vyšší úroveň Uzdrav Střední a Vážná Zranění přechází do těchto várek z příslušných předloh. [Celá cesta alchymie a spotřeba](pruchod-remesly.md#alchymie) · [Nové lektvary s bylinami z rozšířených lokací](alchymie-navrh.md#3-pět-lektvarů-pro-rozšířené-lokace)

## Ověření před zavedením

1. **ATS tři kontrolní body v každém pásmu.** Zkusit přístup na minimu, střed pásma a bod pod triviální hranicí. Zapsat pokusy, úspěchy, body a spotřebované vstupy. Samostatně zkontrolovat jeden další pokus při stropu oboru.
2. **Krejčí od barvy k hotovému kusu.** Vyrobit od každé kovové barvy malou, střední a velkou látku. U stejného střihu ověřit +9, +12 a +15, spotřebu při ztrátě a limit +45 na celé výbavě.
3. **Alchymie jedna a více dávek.** Změřit skutečný počet sad a lektvarů po úspěchu i zbývající surovinu po nezdaru. Ověřit dávky při plném inventáři a v navazujícím receptu koželuha.
4. **Alchymie cíle a součty.** Otestovat výbavu v boji a mimo boj, Živou vodu se dvěma mrtvými cíli, jeden zásah otrávenou zbraní, plošný výbuch a elementární štít na úplné řemeslné sestavě s dvěma prsteny. Prodloužené nebo nové účinky povolit až po těchto kontrolách.

## Příloha všech 90 alchymistických výstupů

V příloze jsou současné názvy předloh, suroviny určující variantu, prahy a aktivace. Společné přísady a počet vyrobených dávek uvádí tabulka v [části Alchymie v K1](#alchymie-v-k1). CL je úroveň sesilatele. U vlastních aktivací se použije skript podle kódu předmětu.

### Léčitelské výbavy

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x001_n_b01` | Léčitelská výbava +1 | jitrocel | 10–40 | léčení +1 |
| `ats_c_x001_n_b03` | Léčitelská výbava +3 | meduňka | 46–80 | léčení +3 |
| `ats_c_x001_n_b06` | Léčitelská výbava +6 | heřmánek | 100–134 | léčení +6 |
| `ats_c_x001_n_b10` | Léčitelská výbava +10 | chmel | 172–206 | léčení +10 |

### Léčení a očista

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x101_n_b01` | Uzdrav Lehká Zranění | jitrocel | 0–30 | CL 2 · léčení 1k8+2 |
| `ats_c_x101_n_b02` | Uzdrav Střední Zranění | kopřiva | 18–52 | CL 6 · léčení 2k8+6 |
| `ats_c_x101_n_b03` | Uzdrav Vážná Zranění | meduňka | 36–70 | CL 10 · léčení 3k8+10 |
| `ats_c_x101_n_b04` | Uzdrav Kritická Zranění | mateřídouška | 54–88 | CL 12 · léčení 4k8+12 |
| `ats_c_x101_n_b05` | Lektvar proti Chorobě | podběl | 72–106 | CL 5 · odstranění nemoci |
| `ats_c_x101_n_b06` | Lektvar proti Kletbě | heřmánek | 90–124 | CL 5 · odstranění kletby |
| `ats_c_x101_n_b07` | Lektvar proti Hluchotě/Slepotě | pampeliška | 108–142 | CL 5 · odstranění slepoty a hluchoty |
| `ats_c_x101_n_b08` | Protijed | vraní oko | 126–160 | CL 5 · neutralizace jedu |
| `ats_c_x101_n_b09` | Lektvar Slabší Obnovy | borůvky | 144–178 | CL 3 · Slabší obnova |
| `ats_c_x101_n_b10` | Lektvar Slabšího Rozptýlení | chmel | 162–196 | CL 5 · Slabší rozptýlení |
| `ats_c_x101_n_b11` | Lektvar Rozptýlení Kouzel | šalvěj | 180–214 | CL 10 · Rozptýlení kouzel |
| `ats_c_x101_n_b12` | Lektvar Obnovy | třezalka | 198–232 | CL 7 · Obnova |
| `ats_c_x101_n_b13` | Lektvar Vyčištění Mysli | tymián | 216–250 | CL 15 · Prázdná mysl |
| `ats_c_x101_n_b14` | Lektvar Silnější Obnovy | meskalito | 234–268 | CL 13 · Silnější obnova |
| `ats_c_x101_n_b15` | Lektvar Léčení | konopí | 252–286 | CL 11 · u živého cíle 220 ŽB |

Kostky léčivých lektvarů odpovídají běžnému hodu při nastavení pravidel Core a vyšším. Skript zvlášť řeší snadnější obtížnost a schopnost domény léčení.

### Vlastnosti a vnímání

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x102_n_b01` | Lektvar Požehnání | jitrocel | 40–60 | CL 2 · Požehnání |
| `ats_c_x102_n_b02` | Lektvar Pomoci | kopřiva | 58–82 | CL 3 · Pomoc |
| `ats_c_x102_n_b03` | Lektvar Motlitby | meduňka | 76–100 | CL 5 · Modlitba |
| `ats_c_x102_n_b04` | Lektvar Ochrany | mateřídouška | 94–118 | CL 1 · Ochrana před zlem |
| `ats_c_x102_n_b05` | Lektvar Býčí Síly | podběl | 112–136 | CL 15 · Síla |
| `ats_c_x102_n_b06` | Lektvar Kočičí Elegance | heřmánek | 130–154 | CL 15 · Obratnost |
| `ats_c_x102_n_b07` | Lektvar Liščí Mazanosti | pampeliška | 148–172 | CL 15 · Inteligence |
| `ats_c_x102_n_b08` | Lektvar Soví Moudrosti | vraní oko | 166–190 | CL 15 · Moudrost |
| `ats_c_x102_n_b09` | Lektvar Orlí Nádhery | borůvky | 184–208 | CL 15 · Charisma |
| `ats_c_x102_n_b10` | Lektvar Vytrvalosti | chmel | 202–226 | CL 15 · Odolnost |
| `ats_c_x102_n_b11` | Lektvar Proměny | šalvěj | 220–244 | CL 7 · Proměna |
| `ats_c_x102_n_b12` | Lektvar Obrazu | třezalka | 238–262 | CL 9 · Přemístění, 50 % skrytí |
| `ats_c_x102_n_b13` | Lektvar Prohlédnutí Neviditelnosti | tymián | 256–280 | CL 3 · Vidění neviditelnosti |
| `ats_c_x102_n_b14` | Lektvar Jasnozřivosti | meskalito | 274–298 | CL 15 · Jasnozřivost, Spot a Listen +10 |
| `ats_c_x102_n_b15` | Lektvar Pravdivého Vidění | konopí | 292–316 | CL 9 · Pravdivé vidění |

### Ostatní lektvary

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x103_n_b01` | Lektvar Rozjasnění | jitrocel | 80–100 | CL 3 · Rozjasnění |
| `ats_c_x103_n_b02` | Lektvar Železného Žaludku | kopřiva | 98–122 | CL 2 · Železný žaludek |
| `ats_c_x103_n_b03` | Lektvar Kůry | meduňka | 116–140 | CL 12 · Kůra |
| `ats_c_x103_n_b04` | Lektvar Ultravidění | mateřídouška | 134–158 | CL 6 · Ultravidění |
| `ats_c_x103_n_b08` | Lektvar Zbroje Smrti | vraní oko | 206–230 | CL 3 · Zbroj smrti |
| `ats_c_x103_n_b09` | Lektvar Rychlosti | borůvky | 224–248 | CL 10 · Rychlost |
| `ats_c_x103_n_b11` | Lektvar Ochrany před Elementy | šalvěj | 260–284 | CL 10 · bodová ochrana před pěti živly |
| `ats_c_x103_n_b14` | Lektvar Vzhledu Ducha | meskalito | 314–338 | CL 15 · Vzhled ducha |
| `ats_c_x103_n_b15` | Lektvar Neviditelnosti | konopí | 332–356 | CL 3 · Neviditelnost |

### Pokročilé lektvary

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x104_n_b01` | Lektvar Určení | jitrocel | 300–315 | CL 3 · Identifikace |
| `ats_c_x104_n_b02` | Lektvar Kamenné kůže | kopřiva | 318–337 | CL 7 · Kamenná kůže |
| `ats_c_x104_n_b03` | Lektvar Soví Intuice | meduňka | 336–355 | CL 15 · WIS +7 |
| `ats_c_x104_n_b04` | Lektvar Hrdinství | mateřídouška | 354–373 | CL 7 · Aura slávy, CHA +4 |
| `ats_c_x104_n_b05` | Slabý Lektvar Nezranitelnosti | podběl | 372–391 | CL 7 · Slabší sféra nezranitelnosti |
| `ats_c_x104_n_b06` | Slabý Lektvar Pláště | heřmánek | 390–409 | CL 9 · Slabší plášť kouzel |
| `ats_c_x104_n_b07` | Lektvar Volnosti | pampeliška | 408–427 | CL 7 · Volnost |
| `ats_c_x104_n_b08` | Mrtvá Voda | vraní oko | 426–445 | vlastní skript · nemrtvému léčení, živému negativní zranění do 1 ŽB |
| `ats_c_x104_n_b09` | Slabší Živá Voda | borůvky | 444–463 | vlastní skript · oživení |
| `ats_c_x104_n_b10` | Lektvar Elementárního štítu | chmel | 462–481 | CL 12 · Elementární štít |
| `ats_c_x104_n_b11` | Živá Voda | šalvěj | 480–499 | vlastní skript · oživení a doplnění životů |
| `ats_c_x104_n_b12` | Lektvar proti Negativní Energii | třezalka | 498–517 | CL 15 · Ochrana před negativní energií |
| `ats_c_x104_n_b13` | Lektvar proti Smrti | tymián | 516–535 | CL 7 · Ochrana před smrtí |
| `ats_c_x104_n_b14` | Lektvar Nadpozemskosti | meskalito | 534–553 | CL 15 · Nadpozemský vzhled |
| `ats_c_x104_n_b15` | Lektvar Útočiště | konopí | 552–571 | CL 18 · Éteričnost |

### Alkohol

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x201_n_b01` | Lihovina | jitrocel | 20–40 | opilost +6 |
| `ats_c_x201_n_b07` | Pampeliškové Víno | pampeliška | 128–152 | opilost +1 |
| `ats_c_x201_n_b08` | Mačkadlice | vraní oko | 146–170 | opilost +6 |
| `ats_c_x201_n_b10` | Pivo | chmel | 182–206 | opilost +2 |
| `ats_c_x201_n_b11` | Odvar z Babského Ucha | šalvěj | 200–224 | opilost +4 |
| `ats_c_x201_n_b13` | Grapa | tymián | 236–260 | opilost +7 |
| `ats_c_x201_n_b14` | Tequila | meskalito | 254–278 | opilost +8 |
| `ats_c_x201_n_b15` | Konopná Pálenka | konopí | 272–296 | opilost +8 |

### Jedy

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x202_n_b01` | Jed velmi slabý | jitrocel | 40–60 | TO 13/10 · snížení CON |
| `ats_c_x202_n_b02` | Jed slabý | kopřiva | 58–82 | TO 20/16 · oslepení |
| `ats_c_x202_n_b03` | Jed slabý | meduňka | 76–100 | TO 26/21 · zpomalení |
| `ats_c_x202_n_b04` | Jed mírný | mateřídouška | 94–118 | TO 18/14 · snížení DEX |
| `ats_c_x202_n_b05` | Jed mírný | podběl | 112–136 | TO 26/21 · dvojí kyselinový účinek |
| `ats_c_x202_n_b06` | Jed průměrný | heřmánek | 130–154 | TO 20/16 · snížení CON |
| `ats_c_x202_n_b07` | Jed průměrný | pampeliška | 148–172 | TO 28/23 · paralýza |
| `ats_c_x202_n_b08` | Jed silný | vraní oko | 166–190 | TO 20/16 · snížení CON |
| `ats_c_x202_n_b09` | Jed silný | borůvky | 184–208 | TO 21/17 · snížení CON a druhý účinek z `nw_s0_2pitfiend` |
| `ats_c_x202_n_b10` | Jed velmi silný | chmel | 202–226 | TO 28/23 · snížení STR a DEX |
| `ats_c_x202_n_b11` | Jed velmi silný | šalvěj | 220–244 | TO 28/23 · sražení |
| `ats_c_x202_n_b12` | Jed velmi silný | třezalka | 238–262 | TO 26/21 · snížení STR |
| `ats_c_x202_n_b13` | Jed smrtící | tymián | 256–280 | TO 36/29 · snížení STR |
| `ats_c_x202_n_b14` | Jed smrtící | meskalito | 274–298 | TO 33/28 · dvojí kyselinový účinek |
| `ats_c_x202_n_b15` | Jed smrtící | konopí | 292–316 | TO 36/30 · zranění a smrtící druhá fáze |

U jedů je TO uvedené v pořadí Výdrž cíle / manipulace při aplikaci.

### Bomby a vrhací přípravky

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x301_n_b05` | Dusivá Bomba | podběl | 122–156 | dusivá zóna · 5 kol |
| `ats_c_x301_n_b08` | Vrhací Kyselinový Flakón | vraní oko | 176–210 | kyselina · 6k6 přímo a 3k6 plošně |
| `ats_c_x301_n_b10` | Alchymistický Oneň | chmel | 212–246 | oheň · 6k6 přímo a 3k6 plošně, zvláštní použití na zbraň |
| `ats_c_x301_n_b12` | Velká Ohnivá Bomba | třezalka | 248–282 | oheň · 15k6 přímo a 10k6 plošně, zóna 5 kol |
| `ats_c_x301_n_b14` | Velká Kyselinová Bomba | meskalito | 284–318 | kyselina · 15k6 přímo a 10k6 plošně, zóna 5 kol |

### Polotovary

| ResRef | Výrobek v K1 | Bylina nebo pevný vstup | ATS min.–triv. | Účinek |
| --- | --- | --- | ---: | --- |
| `ats_c_x901_n_b12` | Včelí Vosk | plástev | 10–15 | polotovar pro koželuha |
| `ats_c_x902_n_b12` | Olej na Kůže | třezalka a flakon | 20–25 | polotovar pro koželuha |
| `ats_c_x903_n_b12` | Kyselina | síra z K1 a flakon | 30–35 | polotovar pro koželuha |
| `ats_c_x904_n_b15` | Esence pro Výrobu Luku | konopí a flakon | 50–55 | polotovar pro výrobce luků |

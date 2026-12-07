# Kandelábrie I · Frakční války

Čtyři spolky soupeří o otisky kamenů Nebeské koruny. Každý má v původním světě Kandelábrie vlastní sídlo, gildmistra a schránu. Hráči se zapisují do spolků přes systém PGS, cvičí najaté oddíly a vedou je do výpadů. Spolky bez přihlášeného velení mohou vysílat vlastní NPC oddíly. Místní gildmistři dávají přehled o držbě, bojích, zajatcích i hlídkách.

[Spolky a zápis](#spolky-a-zápis) · [Otisky a jejich účinek](#otisky-nebeské-koruny) · [Výprava a obrana](#výprava-a-obrana) · [Nábor a výcvik](#nábor-a-výcvik) · [NPC výpady a další události](#npc-výpady-a-další-události) · [Původní Koruna](#původní-nebeská-koruna) · [Stavba](#stavba)

## Spolky a zápis

| Spolek | Sídlo gildmistra a schrány | Číslo v Kronice spolku |
| --- | --- | ---: |
| Strážci Kandaháru | Síň slávy v Kandaháru | 2 |
| Žoldáci | Hlavní komnaty Větrovského hradu | 5 |
| Odpadlíci | Doupě zla v táboře Odpadlíků | 1 |
| Rod Olath | Spodní síň chrámu Lloth v Podtemnu | 3 |

Od 5. úrovně můžeš u gildmistra vstoupit do jeho místního spolku. První člen spolku bez členů a velitele získá hodnost **Velitel**. Další hráči vstupují jako **Člen**. Důstojník a velitel, tedy hodnosti 5 a 6, vyhlašují výpady a platí posily. Členové se mohou přihlásit k boji, ke záchraně nebo k přepadu hlídky. Změnu členství, pozvánky a přijetí do uzavřených či zpoplatněných gild řeší původní Kronika spolku.

Každý gildmistr ukazuje aktuální majitele všech čtyř otisků a při výpadu také fázi, cíl a lhůtu. U vlastního gildmistra uvidíš soupis svých najatých oddílů. Gildmistr v cizím sídle nabízí členům spolku návrat do vlastního sídla po opuštění boje. [Konfigurace sídel](svet.json) · [Zápis do Kroniky](skripty/kf_pgs.nss) · [Přehled gildmistra](skripty/kf_panel.nss)

## Otisky Nebeské koruny

| Dobývaný otisk | Kdo ho drží v nové hře | Kde ho zpočátku dobýt | Účinek při držbě |
| --- | --- | --- | --- |
| **Otisk Perly nebeské moci** | Strážci Kandaháru | Schrána v Síni slávy v Kandaháru | +1 ke všem záchranným hodům členů |
| **Otisk Safíru nebeské moci** | Žoldáci | Schrána v Hlavních komnatách Větrovského hradu | +1 ke všem záchranným hodům členů |
| **Otisk Opálu nebeské moci** | Odpadlíci | Schrána v Doupěti zla | +1 ke všem záchranným hodům členů |
| **Otisk Topazu nebeské moci** | Rod Olath | Schrána ve spodní síni chrámu Lloth | +1 ke všem záchranným hodům členů |

**Jeden nebo více otisků dává celému spolku stejný bonus +1.** Požehnání dostávají přihlášení hráčští členové podle zápisu v Kronice a platí i mimo sídlo. Vztahuje se na Fortitude, Reflex a Will. Systém ho obnovuje při aktualizaci světa. Při ztrátě posledního otisku požehnání skončí. [Přidělování bonusu](skripty/kf_world.nss#L527)

Otisk má v každém okamžiku jediného majitele. Schrána držitele může obsahovat více otisků. Po úspěchu se přepíše vlastnictví vybraného otisku, schrány zobrazí nový stav a systém výsledek oznámí v chatu. **Místo dobývání vždy určuje současný držitel.** Kandahárský otisk Perly například po vítězství Olathů najdeš v chrámu Lloth. Členové Olathů mají +1 i s Perlou a Topazem. Ostatní spolky mohou držitele dál napadat i po dobytí čtvrtého otisku. [Přehled schrán a hlášení výsledku](skripty/kf_world.nss#L323) · [Zápis držby](skripty/kf_store.nss#L320)

**Získání otisku hráčem** začíná volbou cizího otisku u vlastního gildmistra. Když výprava porazí městskou stráž a v sídle padnou základní obránci i najaté stráže, přihlášený člen útočícího spolku použije schránu v bojové lhůtě. Tím získá otisk pro celý spolek. NPC výprava může otisk získat porážkou posádky a dosažením cíle u schrány. [Pravidla převzetí](skripty/kf_interact.nss#L3) · [Vyhodnocení NPC výpadu](skripty/kf_world.nss#L572)

## Výprava a obrana

U vlastního gildmistra otevři **Velení výpravě**, zvol volný cizí otisk a stiskni **Vyrazit od gildy se všemi žoldnéři**. Každý dostupný žoldnéř nastoupí k vedoucí postavě a spotřebuje jedno smluvní nasazení. Výpad lze vést i vlastní družinou. Další členové se u vlastního gildmistra zapisují volbou **Připojit se k pochodující výpravě**. Obránci používají **Připravit se k obraně** a nastupují v sídle se schránou. [Velení a zápis k boji](skripty/kf_ui_evt.nss)

| Fáze hráčského výpadu | Délka | Podmínka postupu |
| --- | ---: | --- |
| **Pochod k bráně** | 45 min od svolání | Velitel dovede družinu k podporované bráně nebo portálu. Výprava automaticky přejde na místní nástupní bod. |
| **Boj s městskou stráží** | 10 min od vstupu | Poraz oba strážné. Vycházejí z běžné místní posádky a jejich úroveň je nejvýš 20. |
| **Pochod ke schráně** | 20 min od pádu stráže | Dojdi původními přechody do oblasti se schránou. Fázi boje spustí vstup velitele. |
| **Boj o otisk** | 4 min od vstupu velitele do sídla | Poraz obránce a použij schránu. Po uplynutí bojové lhůty obránci otisk uhájí. |

V jednu chvíli může probíhat jeden hlavní výpad pro celý svět. Předčasné použití schrány ukáže její držbu. Při výpadu vedeném hráčem nastupují u schrány dva základní obránci a najaté obranné stráže. Úroveň základní posádky vychází z úrovně velitele v rozsahu 5 až 30. Najaté posily nastupují na své skutečné vycvičené úrovni. [Trasa a fáze](skripty/kf_route.nss) · [Tvorba posádky](skripty/kf_world.nss#L176)

Při obraně s přihlášenou postavou v cílovém sídle drží polovina najatých stráží linii a druhá polovina jde s touto postavou. Pokud je počet lichý, linie dostane jednoho navíc. V nepřítomnosti takového hráče drží linii všechny posily. [Sestavení obranné linie](skripty/kf_roster.nss#L317)

| Cíl | Podporovaný vstup do města | Stráž u brány | Pokračování ke schráně |
| --- | --- | --- | --- |
| Kandahár | Starý Kandahár nebo Kandahárský přístav | Strážce Kandaháru | Dvoje dveře na západě města vedou do Síně slávy. |
| Větrov | Západní brána z Cesty do Větrova | Větrovská hradní stráž | Přejdi nádvoří a hrad do Hlavních komnat. |
| Tábor Odpadlíků | Brána z Temného lesa | Stráž Odpadlíků | Dveře v táboře vedou do Doupěte zla. |
| Yueathindry´nn | Portál v Temné jeskyni nebo brána z drowího předměstí | Městský S´argt | Dveře z města vedou do spodní síně chrámu Lloth. |

Půdorysy v balíčku jsou v `podklady/napojeni-a-pudorysy.html`. Ukazují šest nástupů, stanoviště stráží a přechody mezi městem a schránou. [Souřadnice bran a stanovišť](svet.json)

## Nábor a výcvik

Důstojník nebo velitel u gildmistra zvolí **Najmout obrannou stráž** nebo **Najmout žoldnéře**, vybere povolání a nástupní úroveň a platí zlatem postavy. Posílené stráže a žoldáci čekají na vlastních stanovištích v sídle a mají vlastní jména s pořadovým číslem. Žoldáci se zapojují do útoku. Posílené stráže brání domácí schránu.

| Stupeň | Nástupní úroveň | Cena za stráž i žoldnéře | Nástupní XP |
| --- | ---: | ---: | ---: |
| Řadový | 15 | 10 000 zl. | 105 000 |
| Silný | 20 | 20 000 zl. | 190 000 |
| Elitní | 25 | 30 000 zl. | 300 000 |
| Profesionální | 30 | 40 000 zl. | 435 000 |

| Povolání | Třídy na 40. úrovni | Čím přispívá |
| --- | --- | --- |
| **Mág** | Sorcerer 38 / Blackguard 2 | Haste, Improved Invisibility, Stoneskin, ochrany proti živlům a poškození. V boji může seslat Isaac’s Greater Missile Storm nebo Chain Lightning. |
| **Střelec** | Fighter 6 / Wizard 1 / Arcane Archer 33 | Dálkový útok z dlouhého luku, Rapid Shot a Seeker Arrow. Šípy se doplňují při boji. |
| **Klerik** | Fighter 4 / Cleric 36 | Palcát, štít, Death Ward, Freedom of Movement a další ochrany. Umí léčit zraněného velitele a použít Harm či Searing Light. |
| **Bojovník** | Fighter 12 / Weapon Master 25 / Rogue 3 | Přední linie s dlouhým mečem, štítem a třídními schopnostmi Weapon Mastera. |
| **Zabiják rodu Olath** | Rogue 7 / Assassin 23 / Shadowdancer 10 | Smrtící útok a skrývání během boje. Nábor má k dispozici Rod Olath. |

**Smlouva žoldnéře zahrnuje dvě ostrá nasazení.** Pokus se odečte při svolání. Žoldnéř, který padne ve výpadu, se může po vyhodnocení vrátit na stanoviště, pokud má další pokus. Pád stráže nebo pád žoldnéře mimo výpad ukončuje jeho službu. Pokud systém výpad ukončí jako technicky přerušený při nástupu, vrátí nasazeným žoldákům pokus. [Ceník, třídy a kouzla](buildy.py) · [Smlouvy a soupis](skripty/kf_roster_db.nss) · [Ztráty](skripty/kf_paid_death.nss)

Kliknutím na najatou postavu otevřeš běžný rozhovor NWN. Uvidíš její úroveň, XP a další práh. Členové stejného spolku mohou volného společníka přibrat, nechat hlídat na místě, přikázat mu následování nebo ho vrátit na stanoviště. Společník při hlídání zůstává na zadaném místě, dokud nespatří nepřítele. Ve výpadu a obraně mají přednost povely aktivní výpravy. [Nativní rozhovor a povely](skripty/kf_paid_dlg_inc.nss)

- **Posily před bojem.** Mág nebo klerik v tvé družině sesílá z rozhovoru dostupná posilovací kouzla na blízké spojence. Záleží na úrovni, zbývajících kouzlech a účincích, které na cíli už běží. V boji společníci sami volí dostupný útok, kouzlo nebo schopnost. [Posilování a boj](skripty/kf_roster.nss#L226)
- **Zkušenosti.** Každý živý najatý společník v družině do 25 metrů dostane při vyhodnocení stejnou odměnu, jakou systém zachytil u vedoucí postavy. Prah pro úroveň `L` je `500 × L × (L − 1)` XP. Například 20. úroveň má práh 190 000 XP a 21. úroveň 210 000 XP. Mimo boj a rozhovor se automaticky použije další předepsaná úroveň včetně tříd, schopností, výbavy a kouzel. Limit je **40. úroveň** při 780 000 XP. [Předávání odměn](skripty/kf_roster.nss#L419) · [Výpočet úrovně](skripty/kf_roster_db.nss#L17)
- **Odpočinek.** Když K1 povolí odpočinek, živí společníci v družině do osmi metrů a mimo boj se uloží k postavě. Dokončený společný odpočinek jim obnoví kouzla. [Odpočinek družiny](skripty/kf_rest.nss)

## NPC výpady a další události

**Autonomní výpady.** Plánovač mezi hlavními výpady vybírá útočící spolek z těch, které zrovna nemají přihlášeného velitele ani důstojníka. Zohledňuje držbu otisků, minulý útok a náhodu. Častěji vybere jako cíl bohatšího držitele a útočníka s menší držbou. Odpadlíci a Olathové častěji útočí na komisaře.

Po krátkém svolání bojují vytvořené NPC skupiny přímo v cílovém sídle. Útočící oddíl má tři nebo čtyři jednotky na 10. úrovni. Podoba oddílu se mění podle cíle a spolku. Posádku mohou doplnit domácí najaté stráže. Přeživší útočník musí po porážce obrany dojít ke schráně nebo ke komisaři. Poražený útočný oddíl výpad prohraje. [Výběr útočníka a cíle](skripty/kf_world.nss#L391) · [Nástup a vyhodnocení NPC](skripty/kf_world.nss#L572)

**Zajetí a záchrana komisaře.** Po úspěšném přepadu je komisař v kleci v sídle vítěze. Po dobu zajetí se spolku zastaví nábor posil. Kdokoliv z jiného zapojeného spolku než věznitel se může u vlastního gildmistra přihlásit k záchraně a přesunout se ke kleci. Porazí dva strážné a použije klec. Osvobozený komisař se vrátí domů a jeho spolek získá 5 bodů zásob. Bez zásahu po 15 minutách sám unikne při střídání stráží. Systém vede jednoho zajatce současně. [Zajetí a návrat](skripty/kf_world.nss#L431) · [Podmínky záchrany](skripty/kf_interact.nss#L23)

**Cestovní hlídky a kořist.** Na Cestě do Větrova se objevuje hlídka některého ze čtyř spolků. Trvá pět minut a tvoří ji štítonoš a střelec na 10. úrovni. U vlastního gildmistra se můžeš zapsat k výpadu proti cizí hlídce. Po porážce obou si z truhly vyzvedni **dva lektvary léčení lehkých zranění** a **jeden lektvar léčení vážných zranění**. Spolek prvního oprávněného výběru získá 3 body zásob. Každá hlídka naplní svou kořist jednou a při skončení se truhla vyprázdní. [Načasování a obsazení hlídky](skripty/kf_world.nss#L486) · [Obsah truhly](skripty/kf_cache_inc.nss)

Zásoby jsou body ve válečném registru. Každý spolek začíná s 28 a může jich mít nejvýš 40. Po řádně vyhodnocené bitvě získají 4 body oba zúčastněné spolky. Nové jednotky se v nabídce gildmistra platí zlatem postavy. [Výchozí hodnoty](svet.json) · [Zápis odměn](skripty/kf_store.nss)

## Původní Nebeská koruna

Původní artefakt K1 má podobu helmice složené z pěti předmětů. Jejich šablony jsou v `Kandelabrie201126.mod`.

| Díl | Původní předmět | Šablona |
| --- | --- | --- |
| A | **Korpus nebeské koruny** | `art_nebkor_a_res` |
| B | **Perla nebeské moci** | `art_nebkor_b_res` |
| C | **Safír nebeské moci** | `art_nebkor_c_res` |
| D | **Opál nebeské moci** | `art_nebkor_d_res` |
| E | **Topaz nebeské moci** | `art_nebkor_e_res` |

Předměty A až E tvoří fyzickou Korunu a mají popisné texty. Jejich šablony mají prázdný seznam předmětových vlastností. **Tajemný pergamen** (`art_nebkor_l_res`) otevírá návod ke spojení nebo rozpojení. Strážné kameny, například **Kámen Olathů**, slouží k aktivaci podstavce příslušného spolku. V prototypu Frakčních válek jsou cílem čtyři otisky kamenů B až E. Možný otisk Korpusu je námět pro rozšíření o Hvězdárnu.

### Jak se původní Koruna získávala

1. **Najít díly.** Původní skript při otevření vybraných truhel zkouší doplnit chybějící díl, pokud Koruna jako celek ještě neexistuje ve světě ani na podstavci. Hází jednou d100 s hranicí 20 a kontroluje díly od Korpusu po Topaz. Při úspěchu vloží jeden dosud chybějící díl. Samostatnou podmínku má pergamen. Podle umístěných truhel šlo například o Dračí doupě na Blatech, Podtemno – Starou štolu, třetí patro Temného hradu nebo poklad Pána Železné věže. Od padlého strážce lze získat uložené díly či pergamen i odpovídající strážný kámen. Věštec umí po získání čtyř požadovaných bylin poskytnout vodítko k nalezeným částem a jejich držitelům. Zdroje v MODu jsou `art_truh_open.nss`, `art_guardian_dea.nss`, `art_vestec_act.nss` a skripty jednotlivých truhel.
2. **Přečíst pergamen a složit Korunu.** Původní dialog vyžaduje příslušnost ke spolku a alespoň 20 v jedné z dovedností Spellcraft, Lore nebo Use Magic Device. Kdo zkusí čtení s nižšími hodnotami, spustí magický výbuch. Pro složení musí všech pět dílů současně držet stejná postava. Rituál je nahradí předmětem **Nebeská koruna** (`art_nebkor_res`). Rozpojením vznikne zpět pět dílů. Zdroje v MODu jsou `art_nebkor_dlg.dlg`, `art_nebkor_test1.nss`, `art_nebkor_dmg.nss`, `art_nebkor_spoj.nss` a `art_nebkor_rozp.nss`.
3. **Donést a aktivovat Korunu.** Koruna při nošení způsobuje selhávání kouzel a zpomaluje nositele o 50 %. Člen ji může položit na podstavec svého spolku a použít na něj příslušný strážný kámen. Aktivace kámen spotřebuje. K odebrání Koruny z aktivního podstavce je třeba podstavec nejprve deaktivovat odpovídajícím kamenem. Zdroje v MODu jsou `art_nebkor_eff.nss`, `art_podst_dlg.dlg`, `art_nebkor_podst.nss` a `art_podst_act.nss`.

### Co dělala aktivovaná Koruna

| Účinek v původních skriptech K1 | Komu a kdy |
| --- | --- |
| **+2 ke všem šesti vlastnostem** | Přihlášeným členům spolku po aktivaci. Skript při přihlášení ověřuje, zda je Koruna aktivní a patří ke spolku postavy. |
| **Hodinový účinek pole** | Členům spolku u aktivního podstavce, pokud vstoupí do jeho pole. Obsahuje Haste, +5 ohnivého poškození, +5 k útoku, +5 dodge AC, +5 k Reflexu proti ohni, odhalení neviditelných, ultravizi a +10 Spot. |

Historická pravidla vycházejí z prohlídky původních předmětů, dialogů, rozmístění a skriptů v MODu. Účinky popisují `art_inc_const.nss`, `art_inc_fnc.nss` a `art_podst_ent.nss`. Hrané zkoušky v této dokumentaci ověřují výpady o otisky.

## Uložený stav a ověření

V profilu hry se do `database/k1_war_v1.sqlite3` ukládá držba, zásoby, fáze a brána rozehraného výpadu, ztráty, historie, zajatec, stav hlídky i nasazení žoldnéřů, jejich XP a zbývající pokusy. Původní Kronika eviduje členství a hodnosti postav. Převod držby a výsledek výpadu se potvrzují ve stejné databázové transakci. Při aktualizaci se převezme existující držba a historie a jednorázově se doplní soupis starších stráží a dostupných smluv.

Po restartu se bojiště obnoví z uložené fáze a počítá s už padlými obránci. Časové lhůty používají skutečný čas. Aktivní výpad se vyhodnocuje každé dvě sekundy. Plánování, hlídky a záchrany používají běžnou aktualizaci světa. [Databáze](skripty/kf_store.nss) · [Soupis smluv](skripty/kf_roster_db.nss) · [Start modulu](skripty/kf_load.nss) · [Časování výpadu](skripty/kf_raid_tick.nss)

Ověřená hratelná sestava má SHA-256 `557cb5dcd3b0d30505c8791d70f9f0d2aa04b94ca45cd511b5fe9181a3c54cf9`. Prošlo **129 ze 129 serverových zkoušek**. Záznamy v balíčku pod `overeni/pochod/zprava.md` zachycují dobytí Perly i uhájení Topazu. Meziregionální úsek byl u obou zkoušek připraven příchodem na cestu před branou. Skutečný klient ověřil oba městské vstupy, střety a pěší pokračování původními dveřmi ke schráně. Výpad bez hráčů, přechod databáze a restart rozehrané městské fáze mají samostatné logy. [Postup zkoušek](testy/README.md)

## Stavba

Sestavení vychází z instalovaného `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Má 322 původních oblastí, původní vstupní síň s Oprah, 20 původních HAKů a český TLK. Profil Frakční války používá stejný modul a vlastní rozehraný stav.

```bash
python3 systemy/frakce/postav.py --base "/cesta/Kandelabrie201126.mod" \
  --game "/cesta/Neverwinter Nights Enhanced Edition/game" \
  --compiler "/cesta/nwn_script_comp" --output "/cesta/Kandelabrie - Frakcni valky.mod"
```

[Stavba a zapojení skriptů](postav.py) · [Nastavení samostatného profilu](profil.py) · [Zdroj půdorysů](podklady/mapy.py)

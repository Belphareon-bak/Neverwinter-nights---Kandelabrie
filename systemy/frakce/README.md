# Kandelábrie I · Frakční války

Pět spolků soupeří o otisky dílů Nebeské koruny. Každý má v Kandelábrii vlastní sídlo, gildmistra a schránu. Hráči vstupují do spolků přes Kroniku PGS, cvičí najaté oddíly a vedou výpady. Spolky bez přihlášených členů podnikají vlastní nájezdy i výpravy za kořistí.

[Otevřít interaktivní atlas tras a obrany](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/) · [Otevřít audit původních hlídek](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/rovnocenne-vypady.html)

[Spolky a zápis](#spolky-a-zápis) · [Otisky a jejich účinek](#otisky-nebeské-koruny) · [Výprava a obrana](#výprava-a-obrana) · [Nábor a výcvik](#nábor-a-výcvik) · [NPC výpady a další události](#npc-výpady-a-další-události) · [Původní Koruna](#původní-nebeská-koruna) · [Stavba](#stavba)

## Spolky a zápis

| Spolek | Sídlo | Kronika | Cechovní přísaha |
| --- | --- | ---: | --- |
| Strážci Kandaháru | Síň slávy | 2 | Mistři nemrtvých (Pale Master) mají vstup zakázaný. |
| Žoldáci | Hlavní komnaty Větrovského hradu | 5 | Spolek přijímá všechna povolání. |
| Odpadlíci | Doupě zla v táboře Odpadlíků | 1 | Spolek přijímá všechna povolání. |
| Rod Olath | Spodní síň chrámu Lloth v Podtemnu | 3 | Paladinové mají vstup zakázaný. |
| Druidové | Gildmistr v Dílnách Hájku, schrána v Hlavním stanu | 4 | Přísahu může složit druid nebo hraničář. |

Od 5. úrovně můžeš u gildmistra vstoupit do jeho místního spolku. První člen spolku bez členů a velitele získá hodnost **Velitel**. Další hráči vstupují jako **Člen**. Důstojník a velitel, tedy hodnosti 5 a 6, vyhlašují výpady a platí posily. Členové se mohou přihlásit k boji, ke záchraně nebo k přepadu hlídky. Změnu členství, pozvánky a přijetí do uzavřených či zpoplatněných gild řeší původní Kronika spolku.

Pravidla povolání platí při rozhovoru s gildmistrem i při přijetí pozvánky v Kronice. Kontrolují se i při použití spolkových oprávnění a bonusů. Každý gildmistr ukazuje držitele a účinky pěti otisků, výpady a zprávy o výpravách za kořistí. U vlastního gildmistra uvidíš soupis najatých oddílů. U cizího můžeš po opuštění boje požádat o návrat k vlastnímu gildmistrovi. [Konfigurace sídel](svet.json) · [Podmínky přijetí](skripty/kf_affil.nss) · [Zápis a pozvánky](skripty/kf_pgs.nss) · [Původní vstupy do Kroniky a ATS](nativni.py)

## Otisky Nebeské koruny

| Dobývaný otisk | Kdo ho drží v nové hře | Kde ho zpočátku dobýt | Účinek při držbě |
| --- | --- | --- | --- |
| **Otisk Korpusu nebeské moci** | Druidové | Hlavní stan v Hájku | +2 k úhybné obraně (Dodge AC) |
| **Otisk Perly nebeské moci** | Strážci Kandaháru | Síň slávy v Kandaháru | +2 k hodům na útok (AB) |
| **Otisk Safíru nebeské moci** | Žoldáci | Hlavní komnaty Větrovského hradu | +2 k Fortitude, Reflexu a Willu |
| **Otisk Opálu nebeské moci** | Odpadlíci | Doupě zla | Automatické Prodloužení u podporovaných kouzel |
| **Otisk Topazu nebeské moci** | Rod Olath | Spodní síň chrámu Lloth | +50 % získaných řemeslných bodů ATS |

**Spolek může držet nejvýš tři z pěti otisků.** Od všech získá jejich jednotlivé účinky každý přihlášený oprávněný člen i mimo sídlo. Po ztrátě otisku se jeho bojový bonus odebere při nejbližší aktualizaci a už seslaná kouzla doběhnou. Opál používá původní metamagii Prodloužení bez přípravy vyššího slotu u kouzel s příslušnou větví v jejich skriptu. Ručně vybraná metamagie má přednost. Topaz přičítá za dva jednotlivé získané body třetí bod a ukládá nedokončenou polovinu pro dané řemeslo. Platí pro běžné přírůstky ATS včetně přímé výrobní odměny. [Bojové účinky](skripty/kf_world.nss) · [Metamagie](skripty/kf_artifact.nss) · [Výplata ATS](nativni.py)

**Místo dobývání vždy určuje současný držitel.** Po vítězství Olathů nad Strážci najdeš Perlu v chrámu Lloth a členové Olathů získají její +2 k útoku. Gilda s plnou schránou může svolat další hráčský výpad po ztrátě jednoho otisku. Schrány zobrazují přepsanou držbu a systém výsledek hlásí v chatu. [Přehled schrán a výsledek výpadu](skripty/kf_world.nss) · [Zápis a kontrola kapacity](skripty/kf_store.nss)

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
| Druidský Hájek | Brána z jeskyně Starého Hvozdu | Strážce Hájku | Přes Hájek k cechovním dveřím a dál do Hlavního stanu. Po pádu brány se dveře otevřou účastníkům útoku. |

Půdorysy v balíčku jsou v `podklady/napojeni-a-pudorysy.html`. Ukazují sedm nástupů, jejich varianty, původní přechody, pozice raidových hlídek a rozmístění obránců u schrány. [Porovnání přístupů](trasy.md) · [Souřadnice bran a stanovišť](svet.json)

Další návrh rozpracovává pevnou obranu, přístavní trasy Kandaháru, severojižní chodbu G–H ve Větrově a přesun původních strážců artefaktu do DM místnosti. [Návrh nové obrany a tras](trasy.md#návrh-nové-obrany-a-tras)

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

**Autonomní nájezdy.** Plánovač vybírá útočící spolek z těch, které právě nemají žádného přihlášeného oprávněného člena. Zohledňuje rozdíl v držbě, poslední útok a náhodu. Zvyšuje šanci, že bohatšího držitele napadne slabší gilda. Odpadlíci, Olathové a druidové častěji míří na komisaře.

Po krátkém svolání bojují vytvořené NPC skupiny v cílovém sídle. Útočící oddíl má tři nebo čtyři jednotky. Bez přihlášených členů se použije 10. úroveň. Jinak vychází odhad z úrovní přihlášených členů ostatních spolků, zaokrouhlených po pěti s limitem 20. Posádku mohou doplnit domácí najaté stráže. Přeživší útočník musí po porážce obrany dojít ke schráně nebo komisaři. [Výběr útočníka a cíle](skripty/kf_world.nss)

**Zajetí a záchrana komisaře.** Po úspěšném přepadu je komisař v kleci v sídle vítěze. Po dobu zajetí se spolku zastaví nábor posil. Kdokoliv z jiného zapojeného spolku než věznitel se může u vlastního gildmistra přihlásit k záchraně a přesunout se ke kleci. Porazí dva strážné a použije klec. Osvobozený komisař se vrátí domů a jeho spolek získá 5 bodů zásob. Bez zásahu po 15 minutách sám unikne při střídání stráží. Systém vede jednoho zajatce současně. [Zajetí a návrat](skripty/kf_world.nss#L431) · [Podmínky záchrany](skripty/kf_interact.nss#L23)

**Výpravy za kořistí.** Každý spolek může při nepřítomnosti členů jednou za 24 hodin reálného času vyslat oddíl k jedné ze dvou náhodně vybraných skrýší v okolí. Strážci hledají ve Starém Kandaháru, žoldáci na Cestě do Větrova, Odpadlíci v Temném lese, Olathové na drowím předměstí a druidové v Hustém lese. Aktivní směr a oblast hlásí gildmistři.

Jakmile se přiblíží první živá skupina hráčů, vzniknou 2 NPC proti jednomu hráči, 3 proti dvojici a nejvýš 4 proti větší skupině. Úroveň vychází z průměru hráčů v blízké družině a používá stupně 5 až 30. Oddíl jde k pokladu a vrací se. Zpočátku je neutrální a brání se při napadení. Kdo otevře plnou skrýš první, získá zlato. Když ji před hráčem vybere NPC oddíl, skrýš je prázdná a spolek dostane 3 zásoby, nejvýš do 40. V nepřítomnosti pozorovatelů se výprava vyhodnotí po čtyřech minutách a návrat trvá další tři. Odběr je jednorázový a stav přežije restart. [Cesty, časování a odměna](svet.json) · [NPC a skrýše](skripty/kf_expedition.nss)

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

Předměty A až E tvoří fyzickou Korunu a mají popisné texty. Jejich šablony mají prázdný seznam předmětových vlastností. **Tajemný pergamen** (`art_nebkor_l_res`) otevírá návod ke spojení nebo rozpojení. Strážné kameny, například **Kámen Olathů**, slouží k aktivaci podstavce příslušného spolku. Ve Frakčních válkách mají všech pět dílů vlastní dobývaný otisk.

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

V profilu hry se do `database/k1_war_v1.sqlite3` ukládá držba, zásoby, rozehraný výpad, výpravy za kořistí, ztráty, zajatec, historie a soupis najatých oddílů. Kronika eviduje příslušnost a hodnost postav. Převod držby a výsledek nájezdu se potvrzují ve stejné transakci. Aktualizace doplní druidy s Korpusem. Při staré držbě nad nový limit dostanou přednost domácí otisk a případný cíl rozběhnutého raidu. Přebytečný otisk se vrátí své domovské gildě, případně přejde ke gildě s nejnižší držbou, která má ve schráně místo.

Po restartu se bojiště obnoví z uložené fáze a počítá s padlými obránci. Časové lhůty používají skutečný čas. Aktivní hlavní výpad se vyhodnocuje každé dvě sekundy a výpravy za kořistí každé tři sekundy. [Databáze](skripty/kf_store.nss) · [Soupis smluv](skripty/kf_roster_db.nss) · [Start modulu](skripty/kf_load.nss)

V balíčku jsou průchody předchozími nájezdy v `overeni/pochod` a nové snímky, srovnání tras a běhy pěti spolků v `overeni/pet-spolku`. [Postup zkoušek](testy/README.md)

## Stavba

Sestavení vychází z instalovaného `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Má 322 původních oblastí, původní vstupní síň s Oprah, 20 původních HAKů a český TLK. Profil Frakční války používá stejný modul a vlastní rozehraný stav.

```bash
python3 systemy/frakce/postav.py --base "/cesta/Kandelabrie201126.mod" \
  --game "/cesta/Neverwinter Nights Enhanced Edition/game" \
  --compiler "/cesta/nwn_script_comp" --output "/cesta/Kandelabrie - Frakcni valky.mod"
```

[Stavba a zapojení skriptů](postav.py) · [Nastavení samostatného profilu](profil.py) · [Zdroj půdorysů](podklady/mapy.py)

# Průvodce Hvězdárnou

Průvodce popisuje funkci zařízení a průběh střetů. [Přehled dungeonu](README.md) · [Půdorysy a místa nálezu knih](podklady/README.md)

## Mechanismy

### Dolní okruh

- **Chodby clon.** V označeném pásu výboj udeří okamžitě. Paprsková chodba dává 102 božského zranění, Stará filtrovna 93 mrazivého a Archiv 108 ohnivého. Reflex DC 29, 28 a 29 v uvedeném pořadí půlí zranění. Tři samostatná tlačítka rozvaděče odstaví zleva Paprskovou chodbu, Starou filtrovnu a Archiv. Svítí pouze tlačítko odstavené větve. Opětovný stisk nebo uplynutí jedné herní hodiny větev obnoví. Každou větev ovládá i místní páka za posledním pásem.
- **Zkušebna a Kopule.** Spoušť zkušební optiky na pět sekund promítne dvě skupiny čárek. Čelem ke stupnici platí levá bledá skupina pro východní clonu a pravá zlatavá pro západní. Počet čárek určuje jednu z poloh **I–V**. Záměnu stran popisuje optikův sešit. Refraktor zkontroluje obě strany. Při shodě otevře průchod na Schody a při chybě vyšle výboj.

### Horní okruh

| Pečeť | Kde ji získat |
| --- | --- |
| Kotva | Horní dílna. Stejnopis leží v pracovně správkyně. |
| Křídlo | Bouřná podesta na Schodech do nebe. Hlídá ji Bouřný vír. |
| Kopí | Svatyně Kopí na Visutých ochozech. Hlídá ji Kopiník. |
| Lucerna | Svatyně Lucerny na Visutých ochozech. Hlídá ji Světlonoš. |

**Brána tří paprsků.** Čelem k bráně je západ vlevo. Rozpis z tábora určuje Ravelovu pečeť pro západní sloup. Druhá z uvedené dvojice je Petrova pečeť pro závoru. Zápis od paty schodů určuje prostřední dvojici a východní pečeť. Protokol u brány říká, jaký znak nastavit na západě a východě. U každého sloupu nastav páčkou jeden ze znaků Srpek měsíce, Hvězda a Slunce. Písařův pult uchovává opisy nalezených stop a vedlejší mechanismus vrací ztracené pečetě, které výprava už získala. Sestava se losuje pro každou výpravu. [Logika losu a pečetí](skripty/hvd_core.nss)

**Ochozy a schody.** Protivítr zpomaluje o 15 %. Volnost pohybu zpomalení ruší. Na posledním úseku Visutých ochozů před východním vstupem do Předbraní čeká jedna další elitní hlídka.

**Zápisy.** Kliknutím na knihu na stole nebo pultu získáš opis do inventáře. V Předbraní vyzvedneš protokol i kliknutím přímo na písařův pult. V pracovně je zápis v psacím stole, kde se po vyzvednutí objeví další výtisk. Každá postava může získat výtisk pro aktuální výpravu. Tři vodítka k bráně odpovídají jejímu losu.

**Ithren a Poslední lucerna.** Ithren nabízí odchod, čestnou zkoušku nebo ostrý boj. V čestné zkoušce skloní čepel při 23 % životů a nabídne klíč k opravě. Při ostrém boji od poloviny životů povolává Valkýry po dvojicích, celkem šest. Po porážce poslední dvojice mu každá dokončená výseč sníží AC o 4 na šest sekund. Nabitá lucerna jednou za kolo sesílá Sluneční paprsek (*Sunbeam*). Páka u lucerny nebo přenosné zrcadlo v patici pod schodištěm odkloní paprsek. Přenosné zrcadlo je v pouzdře ve Zkušebně. [Chování Ithrena a lucerny](skripty/hvd_final.nss)

### Odbočky a odměny

- **Světelný servis.** Ithrenův klíč otevírá dveře v Chodbách clon. Otevření dveří odhalí dosud černou servisní chodbu. Čtrnáct mosazných pák natáčí zrcadla, hranol a směšovač. Původní přívod i modrá větev končí v suti. Sleduj paprsky přes mezilehlá zrcadla a veď červenou a modrou do směšovače. Zelený paprsek projde rozřazovacím zrcadlem k pojistce a otevře výstupní clonu. Předávací zrcadlo pošle výslednou purpurovou skrz clonu. Až dorazí ke světlovodu, tabulka rozsvítí purpurový otisk a zelenou potvrzovací kontrolku. Úspěch utiší protivítr do konce výpravy a rozežene přítomné hlídky. Při restartu se střídá pět sestav. Hlídky se vrátí po ústupu celé družiny do tábora. [Oprava světla](skripty/hvd_refraction.nss)
- **Pracovna a sejf.** Spáru na Výstupové římse otevře klíč správkyně nebo aktivní Hledání s DC 55. Pracovnu odhalí otevření dveří nebo jejich rozbití. Klíč funguje z obou stran a vypne pasti v přilehlé chodbě. Použití klíče ve skalní spáře vypne ochranu na straně římsy ještě před vstupem. Obě chodby chrání řetězový blesk 60d6 a mráz 75d6. Podlahové pasti mají DC 25 na odhalení a 60 na zneškodnění. Žíravý plyn za 50d4 kyselinou každé kolo po dobu 20 kol je u dveří od římsy. Má DC 23 na odhalení a 70 na zneškodnění. Pákou zevnitř lze přívod zavřít. Dveře na konci štoly od Visutých ochozů nemají vlastní past a dají se rozbít. Mají 500 HP a tvrdost 30. Zámky lze z chodby vypáčit s DC 75. Každá výprava má vlastní heslo sejfu. V devíti zápisech najdi trojice pod podpisem S. V. První číslo označuje slovo v Deníku hvězdárny z Kopule, druhé písmeno v tomto slově a třetí jeho pozici v hesle. Výsledných devět písmen lze zadat bez mezer a diakritiky. Každá živá postava do osmi metrů od otevřeného sejfu dostane jednou za restart 6 000–8 000 zl., drahokam a svitek. Jeden vylosovaný kus výbavy si vyzvedne ze sejfu podle jména na předmětu. [Detail pracovny](podklady/README.md#pracovna-správkyně)
- **Kořist v zařízení.** Otevři vybrané police, stoly, koše a bedny. V některých policích je svitek kouzla 6.–9. stupně, v zásuvkách a stolech drahokam a v koších nebo bednách 150–450 zl. Obsah se znovu losuje po restartu modulu. [Soupis prohledávatelných míst](zdroje/loot.py)

### Výbava ze sejfu správkyně

Pro základní výbavu platí první splněná podmínka v tabulce. Výbavu ze sejfu lze nosit a používat od 30. úrovně postavy. Prsten dává jeden bonusový slot každé úrovně kouzel vybraného povolání. Bard má sloty 1.–6. úrovně, ostatní uvedení sesilatelé 1.–9. úrovně.

| Podmínka | Možné předměty |
| --- | --- |
| Mnich má alespoň pětinu všech úrovní. | Bojové duhové rukavice, opasek, amulet a kápě hvězdného mnicha. |
| Čaroděj, zaklínač a bard mají dohromady alespoň polovinu úrovní. | Róba hvězdopravce, Prsten správkyně, Hůl Bigbyho rukou a čelenka nebeského vidění. Rozhoduje povolání s nejvíce úrovněmi. Při shodě má přednost čaroděj, pak zaklínač a bard. |
| Klerik nebo druid sám dosahuje alespoň poloviny úrovní. | Amulet nebeské stezky, Prsten správkyně a čelenka nebeského vidění. Při shodě rozhodne klerik. |
| Základní Obratnost převyšuje základní Sílu. | Róba, kápě, opasek a rukavice noční hlídky. |
| Ostatní postavy | Zbroj, pavéza, přilbice a opasek hvězdné stráže. |

Postavě s úrovněmi čaroděje, zaklínače nebo barda se do hranice poloviny započítá také postup kouzel Bledého mistra, jeden bod za každou lichou úroveň tohoto povolání.

Do stejného losu přibývají předměty pro vybraná povolání. Paladin a šampion Torma mají šanci na zbraň svatého mstitele podle Zaměření na zbraň. Vrah a hraničář mohou získat duhovou zbraň podle Zaměření na zbraň. Hraničář se Zaměřením na krátký nebo dlouhý luk má v losu odpovídající luk hvězdných lučištníků. Luk hvězdných lučištníků je v losu i pro mystického lučištníka. Trpasličí obránce má v losu duhovou pavézu a harfeník harfu Bigbyho rukou. [Vlastnosti předmětů](zdroje/sejf.py) · [Výběr kořisti](skripty/hvd_treasure.nss)

Krátké i dlouhé luky ze sejfu mají Mighty +7. Se šípy tak mohou využít až +7 z modifikátoru Síly ke zranění.

### Ithrenovy odměny

Po ohlášení opravy si postava vybere **jednu hlavní odměnu** a k tomu **jeden iounský kámen**. Hlavní odměnou je zbraň, kniha, nebo u měňavce také pečeť. Po potvrzení výběru předá Ithren oba předměty rovnou do inventáře. Odměnu může postava získat jednou za restart modulu. Zbraně mají astrální záři a od 30. úrovně je může používat pouze postava, které je Ithren daroval. Zbraň může kdokoli položit, sebrat nebo prodat. Kniha vyžaduje celkový Čarozpyt 30 včetně bonusů z výbavy a zvolené epické kouzlo sesílá jednou mezi odpočinky. [Výběr a předání odměny](skripty/hvd_prizes.nss)

| Zbraň s vylepšením +5 | Celkový předmětový útok | Božské zranění | Ničivý kritický zásah |
| --- | ---: | ---: | ---: |
| Malá | +6 | 2k6 | 2k8 |
| Střední | +6 | 2k6 | 2k10 |
| Velká | +6 | 2k8 | 4k6 |
| Rukavice mnicha | +6 | 2k6 | 2k8 |
| Krátký luk nebeské hlídky | +6 | 2k6 ze šípu | 2k8 |
| Dlouhý luk nebeské hlídky | +6 | 2k6 ze šípu | 2k10 |

Ithren nabízí dýku, krátký meč, kukri, kamu, ruční sekeru, lehké kladivo, lehký palcát, srp, dlouhý meč, rapír, šavli, katanu, jedenapůlruční meč, bitevní sekeru, trpasličí válečnou sekeru, válečné kladivo, lehký cep, řemdih, kyj, kopí, halapartnu, obouruční meč, velkou sekeru, těžký cep, kosu, bojovou hůl, rukavice mnicha a oba luky nebeské hlídky. Oba luky mají Mighty +7 a Ostrost s rozsahem kritického zásahu 19–20/×3. Střílejí vlastními neomezenými šípy. [Ithrenův katalog zbraní](zdroje/loot.py)

**Měňavcova božská pečeť.** Od 30. úrovně ji měňavec může před proměnou aktivovat až dvakrát za odpočinek. Při zásahu zbraní nebo přirozeným útokem se základní kostky tohoto útoku hodí i pro božské zranění. Například železný golem přidá 2k10 božského zranění. Účinek trvá do konce podoby. [Účinek pečeti](skripty/hvd_shape_seal.nss)

Iounský kámen je přenosný, zabírá 2×2 políčka a lze jej použít od 10. úrovně. Barva runy na přívěsku určuje účinek. Po použití v téže barvě obíhají kolem postavy světelné kuličky. Každá postava může mít jeden aktivní kámen a účinek skončí po dokončení odpočinku. Na výběr je +2 k vybrané vlastnosti, +2 k obrannému číslu jako úhybný bonus, +5 ke všem záchranným hodům, odolnost 15 proti vybranému elementu nebo +10 fyzického zranění při zásahu zbraní. Úhybný bonus se uplatní při vyhodnocení útoku i u postavy na stropu úhybných bonusů výstroje. [Účinky kamenů](skripty/hvd_ioun.nss)

## Protivníci

| Protivník | Kde a jak bojuje |
| --- | --- |
| Strhávač | Rychle zkracuje vzdálenost a útočí plošným vírem (*Whirlwind*). |
| Vrhač | Útočí elektřinou zdálky a drápy zblízka. |
| Spřádač | Chrání spojence a používá *Spell Mantle*. |
| Bouřný vír | Chrání Křídlo. Při zrození kolem něj krátce rotuje spirála. V boji může seslat *Storm of Vengeance* třikrát s odstupem alespoň 8 sekund. Má imunitu vůči jedu a nemocem, přijímá 50 % elektrického a 125 % zvukového zranění. |
| Kopiník | Stráží Pečeť kopí astrálním kopím +5. Zásah vyznačeného pásu nastane po 3,4 s. Během přípravy výpadu Kopiník dál útočí. Na začátku pronese posílenou Modlitbu s bonusem +3 pro spojence a postihem −3 pro nepřátele. Střídá Improved Disarm a Improved Knockdown. Disciplínu má +63 v doporučené a +68 ve velmi těžké obtížnosti před Modlitbou. Jeho zbroj vrací nepříteli desetinu přijatého zranění jako magický odraz. |
| Světlonoš | Kouzelník 40. úrovně stráží Pečeť lucerny. Před bojem sesílá Zrychlení a Elementární štít. Po úvodních kouzlech střídá Sluneční výboj, Isaacovu větší bouři střel, Řetězový blesk a Firebrand. Poslední tři sesílá s metamagickou schopností Zmocněné kouzlo. Zblízka používá Hranolový proud. Proti magické ochraně použije Velké prolomení kouzel. |
| Strážce pracovny | Jeden duch v podobě Bojového ďasa má 1 500 životů a trvalé Zrychlení. Střídá útoky obouručním mečem s Řetězovým bleskem, Bigbyho sevřenou pěstí a Velkým prolomením kouzel. Oba přístupy do pracovny sdílejí jeden střet s obnovou nejdřív po 600 sekundách od porážky. |
| Ithren a Jízda Valkýr | Solar je paladin 40. úrovně s Charismatem 30. Nosí Svatého mstitele a používá Božský štít, Božskou sílu a Božskou moc. Má imunitu vůči božskému zranění, kritickým a zákeřným zásahům, pohltí 10 % fyzického a 30 % kyselinového, chladového, elektrického, ohnivého a zvukového zranění. Valkýry při ostrém boji využívají 50% skrytí. |

**Stanoviště.** Elitní verze větrných protivníků číhají v horním okruhu. Vstup do pásu stanoviště spouští skupinu o 2–4 protivnících podle družiny v oblasti. Jakmile hlídka naváže boj, sleduje ustupující postavu po průchozích částech lokace. Stanoviště se obnoví po návratu celé družiny do Horského tábora. Získané pečetě a nastavení hádanek zůstávají v platnosti. [Šablony protivníků](zdroje/content.py) · [Bojové skripty](skripty/hvd_combat.nss) · [Pravidla výskytu](skripty/hvd_core.nss)

**Obtížnost.** Pult u nástupu v Horském táboře nabízí doporučenou obtížnost pro úrovně 35–40 a velmi těžkou pro sehranou družinu. Odchod z tábora uzamkne volbu pro celou výpravu. Nová výprava začíná s doporučenou obtížností. Velmi těžká přidává větrným tvorům a nebeským hlídkám 40 % maximálních životů a 4 AC, posiluje jejich útoky a Světlonoš si při nízkém zdraví obnoví kouzelný plášť. Strážce pracovny má pevnou sílu.

Větrní protivníci včetně Bouřného víru mají 30% skrytí proti útokům zblízka i na dálku a přijímají o 20 % více božského zranění. Běžný i elitní Strhávač přijímají 125 % zvukového zranění i v kouzlu Ticho. [Naměřené HP, AC, AB a záchranné hody v obou obtížnostech](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/dungeony/hvezdarna-druheho-nebe/podklady/xp-matice.html#protivnici) · [Vliv kouzla Ticho](skripty/hvd_sonic_guard.nss)

Běžné a elitní větrné hlídky mají Výdrž +42. Proti Devastačnímu kritickému zásahu s TO 49 u nich po potvrzeném kritickém zásahu selže 30 % hodů na Výdrž. Bouřný vír má Výdrž +50, takže dosahuje TO 49 už před přičtením hodu. [Šablony protivníků](zdroje/content.py)

**Zkušenosti.** Hvězdárna má vlastní křivky podle úrovně postavy. Běžná hlídka dává sólové postavě 110 XP na LVL 30, 60 XP na LVL 35 a 27 XP na LVL 38. Elitní hlídka dává na stejných úrovních 115, 96 a 85 XP. Strážci pečetí mají k elitní křivce 15 XP navíc, Ithren 35 XP. Obě obtížnosti mají stejné XP za zabití. V Kandelábrii I se uplatní pravidla družiny a bonus za poslední zásah. [Matice XP podle protivníka a úrovně](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/dungeony/hvezdarna-druheho-nebe/podklady/xp-matice.html) · [Přidělování zkušeností](skripty/hvd_xp.nss)

**Horský přístup z Kandelábrie.** V Rozsedlině žijí mraziví obři, obři Mrakové a prastaří vzdušní elementálové. Velikost jejich skupin určuje nativní encounter podle úrovně a složení družiny, do limitu 3–5 nepřátel podle stanoviště. Na jižní odbočce hlídají obři staré kotviště. Bílý drak má vlastní stanoviště výš ve svahu a přichází sám. U ohniště před kamenným stanovištěm v Táboře se odpočívá a peče maso podle pravidel Kandelábrie. [Mapa horského přístupu](podklady/README.md#přístup-z-kandelábrie-i)

## Obnova výpravy

- V **samostatné Hvězdárně** začíná další výprava založením nové místní hry.
- V **Kandelábrii I** se hlavní úkol, pečetě, hádanky a poklady obnoví při restartu modulu. Při návratu celé družiny do tábora se obnoví stanoviště protivníků. [Pravidla obnovy](skripty/hvd_core.nss)

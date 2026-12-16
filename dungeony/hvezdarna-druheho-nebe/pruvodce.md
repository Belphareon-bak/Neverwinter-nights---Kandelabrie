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

- **Světelný servis.** Ithrenův klíč otevírá dveře v Chodbách clon. Otevření dveří odhalí dosud černou servisní chodbu. Soustavou zrcadel se vede světlo kolem závalu. Červená s modrou dávají purpurovou pro lucernu. Zelené světlo osvítí čidlo a otevře výstupní clonu. Tabulka zvlášť potvrdí otevření clony a odeslání světla. Úspěch utiší protivítr do konce výpravy a rozežene přítomné hlídky. Běžné hlídky se vrátí při novém vstupu do vyprázdněné oblasti. [Oprava světla](skripty/hvd_refraction.nss)
- **Pracovna a sejf.** Spáru na Výstupové římse otevře klíč správkyně nebo aktivní Hledání s DC 55. Pracovna se odkryje otevřením prvních dveří. Klíč funguje z obou stran a vypne plyn i podlahové pasti v přilehlé chodbě. Použití klíče ve skalní spáře vypne ochranu na straně římsy ještě před vstupem. Od římsy i od Visutých ochozů chrání vstup řetězový blesk 60d6, mráz 75d6 a žíravý plyn za 50d4 kyselinou každé kolo po dobu 20 kol. Podlahové pasti mají DC 25 na odhalení a 60 na zneškodnění. Dveře mají DC 23 na odhalení plynu, 70 na jeho zneškodnění a 75 na vypáčení zámku z chodby. Pákou zevnitř lze přívod plynu zavřít. Každá výprava má vlastní heslo sejfu. V devíti zápisech najdi trojice pod podpisem S. V. První číslo označuje slovo v Deníku hvězdárny z Kopule, druhé písmeno v tomto slově a třetí jeho pozici v hesle. Výsledných devět písmen lze zadat bez mezer a diakritiky. Každá živá postava do osmi metrů od otevřeného sejfu dostane jednou za výpravu 6 000–8 000 zl., drahokam a svitek. Svůj předmět +5 si vyzvedne ze sejfu podle jména na předmětu. Los zohledňuje převládající povolání a poměr Obratnosti k Síle. [Detail pracovny](podklady/README.md#pracovna-správkyně) · [Výpočet kořisti](skripty/hvd_treasure.nss)
- **Kořist v zařízení.** Otevři vybrané police, stoly, koše a bedny. V některých policích je svitek kouzla 6.–9. stupně, v zásuvkách a stolech drahokam a v koších nebo bednách 150–450 zl. Obsah se znovu losuje při nové výpravě. [Soupis prohledávatelných míst](zdroje/loot.py)

### Ithrenovy odměny

Po ohlášení opravy si postava vybere **jednu zbraň nebo knihu** a k tomu **jeden iounský kámen**. Po potvrzení výběru předá Ithren oba předměty rovnou do inventáře. Za další dokončenou výpravu může postava získat odměnu po uplynutí 24 skutečných hodin od posledního převzetí. Zbraně a knihy jsou vázané na postavu. Kniha sesílá zvolené epické kouzlo jednou mezi odpočinky. [Výběr a předání odměny](skripty/hvd_prizes.nss)

| Zbraň +5 | Božské zranění | Ničivý kritický zásah |
| --- | ---: | ---: |
| Malá | 1k8 | 2k8 |
| Střední | 1k10 | 2k10 |
| Velká | 2k6 | 4k6 |
| Rukavice mnicha s útočným bonusem +5 | 2k4 | 4k4 |

Iounský kámen je přenosný a lze jej použít od 15. úrovně. Každá postava může mít jeden aktivní kámen a účinek skončí po dokončení odpočinku. Na výběr je +2 k vybrané vlastnosti, +2 k obrannému číslu jako úhybný bonus, +5 ke všem záchranným hodům, odolnost 10 proti vybranému elementu nebo odolnost 10 proti drtivému, bodnému i sečnému zranění. [Účinky kamenů](skripty/hvd_ioun.nss)

## Protivníci

| Protivník | Kde a jak bojuje |
| --- | --- |
| Strhávač | Rychle zkracuje vzdálenost a útočí plošným vírem (*Whirlwind*). |
| Vrhač | Útočí elektřinou zdálky a drápy zblízka. |
| Spřádač | Chrání spojence a používá *Spell Mantle*. |
| Bouřný vír | Chrání Křídlo. Při zrození kolem něj krátce rotuje spirála. V boji může seslat *Storm of Vengeance* třikrát s odstupem alespoň 8 sekund. Má imunitu vůči jedu a nemocem, přijímá 50 % elektrického a 125 % zvukového zranění. |
| Kopiník | Stráží Pečeť kopí astrálním kopím +5. Když namíří kopí vpřed, po 3,4 s zasáhne vyznačený pás dlouhý 10 m. Před útokem lze ustoupit stranou. Na začátku pronese posílenou Modlitbu s bonusem +3 pro spojence a postihem −3 pro nepřátele. Střídá Improved Disarm a Improved Knockdown. Disciplínu má +63 v doporučené a +68 ve velmi těžké obtížnosti před Modlitbou. Jeho zbroj vrací nepříteli desetinu přijatého zranění jako magický odraz. |
| Světlonoš | Kouzelník 40. úrovně stráží Pečeť lucerny. Získá kouzelný plášť a střídá Epic Warding, Mordenkainenovo rozpojení, Velkou zkázu, Pekelnou kouli, Sluneční výboj, Isaacovu větší bouři střel, Řetězový blesk a Velké prolomení kouzel. Spell Breach sundá kouzelný plášť. Varování dává čas ustoupit za sloup nebo z vyznačeného kruhu. |
| Ithren a Jízda Valkýr | Solar varuje před zásahem do výseče. Má imunitu vůči kritickým a zákeřným zásahům, pohltí 10 % fyzického a 30 % kyselinového, chladového, elektrického, ohnivého a zvukového zranění. Valkýry při ostrém boji využívají 50% skrytí. |

**Stanoviště.** Elitní verze větrných protivníků číhají v horním okruhu. Vstup do pásu stanoviště spouští skupinu o 2–4 protivnících podle družiny v oblasti. Jakmile hlídka naváže boj, sleduje ustupující postavu po průchozích částech lokace. Běžné větrné hlídky se připraví na další vstup po odchodu posledního hráče z oblasti, i po opravě lucerny. Jedineční strážci vydaných pečetí se obnoví s novou výpravou. [Šablony protivníků](zdroje/content.py) · [Bojové skripty](skripty/hvd_combat.nss) · [Pravidla výskytu](skripty/hvd_core.nss)

**Obtížnost.** Pult u nástupu v Horském táboře nabízí doporučenou obtížnost pro úrovně 35–40 a velmi těžkou pro sehranou družinu. Odchod z tábora uzamkne volbu pro celou výpravu. Nová výprava začíná s doporučenou obtížností. Velmi těžká přidává protivníkům 40 % maximálních životů a 4 AC, posiluje útoky a Světlonoš v ní opakuje epická kouzla.

Větrní protivníci včetně Bouřného víru mají 30% skrytí proti útokům zblízka i na dálku a přijímají o 20 % více božského zranění. Běžný i elitní Strhávač přijímají 125 % zvukového zranění i v kouzlu Ticho. [Naměřené HP, AC, AB a záchranné hody v obou obtížnostech](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/dungeony/hvezdarna-druheho-nebe/podklady/xp-matice.html#protivnici) · [Vliv kouzla Ticho](skripty/hvd_sonic_guard.nss)

Běžné a elitní větrné hlídky mají Výdrž +42. Proti Devastačnímu kritickému zásahu s TO 49 u nich po potvrzeném kritickém zásahu selže 30 % hodů na Výdrž. Bouřný vír má Výdrž +50, takže dosahuje TO 49 už před přičtením hodu. [Šablony protivníků](zdroje/content.py)

**Zkušenosti.** Hvězdárna má vlastní křivky podle úrovně postavy. Běžná hlídka dává sólové postavě 110 XP na LVL 30, 60 XP na LVL 35 a 27 XP na LVL 38. Elitní hlídka dává na stejných úrovních 115, 96 a 85 XP. Strážci pečetí mají k elitní křivce 15 XP navíc, Ithren 35 XP. Obě obtížnosti mají stejné XP za zabití. V Kandelábrii I se uplatní pravidla družiny a bonus za poslední zásah. [Matice XP podle protivníka a úrovně](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/dungeony/hvezdarna-druheho-nebe/podklady/xp-matice.html) · [Přidělování zkušeností](skripty/hvd_xp.nss)

**Horský přístup z Kandelábrie.** V Rozsedlině žijí mraziví obři, obři Mrakové a prastaří vzdušní elementálové. Velikost jejich skupin určuje nativní encounter podle úrovně a složení družiny, do limitu 3–5 nepřátel podle stanoviště. Na jižní odbočce hlídají obři staré kotviště. Bílý drak má vlastní stanoviště výš ve svahu a přichází sám. U ohniště před kamenným stanovištěm v Táboře se odpočívá a peče maso podle pravidel Kandelábrie. [Mapa horského přístupu](podklady/README.md#přístup-z-kandelábrie-i)

## Obnova výpravy

- V **samostatné Hvězdárně** začíná další výprava založením nové místní hry.
- V **Kandelábrii I** musí poslední postava opustit Hvězdárnu přes tábor do Rozsedliny. Při dalším příchodu z Rozsedliny do tábora se obnoví pečetě, stanoviště a nastavení mechanismů. Otevřené dveře pracovny se znovu zamknou a zajistí plynem při zavření. Klíč správkyně zůstává v inventáři. [Skript obnovy v Kandelábrii](napojeni/skripty/kxh_expedition.nss)

# Průvodce Hvězdárnou

Průvodce popisuje funkci zařízení a průběh střetů. [Přehled dungeonu](README.md) · [Půdorysy a místa nálezu knih](podklady/README.md)

## Mechanismy

### Dolní okruh

- **Chodby clon.** Paprsková chodba, Stará filtrovna a Archiv mají každý vlastní nebezpečný pás. Světlá ryska předem vyznačí dráhu výboje. Za posledním pásem větve je páka, která tuto větev vypne na **jednu herní hodinu**. Tři kontrolky rozvaděče v ohlašovně ukazují odstávky zleva ve stejném pořadí.
- **Zkušebna a Kopule.** Spoušť zkušební optiky na pět sekund promítne zlatavé a bledé rysky. Každá clona v Kopuli má pět poloh **I–V**. Refraktor zkontroluje obě strany. Při shodě otevře průchod na Schody a při chybě vyšle výboj.

### Horní okruh

| Pečeť | Kde ji získat |
| --- | --- |
| Kotva | Horní dílna. Stejnopis leží v pracovně správkyně. |
| Křídlo | Bouřná podesta na Schodech do nebe. Hlídá ji Bouřný vír. |
| Kopí | Svatyně Kopí na Visutých ochozech. Hlídá ji Kopiník. |
| Lucerna | Svatyně Lucerny na Visutých ochozech. Hlídá ji Světlonoš. |

**Brána tří paprsků.** Vlož tři pečetě do sloupů, čtvrtou do závory. Každý sloup musí mít jiný znak. Los pro výpravu určí sestavu a rozepíše tři vodítka do zápisů v táboře, na schodech a u písaře. Když se paprsky spojí, zjeví se brána. U písaře lze znovu vyzvednout ztracené pečetě, které výprava už získala. [Logika losu a pečetí](skripty/hvd_core.nss)

**Zápisy.** Po sebrání zápisu se na jeho místě objeví nový stejnopis pro dalšího hráče. V inventáři můžeš mít po jednom výtisku každého zápisu. Tři vodítka k bráně odpovídají aktuálnímu losu výpravy.

**Ithren a Poslední lucerna.** Ithren nabízí odchod, čestnou zkoušku nebo ostrý boj. V čestné zkoušce skloní čepel při 23 % životů a nabídne klíč k opravě. Při ostrém boji od poloviny životů povolává Valkýry po dvojicích, celkem šest. Nabitá lucerna jednou za kolo sesílá Sluneční paprsek (*Sunbeam*). Páka u lucerny nebo přenosné zrcadlo v patici pod schodištěm odkloní paprsek. Přenosné zrcadlo je v pouzdře ve Zkušebně. [Chování Ithrena a lucerny](skripty/hvd_final.nss)

### Odbočky a odměny

- **Světelný servis.** Ithrenův klíč otevírá dveře v Chodbách clon. Soustavou zrcadel se vede světlo kolem závalu. Červená s modrou dávají purpurovou pro lucernu. Zelené světlo osvítí čidlo a otevře výstupní clonu. Tabulka zvlášť potvrdí otevření clony a odeslání světla. Úspěch utiší vítr a skriptované větrné hlídky do konce výpravy. [Oprava světla](skripty/hvd_refraction.nss)
- **Pracovna a sejf.** Spáru na Výstupové římse otevře klíč správkyně z psacího stolu nebo aktivní Hledání s TO 45. Přístup hlídají bodce, mrazivé trysky a dveře s opakovatelnou plynovou pastí. Z chodby lze past zneškodnit s TO 18 a zámek vypáčit s TO 29. Uvnitř pracovny malá neoznačená páka uzavře přívod plynu a k odemknutí je potřeba klíč správkyně. Dveře na Visuté ochozy jsou volné. Devět knih odkazuje trojicemi čísel na slovo a písmeno ve společném deníku a určuje pořadí písmen v hesle. [Detail pracovny](podklady/README.md#pracovna-správkyně)
- **Odměna od Ithrena.** Po ohlášení opravy otevře výběr ze šesti kategorií. Jde o zbraň, zbroj, róbu, helmici, prsten nebo amulet. Export obsahuje prázdné schránky připravené pro vlastní předměty. [Vlastní odměny při sestavení](moduly/README.md#sestavení)

## Protivníci

| Protivník | Kde a jak bojuje |
| --- | --- |
| Strhávač | Rychle zkracuje vzdálenost a útočí plošným vírem (*Whirlwind*). |
| Vrhač | Útočí elektřinou zdálky a drápy zblízka. |
| Spřádač | Chrání spojence a používá *Spell Mantle*. |
| Bouřný vír | Chrání Křídlo, má silnější vír a používá *Storm of Vengeance*. |
| Kopiník a Světlonoš | Strážci svatyní. Kopiník varuje před útokem ve výseči, Světlonoš před přímou světelnou drahou. |
| Ithren a Jízda Valkýr | Solar varuje před zásahem do výseče. Valkýry zasáhnou při ostrém boji. |

**Stanoviště.** Elitní verze větrných protivníků číhají v horním okruhu. Vstup do pásu stanoviště spouští skupinu o 2–4 protivnících podle družiny v oblasti. Běžná stanoviště se obnovují po 450 sekundách souvisle prázdné oblasti. Jedineční strážci vydaných pečetí se obnoví s novou výpravou. [Šablony protivníků](zdroje/content.py) · [Bojové skripty](skripty/hvd_combat.nss) · [Pravidla výskytu](skripty/hvd_core.nss)

Větrní protivníci včetně Bouřného víru mají 30% skrytí proti útokům zblízka i na dálku. [Skript vytvoření protivníka](skripty/hvd_cre_spawn.nss)

**Zkušenosti.** V samostatné hře dává běžný protivník 45 XP, běžný protivník na Schodech nebo Visutých ochozech 65 XP a elitní protivník 95 XP. V Kandelábrii I vypočítává odměnu její systém zkušeností. [Přidělování zkušeností](skripty/hvd_cre_dead.nss)

**Horský přístup z Kandelábrie.** V Rozsedlině žijí mraziví obři, obři Mrakové a prastaří vzdušní elementálové. Velikost jejich skupin určuje nativní encounter podle úrovně a složení družiny, do limitu 3–5 nepřátel podle stanoviště. Na jižní odbočce hlídají obři staré kotviště. Bílý drak má vlastní stanoviště výš ve svahu a přichází sám. U ohniště před kamenným stanovištěm v Táboře se odpočívá a peče maso podle pravidel Kandelábrie. [Mapa horského přístupu](podklady/README.md#přístup-z-kandelábrie-i)

## Obnova výpravy

- V **samostatné Hvězdárně** začíná další výprava založením nové místní hry.
- V **Kandelábrii I** musí poslední postava opustit Hvězdárnu přes tábor do Rozsedliny. Při dalším příchodu z Rozsedliny do tábora se obnoví pečetě, stanoviště a nastavení mechanismů. Pokud zůstaly dveře pracovny otevřené, jejich zámek a past se obnoví při zavření. Klíč správkyně zůstává v inventáři. [Skript obnovy v Kandelábrii](napojeni/skripty/kxh_expedition.nss)

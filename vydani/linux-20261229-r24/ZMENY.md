# Kandelábrie I · r24

Kompletní vydání z 29. 12. 2026 zahrnuje i změny r23 až r23.2. [Instalace](README.md)

## Větrov

- **r24-26** Lanaley ve Větrovském obchodnickém cechu vykupuje kradené předměty. Ostatní obchody zůstaly beze změny.

## Výjimečný mithrilový amulet s onyxem

| Jakost | Výbrus | Obecné OČ | Proti zbraním v r23.2 | Proti zbraním v r24 |
|---|---|---:|---:|---:|
| Běžná | Běžný | +3 | +4 | +4 |
| Běžná | Ideální | +4 | +5 | +5 |
| Výjimečná | Běžný | +4 | +8 | **+5** |
| Výjimečná | Ideální | +5 | +9 | **+6** |

Sloupce proti zbraním uvádějí celkový bonus proti drtivým, bodným a sečným útokům. Obecné OČ už je v nich zahrnuto.

- **r24-01** Běžný výbrus výjimečného amuletu má proti všem třem typům útoků OČ +5. Obecné OČ +4 a požadavek na 16. úroveň zůstávají. Kontrola v klientu
- **r24-02** Ideální výbrus výjimečného amuletu má proti všem třem typům útoků OČ +6. Obecné OČ +5 a požadavek na 22. úroveň zůstávají. Kontrola v klientu
- **r24-03** Starší kusy z r23.2 se opraví při nasazení nebo při přihlášení s nasazeným amuletem. Skript ověřuje identitu předmětu, obecné OČ i všechny tři původní trvalé bonusy. Opakované nasazení hodnoty dál nesnižuje. Předmět zůstává hráči. Pravidlo přepočtu · Výsledky
- **r24-04** V listu Zlatnictví se změnily pouze vlastnosti v J757 a J759. Porovnání řádků · Čtyři varianty v Calcu · Ověření 11 listů

## Další změny zahrnuté od r23.2

- **r24-05** Výstroj pomocníků, VYST-01 až VYST-03 zůstává chráněná i po změně výbavy, obnovení nájmu a postupu na vyšší úroveň. Pomocníci vracejí svěřené věci hráče.
- **r24-06** Prsteny, ATS-01 až ATS-04 uvádějí druh a sílu odolnosti. Všech 44 rubicitových variant včetně obchodního a znaleckého prstenu s jadeitem vyžaduje esenci a chrání proti ohni.
- **r24-07** Výrobky a tabulky, ATS-05 až ATS-07 obsahují opravu velkých zelených bojových rukavic, odstranění neúčinných vlastností a zpřesnění množství surovin i účinků. Původní dílčí report zachycuje stav před r24-01 až r24-04.
- **r24-08** Opakovaná výroba uvolní pohyb po skončení série a zastaví další pokus při poklesu potřebné vlastnosti.

## Vrácení výstroje při ukončení nájmu

- **r24-09** Při propuštění se vrátí také naplněný batoh včetně obsahu. Původní funkce nedokázala přenést plný batoh a pomocník kvůli tomu zůstal najatý. Obsah se teď přenese s batohem právě jednou. Vrací se i hráčovy nasazené věci a volné předměty. Před opravou · Po opravě · Předání batohu myší · Kontrola všech 35 položek
- **r24-10** Při nedostatku místa zůstane nájem aktivní. Hráč si uvolní místo a propuštění zopakuje. Věci při neúspěšném pokusu nespadnou na zem a vracené hromádky se při přenosu nesloučí s hráčovými zásobami. Předmětům včetně obsahu batohu se obnoví původní nastavení možnosti odhození. Zkouška s jediným volným políčkem

V klientu NWN:EE nešlo z výstroje bojovníka nic přetáhnout k hráči, na zem ani do půjčeného batohu. Zkouška zahrnovala i jeho meč odložený v inventáři po výměně za hráčův scimitar. Hráč si mohl svůj scimitar vzít zpátky. Dočasné vyřazení z družiny ponechává nájem i svěřené věci u pomocníka. Snímek odmítnutého přesunu · Postup zkoušek

Kontrola prošla u 160 předloh na úrovních 1 až 40 a při 28 nájmech s celkem 56 zápůjčkami. Zkouška plného batohu prověřila 35 položek uvnitř, samotný batoh, volný štít, hromádku bylin a nasazený meč s prstenem. Po uložení a obnově nájmu i postupu z 21. na 25. úroveň se vrátilo všech 53 kusů. Výsledky · Uložení a postup

## Kladivouni a Železná věž

- **r24-11** Kladivoun v Železné věži i Maug kladivoun v Bílé Žíle mají v obou rukou válečná kladiva **+4 místo +5**. Zachovali si ostrost, vlastnost útok +1 i dodatečné drtivé zranění 1k6. Maug v Bílé Žíle má dál 1k8 ohně. Nová předloha se načítá i s původním balíkem CEP. Způsob, jakým si tvor v boji volí zbraň, se nezměnil.
- **r24-12** Podzemí a Strojovna si ukládají rozpracovanou kombinaci odděleně. Nelze spojit páky ze dvou pater ani si navzájem přerušit postup mezi patry. Původní pořadí zůstala zachována. Strážce kamene M se může znovu vyvolat po 10 minutách.
- **r24-13** V Podzemí otevře správná kombinace silové pole na 10 sekund. Návratová páka funguje také. Při dalším stisku se doba otevření počítá od posledního použití. Před opravou · Po opravě
- **r24-14** V Dlouhé chodbě páky skutečně otevřou a zavřou přiřazené dveře. Průchod přes spouštěcí místo je znovu zamkne. Návratový spínač otevře všechny čtyři a zavře je postupně po 10, 15, 20 a 25 sekundách.
- **r24-15** V Kobkách fungují oba páry pák. Pole se po třech sekundách zavřou a znovu zamknou. Změny ovládání dveří jsou omezené na Železnou věž.

Všech 22 výjimečných mithrilových zbrojí, přileb a štítů ATS zachytilo proti +4 dalších 5 bodů fyzického zranění. Z kontrolních 30 prošlo 22 oproti 27 u +5. Ve srovnávacích bojích bylo zaznamenáno 290 zásahů původními a 290 novými kladivy. Pohlcení se netýká ohně. Podrobnosti a měření · Kontrola

Testy v klientu pokryly všechny páky a návratový spínač. Na serveru prošlo všech 48 pořadí čtyř různých pák. V prázdné oblasti může být zavření opožděné. Při kontrole po návratu byla brána zamčená a zavřená. Nové vyvolání strážce po vypršení blokace bylo vyzkoušeno se zkráceným časovačem pouze v testovací kopii.

## Severní hradiště a Bílá Žíla

- **r24-16** Uruk-hai a vrhač dávají stejné XP jako Olog-hai.
- **r24-17** Volog dává trojnásobek odměny za Olog-haie. Po jeho smrti zůstává dostupný bod návratu Ologů jako před úpravou.
- **r24-18** V probíhající bitvě se Uruk-hai a vrhač vracejí po 600 sekundách na platný bod svého typu. Zrychlený test obnovy · XP v klientu
- **r24-19** Pět Maugů v Bílé Žíle má místo ochrany proti bodnutí zranitelnost 25 %. Při zkoušce na NWServeru dostal každý ze 100 bodů bodného poškození 125. Sečné a drtivé odolnosti zůstaly zachované.

## Taktika pomocníků

- **r24-20** Pomocníci neútočí na truhlu ani dveře s pastí při pokusu o otevření, po selhání zneškodnění ani při ničení okolních objektů. Při zablokování cestou chrání dveře samostatná kontrola. Truhly · Simulace překážky
- **r24-21** Pouhé spatření nepřítele už nepřidá povel k útoku. Tulák při volbě cíle vyhledává protivníka bojujícího s pánem, který nemá imunitu na zákeřný útok. Zranění určuje hra. Srovnání s r22 a dřívější r24
- **r24-22** Bojovník, tulák, mág a klerik mají samostatné bojové skripty. Mág proti Štítu na nižší úrovni volí alternativní kouzlo, proti skupině může použít Firebrand. Zkouška volby
- **r24-23** Služební hůl najatého mága má neomezené použití. Úrovně 1–4 sesílají Magickou střelu, 5–7 dvě seslání současně, 8–13 menší Isaacovu bouři střel, 14–20 větší a 21–30 posílenou větší. Na překryvu má od 14. úrovně přednost vyšší stupeň. Všech 30 úrovní · Postup a omezení testů

## Obranné štíty

- **r24-24** Poškození od ohnivého a kyselinového štítu už samo o sobě nenutí útočníka měnit cíl nebo utéct. Zbroj smrti tento zvláštní útěk nespouštěla ani dříve. Běžný strach a ústup zůstávají. Šest druhů útočníků před opravou a po ní · Kontrola

## Hospodský tulák

- **r24-25** Od 16. úrovně se může při napadení skrýt přímo před nepřítelem a znovu zaútočit. Mezi pokusy je šest sekund. Od 21. úrovně může skrývání zvolit také během boje, když je cílem útoku. Od 26. úrovně zohledňuje i změnu cíle a pokles pod třetinu životů. Zkoušky boje, následování, pastí a zámků · Výsledky


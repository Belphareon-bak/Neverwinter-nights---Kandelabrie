# r23 · Bílá Žíla, pomocníci a chrámová kouzla

[Instalace](README.md) · [Přehled testů bojovníka](overeni/overeni.txt) · [Změněné prostředky](overeni/zmenene-zdroje.txt)

Výsledný modul SHA-256 `7d349100d74896c806a2a3ecdc5961d7f47dd08059dbb9bedd8147e7d6b5feea`  

## A · Hora, byliny a pomocníci

| ID | Změna | Doklad |
|---|---|---|
| r23-01 | Pěšák přidává 1k4 ohně, poručík a seržant 1k6, kladivoun a kapitán 1k8. | Kontrola zdrojů |
| r23-02 | Kapitán má 13 úrovní konstrukta a 15 barda. Při spatření blízkého cíle používá Curse Song a píseň barda s minutovým odstupem mezi pokusy. | Kontrola zdrojů |
| r23-03 | Při aktivaci hlídky je kapitán zaručen bez ohledu na úroveň u náhonu, v pokladnici, zbrojnici, městě, slévárně a Starých dobývkách. V pokladnici stojí za dveřmi. | [Výběr 1–40 a vstup na 21. úrovni](overeni/test-world-final.txt) |
| r23-04 | První zatažení za páku spustí náhon pro oba výtahy a hráč dostane zprávu. | [Jedna interakce](overeni/test-world-final.txt) |
| r23-05 | Z původních čtyř stříbrných rosnatek zůstaly dvě v údolí. Jedna se přesunula do Horské Vesnice a druhá do Severního hradiště. | [Polohy](overeni/kontrola.txt) |
| r23-06 | Při dočasném rozdělení lze ponechat smlouvu a vrátit stejného živého pomocníka oslovením nebo přes náboráře bez další platby. | [Návrat 28 variant](overeni/test-world-final.txt) |
| r23-07 | Dialog výslovně odlišuje trvalé ukončení služby a vrácení věcí od čekání mimo družinu. | Kontrola zdrojů |
| r23-08 | Bojovník zůstává čistým bojovníkem. Získává štěpení od 2., sražení od 4., Expertizu původně od 6. (od změny r23-38 už od 1. úrovně) a odzbrojení od 9. úrovně. Na 10.–14. úrovni přibývají vylepšené varianty a mocný útok. | Kontrola zdrojů |
| r23-09 | Při ohrožení volí bojovník defenzivu podle životů a odhadu soupeřova útoku. Střídá sražení a odzbrojení a proti snadno zasažitelnému cíli zvyšuje poškození. | [Souboje](overeni/test-duel.txt) |
| r23-10 | Mág útočí také Isaacovou bouří střel a Firebrandem. Po vyčerpání kouzel použije zbraň. | [Boj](overeni/test-mag.txt) |
| r23-11 | Mág získal posílení zbraní, atributů, zrychlení, zbroj a vylepšenou neviditelnost podle dostupných kruhů. | [Kniha po úrovních](overeni/urovne-mag.md) |
| r23-12 | Mág a klerik posilují majitele, dalšího blízkého spojence a sebe ze skutečných pozic kouzel. Upřednostňují prodloužené verze. Od 1. úrovně mají třikrát Odolnost. | [Kontrola šablon](overeni/kontrola.txt) |
| r23-13 | Ohnivého zaklínače v hospodách nahradil klerik. Půjčovny zachovávají 24 typů. Víly používají vrozené schopnosti bez metamagie. | Kontrola zdrojů |
| r23-14 | Starší nájmy mají při přepočtu převzít upravená povolání a knihy se zachováním inventáře. Převod skutečné uložené postavy čeká na test. | Kontrola zdrojů |

## B · Dokončení klerika

- **r23-15** Od 1. úrovně má Požehnání, léčení, způsobení zranění a Odolnost. Od 3. prodlužuje Požehnání, od 5. má Modlitbu a ochranu před negativní energií. [Kniha klerika](overeni/klerik-kouzla.md)
- **r23-16** Od 7. přibylo Kouzelné roucho, od 8. ochrana proti smrti, volnost pohybu a větší magická zbraň. Od 10. má odolnost proti kouzlům a Raise Dead, od 15. Resurrection a Greater Restoration. Odolnost neposkytuje úplnou imunitu. [Knihy na serveru](overeni/klerik-book.txt)
- **r23-17** Na úrovních 6, 12, 22 a 24 bere bojovníka. Na 30. úrovni je klerik 26 / bojovník 4. Hůl střídá kladivo, postupně získává sražení, štěpení, vylepšený kritický zásah a specializaci. [Postup](overeni/klerik-promote.txt)
- **r23-18** V boji pomáhá družině, používá Modlitbu, proti vysoké obraně Searing Light a zblízka kladivo. Odstraňuje také paralýzu, jed, nemoc a záporné úrovně. [Léčení](overeni/klerik-care.txt) · [Boj](overeni/klerik-combat.txt)
- **r23-19** Služební opasek od 20. úrovně přidává pozice kouzel III.–V. kruhu. Při postupu se načte před kontrolou kouzel a respektuje svěřený opasek. Výměna může snížit počet pozic. [Pozice](overeni/klerik-slots.txt) · 
- **r23-20** Na 21. úrovni je připraveno devět prodloužených posílení pro každého ze tří členů a plošné Požehnání a Modlitba. Příprava může trvat přes tři minuty. [Zkouška skupiny](overeni/klerik-team.txt)

## C · Pořadí kouzel a bojové zkoušky

- **r23-21** Vylepšená neviditelnost se sesílá až po ostatních cílených posíleních, aby mág neztratil cíl. Na 10. úrovni tak Býčí sílu dostali všichni tři místo jednoho. [Porovnání osmi úrovní](overeni/urovne-druzina.md)
- **r23-22** Doplněna zkouška všech 28 variant na úrovních 1, 5, 10, 15, 20, 25 a 30. Po úpravě pořadí všechny způsobily poškození ve 196 ze 196 případů. Cíl byl nesmrtelný. Test neověřuje přežití ani práci tuláka s pastmi. [Výsledky](overeni/urovne-pomocnici.md)

## D · Hostinští

- **r23-23** Čtyři dialogy hostinských nabízejí v základním rozhovoru „Poradil bys mi, kde si mohu najmout pomocníka?“ Po odpovědi „Chodí mi sem různí žoldnéři, o kterého bys měl/a zájem?“ následuje bojovník, tulák, mág a klerik. [Kontrola vstupů včetně úkolových větví](overeni/dialogy-overeni.txt)

## E · Výkup kořisti

- **r23-24** Kroužková košile noční hlídky +1, Plátové brnění stráže +2 a Hrudní plát pokladní stráže +3 už nenesou příznak krádeže. [Kontrola](overeni/vykup-overeni.txt)
- **r23-25** Při vstupu se tyto starší kusy opravují jednou i v nasazené výstroji. Původ starého příznaku nelze zpětně určit. [Simulace](overeni/vykup-loot.txt)
- **r23-26** Nová neúkolová kořist ze schránek hory se vytváří bez příznaku krádeže. Staré sdílené předměty ATS, ceny a pravidla obchodů se nemění. [58 pozic](overeni/vykup-overeni.txt)

## F · Chrámy

- **r23-27** Bratr Matěj ve Větrovském opatství nabízí placená kouzla podle Kandaháru. 
- **r23-28** Kněžka Zilra v Chrámu Lloth v Podtemnu nabízí stejnou službu bez kandahárského úkolu. [Dialog](overeni/chramy-overeni.txt)
- **r23-29** Každé seslání stojí 20 zl. V nabídce je Kouzelné roucho, Temný oheň, ochrana před negativní energií, ochrana před zlem a větší magická zbraň. Test použil zákazníka NPC. [Platby a účinky](overeni/chramy-final.txt)

## G · Obnova Bílé Žíly

- **r23-30** Odchod poslední postavy spouští 300 sekund. Počítá se osm pater P+2 až P−5 a obě klece. Vesnice a údolí už odpočet neblokují. 
- **r23-31** Návrat ruší starý odpočet. Po odpojení hráče obsazenost kontroluje i sekundový časovač. Prázdná hora se bez další návštěvy znovu neresetuje. [Pětiminutová zkouška](overeni/restart-full.txt)
- **r23-32** Poklad se znovu losuje při prvním otevření. Další otevření téže návštěvy nic nepřidá. [Opakované otevření](overeni/restart-fast.txt)
- **r23-33** Po restartu se znovu naplní 54 pevných schránek a stojanů. Zbrojnice znovu losuje bonus. Odstraňují se zbývající generované kusy v původní schránce. [Naplnění, vyčištění a doplnění](overeni/restart-boxes.txt)
- **r23-34** Pokladnice i zbrojnice se zamknou. Chybějící klíč zbrojnice se vrátí na původní místo. [Zámky a klíč](overeni/restart-fast.txt)
- **r23-35** Aktivní hlídky se uvolní pro novou aktivaci. Obnoví se stav Blackrocka a jeho počítadla těžby. Tříminutová obnova hlídek během návštěvy zůstává. 
- **r23-36** Náhon se vypne, výhybka se vrátí do základní polohy a výtahy na P0. Vozíky se vracejí s nákladem. Při selhání přesunu zůstává nákladní výtah na místě. 
- **r23-37** Obnoví se 26 žil na P−3 až P−5. Starší odložené obnovení vytěžené žíly se zneplatní. [Dva cykly a náklad vozíku](overeni/restart-extra.txt)

## H · Bojovník s velkým štítem

- **r23-38** Bojovník z hostince má Expertizu od 1. úrovně. Při rozhodování zohledňuje vyšší z bonusů Síly a Obratnosti soupeře, bonus zbraně a vlastní životy. Při poklesu pod dvě třetiny životů dává přednost obraně. [Zkouška Expertizy](overeni/overeni.txt)
- **r23-39** Obouruční meč vystřídal dlouhý meč a velký štít. Zaměření, specializace, vylepšený kritický zásah a epické odbornosti nyní odpovídají dlouhému meči. Změna se týká všech 40 šablon. Herní strop zůstává 30. [Výstroj](overeni/stit.txt)
- **r23-40** Bonus štítu roste od běžného štítu na +1 od 5., +3 od 15., +4 od 20. a +5 od 30. úrovně. Na 21. úrovni stouplo OČ z 36 na 42, na 30. ze 41 na 48. Jde o OČ mimo boj bez přičítání Expertizy. [Před změnou](overeni/pred.txt)
- **r23-41** Hostinští uvádějí novou sestavu. Při přepočtu starších nájmů se obnoví odbornosti. Zkouška výstroje ověřila výměnu starého služebního meče i zachování vlastní obouruční zbraně a svěřené dvojice meč a štít. [Dvě opakovaná vybavení](overeni/vymena.txt)

## Co zatím není ověřeno

Pětiminutová zkouška proběhla před doplněním dopravy a žil. Sestava před úpravou bojovníka prošla zrychlenými cykly se simulovanou polohou hráče a otevřením truhly. Zbývá společný průchod více hráčů, cesta výtahem, sklizeň, ruční nábor, převod staré smlouvy, oživení hráče a výplata zlata obchodníkem. Podrobnosti ověření jsou uvedeny u jednotlivých změn.

Dotaz na základ bomby vedl jen k ověření výroby ze tří železných ingotů. Nabídka obchodů se tím nezměnila. [Podklad](overeni/chramy-overeni.txt)

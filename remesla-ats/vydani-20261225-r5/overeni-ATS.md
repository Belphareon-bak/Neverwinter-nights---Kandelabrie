# Praxe ATS, byliny a orčí hlídky · Kandelábrie I r5

## Praxe ATS

Srovnání vychází z původního `Kandelabrie201126.mod` s otiskem `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Při stejné zručnosti a stejných atributech používá původní výrobní pásmo stejnou pravděpodobnost uznání praxe jako tento modul. Pět úspěšných hodů na praxi nyní přidá šest ATS v pořadí +1, +1, +1, +1, +2. Při shodných podmínkách jde o 20 % více bodů na pokus v tomto pásmu. Poslední bod do stropu se připisuje samostatně.

Výpočty prošly **130 610 kombinací** pro účinné hodnoty atributů 8 a 18. Zahrnují všech 11 řemesel, 1 697 původních variant receptů a 38 hornin a kovů pro těžbu a tavení. Dalších 190 kombinací bylo přímo jeden bod před stropem praxe. Server NWN:EE potvrdil příděl šesti bodů za pět přiznání ve všech 11 oborech a převod rozpracovaného půlbodu z r4. [Rozsah po řemeslech](srovnani-ATS.csv) · [Výpis serveru](ats-byliny-overeno.txt)

Přepočítáno 22 tras a všechny jejich součty v obou sešitech. Každý úsek pokrývá nejméně 30 ATS. V alchymii základní dávka hlavní byliny klesla ze dvou kusů na jeden u běžných skupin lektvarů a několika zvláštních receptů. Lektvary dál vyžadují své další přísady, například lahvičky, křídlo nebo muchomůrku. Průchod od 5 do 800 ATS vychází na **3 182 kusů surovin při atributech 8 a 2 954 při 18**. Jde o výpočet očekávané spotřeby včetně ztrát při neúspěchu. [Rozpis průchodů](usporny-pruchod-ats.md) · [Statistiky ve formátu JSON](statistiky.json)

## Hlídky ve Vykáceném údolí

Původní spouštěč oběma typům orků nastavil konkrétní postavu jako cíl bez výsledku herního vnímání. V klientu r4 neviditelného hráče v tichém plížení dostali jako cíl všichni čtyři. Předlohy obou typů, výzbroj i aktivní efekty v souboji byly bez Pravého vidění a Vidění neviditelného. Orčí stopař měl při předchozím měření ve hře Všímavost 32 a Naslouchání 32, ranař 3 a 25.

| Zkouška v klientu | Orcích cílů ze čtyř | Spatřili | Zaslechli | Zaútočili |
| --- | ---: | ---: | ---: | ---: |
| Neviditelný hráč v tichém plížení při vstupu | 0 | 0 | 0 | 0 |
| Viditelný hráč v dosahu | 4 | 4 | 4 | 4 |
| Obnovená neviditelnost a tiché plížení během boje | 0 | 0 | 0 | 0 |
| Neviditelný hráč bez plížení | 4 | 0 | 4 | 0 |

Při zaslechnutí hlídka prohledá místo zvuku. Po ztrátě kontaktu hledá v posledním známém místě. [Záznam r4](orci-r4.txt) · [Záznam r5](orci-r5.txt)

## Byliny

Stříbrná rosnatka ve Vykáceném údolí a hvězdný tymián v Horském táboře se vybírají z inventáře rostliny. Po sklizni zůstává každá rostlina na svém místě. Při otevření po uplynutí intervalu se doplní její zásoba.

| Bylina | Stanoviště | Kusy | Obnova | Vzor z Kandelábrie |
| --- | ---: | ---: | ---: | --- |
| Stříbrná rosnatka | 4 | 2–5 | 15 minut | Kopřiva |
| Hvězdný tymián | 4 | 1–4 | 30 minut | Meskalito |

Server ověřil počet rostlin, zisk do inventáře rostliny, prázdnou rostlinu po sklizni a doplnění zásoby. Zrychlená zkouška použila kratší interval pouze ve zkušební kopii. Totéž chování používají definice tří dalších nových bylin pro rozpracované doly. [Záznam z NWN:EE](ats-byliny-overeno.txt)

## Vydané soubory

- Modul SHA-256 `bddf93c94f174c3081f453de2ae68d44e6fdc93e3a3b9b97e30e8ec8e595d2ec`
- `kand_build.hak` SHA-256 `14185875120a7ec8a66ce67f13ef08d26476a1123555552847d5e0008f923a9a`

Nativní překlad provedl kompilaci 73 vstupních skriptů. Rozdílový export obnovil oba vydané soubory ze sestavy r4 se shodnými otisky. [Podklady pro obnovu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/tree/main/remesla-ats/vydani-20261225-r5/zdroje)

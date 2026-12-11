# Bílá Žíla

Mithrilové doly pro Kandelábrii I v Neverwinter Nights: Enhanced Edition, navržené pro úrovně 29–31. Z osady Na Rovině vede hlavní brána do P0. Schodiště S propojuje všech osm pater. Za provozu náhonu slouží VA k osobní i nákladní přepravě a VB k přepravě osob.

## Spuštění výtahů

1. Z P0 vyjdi schodištěm S ke sběrné nádrži v P+2. Na ochozu u nádrže je páka **Otevřít přítok k oběma výtahům** (68,05 / 78,05 m). Výchozí stav je zavřeno.
2. Jednou použij páku. Voda se rozběhne oběma náhony a roztáčí kola VA i VB. Opakované použití hlásí otevřený přítok. Kola běží po dobu výpravy.
3. Na podestě přivolej klec. Jakmile dosedne a zvedne se mříž, vejdi přes práh a zvol patro levou pákou uvnitř.

Přítok se znovu zavře po pěti minutách bez hráčů v oblastech Bílé Žíly a klecích. Čas se při jízdě nebo posunu vozíku počítá až po jejich dokončení.

Tři vozíky s vlastními inventáři stojí na začátku v P−3, P−4 a P−5. VA přepravuje jeden vůz. Pro vykládku slouží příjem rudy v P0 a slévárny v P−2. Vozík se mezi podestou klece a pracovištěm posouvá táhlem. Výhybka W v P−4 volí východní, západní a servisní kolej.

## Stanoviště protivníků

Souřadnice uvádějí bod, kde se protivník objeví. Sever je nahoře na půdorysu. Celkem je v hoře **devět běžných stanovišť**.

| Patro | Počet | Stanoviště a obsazení |
| --- | ---: | --- |
| P+2 · Nádrž a strojovny | 1 | Údržba a náhradní díly (75,5 / 39) · jeden Maug seržant |
| P+1 · Správa a archiv | 1 | Pokladnice za okovanými dveřmi (27,2 / 13,8) · jeden Maug kapitán |
| P0 · Brána a síň předáků | 1 | Zbrojnice za zamčenými dveřmi strážnice (24 / 35,9) · jeden Maug seržant |
| P−1 · Podzemní město | 0 | Čtvrti a tržiště |
| P−2 · Kovárny a slévárny | 1 | Jižní část nástrojárny (29,5 / 72) · jeden Maug kladivoun |
| P−3 · Staré dobývky | 0 | Železné a zlaté žíly |
| P−4 · Svrchní mithrilové štoly | 2 | Západní mithrilová žíla (30,4 / 86) · nejdřív poškozený, poté klasický mithrilový golem. Východní mithrilová žíla (122,6 / 82,6) · stejní protivníci v opačném pořadí |
| P−5 · Spodní mithrilové štoly | 3 | Západní hlubinná štola (30 / 32,8) · poškozený či klasický mithrilový golem. Jihovýchodní přístup k dobývce (102 / 36,4) · klasický či poškozený, k oběma se v družině přidává smaragdový. Jihovýchodní koncová smyčka (122,2 / 18,2) · nejdřív smaragdový, poté klasický mithrilový s poškozeným jako posilou pro družinu |

Maug se probudí po vstupu do hlídané místnosti. Když hráči ustoupí z místnosti, vrací se na stanoviště. OČ, magická odolnost a zásoba životů jsou pod hodnotami trojice běžných důlních golemů. Maugové mají původní zbraně Kandelábrie I a lze je kriticky zasáhnout.

| Konstrukt | HP | OČ | Magická odolnost | Výzbroj |
| --- | ---: | ---: | ---: | --- |
| Maug seržant | 340 | 32 | 26 | Dvojčepel |
| Maug kapitán | 420 | 35 | 30 | Dvě válečná kladiva +4 |
| Maug kladivoun | 390 | 34 | 28 | Dvě válečná kladiva +5 s dodatečným drtivým zraněním |

Každé běžné stanoviště vyvolá při sólo průchodu jednoho protivníka. Dvě jihovýchodní stanoviště v P−5 podmíněně přidávají druhého golema, jsou-li poblíž alespoň dvě postavy stejné družiny. Při další aktivaci po obnově se střídají uvedené varianty. Maugové a západní hlídky P−4 a P−5 se obnovují po 10 minutách bez hráčů v dosahu, ostatní tři důlní stanoviště po 12 minutách.

### Blackrock

Blackrock je společný vzácný střet pro P−4 a P−5. Hra losuje jednou za výpravu s 50% šancí, jakmile jedna postava stráví dohromady 15 minut na mithrilových patrech nebo těžba dosáhne 80 % počáteční kapacity mithrilových žil. Po úspěšném losu se jeden Blackrock probudí u volného bočního stanoviště poblíž hráče. Před objevením místo ohlásí zpráva a krátký vizuální signál.

| Patro | Možné body Blackrocka |
| --- | --- |
| P−4 | 34 / 86 a 117 / 97 |
| P−5 | 33 / 33 a 126 / 25 |

## Sestava

Pro místní spuštění je potřeba modul `Kandelabrie - Bila Zila.mod`, jeho HAK `wb_bila_kamen.hak`, HAKy původní Kandelábrie I včetně CEP a její český TLK. V nabídce **Nová hra → Local** vyber **Kandelábrie · Bílá Žíla**. U Oprah vede **Zkušební cesta k dolům** na jednotlivá patra.

V místní sestavě z 11. prosince 2026 proběhla zkouška s jednou postavou. Zahrnovala zavřený a otevřený přítok, přivolání a jízdu obou klecí, přepravu 13 kusů rudy z P−5 do P0 a aktivaci všech devíti běžných stanovišť. SHA-256 instalačního MODu je `94229d07608e4d68ba804093217d245ff6cf18886d2e12a8d371146cb7c67744`.

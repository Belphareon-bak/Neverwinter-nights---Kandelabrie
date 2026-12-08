# Od brány ke schráně

## Návrh nové obrany a tras

Návrh vychází z půdorysů frakčního prototypu. Rozmístění, volby tras a příklady obrany jsou v interaktivním atlasu. Soupis původních hlídek se souřadnicemi, obchůzkami a bojovými údaji je v auditu. Obě stránky se otevřou přímo v prohlížeči. [Aktuální atlas tras a obrany](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/) · [Audit původních hlídek se staršími variantami tras](https://belphareon-bak.github.io/Neverwinter-nights---Kandelabrie/rovnocenne-vypady.html)

GitHub Pages čte z větve `gh-pages`, kde je kopie `podklady/obrana-sidel-a-encountery.html` pod názvem `index.html` a kopie `podklady/rovnocenne-vypady.html` pod původním názvem.

Současný stav hratelného prototypu je popsaný v části [Trasy v současném modulu](#trasy-v-současném-modulu).

### Povinné střety a městské hlídky

1. Velitel svolá raid u svého gildmistra a vede družinu i žoldáky k vybrané bráně. Každá brána má jednoho strážného na 30. úrovni. Raid přiřadí povinný střet podle prvního platného nástupu a při návratu drží zaznamenané ztráty.
2. Běžná městská posádka může mít víc lidí i vyšší úrovně. Její stanoviště, celé obchůzky a pronásledování se drží v postranních sektorech mimo průchod ke schráně. Odbočení do sektoru může vyvolat vlastní střet.
3. Větrov, Odpadlíci, Olathové a druidové mají před schránou dvě nativní stráže na 30. úrovni, štítonoše a střelce, a k nim obranu najatou hráči. Stálá dvojice má mezi sídly srovnatelné bojové parametry. Najaté stráže nastoupí na svých vycvičených úrovních a při vedení obrany se rozdělí mezi linii a hráče. Při lichém počtu má linie o jednu stráž víc. Bez přihlášeného obránce drží linii všechny najaté stráže. Nasazení najatých jednotek navazuje na [soupis a pravidla obrany](skripty/kf_roster.nss#L317).
4. Pro převzetí otisku musí padnout stráž u zvolené brány, obě stálé stráže před schránou i nasazené posily. Po odchodu hráčského obránce se jeho skupina vrátí tvořit linii. Pro výpravu vedenou NPC platí v návrhu stejná posloupnost brány, přístupu a obrany před schránou.

### Přehled po sídlech

| Sídlo | Hlavní a záložní cesta | Původní posádka a navržené rozložení |
| --- | --- | --- |
| **Kandahárský přístav** | Severní brána od Severní cesty nebo Pobřeží a jižní brána od Hřbitova. Obě větve končí u stejného přístavního prahu Síně slávy. | Čtyři základní stráže v přístavu. Jedna na 30. úrovni u každé brány, jedna na molu a jedna na 30. úrovni u Síně slávy. Raid v přístavu vede přes vybranou bránu a stráž u prahu. Přímý vstup do síně je návrhový bod k doplnění. |
| **Větrov** | Západní brána, zřícenina G, chodba k H, nádvoří, dveře E a průchod F do Hlavních komnat. Nádvoří a oba ochozy mají také původní přístupy z města. | Tři původní stráže ve městě drží boční sektory. Dva původní strážní z průchozí části hradu přejdou ke čtyřem strážím v obytné části za cechovní mříží. |
| **Odpadlíci** | Hlavní brána z Temného lesa přes tábor do Doupěte zla. Záloha vede z Temného lesa u vesnice původním Skrytým tunelem a výlezem v rokli. Pro tuto větev je třeba ověřit průchod a napojit první střet na nástup v tunelu. | Pět původních stráží drží boční sektory tábora. Dva původní strážní na 40. úrovni z tunelu přejdou mimo jeho dobývací koridor. Záložní větev má jediného vstupního strážného na 30. úrovni. |
| **Rod Olath** | Portál z Temné jeskyně nebo brána z předměstí, potom jižními dveřmi do spodní síně chrámu Lloth. | Sedm původních městských S’argtů drží boční čtvrti a domovní Sargtlini svá sídla. U zvolené brány se bojuje s jedním strážným na 30. úrovni. Stanoviště driderů patří k průzkumu jeskyně mimo povinný přístup k portálu. |
| **Druidský Hájek** | Z jeskyně do Hájku a po pádu vstupní stráže cechovními dveřmi do Hlavního stanu. | Do severovýchodního remízku přibude boční hlídka. Ve stanu je třeba ověřit rozestavení obou nativních obránců a najaté linie s celou družinou. |

### Větrovská chodba od G k H

Zřícenina leží na sever od cílového nádvoří. V novém půdorysu je i **G na severu a H na jihu**. Družina sestoupí v G čelem k jihu, pěšky projde celou chodbu a vystoupí v H. V posuzované sestavě ústí původní poklop ve zřícenině do Šatlavy. Raidová odbočka má být dostupná po porážce stráže u západní brány.

| Bod | Lokace | Pole a pozice (X / Y / Z v m) |
| --- | --- | --- |
| **G, nástup** | Zřícenina ve Větrově u `TajnaChodbaDoVetrova1` | F3 · (55,8 / 225,1 / 4,4) |
| **G, příchod** | Severní konec navržené chodby | B1 · (15,0 / 44,0 / 0,0) |
| **H, odchod** | Jižní konec navržené chodby | B5 · (15,0 / 6,0 / 0,0) |
| **H, výlez** | Jihozápadní travnatý pás hradního nádvoří | B5 · (14,0 / 7,3 / 8,0) |
| **E, pokračování** | Původní hradní dveře `Vetr_hrad02` | E2 · (46,7 / 35,0 / 8,0) |

Navržený půdorys chodby má šířku 30 m ve směru východ–západ a délku 50 m ve směru sever–jih. Dva výklenky dávají prostor následovníkům. Po výlezu H se pokračuje po travnatém pásu k východu a přes plánované napojení na ochoz k E. Zkušební běh v NWN:EE potvrdil u H výšku 8 m. Při zkoušce průchodu se postava na jižním pásu zastavila přibližně u (45,9 / 6,7 / 8,0) m. Úsek k E je v atlasu vyznačený přerušovaně jako spojka k dopracování.

### Původní strážci v DM místnosti

Do pasivních stanovišť se přesunou Svatý Strážce (`horayhunter`), větrovská Strážkyně artefaktu (`horayhunter003`), Pekelný strážce (`horayhunter001`) a Temná strážkyně (`horayhunter002`). Přesun používá původní šablony, jména, vzhled i výbavu. Instance v DM místnosti mají vypnuté zapojení do boje, raidové obrany a vydávání kořisti při smrti. Pokud souběžně běží původní hra o Korunu, samostatné předávání strážných kamenů a uložených dílů musí zachovat kontrolu jedinečnosti z `art_guardian_dea`.

### Ověření při stavbě

- Projít obě přístavní brány a zkontrolovat rozsah obchůzky na molu. Potvrdit přímé přístavní napojení u Síně slávy.
- Ve Větrově projít s celou družinou po ose G–H k jihu a zpět k severu. Zkoušku navázat na dopracovanou spojku z H k E a projít až do Hlavních komnat.
- U ostatních sídel projít všechny navržené větve s aktivními městskými hlídkami. Ověřit podmíněný nástup ve Skrytém tunelu, jediný vstupní střet a oddělení obchůzek od trasy.
- U schrány zkusit dvě stálé stráže a sestavy s nulou, třemi a čtyřmi najatými. Nasazení původních strážců ověřit v pasivním režimu DM místnosti.

## Trasy v současném modulu

Dvojice raidových strážných nastoupí na vyznačených bodech za branou. Velitel potom pokračuje původními oblastmi Kandelábrie. Vstup velitele do oblasti se schránou spustí boj se dvěma základními obránci a najatou posádkou.

| Sídlo | Původní přístup po pádu brány | Přechody | Vodorovná dolní mez |
| --- | --- | ---: | ---: |
| Kandahár | Z brány Starého Kandaháru k severním či jižním dveřím Síně slávy. Přístavní vstup začíná na opačné straně města. | 1 | 75–98 m ze Starého Kandaháru, 208–212 m z přístavu |
| Větrov | Od západní brány na nádvoří nebo jeden z ochozů. Dál přes hradní dveře a přechod do Hlavních komnat. | 3 | 294–310 m podle varianty |
| Odpadlíci | Od brány z Temného lesa přes tábor do Doupěte zla. | 1 | 215 m |
| Rod Olath | Od portálu z Temné jeskyně či od brány z předměstí přes Yueathindry´nn k jižním dveřím chrámu Lloth. | 1 | 77 m od portálu, 115 m od předměstí |
| Druidové | Od jeskyně přes venkovní Hájek k cechovním dveřím a dál do Hlavního stanu. | 1 | 91 m |

Dolní mez vychází ze součtu vodorovných vzdáleností mezi skutečnými body v MODu. Výška, zdi a cesty kolem hlídek prodlužují skutečný pochod. Generátor atlasu vypisuje všechny varianty i souřadnice příchodů a obrany. [Půdorysy a výpočet](podklady/mapy.py) · [Body v MODu](svet.json)

## Rozmístění u schrán

| Sídlo | Kudy vstoupí útok | Stanoviště základních obránců | Schrána |
| --- | --- | --- | --- |
| Síň slávy | Dveře na východě síně ze dvou ulic Kandaháru. | (34, 27.5) | (36, 34) |
| Hlavní komnaty | Původní dveře na západě komnat. Družina jde do severovýchodní části. | (50.5, 48.8) | (50.5, 53) |
| Doupě zla | Západní dveře z tábora. Družina projde podzemím na východ. | (105, 23.8) | (109, 22) |
| Chrám Lloth | Jižní dveře z města do spodní síně. | (19, 14.1) | (21.5, 12.7) |
| Hlavní stan | Cechovní vchod na západě stanu. Boj probíhá uprostřed, kolem původního vybavení. | (10.8, 11.3) | (12.2, 9.3) |

V Hlavním stanu zůstává původní druidské vybavení. Schrána stojí v prostřední části stanu poblíž lůžek a obránci mezi ní a vstupem. Gildmistr má stanoviště v Dílnách u jihozápadního přístupu do Hájku. Při hlášení obrany polovina najatých drží linii u schrány a zbytek provází přihlášeného člena. [Trasy a pozice](svet.json) · [Rozdělení obrany](skripty/kf_roster.nss)

## Větrov

Od západní brány lze sejít na nádvoří nebo použít západní či východní ochoz. Všechny tři varianty pokračují dveřmi `Vetr_hrad02` a `vetr_hr05`. Přehled v atlasu ukazuje tři původní body žoldáků ve městě, tři obchůzky řemeslníků na nádvoří a dva body žoldáků v hradě. Počet skutečně potkaných stráží závisí na původním spawnu, jejich pohybu a vztahu k postavě. V jednom klientském průzkumu byli v hradě Větrovský mnich a žoldák, oba vůči zkušební postavě neutrální. V komnatách je také původní Strážkyně Artefaktu u stanoviště (45.1, 41.5). Raidová schrána stojí dál na sever u sloupů.

I nejkratší větrovská varianta má víc přechodů a delší dolní mez než jiný cíl. Nádvoří a hrad jsou také další místa, kde může dojít ke střetu s původní posádkou. Při ladění lze porovnat stejně silné oddíly a měřit čas po pádu brány i stav družiny při příchodu ke schráně. Výsledek pak pomůže rozhodnout mezi úpravou povinných střetů na přístupu a změnou obrany přímo u schrány. [Původní a raidové body na mapě](podklady/mapy.py)

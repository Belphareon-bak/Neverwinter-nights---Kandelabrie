# Od brány ke schráně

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
| Síň slávy | Dveře na východě síně ze dvou ulic Kandaháru. Útok přichází k západnímu konci síně. | (34, 27.5) | (36, 34) |
| Hlavní komnaty | Původní dveře na západě komnat. Družina jde do severovýchodní části. | (50.5, 48.8) | (50.5, 53) |
| Doupě zla | Západní dveře z tábora. Družina projde podzemím na východ. | (105, 23.8) | (109, 22) |
| Chrám Lloth | Jižní dveře z města do spodní síně. | (19, 14.1) | (21.5, 12.7) |
| Hlavní stan | Cechovní vchod na západě stanu. Boj probíhá uprostřed, kolem původního vybavení. | (10.8, 11.3) | (12.2, 9.3) |

V Hlavním stanu zůstává původní druidské vybavení. Schrána stojí v prostřední části stanu poblíž lůžek a obránci mezi ní a vstupem. Gildmistr má stanoviště v Dílnách u jihozápadního přístupu do Hájku. Při hlášení obrany polovina najatých drží linii u schrány a zbytek provází přihlášeného člena. [Trasy a pozice](svet.json) · [Rozdělení obrany](skripty/kf_roster.nss)

## Větrov

Od západní brány lze sejít na nádvoří nebo použít západní či východní ochoz. Všechny tři varianty pokračují dveřmi `Vetr_hrad02` a `vetr_hr05`. Přehled v atlasu ukazuje tři původní body žoldáků ve městě, body tří tras hlídek na nádvoří a dva body žoldáků v hradě. Počet skutečně potkaných stráží závisí na původním spawnu, jejich pohybu a vztahu k postavě. V jednom klientském průzkumu byli v hradě Větrovský mnich a žoldák, oba vůči zkušební postavě neutrální. V komnatách je také původní Strážkyně Artefaktu u stanoviště (45.1, 41.5). Raidová schrána stojí dál na sever u sloupů.

I nejkratší větrovská varianta má víc přechodů a delší dolní mez než jiný cíl. Nádvoří a hrad jsou také další místa, kde může dojít ke střetu s původní posádkou. Při ladění lze porovnat stejně silné oddíly a měřit čas po pádu brány i stav družiny při příchodu ke schráně. Výsledek pak pomůže rozhodnout mezi úpravou povinných střetů na přístupu a změnou obrany přímo u schrány. [Původní a raidové body na mapě](podklady/mapy.py)

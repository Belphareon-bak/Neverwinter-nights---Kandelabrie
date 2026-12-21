# Materiály a sety výstroje

## Materiálové profily

Kov určuje druh imunity prstenu. Jedna esence přidává 1 procentní bod běžnému prstenu a 2 body výjimečnému. Pět esencí dává 5/10 % v obou brusech. Amulet má vlastní účinek kovu. Pořadí hodnot je běžná a výjimečná práce. Ideální brus mění účinek kamene.

| Kov | Stupeň | Atribut obyčejný / ideální kámen | Typ imunity prstenu | Amulet | Úloha výstroje |
| --- | --- | --- | --- | --- | --- |
| Měď | Vstupní | 0 / +1 u atributového kamene | Drtivé zranění, světlo 10/15 m | AC proti drtivým útokům +1/+4 | Základní výroba a nízká hmotnost |
| Bronz | Vstupní | 0 / +1 u atributového kamene | Bodné zranění | Záchrany proti nemoci +1/+4 | Ochrana při výpravách do přírody |
| Železo | I | +1/+2 | Sečné zranění | Výdrž +1/+4 | Robustní základní výstroj |
| Stříbro | I | +1/+2 | Negativní energie | AC proti nemrtvým +2/+5 | Ochrana před negativní energií a pozitivní zranění zbraně proti nemrtvým |
| Magnetit | I | +1/+2 | Pozitivní energie | Záchrany proti pozitivní energii +1/+4 | Temná ochrana |
| Zlato | II | +2/+3 | Elektřina | Záchrany proti elektřině +2/+5 | Elektřina |
| Rubicit | III | +3/+4 | Oheň | Záchrany proti ohni +2/+5 | Oheň |
| Verdicit | III | +3/+4 | Kyselina | Záchrany proti jedu +2/+5 | Jed u amuletu a kyselina u výstroje |
| Syenit | III | +3/+4 | Chlad | Záchrany proti chladu +2/+5 | Chlad |
| Mithril | IV | +4/+5 | Každý fyzický typ | AC +1/+4 proti bodným, sečným a drtivým útokům | Lehké provedení a ochrana proti fyzickým zásahům |
| Adamantin | V | +5/+6 | Zvuk | Záchrany proti zvuku +2/+5 | Ochrana vůči zvuku |
| Myrkandit | V | +5/+6 | Magické zranění | SR 25/28 | Magická ochrana a Čarozpyt +3 u výjimečného prstenu |

Imunita se sčítá samostatně pro každý typ zranění. Dva prsteny se stejným typem a pěti esencemi na každý dají 10 % v běžné, 15 % ve smíšené a 20 % ve výjimečné dvojici. V `iprp_immuncost.2da` už jsou hodnoty 5 a 10 %. Doplnění vyžadují 1, 2, 3, 4, 6 a 8 % pro prsteny a 12 % pro výjimečné stříbro. [Skládání imunity v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects) · [Tabulky 2DA](https://nwn.wiki/spaces/NWN1/pages/38174875/2da%2BFiles)

Výjimečný prsten přidává +3 k určené kovové vlastnosti. Výjimečná měď prodlouží světlo o 5 m a myrkandit přidá Čarozpyt +3. Výjimečný mithrilový prsten má AC +3 proti třem fyzickým typům útoku. Tento druh AC vychází ze základního typu útoku. Amulet SR 25/28 poskytuje ochranu samostatně, při vybavení vyšším SR se uplatní vyšší hodnota. SR 25 potřebuje řádek v `iprp_srcost.2da`. [AC proti typu zranění](https://nwn.wiki/spaces/NWN1/pages/38175507/itemprops.2da%2Bitempropdef.2da%2Biprp_costtable.2da%2Band%2Biprp_paramtable.2da)

[Vylepšení zbraní podle kovu a kvality](README.md#vylepšení-zbraní-podle-kovu)

### Základní AC a bonus kovu

Typ určuje základní AC a pravidla nošení. Róba a helma mají základní AC **0**, malý štít **1**, velký štít **2** a pavéza **3**. Kroužková košile i šupinové brnění mají základ **4**, kroužkové brnění a hrudní plát **5**, plátové brnění a pancíř **6**, poloviční rytířská zbroj **7** a rytířská zbroj **8**. V běžné/výjimečné kvalitě má mithril bonus **+3/+4**, adamantin **+4/+5** a myrkandit **+5/+6**. Stejná stupnice platí pro zbroj, kovanou róbu, helmu i štít. [Základní typy a AC v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/38174935/baseitems.2da)

### Ochrana podle kovu

Každá zbroj, róba, helma a štít používají stejnou imunitu při shodě kovu a kvality. B je běžná kvalita, V výjimečná.

| Kov | Typ zranění | Imunita za kus B/V | Další ochrana |
| --- | --- | ---: | --- |
| Měď | Drtivé | 5/10 % | Začátečnické užitné účinky a světlo z předlohy |
| Bronz | Bodné | 5/10 % | Začátečnické užitné účinky |
| Železo | Sečné | 5/10 % | Začátečnické záchrany a redukce podle předlohy |
| Stříbro | Negativní energie | **8/12 %** | Začátečnické záchrany a ochrana podle předlohy |
| Magnetit | Pozitivní energie | 5/10 % | |
| Zlato | Elektřina | 5/10 % | |
| Rubicit | Oheň | 5/10 % | |
| Verdicit | Kyselina | 5/10 % | |
| Syenit | Chlad | 5/10 % | |
| Mithril | Bodné, sečné i drtivé | **5/10 % pro každý typ** | Výjimečný díl přidá redukci zranění 5/+5 |
| Adamantin | Zvuk | 5/10 % | |
| Myrkandit | Magické | 5/10 % | SR podle typu předmětu, úplný komplet dává SR 35/40 |

Světlo vychází z dnešních předloh K1. Bonusy k atributům se u obranných dílů vyřazují. Záchrany zůstávají tam, kde je mají měděné, bronzové, železné a stříbrné provedení. Na helmách přebírá úlohu bodové odolnosti imunita. Druh helmy dál určuje dovednost. Gladiátorská má Disciplínu, korunka Čarozpyt a helma strážce Všímavost. Přímý bonus se započítá do stropu +45 z výbavy. [Dovednosti na řemeslných výrobcích](dovednosti.md)

**Výjimečná železná korunka** má základní AC 0, bonus AC +2, Čarozpyt +4, redukci zranění 5/+1 a 10 % imunity vůči sečnému zranění. **Běžná zlatá kroužková košile** má základní AC 4, bonus AC +2, žluté světlo 10 m a imunitu 5 % vůči elektřině. Obě varianty jsou v sešitu vedle vlastností K1. [Sešit řemesel ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

### Ochrana vzácných kovů

Mithrilové provedení je lehké podle příslušné předlohy. Výjimečný díl po procentní imunitě odečte nejvýš 5 bodů fyzického zásahu zbraní s vylepšením pod +5. Z několika zdrojů redukce se uplatní nejsilnější použitelný. U zásahu zbraní +5 a vyšší zůstává procentní imunita. Adamantin ve všech obranných slotech používá zvukovou imunitu.

Myrkanditová zbroj a róba mají SR 30/32, helma 28/30, malý a velký štít 14/20 a pavéza 16/28. Úplný set dává SR 35 a výhradně výjimečné provedení SR 40. Hra pro průnik kouzla použije nejvyšší dostupnou hodnotu SR. Imunita zvlášť sníží magické zranění, které k postavě po průniku dojde. [Redukce zranění v NWN](https://nwn.fandom.com/wiki/Damage_reduction) · [Skládání účinků v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects)

## Co se do setu počítá

- **Zbroj + helma + štít** téhož kovu. Počítá se malý štít, velký štít i pavéza.
- **Róba + korunka** téhož kovu při volném slotu štítu. Róba se počítá za dva díly. Při aktivaci komplet přičte imunitu odpovídající štítu stejné kvality jako róba a vlastní bonus kompletu. Při nasazení štítu má výstroj součet vlastností skutečně nasazených kusů. Dorovnání róby se týká setové ochrany. AC a dovednosti pocházejí z nasazených kusů.

Při jednom nebo dvou započtených dílech platí vlastní ochrana předmětů. V úplném kompletu se běžná a výjimečná kvalita můžou míchat. Běžné kovy, mithril, adamantin a myrkandit přidají 5 procentních bodů za komplet. Stříbro přidá 6 bodů a další 1 za každý výjimečný započtený díl. Výjimečná stříbrná róba se tedy do úplného setu počítá za dva výjimečné díly.

| Skupina | Součet tří dílů B/V | Komplet B/V | Komplet a dva prsteny stejné kvality po pěti esencích B/V |
| --- | ---: | ---: | ---: |
| Standardní stupnice včetně mithrilu, adamantinu a myrkanditu | 15/30 % | **20/35 %** | **30/55 %** |
| Stříbro · negativní energie | 24/36 % | **30/45 %** | **40/65 %** |

Stříbro při 0, 1, 2 a 3 výjimečných započtených dílech dává **30 / 35 / 40 / 45 %**. Myrkandit má při 0–2 výjimečných dílech SR 35, při třech SR 40. U mithrilu platí procentní hodnoty pro každý fyzický typ samostatně. K tabulkovému součtu se započítají pouze prsteny s imunitou proti danému typu zranění.

## Srovnání syenitu a součet se šperky

Rytířský pilot používá zbroj `ats_c_a008_{n,e}_sye`, gladiátorskou helmu `ats_c_a108_{n,e}_sye` a pavézu `ats_c_a203_{n,e}_sye`. Na jeden pokus o každý díl potřebuje dohromady 60 ingotů, tři tvrzené kůže podle receptů a dvě dubová prkna. Sestava s kroužkovou košilí používá 28 ingotů, podšívku, tvrzenou střední černou kůži a dvě dubová prkna.

| Zásah za 100 chladu | Běžná výstroj | Výjimečná výstroj |
| --- | ---: | ---: |
| Dnešní K1 · rytířská zbroj, helma a pavéza | 85 | 70 |
| Návrh · úplný komplet, včetně róby s korunkou | 80 | 65 |
| Návrh · komplet a dva prsteny stejné kvality po pěti esencích | 70 | 45 |
| Návrh · komplet, dva prsteny stejné kvality a diamant při pracovním limitu 5 | 65 | 40 |

Rubín a diamant dávají bodovou odolnost proti ohni či chladu. Když je aktivní odpovídající kompletní rubicitový či syenitový set, návrh omezuje nejsilnější takovou odolnost ze šperků ATS na **5 bodů**. Samostatný šperk má plnou hodnotu podle kovu a brusu. Na listu **Sety podle kovu** lze započítat obě imunity prstenů a bodovou odolnost. Výpočty popisují úbytek životů pro jeden typ zranění před zaokrouhlením hry. [Sešit řemesel ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

## Výpočet a ověření

Izolovaná zkouška v NWN:EE 8193.37-17 ověřila, že dvě imunity 10 % proti témuž typu dají 20 %. Při kombinaci s bodovou odolností se nejdřív uplatnila imunita a následně nejvyšší bodová odolnost. Dvojice běžných nebo výjimečných variant se v sešitu přepočítává pro každou kombinaci dílů. Čísla nového návrhu čekají na integrovanou herní zkoušku. [Skládání účinků v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects)

U IGMS proběhne kontrola SR a jednotlivé střely pak dávají po 2k6 magického zranění. Procentní imunita působí na každou střelu. Bodová odolnost 10 by sama nulovala 33 ze 36 možných hodů jedné střely. Podkladem jsou `x0_s0_missstorm2.nss:41` a `x0_i0_spells.nss:752–790` z místního K1. Model myrkanditu používá procentní imunitu a SR.

Při zavedení se stav setu přepočte z aktuálních slotů po nasazení, sejmutí, přihlášení, obnově postavy, opravě i rozbití. Přepočet odebírá jen vlastní označené účinky setu. Předchozí izolované měření zachovalo nezávislé SR při odebrání setu. Ověřit je třeba i smíšené kovy a kvality, rychlou výměnu štítu, vybavení róby a působení kouzel současně s řemeslnými bonusy.

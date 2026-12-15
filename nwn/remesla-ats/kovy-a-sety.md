# Materiály a sety výstroje

## Materiálové profily

Kov určuje typ imunity prstenu. Sílu určuje množství jediné suroviny **Esence odolnosti**. Na všech kovech dává **1 / 2 / 3 / 4 / 5 esencí postupně 2 / 4 / 6 / 8 / 10 % imunity** ve všech kombinacích brusu a kvality. Amulet dává kovovou záchranu nebo specializované AC. Pořadí čtyř hodnot u amuletu je běžná práce, výjimečná práce, ideální kámen s běžnou prací a ideální kámen s výjimečnou prací.

| Kov | Stupeň | Atribut obyčejný / ideální kámen | Typ imunity prstenu | Amulet | Úloha výstroje |
| --- | --- | --- | --- | --- | --- |
| Měď | Vstupní | 0 / +1 u atributového kamene | Bodné zranění, světlo 10 / 15 m podle práce | Učňovská dovednost +2 / +3 / +2 / +3 | Základní výroba a nízká hmotnost |
| Bronz | Vstupní | 0 / +1 u atributového kamene | Kyselina | Záchrany proti nemoci +1 / +2 / +1 / +2 | Ochrana při výpravách do přírody |
| Železo | I | +1/+2 | Drtivé zranění | Výdrž +1 / +2 / +3 / +4 | Robustní základní výstroj |
| Stříbro | I | +1/+2 | Negativní energie | AC proti nemrtvým +2 / +3 / +4 / +5 | Ochrana před negativní energií a pozitivní zranění zbraně proti nemrtvým |
| Magnetit | I | +1/+2 | Pozitivní energie | Záchrany proti pozitivní energii +1 / +2 / +3 / +4 | Temná ochrana, u zbraně kandidát na negativní zranění proti dobrému přesvědčení |
| Zlato | II | +2/+3 | Elektřina | Záchrany proti elektřině +2 / +3 / +4 / +5 | Elektřina |
| Rubicit | III | +3/+4 | Oheň | Záchrany proti ohni +2 / +3 / +4 / +5 | Oheň |
| Verdicit | III | +3/+4 | Kyselina | Záchrany proti jedu +2 / +3 / +4 / +5 | Jed u amuletu a kyselina u výstroje |
| Syenit | III | +3/+4 | Chlad | Záchrany proti chladu +2 / +3 / +4 / +5 | Chlad |
| Mithril | IV | +4/+5 | Každý fyzický typ | Reflexy +1 / +2 / +3 / +4 | Lehké provedení a ochrana proti fyzickým zásahům |
| Adamantin | V | +5/+6 | Zvuk | Záchrany proti zvuku +2 / +3 / +4 / +5 | Ochrana vůči zvuku |
| Myrkandit | V | +5/+6 | Magické zranění | Vůle +1 / +2 / +3 / +4 | Magické zranění a průnik kouzla |

Imunity obou prstenů se sčítají pro každý typ zranění samostatně. Dva prsteny se stejnou imunitou a pěti esencemi na každý dávají **20 %**. Například dva myrkanditové prsteny po pěti esencích dají 20 % proti magickému zranění. Do `iprp_immuncost.2da` patří nové řádky pro 2, 4, 6 a 8 %. Řádek pro 10 % je už v účinné tabulce K1. [Skládání imunity v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects) · [Tabulky 2DA](https://nwn.wiki/spaces/NWN1/pages/38174875/2da%2BFiles)

Výjimečný prsten v návrhu přidává +1 ke kovové záchraně nebo specializovanému AC uvedenému u amuletu. Například zlatý prsten přidá +1 k záchranám proti elektřině a myrkanditový +1 k Vůli. U mědi výjimečná práce prodlouží dosah světla o 5 m. Záchrana proti jedu na verdicitovém amuletu navazuje na K1. Hodnota +6 za ideální atributový kámen se měří se stropem +12 z magických zdrojů.

IGMS po průniku SR v K1 aplikuje každou střelu zvlášť za 2k6 magického zranění. Bodová odolnost 10 zcela pohltí 33 ze 36 možných hodů jedné střely. Procentní imunita odebírá podíl z každého zásahu. Myrkanditová zbroj, róba a helma mají v návrhu 5 % imunity za díl. Se štítem do 10 %, celým setem 10 % a dvojicí prstenů 20 % je součet těchto řemeslných příspěvků nejvýše 50 %. Podklad je `x0_s0_missstorm2.nss:41` a `x0_i0_spells.nss:752–790` z místního modulu K1.

[Vylepšení zbraní podle kovu a kvality](README.md#vylepšení-zbraní-podle-kovu)

### Základní AC a bonus kovu

Typ určuje základní AC a pravidla nošení. Róba a helma mají základní AC **0**, malý štít **1**, velký štít **2** a pavéza **3**. Kroužková košile i šupinové brnění mají základ **4**, kroužkové brnění a hrudní plát **5**, plátové brnění a pancíř **6**, poloviční rytířská zbroj **7** a rytířská zbroj **8**. Kov a kvalita ovlivňují bonus AC příslušného slotu. [Základní typy a AC v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/38174935/baseitems.2da)

Mithril a adamantin používají **bonus AC +3/+4**, myrkandit **+4/+5**. Pořadí je běžná a výjimečná kvalita. Stejná stupnice platí pro zbroj, róbu, helmu i štít. Například výjimečná kroužková košile má základní AC 4 a bonus +4 v mithrilu či adamantinu, v myrkanditu má bonus +5.

### Ochrana vzácných kovů

| Součást | Mithril | Adamantin | Myrkandit |
| --- | --- | --- | --- |
| **Zbroj a róba** | Pohlcení 10/+4 až 10/+5, DEX +1 a 60 % hmotnosti | Imunita 5/10 % vůči zvuku | Imunita 5 % vůči magickému zranění, **SR 30/32** a Vůle +1 |
| **Helma** | Pohlcení 5/+4 až 5/+5, 60 % hmotnosti | Imunita 5/10 % vůči zvuku | Imunita 5 % vůči magickému zranění, SR 28/30 |
| **Malý a velký štít** | Pohlcení 10/+4 až 10/+5. Výjimečný přidá +1 ke všem záchranám. | Imunita 5 % vůči zvuku. Výjimečný přidá bodovou odolnost 5 vůči zvuku. | Imunita 5 % vůči magickému zranění, SR 14/20 a záchrany +1/+3 |
| **Pavéza** | Pohlcení 10/+4 až 10/+5. Výjimečná přidá +1 ke všem záchranám. | Imunita 5/10 % vůči zvuku | Imunita 5/10 % vůči magickému zranění, SR 16/28 a záchrany +1/+3 |

Pohlcení 10/+4 odečte nejvýš 10 bodů fyzického zranění ze zásahu zbraní slabší než +4. Výjimečný kus proti témuž zásahu používá hranici +5. Při více zdrojích pohlcení se uplatní nejsilnější použitelný účinek. Procentní imunity stejného typu se sčítají, ze zdrojů SR platí nejvyšší hodnota. [Pohlcení v NWN](https://nwn.fandom.com/wiki/Damage_reduction) · [Skládání účinků v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects)

Typ helmy určuje dovednost. Gladiátorská má Disciplínu, korunka Čarozpyt a helma strážce Všímavost. U všech tří vyšších kovů je hlavní dovednost **+15 v obou kvalitách**. Výjimečnost zvyšuje bonus AC a podle kovu zlepšuje pohlcení, imunitu nebo SR. Při vybavení se hlavní dovednost započítá do dohodnutého stropu +45 za výbavu. [Srovnání předloh v sešitu](<Kandelábrie I – Řemesla ATS k potvrzení.xlsx>)

U běžných kovů se ochrana zbroje váže na typ z kovového profilu prstenů. Na trupu má měď a bronz odolnost vyjádřenou procentní imunitou 0/5 % a kovy od železa po syenit 5/10 %. Stejný typ ochrany se u vybraných helem uplatní jako bodová odolnost 5/10. Proto syenitová zbroj a štít chrání procenty a syenitová helma může zbytek chladového zásahu snížit o 5/10 bodů.

## Co se do setu počítá

Set má tři sloty **hlava, trup a štít v levé ruce**. Každý kus musí pocházet ze schválené řady ATS daného kovu a jeho verze výstroje musí být způsobilá pro set. Pro první návrh se počítá malý štít, velký štít i pavéza. Volba štítu mění jeho vlastní ochranu a dosažitelné AC. Běžné a výjimečné kusy lze kombinovat. Charakter setu určuje jejich počet a kov, kvalita dále zlepšuje jednotlivé předměty.

Při 0 kusech je setový účinek 0. Syenit má za jeden díl **5 procentních bodů imunity vůči chladu**. Při 2 kusech platí sloupec **Dva kusy** a při 3 kusech sloupec **Tři kusy celkem**. Hlava s trupem je využitelná i pro obouruční zbraň. Dva kusy z jednoho kovu a třetí z jiného tvoří dvoudílný stupeň. Všechny účinky v tabulce patří tomuto setu nad rámec vlastností jednotlivých kusů.

## Doporučené sety

| Kov | Dva kusy | Tři kusy celkem |
| --- | --- | --- |
| Měď | +1 záchrany proti jedu | +2 záchrany proti jedu |
| Bronz | +1 záchrany proti nemoci | +2 záchrany proti nemoci |
| Železo | +1 Výdrž | +2 Výdrž |
| Stříbro | +1 záchrany proti negativní energii | +2 proti negativní energii a 5 procentních bodů imunity vůči negativnímu zranění |
| Magnetit | +1 záchrany proti pozitivní energii | +2 proti pozitivní energii a 5 procentních bodů imunity vůči pozitivnímu zranění |
| Zlato | +1 záchrany proti elektřině | +2 proti elektřině a 5 procentních bodů imunity vůči elektřině |
| Rubicit | +1 záchrany proti ohni | +2 proti ohni a 5 procentních bodů imunity vůči ohni |
| Verdicit | +1 záchrany proti jedu | +2 proti jedu a 5 procentních bodů imunity vůči kyselině |
| **Syenit** | **+1 Reflexy a 10 procentních bodů imunity vůči chladu** | **+2 Reflexy a 30 procentních bodů imunity vůči chladu** |
| Mithril | +2 Reflexy | +2 Reflexy, 10 procentních bodů imunity a bodová odolnost 5 proti každému ze tří fyzických typů |
| Adamantin | +4 Discipline | +4 Discipline a 10 procentních bodů imunity vůči zvuku |
| Myrkandit | +2 k záchranám proti kouzlům | +2 k záchranám proti kouzlům, SR alespoň 44 a 10 procentních bodů imunity vůči magickému zranění |

U myrkanditu se +2 do záchran proti kouzlům řeší efektem setu s příslušným typem záchrany. Použitelnost a text v klientu vyžadují zkoušku s konkrétním kouzlem. SR 44 je zkušební hodnota pro epické pásmo. Pokud postava už dostává vyšší SR, rozhoduje vyšší hodnota. Pro slabší magickou variantu setu ověřit SR 42 a porovnat proti kouzlům, která používají průnik SR. [Typované záchrany NWN](https://www.nwnlexicon.com/EffectSavingThrowIncrease) · [Pravidla skládání efektů](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects)

## Tři návrhy syenitového kompletu

Pilot se skládá z rytířské zbroje, gladiátorské helmy a pavézy. Všechny běžné i výjimečné předlohy jsou v místním K1. Na jeden výrobní pokus o každý díl potřebuje sestava dohromady **60 ingotů**, tři tvrzené kůže podle receptů a dvě dubová prkna. Zkušební kombinace s kroužkovou košilí používá **28 ingotů**, podšívku, tvrzenou střední černou kůži a dvě dubová prkna.

| Díl rytířské sestavy | Běžný kus | Výjimečný kus | Minimum / triviální od ATS |
| --- | --- | --- | --- |
| `ats_c_a008_{n,e}_sye` · rytířská zbroj | Imunita 5 % vůči chladu | Imunita 10 % vůči chladu | 393 / 515 |
| `ats_c_a108_{n,e}_sye` · gladiátorská helma | Odolnost 5 vůči chladu | Odolnost 10 vůči chladu | 331 / 443 |
| `ats_c_a203_{n,e}_sye` · pavéza | Imunita 5 % vůči chladu | Imunita 10 % vůči chladu | 363 / 475 |

Tabulka uvádí vlastnosti důležité pro samotné chladové zranění. Například výjimečná pavéza má i záchrany +3 proti chladu a Vůli +2. Podle ověřeného pořadí ochrany vychází dnešní čistý zásah za 100 chladu na **85** se třemi běžnými kusy a **70** se třemi výjimečnými.

| Varianta setu | Dva kusy | Tři kusy celkem | Po zásahu 100 chladu v běžné / výjimečné sestavě |
| --- | --- | --- | --- |
| **A · Stráž na ledu** | +1 Reflexy a 10 procentních bodů imunity vůči chladu | +2 Reflexy a 30 procentních bodů imunity vůči chladu | **55 / 40** |
| **B · Ochrana proti mrazu** | +2 záchrany proti chladu | +2 proti chladu a 10 procentních bodů imunity vůči chladu | **75 / 60** |
| **C · Pohyb v mrazu** | +1 Reflexy | +2 Reflexy a aktivace osobní ochrany proti zpomalení na 3 kola jednou za odpočinek | **85 / 70** |

Varianta A používá pracovní výklad zadání **5 / 10 / 30 procentních bodů za 1 / 2 / 3 díly**. Bonus setu se přičte k imunitě na samotných kusech. Celá běžná sestava pak má 40 % imunity a odolnost 5 vůči chladu, výjimečná má 50 % imunity a odolnost 10. U variant B a C jsou v tabulce starší srovnávací návrhy. Přepočet pro všechny kombinace dílů najdeš na listu **Syenit 0 až 3 díly**. [Řemesla ATS k potvrzení](<Kandelábrie I – Řemesla ATS k potvrzení.xlsx>)

## Výpočet a ověření

V místní izolované zkoušce NWN:EE 8193.37-17 se dvě procentní imunity 10 % sečetly na 20 % a ze dvou bodových odolností proti témuž typu platila nejvyšší. Při kombinaci imunity a bodové odolnosti se nejdřív snížilo zranění procentem. Pro výjimečnou variantu syenitu A s bonusem setu 30 bodů tak vychází `100 × (1 − 0,50) − 10 = 40`. Jde o výpočet nad dnešními předlohami. Herní zkouška nového syenitového setu navazuje na zavedení setových účinků.

Izolované vzorky původního návrhu výjimečného mithrilu, adamantinu a myrkanditu z 3. prosince 2026 daly z 100 příslušného zranění **75 fyzického**, **65 zvukového** a **80 magického**. Myrkandit dosáhl SR 44 a samostatný efekt SR 46 měl přednost. U AC stejného typu zpravidla platí vyšší bonus a úhybové AC se řídí pravidly pro sčítání. [Skládání efektů v NWN:EE](https://nwn.wiki/spaces/NWN1/pages/53670100/Stacking%2BEffects) · [Typy AC](https://nwn.fandom.com/wiki/Armor_class)

Při budoucí implementaci bude výstroj rozhodovat podle aktuálního stavu slotů po nasazení, sejmutí, přihlášení, obnově postavy, opravě a rozbití. Systém setu používá vlastní označené účinky. Po změně nejprve odebere původní setový efekt a potom použije odpovídající stupeň podle právě vybavených kusů. Izolovaná zkouška ochrany měla správné výsledky s oddělením těchto kroků o 0,5 s a s vyřazením starší čekající žádosti. Ověřit je třeba i rychlou výměnu štítu a zbraní, kombinaci s kouzlem a stávající ochrany cizího původu.

Ke zkoušce výkonu patří smíšená výstroj, běžné i výjimečné kusy a útoky s nízkým i vysokým zraněním. Pro varování před součtem sil více kusů se měří každý druh zranění samostatně. V hotové kartě výrobku má hráč vidět účinek kusu i souhrnný bonus za 2 a 3 díly.

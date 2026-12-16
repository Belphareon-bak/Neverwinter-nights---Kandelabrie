# Alchymie K1 · síla lektvarů, jedy a nové recepty

Zvýšit **šest hotových lektvarů** na nejvyšší úroveň sesilatele dostupnou pro jejich kouzlo. U **15 jedů** srovnat obtížnost záchrany i nanášení podle síly. Pět nových lektvarů může využít rozšířené lokace. Cestu k 800 ATS současně zajistí čtyři várky z dosavadních bylin. [Průchod alchymií a náklady](pruchod-remesly.md#alchymie)

## 1. Úroveň sesilatele

Z 90 současných výstupů je **51 lektvarů s konkrétním kouzlem**. Ostatní mají vlastní aktivaci, zpracovávají suroviny nebo patří k výbavám, alkoholu, jedům a bombám. U těch rozhoduje vlastní účinek a dávka. CL znamená úroveň sesilatele uloženou u aktivace předmětu. Maximum v tabulce je nejvyšší dostupný řádek **téhož kouzla** v instalované `iprp_spells.2da`. Množství léčení, trvání nebo velikost efektu určuje skript kouzla. [Úplný inventář v K1](postup-ats-a-alchymie.md#příloha-všech-90-alchymistických-výstupů) · [Čtení CL při aktivaci předmětu](https://www.nwnlexicon.com/GetCasterLevel)

| Lektvar v K1 | ATS min.–triv. | CL dnes → návrh | Praktický rozdíl | Předloha · řádek aktivace dnes → nový |
| --- | ---: | ---: | --- | --- |
| Uzdrav Lehká Zranění | 0–30 | **2 → 5** | 1k8 + 2 → **1k8 + 5** | `ats_c_x101_n_b01` · 66 → 67 |
| Uzdrav Střední Zranění | 18–52 | **6 → 10** | 2k8 + 6 → **2k8 + 10** | `ats_c_x101_n_b02` · 70 → 71 |
| Uzdrav Vážná Zranění | 36–70 | **10 → 15** | 3k8 + 10 → **3k8 + 15** | `ats_c_x101_n_b03` · 73 → 74 |
| Uzdrav Kritická Zranění | 54–88 | **12 → 15** | 4k8 + 12 → **4k8 + 15** | `ats_c_x101_n_b04` · 64 → 65 |
| Lektvar Ochrany | 94–118 | **1 → 10** | Ochrana před zlem **1 → 10 herních hodin**, velikost bonusů stejná | `ats_c_x102_n_b04` · 218 → 219 |
| Slabý Lektvar Nezranitelnosti | 372–391 | **7 → 15** | Trvání **7 → 15 kol**, pokrytí kouzel do III. kruhu | `ats_c_x104_n_b05` · 190 → 191 |

U léčivých dávek tabulka uvádí běžný výpočet skriptu na obtížnosti Core a vyšší. Průměrné léčení čtyř verzí tak roste **9,5 → 19 → 28,5 → 33 ŽB**. Lektvar Léčení zůstává samostatný výrobek s CL 11 a 220 ŽB podle skriptu K1. Vlastnostní lektvary už mají nejvyšší CL 15, Rychlost CL 10 a Elementární štít CL 12. U Elementárního štítu patří vyvážení procent imunity do účinku. [Zkouška součtu s řemeslnou výbavou](postup-ats-a-alchymie.md#co-upravit-jako-první)

### Silnější verze tam, kde má hra jen jednu úroveň

Tato druhá sada je volitelná. Vyžaduje samostatné řádky pro předměty. Dává smysl tam, kde hráč rozdíl pozná podle doby účinku nebo skutečné síly.

| Současný výrobek | Zkušební CL | Výsledek podle skriptu | Kde ho použít |
| --- | ---: | --- | --- |
| Požehnání CL 2 | 5 | 3 → **6 tahů**, stávající velikost bonusu | Při prvním testu stejný recept |
| Prohlédnutí Neviditelnosti CL 3 | 6 | 3 → **6 tahů**, Pravdivé vidění má širší účinek a trvá 9 tahů | Stejný recept jako dnes |
| Kamenná kůže CL 7 | 10 | Kapacita pohlcení **70 → 100**, stále 10 bodů na zásah podle pravidel Kamenné kůže. Doba 7 → 10 herních hodin | Stejný recept, změřit s mithrilovým kompletem |
| Zbroj smrti CL 3 | 10 | **3 → 10 kol**, magická odplata **1k4 + 1 → 1k4 + 5** | Současný recept pro učně, silnější dávka jako kandidát na vyšší ATS |

U prosté očisty a obnovy určuje rozdíl typ odstraněného účinku. U pouta k samotnému efektu má vyšší CL přínos tam, kde ho skript používá. U Mrtvé vody, obou Živých vod, sad a bomb je účelnější upravit příslušnou aktivaci. Při zkoušce zkontrolovat požadovanou úroveň předmětu, dobu působení, použití na sebe i spojence a obnovování účinku opakovaným vypitím. Zdroje jsou `nw_s0_curlgtw`, `nw_s0_curmodw`, `nw_s0_curserw`, `nw_s0_curcrwn`, `nw_s0_previl`, `nw_s0_minglobe`, `nw_s0_bless`, `nw_s0_seeinvis`, `nw_s0_stoneskn` a `x2_s0_dtharm` z efektivních prostředků modulu a instalace.

## 2. Jedy podle síly

Slabý jed z meduňky dnes má **TO 26**, silný z vraního oka **TO 20**. Navržená řada oba obrátí na **17 a 25**. První číslo je záchrana **Výdrží cíle**, druhé je **TO nanesení**. Stupeň zvyšuje obě hodnoty. Vedle účinku má každý jed na předloze uvedenou sílu a TO, například **Slabý jed zpomalení · 17/12**.

| Výrobek určený bylinou | Stupeň | Řádek `poison.2da` K1 | Dnes Výdrž / nanesení | Návrh Výdrž / nanesení | Účinek návrhu |
| --- | --- | ---: | ---: | ---: | --- |
| Jitrocel | Velmi slabý | 3 | 13 / 10 | **13 / 10** | Snížení ODL |
| Kopřiva | Slabý | 100 | 20 / 16 | **16 / 11** | Oslepení 1k4 kol |
| Meduňka | Slabý | 101 | 26 / 21 | **17 / 12** | Zpomalení 1k6 kol |
| Mateřídouška | Mírný | 9 | 18 / 14 | **19 / 13** | Snížení OBR |
| Podběl | Mírný | 102 | 26 / 21 | **20 / 14** | Dvě fáze kyselinového účinku |
| Heřmánek | Průměrný | 12 | 20 / 16 | **22 / 15** | Snížení ODL ve dvou fázích |
| Pampeliška | Průměrný | 103 | 28 / 23 | **23 / 16** | Paralýza 1k3 kol |
| Vraní oko | Silný | 19 | 20 / 16 | **25 / 17** | Silnější snížení ODL ve dvou fázích |
| Borůvky | Silný | 31 | 21 / 17 | **26 / 18** | Snížení ODL, ve druhé fázi 3k6 kyselinového zranění |
| Chmel | Velmi silný | 104 | 28 / 23 | **28 / 19** | Snížení SÍL a OBR |
| Šalvěj | Velmi silný | 105 | 28 / 23 | **29 / 20** | Sražení na 1 kolo |
| Třezalka | Velmi silný | 15 | 26 / 21 | **30 / 21** | Snížení SÍL |
| Tymián | Mistrovský | 39 | 36 / 29 | **32 / 22** | Snížení SÍL ve dvou fázích |
| Meskalito | Mistrovský | 106 | 33 / 28 | **34 / 23** | Dvě silné kyselinové fáze |
| Konopí | Mistrovský | 107 | 36 / 30 | **36 / 24** | První fáze ⅓ aktuálních ŽB do 60, druhá 6k6 kyselinového zranění |

**Nanášení má ve hře vlastní hod.** K1 používá `1k10 + 10 + modifikátor OBR`. S OBR 18 má postava u TO 19 šanci 60 %, u TO 24 10 %. Dovednost pro bezpečné používání jedu (feat 960) dává automatický úspěch. Dopad se zbraní spotřebuje dávku při prvním platném zásahu. Čísla pro nanášení umožní postavě s OBR 18 pracovat s celou řadou a specialistovi dají výhodu u drahých jedů.

**Dvě smrtící druhé fáze.** Borůvkový jed sahá přes řádek 31 do `nw_s0_2pitfiend`, kde je `EffectDeath()`. Kuraře má stejný typ konce ve vlastním skriptu `poison_kurare2`. Náhrada zraněním umožní ladit obě dávky podle TO a změřit jejich průběh na cílech s různými ŽB. Použít vlastní řádky pro recepty ATS, aby se nová TO a skripty účinků promítly do lektvarů ATS a ostatní zdroje původních řádků používaly dosavadní účinky.

Údaje pocházejí z `x2_s2_poisonwp.nss:37–41`, `poison_appl_weap.nss:38–85`, `poison_wpn_onhit.nss:7–19` a `poison.2da` z `kand_patch_1_71.hak`. Při zkoušce oddělit selhání nanesení, první záchranu, druhou fázi a imunitu vůči jedu. Na střelivu ověřit, že přenos spotřebuje jednu dávku. Hodnoty TO i délky účinků jsou návrh pro bojovou zkoušku.

## 3. Pět lektvarů pro rozšířené lokace

Vybraná kouzla mají použitelnou předmětovou aktivaci v instalaci a chybí mezi 90 výstupy ATS. Nabídka je zaměřená na přípravu družiny a řešení stavu v boji. Názvy bylin a stanoviště níže jsou nové autorské návrhy pro oblasti ověřené v místních modulech. Předmětová kouzla a stávající logika sklizně dávají základ pro první pilot. Jednoúčelová aktivace určí cíl u ochrany a rozptýlení. [Pravidla výrobních várek](postup-ats-a-alchymie.md#várky-pro-postup-k-800-ats)

| Nový lektvar | ATS min.–triv. | Účinek první zkoušky | Suroviny na 1 dávku a kandidát na stanoviště |
| --- | ---: | --- | --- |
| **Odvar odvahy** | 515–635 | `Remove Fear` CL **2** (ř. 232). Odstranění strachu a +4 k Vůli proti strachu podle dosahu kouzla. Skript dává 100 kol. | **2× útesová mateřídouška**, 2× jitrocel, flakon. Horní Mžil – Pramenné terasy (`wbad_horni`) |
| **Lektvar Arkánního štítu** | 550–670 | `Shield` CL **5** (ř. 348). Na pět tahů +4 AC z odklonění a imunita vůči kouzlu `Magic Missile`. IGMS používá vlastní identifikátor kouzla. | **3× stříbrná rosnatka**, 2× meduňka, flakon. Horská Vesnice – Vykácené údolí (`wbmi_sedlo`) na přístupu k Bílé Žíle |
| **Lektvar Magické odolnosti** | 610–735 | `Spell Resistance` CL **15** (ř. 256). **SR 27** na 15 tahů. Zkouška s myrkanditovým setem má potvrdit výsledných **35/40** u nositele setu. | **3× popelavý lišejník**, 2× třezalka, flakon. Černý kráter – II. Dobývky černé brekcie (`wbad_dobyvky`) |
| **Lektvar Silnějšího rozptýlení** | 685–780 | `Greater Dispelling` CL **15** (ř. 124). Rozptýlení na pijícím s limitem ověření +15. Zkouška změří odstranění škodlivých i příznivých efektů. | **4× puklinový mech**, 2× šalvěj, flakon. Krvavá puklina – II. Přerušené galerie (`wbmy_pukl2`) |
| **Lektvar Ochrany před kouzly** | 730–800 | `Protection from Spells` CL **20** (ř. 225). Cíl pilotu je **+8 k záchranám proti kouzlům** na 20 tahů na pijícím. Základní skript umí chránit další spojence, proto je pro tento cíl potřeba vlastní jednoúčelová aktivace. | **4× hvězdný tymián**, 2× tymián, flakon. Hvězdárna – Horský tábor (`hvd_camp`) nebo Dílny a servisní lávka (`hvd_works`) |

U všech pěti návrh počítá s plnou ztrátou bylin a zachováním flakonu při nezdařeném pokusu. Útesová mateřídouška a rosnatka mohou v pilotu růst ve **čtyřech až šesti místech** s návratem po 20–25 minutách a výnosem 2–5. Každá ze tří vzácných bylin může začít ve **třech až čtyřech místech** s návratem po 35–45 minutách a výnosem 2–4. Sběr jde odzkoušet na jedné nové rostlině podle už používaných sběrných objektů. Pro výrobu stačí nový identifikátor byliny, recept s pevnými přísadami a přiřazená aktivace. Pro prahy nových receptů použít jednotlivé rozsahy ATS v tabulce.

Porovnání podle `SpellIndex` a předloh ATS vychází z instalovaných `spells.2da` a `iprp_spells.2da`. Výši, druh a trvání účinků dokládají `nw_s0_rmvfear`, `x0_s0_shield`, `nw_s0_splresis`, `nw_s0_grdispel` a `nw_s0_prspells`. [Pole předmětového kouzla](https://nwn.fandom.com/wiki/Iprp_spells.2da)

### Další varianty k rozhodnutí

- **Postup s bylinami ze starého K1.** Várka Uzdrav Střední Zranění, olej na kůže, várka Uzdrav Vážná Zranění a várka proti kletbě pokryjí mistrovskou část. Ta jde zkoušet souběžně s výrobou různých dávek při stejné postavě. [Várky a výpočet průchodu](pruchod-remesly.md#alchymie)
- **Druhý pilot pro těžší boj.** Ochrana před kouzly může začít na **+4 místo +8** při stejných 20 tazích a vlastním účinku. Ochrana před kouzly a SR jsou dvě rozdílné obrany, proto se při zkoušce měří zvlášť a ve společné výbavě.
- **Olej pro slabší zbraně.** K pozdějšímu pilotu se hodí `Greater Magic Weapon` v předmětové variantě s CL 5 (ř. 125) nebo vlastní olej s dočasným vylepšením **+2 pro zbraně se slabším vylepšením** po dobu 10 tahů. Jeho účelem je pomoc levnější výzbroji. Ověřit, že při nasazení na zbraň +3 až +5 zůstane její vyšší vylepšení.

# Poklady Železné věže

Inventura pokrývá okolí věže i všech devět vnitřních oblastí. V běžných místnostech jsou vybavení a questové předměty. Vlastní generovaný poklad je v zamčené truhle **Poklad Železné Věže** v oblasti **Pán Věže**.

## Klíč

Do otvorů v Centrálním sklepení patří pět odpovídajících kamenů. Kámen **G** je u strážce Nad Propastí, **O** v Dlouhé chodbě, **L** v Odpadové šachtě a **E** v Kobkách. Strážce kamene **M** se spouští čtyřmi páčkami ve Strojovně. V r19 dostane **Klíč z Železného hradu** přímo postava, která vloží poslední správný kámen. Otevření truhly klíč spotřebuje. Pán Železné Věže klíč nemá v inventáři.

Původní skript při složení slova hledal chybějící oltář `ZVOltar`. V r19 při úspěšném výdeji odemkne dveře ke kupoli a vynuluje stav všech pěti písmen. Jednotlivé otvory se obnovují po 30 minutách.

## Obsah truhly

- **Jedna běžná magická zbraň nebo hůl či žezlo s 99% šancí.** Skript volá tabulku `Weapon45` se vstupem 100. Porovnání je ostré `<`, takže los 100 nevydá předmět. Kandidátů je 58 a část má vyšší váhu.
- **Samostatných 5 % na předmět ze slotového skladu III.** Je v něm 60 slotových zbraní a 20 kamenů. Při kladném losu má každá položka stejnou váhu. Na jeden běžný los truhly tak připadá 3,75 % na slotovou zbraň a 1,25 % na kámen.
- **Podmíněných 20 % na chybějící část Nebeské koruny nebo Tajemný pergamen.** Jeden hod určuje šanci, skript zkouší dostupné části v daném pořadí a může vydat nejvýše jednu. Stav artefaktu, dostupnost dílů a blokace konkrétní truhly rozhodují, zda se hod může uplatnit.
- Nový los se povolí po **30 minutách od naplnění**. Pevná dávka zlata v rutině `OnOpen` je zakomentovaná. Ve startovním inventáři truhly není žádná pevná kořist.
- Po zavření vybrané truhly má původní obsluha vlastní časovač 30 minut. Po jeho doběhnutí truhlu znovu zamkne. Volání generátoru drobné kořisti předává jako příjemce posledního zavírajícího hráče, pokud je stále dostupný. Tento druhý časovač je ověřený ze zdrojového skriptu.

## Běžný los Weapon45

Váha níže je počet možných výsledků ze 64, pokud zbraň padne. U předloh s názvem z anglické tabulky je uveden přesný označený předmět.

| Předmět | Předloha | Váha |
| --- | --- | ---: |
| Blessing of the Daystar | `nw_wswmls006` | 2/64 |
| Longsword +4 | `x0_wswmls001` | 1/64 |
| Dagger +4 | `x0_wswmdg001` | 1/64 |
| Leech | `nw_wswmdg005` | 1/64 |
| Short Sword +4 | `x0_wswmss001` | 1/64 |
| Souldrinker | `x2_wswmbs006` | 1/64 |
| Bloodletter | `nw_wswmbs004` | 1/64 |
| Bastard Sword +4 | `x0_wswmbs001` | 1/64 |
| Divine Fury | `nw_wswmka004` | 1/64 |
| Katana +4 | `x0_wswmka001` | 1/64 |
| Rapier +4 | `x0_wswmrp001` | 1/64 |
| Scimitar +4 | `x0_wswmsc001` | 1/64 |
| Greatsword +4 | `x0_wswmgs001` | 1/64 |
| Dragon's Breath | `nw_wplmhb006` | 1/64 |
| Halberd +4 | `x0_wplmhb001` | 1/64 |
| Spear +4 | `x0_wplmss001` | 1/64 |
| Heartwood Spear | `nw_wplmss004` | 1/64 |
| Scythe +4 | `x0_wplmsc001` | 1/64 |
| Ravager +4 | `nw_wplmhb009` | 1/64 |
| Death's Handmaiden | `nw_wplmsc004` | 1/64 |
| Whip +4 | `x2_it_wpmwhip4` | 1/64 |
| Epic Shocking Whip | `x2_it_crewpwhip2` | 1/64 |
| Kama +4 | `x0_wspmka001` | 1/64 |
| Kukri +4 | `x0_wspmku001` | 1/64 |
| Sickle +4 | `x0_wspmsc001` | 1/64 |
| Withering | `x2_wmgst001` | 1/64 |
| Rod of Thunder and Lightning | `x2_it_wmgrd001` | 1/64 |
| Rod of Reversal | `nw_wmgmrd005` | 1/64 |
| Double Axe +4 | `x0_wdbmax001` | 1/64 |
| Quarterstaff +4 | `x0_wdbmqs001` | 1/64 |
| Fiery Power Quarterstaff | `x2_wdbmqs006` | 1/64 |
| Two-Bladed Sword +4 | `x0_wdbmsw001` | 1/64 |
| Dire Mace +4 | `x0_wdbmma001` | 1/64 |
| Thornshield | `x2_wdbmqs007` | 1/64 |
| Battleaxe +4 | `x0_waxmbt001` | 1/64 |
| Handaxe +4 | `x0_waxmhn001` | 1/64 |
| Dwarven Waraxe +4 | `x2_wmdwraxe005` | 1/64 |
| Greataxe +4 | `x0_waxmgr001` | 1/64 |
| Longbow +4 | `x0_wbwmln001` | 1/64 |
| Composite Longbow +4 | `x0_wbwmln003` | 1/64 |
| Taralash | `nw_wbwmln003` | 1/64 |
| Shortbow +4 | `x0_wbwmsh001` | 1/64 |
| Composite Shortbow +4 | `x0_wbwmsh003` | 1/64 |
| Crossbow of the Unicorn | `nw_wbwmxl006` | 1/64 |
| Crossbow of Affliction | `nw_wbwmxl003` | 1/64 |
| Crossbow of the High Forest | `nw_wbwmxl004` | 1/64 |
| Light Crossbow +4 | `x0_wbwmxl001` | 1/64 |
| Graceblood Bow | `nw_wbwmxh006` | 1/64 |
| Heavy Crossbow +4 | `x0_wbwmxh001` | 1/64 |
| Sling +4 | `x0_wbwmsl001` | 1/64 |
| Sling of Seeking | `nw_wbwmsl003` | 1/64 |
| Light Flail +4 | `x0_wblmfl001` | 1/64 |
| Heavy Flail +4 | `x0_wblmfh001` | 1/64 |
| Foundation +4 | `nw_wblmfl009` | 1/64 |
| Hammer of Thunderbolts | `nw_wblmhw004` | 1/64 |
| Fiendfoe | `x2_wblmhw006` | 1/64 |
| Light Hammer +4 | `x0_wblmhl001` | 1/64 |
| Warhammer +4 | `x0_wblmhw001` | 6/64 |

## Slotová skupina III

| První varianta zbraně | Druhá varianta zbraně |
| --- | --- |
| Velká sekera (3 sloty) (`slot_3_0_greatax`) | Velká sekera (3+1 slotu) (`slot_3_1_greatax`) |
| Ruční sekerka (3 sloty) (`slot_3_0_rucnise`) | Ruční sekerka (3+1 slotu) (`slot_3_1_rucnise`) |
| Trpasličí válečná sekera (3 sloty) (`slot_3_0_dwarven`) | Trpasličí válečná sekera (3+1 slotu) (`slot_3_1_dwarven`) |
| Bitevní sekera (3 sloty) (`slot_3_0_battlea`) | Bitevní sekera (3+1 slotu) (`slot_3_1_battlea`) |
| Meč bastard (3 sloty) (`slot_3_0_bastard`) | Meč bastard (3+1 slotu) (`slot_3_1_bastard`) |
| Dýka (3 sloty) (`slot_3_0_dyka`) | Dýka (3+1 slotu) (`slot_3_1_dyka`) |
| Velký meč (3 sloty) (`slot_3_0_velkyme`) | Velký meč (3+1 slotu) (`slot_3_1_velkyme`) |
| Dlouhý meč (3 sloty) (`slot_3_0_dlouhym`) | Dlouhý meč (3+1 slotu) (`slot_3_1_dlouhym`) |
| Katana (3 sloty) (`slot_3_0_katana`) | Katana (3+1 slotu) (`slot_3_1_katana`) |
| Kord (3 sloty) (`slot_3_0_kord`) | Kord (3+1 slotu) (`slot_3_1_kord`) |
| Scimitar (3 sloty) (`slot_3_0_scimita`) | Scimitar (3+1 slotu) (`slot_3_1_scimita`) |
| Krátký meč (3 sloty) (`slot_3_0_kratkym`) | Krátký meč (3+1 slotu) (`slot_3_1_kratkym`) |
| Kyj (3 sloty) (`slot_3_0_kyj`) | Kyj (3+1 slotu) (`slot_3_1_kyj`) |
| Lehký cep (3 sloty) (`slot_3_0_lehkyce`) | Lehký cep (3+1 slotu) (`slot_3_1_lehkyce`) |
| Těký cep (3 sloty) (`slot_3_0_tezkyce`) | Těký cep (3+1 slotu) (`slot_3_1_tezkyce`) |
| Lehké kladivo (3 sloty) (`slot_3_0_lightha`) | Lehké kladivo (3+1 slotu) (`slot_3_1_lightha`) |
| Válečné kladivo (3 sloty) (`slot_3_0_warhamm`) | Válečné kladivo (3+1 slotu) (`slot_3_1_warhamm`) |
| Palcát (3 sloty) (`slot_3_0_palcat`) | Palcát (3+1 slotu) (`slot_3_1_palcat`) |
| Řemdih (3 sloty) (`slot_3_0_remdih`) | Řemdih (3+1 slotu) (`slot_3_1_remdih`) |
| Dvojitá sekera (3 sloty) (`slot_3_0_doublea`) | Dvojitá sekera (3+1 slotu) (`slot_3_1_doublea`) |
| Hůl (3 sloty) (`slot_3_0_hul`) | Hůl (3+1 slotu) (`slot_3_1_hul`) |
| Oboustranný meč (3 sloty) (`slot_3_0_doubles`) | Oboustranný meč (3+1 slotu) (`slot_3_1_doubles`) |
| Stralivý palcát (3 sloty) (`slot_3_0_strpalc`) | Stralivý palcát (3+1 slotu) (`slot_3_1_strpalc`) |
| Bič (3 sloty) (`slot_3_0_bic`) | Bič (3+1 slotu) (`slot_3_1_bic`) |
| Kama (3 sloty) (`slot_3_0_kama`) | Kama (3+1 slotu) (`slot_3_1_kama`) |
| Kukri (3 sloty) (`slot_3_0_kukri`) | Kukri (3+1 slotu) (`slot_3_1_kukri`) |
| Srp (3 sloty) (`slot_3_0_srp`) | Srp (3+1 slotu) (`slot_3_1_srp`) |
| Halapartna (3 sloty) (`slot_3_0_halapar`) | Halapartna (3+1 slotu) (`slot_3_1_halapar`) |
| Kopí (3 sloty) (`slot_3_0_kopi`) | Kopí (3+1 slotu) (`slot_3_1_kopi`) |
| Kosa (3 sloty) (`slot_3_0_kosa`) | Kosa (3+1 slotu) (`slot_3_1_kosa`) |

### Kameny ve stejném skladu

- Silný elektrický kámen (`kamenslot_09_09`)
- Silný chladivý kámen (`kamenslot_07_09`)
- Silný kámen očarování (`kamenslot_at4`)
- Silný kyselinový kámen (`kamenslot_06_09`)
- Silný magický kámen (`kamenslot_05_09`)
- Silný ohnivý kámen (`kamenslot_10_09`)
- Silný zvukový kámen (`kamenslot_13_09`)
- Velmi silný elektrický kámen (`kamenslot_09_14`)
- Velmi silný chladivý kámen (`kamenslot_07_14`)
- Velmi silný kámen očarování (`kamenslot_at5`)
- Velmi silný kyselinový kámen (`kamenslot_06_14`)
- Velmi silný magický kámen (`kamenslot_05_14`)
- Velmi silný ohnivý kámen (`kamenslot_10_14`)
- Velmi silný zvukový kámen (`kamenslot_13_14`)
- Průměrný elektrický kámen (`kamenslot_09_08`)
- Průměrný chladivý kámen (`kamenslot_07_08`)
- Průměrný kyselinový kámen (`kamenslot_06_08`)
- Průměrný magický kámen (`kamenslot_05_08`)
- Průměrný ohnivý kámen (`kamenslot_10_08`)
- Průměrný zvukový kámen (`kamenslot_13_08`)

## Artefakt

- Korpus nebeské koruny
- Perla nebeské moci
- Safír nebeské moci
- Opál nebeské moci
- Topaz nebeské moci
- Tajemný pergamen

[Ověření vydání klíče a skutečného otevření truhly](overeni-veze.txt)

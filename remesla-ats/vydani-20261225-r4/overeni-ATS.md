# Ověření finálních řemesel ATS

**Kandelábrie I · vydání r4 · 25. 12. 2026**

- Modul SHA-256 `072e2fdadaea1acb8e71a89da456422ab75f7270784f258e4f9ecc0df696f26e`
- HAK `kand_build.hak` SHA-256 `5fc73d71c5c7cfd5eb0a695c98471afb801fd5c443f141c0054d34e9c1141fb9`
- Vstupní modul SHA-256 `b1063a8a5e1a645a10b7a8bbd61bb4a1d42fc20fe427a4b37d90350cfbde4cf1`
- Základ původních receptů K1 SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`

## Recepty, názvy a účinky

Server NWN:EE 8193.37-17 načetl 370 položek nabídky a 3 520 variant výrobků. U všech 2 563 původních variant je výrobní minimum i triviální hranice nejvýš na původní hodnotě. Verdicitový prsten s onyxem s ideálním výbrusem je dostupný od 220 ATS. Broušení má 14 výsledků s ideálním výbrusem a zlatnictví používá ideální kameny ve 456 variantách.

U 357 předloh se opravily názvy či popisy. Magnetitový a železný amulet s onyxem mají samostatné názvy. Koželužský recept na střední bílou kůži zpracuje bílou surovinu a vydá bílý výrobek. Tětivy v popisech odpovídají skutečnému konopnému či hedvábnému vstupu. Názvy lektvarů vycházejí ze skutečného kouzla v předloze, například Aura slávy, Odklonění a Menší sféra nezranitelnosti. U Znaku autority je v názvu uvedeno, že jde o amulet.

U všech 60 stříbrných zbraní se vylepšení a božský bonus 1k6 nebo 1k8 uplatní proti nemrtvým. Výjimečná jakost má svatý vzhledový efekt. Ověření porovnalo přímo vlastnosti předloh v modulu. U zlatého a verdicitového dlouhého meče ověřilo běžný bonus 1k6, výjimečný 1k8 a příslušný elektrický nebo kyselinový vzhled.

### Vyřazené recepty

V nabídce zůstávají střely, nástroje a polotovary s doloženým použitím. U vyřazených položek kontrola žádný další recept závislý na jejich výstupu nenašla. Dříve vyřazených 17 výztuh, kování a šperkařských polotovarů v nabídce také chybí.

| Recept | Předchozí název |
| --- | --- |
| `ATS_C_G081` | Přesný výbrus běžného opálu |
| `ATS_C_C981` | Opracované akátové tělo kuše |
| `ATS_C_C982` | Javorový základ těžké kuše |
| `ATS_C_C983` | Vyvážená javorová ramena |
| `ATS_C_F286` | Vyvážený svazek železných hrotů |
| `ATS_C_F287` | Tříděný svazek železných hrotů |
| `ATS_C_F288` | Mistrovský svazek železných hrotů |
| `ATS_C_T981` | Světlemodrá barva |
| `ATS_C_T982` | Lehká podšívka z vydělané kůže |
| `ATS_C_T983` | Řezaný kožený lem na oděv |
| `ATS_C_T984` | Mistrovská podšívka |

## Praxe a průchod

Za dva přiznané zisky praxe postava získá tři ATS. Pásmo všech výrobků se počítá stejným pravidlem. Končí u vyšší z hodnot minimum +110 (od minima 300 jde o +140) a triviální hranice +10. Výsledek respektuje strop daného řemesla. Praxe jednotlivé rudy ve výhni končí na triviální tavbě +10.

| Řemeslo | Nejvyšší triviální hodnota | Konec výcviku |
| --- | ---: | ---: |
| Těžba | 510 | 510 |
| Tavení | 420 | 430 |
| Koželužství | 175 | 185 |
| Broušení drahokamů | 275 | 285 |
| Výroba zbrojí | 800 | 800 |
| Výroba zbraní | 785 | 795 |
| Zlatnictví | 793 | 800 |
| Výroba luků a kuší | 800 | 800 |
| Výroba střeliva | 785 | 795 |
| Krejčovství | 800 | 800 |
| Alchymie | 800 | 800 |

V serverové zkoušce bylo u všech oborů ověřeno přidělení +1 a +2 ATS, zastavení další praxe na stropu a zachování dříve dosažené hodnoty nad stropem.

Vypočtených 11 tras při atributech 8 tvoří 147 úseků, dalších 11 tras při atributech 18 tvoří 148 úseků. Všechny pokrývají alespoň 30 ATS na krok. Odhad spotřeby pro alchymii je 3 178 kusů při 8 a 3 005 při 18. Započítává potřebné byliny, flakony a ztráty při neúspěchu.

Sešit eviduje 124 součtů různých surovin podle řemesla při atributech 8 a 123 při atributech 18. Všechny odpovídají modelu herních hodů po přepočtu 1 264 vzorců v LibreOffice. Výpočty předpokládají suroviny dostupné pro uvedený recept. Nová naleziště vzácných kovů nebyla součástí tohoto vydání.

## Ověření balíku

Přeloženo 79 dotčených vstupních skriptů. Archiv obsahuje všech 351 původních oblastí ve shodné podobě, 28 předepsaných HAKů a tabulku kand_002.tlk. Samostatný start vydávaného modulu v NWN:EE zaznamenal `K1ATS|DATA_READY`. Praktická kontrola prahů a výroby použila oddělený server se zkušebními postavami.

[Sešit](Kandelabrie-I-ATS.xlsx) · [Průchod řemesly](usporny-pruchod-ats.md) · [Soubor s evidencí obsahu](obsah.json)

<details><summary>Výstup kontrol z herního enginu</summary>

```text
ATSQA|CAP|mining|510|6|8|510|525
ATSQA|CAP|blacksmithing|430|6|8|430|445
ATSQA|CAP|armorcrafting|800|6|8|800|815
ATSQA|CAP|weaponcrafting|795|6|8|795|810
ATSQA|CAP|tanning|185|6|8|185|200
ATSQA|CAP|gemcutting|285|6|8|285|300
ATSQA|CAP|jewelcrafting|800|6|8|800|815
ATSQA|CAP|bowyering|800|6|8|800|815
ATSQA|CAP|fletching|795|6|8|795|810
ATSQA|CAP|tailor|800|6|8|800|815
ATSQA|CAP|alchym|800|6|8|800|815
ATSQA|CUERO|3|1|0
ATSQA|DONE
```

</details>

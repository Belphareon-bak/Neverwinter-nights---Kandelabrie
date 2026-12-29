# Kandelábrie I · kompletní vydání r24 pro Linux

[Stažení r24](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261229-r24) · [Změny](ZMENY.md) · [Katalog ATS](Kandelabrie-I-ATS.xlsx) · [Výkup ve Větrově](overeni/vetrov.txt)

Balík obsahuje celou sestavu NWN:EE včetně změn r23, r23.1 a r23.2. Starší balíky není třeba instalovat. Hodnoty výjimečného mithrilového onyxu upravuje r24 na +5 a +6 proti zbraním.

1. Pomocí 7-Zipu rozbal archiv do prázdné složky. V ní spusť `sha256sum -c SHA256SUMS`.
2. Před výměnou zastav hru či server a zazálohuj profil. Zachovej databáze, trezor postav a vlastní nastavení.
3. Do profilu NWN:EE zkopíruj obsah složek `modules`, `hak` a `tlk`. Balík obsahuje jeden modul, 28 HAKů a český TLK. Při aktualizaci ze stejné sestavy HAKů a TLK z r22 až r23.2 stačí vyměnit modul. Pokud jej server spouští pod jiným názvem, zachovej svůj název.
4. Spusť modul **Kandelabrie - Finalni sestava**. Staré uložené hry mohou obsahovat vlastní kopie oblastí.

Ve Větrovském obchodnickém cechu vykupuje kradené předměty Lanaley. Obchod má nastavenou sazbu výkupu kradeného zboží 25 % a limit 1 500 zlatých za kus.

[Zkouška prodeje v klientu](overeni/prodej.txt) · [Testy výchozí r24 před úpravou Větrova](overeni/kontrola.txt) · [HiPS](overeni/hips-overeni.txt) · [Výroba](overeni/katalog-kontrola.txt)

## Obnovení z r22

V úplném repozitáři spusť z adresáře této verze `python3 sestav.py /cesta/r22.mod ./r24.mod`. Skript ověří [otisky základu, změn a výsledku](zmena.json). ERF zahrnuje 473 prostředků včetně zdrojových skriptů.

[Start z úplného balíku](overeni/start.txt) · [Manifest](obsah.json) · [Zkouška výkupu](overeni/prodej.txt)

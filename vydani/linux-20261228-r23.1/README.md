# Kandelábrie I · oprava ATS r23.1

[Stáhnout opravu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23.1) · [Změny](ZMENY.md) · [Katalog ATS](Kandelabrie-I-ATS.xlsx)

1. Potřebuješ [kompletní r23](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23). HAKy a český TLK zůstávají stejné.
2. Rozbal aktualizaci do prázdné složky a spusť v ní `sha256sum -c SHA256SUMS`.
3. Zastav hru nebo server a zazálohuj původní modul. Nahraď pouze `modules/Kandelabrie - Finalni sestava.mod` v profilu NWN:EE. Zachovej databáze a trezor postav.
4. Znovu načti modul. Uložená hra může používat vlastní starší kopii. Již vyrobené prsteny se nepřepočítávají.

## Kontrola výroby

Izolovaný NWServer v testovací kopii ověřil 48 amuletů a 80 výstupů rubicitových prstenů. Test volal funkce ATS přímo. Pro zkoušku BeginCrafting měl zkušební výrobce dovednost 800 a výjimku z nástroje. Obě velikosti esence prošly kontrolou odmítnutí i spotřeby. Dialog hráče a zásahy ohněm v boji nebyly součástí testu.

## Obnovení z r23

V úplném repozitáři spusť z adresáře této verze `python3 sestav.py /cesta/r23.mod ./r23.1.mod`. Skript zkontroluje [otisky a seznam 68 prostředků](zmena.json). Skripty v adresáři zdroje používají Windows-1250.

[Výsledky výroby](overeni/overeni.txt) · [Obnova a start](overeni/vydani.txt)

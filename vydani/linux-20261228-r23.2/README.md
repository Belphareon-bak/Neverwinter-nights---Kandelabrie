# Kandelábrie I · aktualizace r23.2

[Stažení](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23.2) · [Změny](ZMENY.md) · [Katalog ATS](Kandelabrie-I-ATS.xlsx)

Aktualizace navazuje na [r23.1](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23.1). Obsahuje celý modul včetně oprav r23.1, takže stačí i [kompletní instalace r23](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23).

1. Rozbal ZIP do prázdného adresáře a ověř jej příkazem `sha256sum -c SHA256SUMS`.
2. Zastav server nebo hru, zazálohuj původní modul a nahraď `modules/Kandelabrie - Finalni sestava.mod`. HAKy, TLK, databáze a trezor postav zůstávají.
3. Načti nový modul. Změna se projeví u nově vyrobených amuletů. Předměty uložené v inventářích se automaticky nepřepisují.

## Obnovení z r23.1

V úplném repozitáři spusť z adresáře této verze `python3 sestav.py /cesta/r23.1.mod ./r23.2.mod`. Skript zkontroluje [otisky a seznam 4 prostředků](zmena.json).

[Výsledky boje](overeni/overeni.txt) · [Obnova a start](overeni/vydani.txt)

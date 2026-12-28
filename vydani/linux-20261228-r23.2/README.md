# Kandelábrie I · aktualizace r23.2

[Stažení](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23.2) · [Změny](ZMENY.md) · [Katalog ATS](Kandelabrie-I-ATS.xlsx)

### Přímá aktualizace z r22

[Stáhnout rozdílový ZIP r22 → r23.2 (460 KiB)](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/download/kandelabrie-i-linux-20261228-r23.2/Kandelabrie-r22-na-r23.2.zip) · [SHA-256](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/download/kandelabrie-i-linux-20261228-r23.2/Kandelabrie-r22-na-r23.2.zip.sha256)

Stačí kompletní r22 s nezměněným modulem a Python 3.8+. Stáhni nový ZIP s automatickým hledáním podle SHA-256. Ulož ho vedle modulu a v této složce spusť bez rozbalení

```bash
python3 Kandelabrie-r22-na-r23.2.zip
```

Skript vyhledá původní r22 mezi soubory `.mod` v aktuální složce podle SHA-256 a zachová jméno. Například z `Kandelabrie281226.mod` vznikne `r23.2/Kandelabrie281226.mod`. Pokud najde víc shod, vypíše názvy a skončí. Vybraný název pak přidej za příkaz jako první argument.

Po záloze a zastavení serveru vyměň pouze modul. Původní soubor skript nepřepíše. U vlastní upravené r22 se zastaví. Pro tuto cestu nepotřebuješ další ZIP ani meziverze.

**Ověřeno stažením z GitHubu.** Z r22 se přebírá 20 263 prostředků, 250 se mění a 67 přibývá. Výstup byl bajtově shodný s modulem z většího ZIPu. SHA-256 modulu je `dbe21752a1f0a34818de3073466d816354f501b56c6fa3c593b1b5d0def2bbe0`.

### Větší ZIP s kompletním modulem

Aktualizace navazuje na [r23.1](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23.1). Obsahuje celý modul včetně oprav r23.1, takže stačí i [kompletní instalace r23](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23).

1. Rozbal ZIP do prázdného adresáře a ověř jej příkazem `sha256sum -c SHA256SUMS`.
2. Zastav server nebo hru, zazálohuj původní modul a nahraď `modules/Kandelabrie - Finalni sestava.mod`. HAKy, TLK, databáze a trezor postav zůstávají.
3. Načti nový modul. Změna se projeví u nově vyrobených amuletů. Předměty uložené v inventářích se automaticky nepřepisují.

## Obnovení z r23.1

V úplném repozitáři spusť z adresáře této verze `python3 sestav.py /cesta/r23.1.mod ./r23.2.mod`. Skript zkontroluje [otisky a seznam 4 prostředků](zmena.json).

[Výsledky boje](overeni/overeni.txt) · [Obnova a start](overeni/vydani.txt)

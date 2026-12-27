# Kandelábrie I · kompletní vydání r22 pro Linux

Balík přímo navazuje na r21. Obsahuje modul, všech 28 HAKů, český TLK a katalog ATS.

- [Změny v pokladu Železné věže, v ATS a u žoldáků](ZMENY.md)
- [Aktuální katalog ATS](Kandelabrie-I-ATS.xlsx)
- [Ověření pokladu a craftu](overeni/poklad-a-ats.txt) · [Zlatá zbroj před opravou](overeni/zlata-zbroj-pred.png) · [Po opravě](overeni/zlata-zbroj-po.png)
- [Kompletní ZIP na GitHubu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261227-r22)

## Instalace

1. Rozbal ZIP pomocí 7-Zipu. Složky `modules`, `hak` a `tlk` slouč se stejnojmennými složkami profilu NWN:EE. Výchozí profil na Linuxu je `~/.local/share/Neverwinter Nights/`.
2. Spusť **Single Player → Local → Kandelabrie - Finalni sestava**. Na serveru se změny načtou při novém spuštění modulu. Použij stávající trezor postav a databáze.
3. Kontrolní součty rozbalených souborů ověříš příkazem `sha256sum -c SHA256SUMS`.

## Sestavení modulu z vydání r21

```sh
python3 sestav.py '/cesta/k/modulu-r21.mod' ./Kandelabrie-r22.mod
```

[Soupis obsahu ZIPu](obsah.json) · [Kontrolní součty modulu a prostředků](zmena.json)

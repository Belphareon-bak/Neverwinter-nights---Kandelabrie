# Kandelábrie I · kompletní vydání r10 pro Linux

Vydání obsahuje finální modul s 351 oblastmi, 28 vyžadovaných HAKů, český TLK a katalog i průvodce řemesly ATS. K instalaci stačí NWN:EE. Složky `modules`, `hak` a `tlk` patří do stejnojmenných složek herního profilu. [Kompletní ZIP a kontrolní součet](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261226-r10)

- Obě dávky Živé vody lze použít přímo na tělo padlého. Propojené tělo vrátí postavu z očistce na místo smrti. Oprava platí i pro dříve vyrobené dávky. [Zkouška obou dávek](overeni/ziva-voda-ocistec.txt)
- Původní přístup vede ze Sněhového Sedla přes horní stezku v Údolí a Rozsedlinu k Horskému táboru. Terén Údolí a přechody odpovídají modulu Hvězdná hora se 334 oblastmi. [Původní přístup](overeni/vstup-ze-snehoveho-sedla.txt)
- Modul a jeho závislosti prošly kontrolou po rozbalení ZIPu. Při aktualizaci stávajícího serveru zachovej jeho provozní databáze a trezor postav a znovu spusť modul. [Protokol vydání](overeni-vydani.txt) · [Soupis souborů](obsah.json)

## Obnovení modulu z vydání r9

```bash
python3 sestav.py '/cesta/k/modulu-r9.mod' ./Kandelabrie-r10.mod
```

[Kontrolní součty změny terénu a přechodů](zmena-trasy.json)

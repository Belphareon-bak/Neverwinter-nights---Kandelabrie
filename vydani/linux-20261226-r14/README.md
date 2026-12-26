# Kandelábrie I · kompletní vydání r14 pro Linux

**Bílá Žíla.** V Síni správy a archivu na P+1 použij **Skříň správce** u lampy v jihozápadních komnatách. Klíč pokladnice dostaneš přímo do inventáře. Zbrojnice má tři nové stojany s kovanými sekerami. V kovárně je ponk na opravy nářadí.

Hlavní truhla obsahuje trpasličí válečnou a bitevní sekeru +3 se sloty, hrudní plát a velký štít +3 a 2 400 zl. Druhé dvě schrány v pokladnici obsahují rubín, safír a po jednom ingotu zlata a mithrilu. Zásoby na ostatních patrech zahrnují rudy, ingoty, kameny, vybavení a provozní předměty. Inventáře se plní při prvním otevření. [Zkouška v klientu](overeni/bila-zila.txt)

Maugové, mithriloví a smaragdoví golemové i Blackrock dostali o polovinu víc životů. Běžné hlídky mají nejméně dva členy. Přestávka před novým výskytem je pět minut, u východní žíly a jihovýchodních stanovišť šest minut. [Ověření vydání](overeni-vydani.txt)

V ZIPu je finální modul, 28 HAKů, český TLK a průvodce řemesly ATS. Po rozbalení slouč složky `modules`, `hak` a `tlk` se stejnojmennými složkami herního profilu. V NWN:EE otevři **Single Player → Local**, vyber **Kandelabrie - Finalni sestava** a spusť novou hru. Při aktualizaci serveru přenes současně modul a `kand_bila_spoj.hak`. [Úplný ZIP na GitHubu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261226-r14)

## Sestavení z vydání r13

```bash
python3 sestav.py '/cesta/k/modulu-r13.mod' '/cesta/k/kand_bila_spoj.hak' ./r14
```

[Kontrolní součty a změněné prostředky](zmena.json) · [Soupis souborů](obsah.json)

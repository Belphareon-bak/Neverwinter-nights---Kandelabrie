# Kandelábrie I · kompletní vydání r21 pro Linux

Změny od r12, vydání s opravou zkušeností za Olog-haie.

- **Železná věž.** Poklad v komnatách pána dává každé postavě jednou 3 000–6 000 zl. a jeden kus podle povolání. Druhý kus jiného druhu má 20% šanci. Výběr obsahuje 52 předmětů. Klíč padá ze Železného Kolosu. Slotový los a Nebeská koruna mají původní šance.
- **Bílá Žíla.** Pokladnice losuje 2 000–3 000 zl., dvě různé výjimečné sekery +3 s jedním a dvěma sloty, jednu zbroj a jeden štít +3. Na velmi silný slotový kámen má 10 % šanci. Klíč je ve skříni správce. Ve zbrojnici jsou stojany se sekerami a mithriloví golemové umějí odzbrojovat.
- **Maugové.** Na 34 stanovištích mají skupiny 3–6 členů s tříminutovou obnovou. Složení na úrovních 20–25 odpovídá dohodnuté tabulce. Poručík a kladivoun mají vyšší XP. Kapitán od 26. úrovně hlídá před mříží a jeho zásahy mohou vyvolat strach a zpomalení s DC 25.
- **Žoldáci.** Sbírají zkušenosti podle prahů hráčských postav do 30. úrovně. Mají vlastní výstroj a při propuštění vrátí svěřené věci. Žold činí 100 zl. za úroveň za 48 minut přihlášené služby. Dluh lze doplatit v rozhovoru. Padlého lze první minutu oživit, poté ho najímatel vyzvedne u Andělky.

[Protokol ověření](overeni/overeni-r21.txt) · [Výstroj žoldáků](overeni/vystroj-zoldaku.md)

## Instalace

1. Rozbal kompletní ZIP. Složky `modules`, `hak` a `tlk` slouč se stejnojmennými složkami profilu NWN:EE. Výchozí profil na Linuxu je `~/.local/share/Neverwinter Nights/`.
2. Spusť **Single Player → Local → Kandelabrie - Finalni sestava**. Na serveru se změny načtou při novém spuštění modulu. Použij stávající trezor postav a databáze.
3. Kontrolní součty rozbalených souborů ověříš příkazem `sha256sum -c SHA256SUMS`.

[Kompletní ZIP na GitHubu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261227-r21)

## Obnovení modulu z vydání r20

```bash
python3 sestav.py '/cesta/k/modulu-r20.mod' ./Kandelabrie-r21.mod
```

[Soupis obsahu ZIPu](obsah.json) · [Kontrolní součty modulu a prostředků](zmena.json)

[Podklady losů přepsané z potvrzeného sešitu](zdroje/pokladnice.json)

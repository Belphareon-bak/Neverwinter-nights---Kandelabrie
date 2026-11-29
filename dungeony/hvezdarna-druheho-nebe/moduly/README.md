# Samostatná Hvězdárna

Pro hru stačí **Neverwinter Nights: Enhanced Edition** a dva soubory ze stejného vydání. [Stáhnout modul, HAK a připravenou postavu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/download/hvezdarna-slunovrat/samostatna-hvezdarna.zip)

| Soubor | Složka aktivního herního profilu |
| --- | --- |
| [Hvezdarna druheho nebe.mod](<Hvezdarna druheho nebe.mod>) | `modules` |
| [hvd_obs_v24.hak](hvd_obs_v24.hak) | `hak` |
| [Radan Hvězdář, 38. úroveň](<Radan Hvezdar.bic>) | `localvault`, volitelná připravená postava |

Spusť **New → Local → Hvězdárna druhého nebe**. Hra začíná v Horském táboře a používá vlastní jednoduché přidělování zkušeností. Další samostatnou výpravu založíš jako novou lokální hru. [Příběh, mechanismy a protivníci](../README.md)

## Sestavení

Z této složky spusť pomocí Pythonu 3.10 nebo novějšího. K sestavení použij herní složku s `data` a `ovr` a kompilátor NWScriptu.

```bash
python3 ../zdroje/build.py --game "/cesta/k/Neverwinter Nights/game" \
  --compiler /cesta/k/nwn_script_comp --output .
```

Sestavení s `--test-guide` přidá výpis sestavy brány do zkušební schránky. `--reward-items` přijímá složku s UTI v adresářích `zbrane`, `zbroje`, `roby`, `helmice`, `prsteny` a `amulety`. [Kompilátor](https://github.com/niv/neverwinter.nim/releases/tag/2.3.2) · [Napojení na Kandelábrii I](../napojeni/README.md)

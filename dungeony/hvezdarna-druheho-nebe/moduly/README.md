# Samostatná Hvězdárna

Dobrodružství začíná přímo v Horském táboře. Pro hru stačí **Neverwinter Nights: Enhanced Edition** a dva soubory ze stejného vydání. [Stáhnout samostatnou Hvězdárnu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/latest/download/samostatna-hvezdarna.zip)

## Instalace

| Soubor | Složka uživatelského profilu NWN:EE |
| --- | --- |
| [Hvezdarna druheho nebe.mod](<Hvezdarna druheho nebe.mod>) | `modules` |
| [hvd_obs_v24.hak](hvd_obs_v24.hak) | `hak` |
| [Radan Hvezdar.bic](<Radan Hvezdar.bic>) · volitelná postava na 38. úrovni | `localvault` |

Tyto soubory tvoří úplnou místní instalaci dungeonu. CEP 2, český TLK a databáze patří k napojení na Kandelábrii I. Na Linuxu hra standardně čte profil z `~/.local/share/Neverwinter Nights/`.

Spusť **New → Local → Hvězdárna druhého nebe**. Vyber vlastního dobrodruha nebo Radana v nabídce **Select Premade Character**. Další výpravu spustíš jako novou místní hru. [Půdorys a popisky](../podklady/README.md#půdorys-dungeonu)

## Sestavení

K sestavení ze zdrojů použij Python 3.10 nebo novější, herní složku s `data/` a `ovr/` a kompilátor NWScriptu. Příkaz spusť ze složky tohoto návodu.

```bash
python3 ../zdroje/build.py --game "/cesta/k/Neverwinter Nights/game" \
  --compiler /cesta/k/nwn_script_comp --output ./sestava
```

- `--test-guide` přidá do zkušebního pouzdra u písaře řešení brány pro danou výpravu.
- `--reward-items` načte vlastní `.uti` v podadresářích `zbrane`, `zbroje`, `roby`, `helmice`, `prsteny` a `amulety`.
- `--xp-module` načte `pwfxp.ncs` z lokálního modulu Kandelábrie. Běžný export má vlastní přidělování zkušeností.

[Sestavovací skript](../zdroje/build.py) · [Kompilátor NWScriptu](https://github.com/niv/neverwinter.nim/releases/tag/2.3.2) · [Napojení na Kandelábrii I](../napojeni/README.md)

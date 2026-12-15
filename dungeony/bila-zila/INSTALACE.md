# Bílá Žíla pro NWN:EE

## 1. Stáhni a připrav soubory

| Co potřebuješ | Kde to získáš |
| --- | --- |
| Neverwinter Nights: Enhanced Edition + Python 3.10 nebo novější | NWN:EE z obchodu, kde máš hru. Python stačí k jednorázovému sestavení. [Stažení Pythonu](https://www.python.org/downloads/) |
| `bila-zila-20261215.zip` | Z vydání Bílé Žíly na GitHubu. Obsahuje úpravy pro modul, sestavovač a `wb_bila_kamen.hak`. [Stáhnout ZIP](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/download/bila-zila-20261215/bila-zila-20261215.zip) |
| `Kandelabrie201126.mod`, 20 původních HAKů a `kand_002.tlk` | Z místní kopie Kandelábrie I nebo od jejích správců. Seznam názvů je níže. Připojení k multiplayeru přes NWSync ukládá obsah do mezipaměti. Pro tuto místní hru potřebuješ soubory `.mod`, `.hak` a `.tlk`. |

### Přesný seznam 20 HAKů z Kandelábrie I

| Sada | Soubory ve složce `hak/` |
| --- | --- |
| Kandelábrie I | `kand_patch_1_71.hak`, `kandelabrie_pl.hak`, `kand_horses01.hak`, `kandelabrie_tl.hak`, `kandelabrie12.hak` |
| CEP 2 · tabulky | `cep2da.hak`, `cep2_top_v21.hak` |
| CEP 2 · doplňky | `cep2_add_phenos5.hak`, `cep2_add_phenos4.hak`, `cep2_add_phenos3.hak`, `cep2_add_phenos2.hak`, `cep2_add_phenos1.hak`, `cep2_add_sb_v1.hak` |
| CEP 2 · jádro | `cep2_core6.hak`, `cep2_core5.hak`, `cep2_core4.hak`, `cep2_core3.hak`, `cep2_core2.hak`, `cep2_core1.hak`, `cep2_core0.hak` |

Pro stejný výsledek použij sadu CEP 2 dodanou ke Kandelábrii I. Podle kontrolních součtů můžeš ověřit jednotlivé soubory. Starší `cep2_top_v21.hak` je k dispozici také v archivu Neverwinter Vaultu. [Kontrolní součty všech závislostí](obsah.json) · [Archiv starších HAKů CEP 2](https://neverwintervault.org/project/nwn1/hakpak/combined/cep-old-top-haks-21-22-23-24)

## 2. Sestav modul

1. Rozbal stažený ZIP. Do rozbalené složky zkopíruj `Kandelabrie201126.mod` vedle `sestav_bilou_zilu.py`.
2. Otevři v této složce terminál a spusť příkaz pro svůj systém.

   **Windows (PowerShell)**

   ```powershell
   py -3 .\sestav_bilou_zilu.py .\Kandelabrie201126.mod
   ```

   **Linux a macOS**

   ```bash
   python3 sestav_bilou_zilu.py Kandelabrie201126.mod
   ```

3. Po úspěchu ve složce vznikne **`Kandelabrie - Bila Zila.mod`**. Sestavovač ověří vstupní modul, úpravy, HAK Bílé Žíly i výsledný modul. Pokud hlásí jiný kontrolní součet vstupu, ověř verzi `Kandelabrie201126.mod` podle soupisu vydání. [Kontrolní součty](obsah.json)

## 3. Nainstaluj a spusť

Otevři uživatelskou složku hry. Při vlastním nastavení použij adresář z parametru `-userdirectory`. [Umístění profilu NWN:EE](https://forums.beamdog.com/discussion/67454/hak-module-tlk-etc-file-locations)

| Systém | Výchozí uživatelská složka |
| --- | --- |
| Windows | `Dokumenty\Neverwinter Nights` |
| Linux | `~/.local/share/Neverwinter Nights/` |
| macOS | `~/Documents/Neverwinter Nights/` |

| Složka v profilu hry | Co do ní zkopírovat |
| --- | --- |
| `modules/` | Sestavený `Kandelabrie - Bila Zila.mod` |
| `hak/` | `wb_bila_kamen.hak` z vydání a všech 20 původních HAKů z tabulky |
| `tlk/` | `kand_002.tlk` z Kandelábrie I |

Pokud se česká diakritika zobrazuje chybně, ukonči hru a v souboru `settings.tml` v profilu hry nastav `codepage = "cp1250"` v sekci `[game.language]`. Pak hru znovu spusť. [Nastavení kódování češtiny v NWN:EE](https://steamcommunity.com/sharedfiles/filedetails/?id=1630210941)

V NWN:EE zvol **Nová hra → Local → Kandelábrie · Bílá Žíla** a vyber postavu. U Oprah zvol **Zkušební cesta k dolům** a potom výchozí oblast nebo patro. Pro první prohlídku můžeš vybrat osadu **Na Rovině** a pokračovat přes hlavní bránu do P0. Doly jsou navržené pro postavy na úrovni 29–31.

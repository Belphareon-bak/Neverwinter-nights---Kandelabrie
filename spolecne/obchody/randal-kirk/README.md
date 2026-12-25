# Randal Kirk u Temného lesa

Randal ve Vesničce pod Horami nabízí lektvary po jednom i po deseti. V běžném obchodě stojí ochrana před negativní energií 200 zl. za kus a ochrana před smrtí 500 zl. za kus. Za záchranu Kasandry u něj platí 25% sleva.

| Nabídka | Proti negativní energii, 1 / 10 ks | Proti smrti, 1 / 10 ks |
| --- | ---: | ---: |
| Běžná | 200 / 2 000 zl. | 500 / 5 000 zl. |
| Po záchraně Kasandry | 150 / 1 500 zl. | 375 / 3 750 zl. |

Při zkoušce v klientu NWN:EE se obě skutečné nabídky otevřely testovacím voláním. U všech osmi nákupů souhlasil počet kusů i odečet zlata. Po vypití se ověřila imunita ke smrti, ztrátě úrovně a negativnímu poškození. [Záznam ověření](overeni.txt)

[Linuxová aktualizace r7](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261225-r7) obsahuje dva soubory pro [kompletní instalaci r6](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261225-r6). Po výměně modulu a `kand_ats.hak` modul znovu spusť.

## Sestavení z vydání r6

```bash
python3 sestav.py '/cesta/k/modulu r6.mod' '/cesta/ke/kand_ats.hak' ./vystup-r7
```

Skript obnoví `.mod` a `.hak` se shodnými otisky jako vydané soubory. [Otisky vstupů a výstupů](obsah.json)

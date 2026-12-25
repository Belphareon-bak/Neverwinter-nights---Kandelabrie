# Obnova ATS r4 ze sestavy r3

Skript použije modul a kand_build.hak z vydání r3, ověří jejich SHA-256 a zapíše obě aktualizované kopie do nové složky. Výsledky ověřuje proti manifestu vydání. Při zkoušce obnovy se otisky obou výstupů rovnaly otiskům publikovaných souborů.

```sh
python3 remesla-ats/vydani-20261225-r4/zdroje/sestav.py "cesta/k/modulu-r3.mod" "cesta/ke/kand_build.hak" "nova-slozka-r4"
```

[Změny skriptů](skripty-ats.patch) · [Opravené popisky předloh](popisky.json) · [Otisky vstupů a výstupů](obsah.json)

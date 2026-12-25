# Obnova Kandelábrie I r5

Vstupem je modul a `kand_build.hak` z [vydání r4](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261225-r4). Skript ověří jejich SHA-256, aplikuje oba rozdílové ERFy a ověří výsledek proti vydání r5.

```bash
python3 sestav.py '/cesta/k/r4/Kandelabrie - Finalni sestava.mod' /cesta/k/r4/kand_build.hak /cesta/k/nove-slozce-r5
```

Rozdílové archivy obsahují zdrojové a zkompilované NWScript soubory, upravené instance rostlin a obě jejich předlohy. Seznam odstraněných souborů spravuje `obsah.json`. [Změny skriptů](skripty-r5.patch) · [Otisky a kompilované vstupy](obsah.json)

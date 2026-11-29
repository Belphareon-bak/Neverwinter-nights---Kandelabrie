# Hvězdná hora v Kandelábrii I

Napojení přidá Hvězdárnu s jedenácti oblastmi a horský výstup. Horní stezka vede ze Sněhového Sedla přes Sněhové Údolí, Rozsedlinu pod ledopádem a Horský tábor. V Rozsedlině jsou mraziví obři, obři Mrakové a prastaří vzdušní elementálové. Bílý drak žije na odbočce. U ohně v táboře funguje běžný odpočinek i pečení masa podle pravidel Kandelábrie. Nová výprava se připraví po úplném odchodu z Hvězdárny přes tábor do Rozsedliny a začne dalším příchodem do tábora. [Mapa napojení](../podklady/pudorys-hvezdne-hory.png)

Z původních dolních nástupů v Sedle a Údolí zatím na horní stezku chybí schůdný svah. Průchod je ověřený od horního nástupu. Samostatná Hvězdárna začíná přímo v táboře. [Samostatný export](../moduly/README.md)

## Potřebné soubory

- **Neverwinter Nights: Enhanced Edition** a základní `Kandelabrie201126.mod` s otiskem SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Skript pracuje s touto konkrétní sestavou.
- **20 původních balíků HAK Kandelábrie I včetně CEP 2** a `kand_002.tlk`. Přesné názvy a pořadí načítání uvádí [soupis vydání](obsah.json).
- **Čtyři balíky Hvězdné hory** v ZIPu vydání. Jmenují se `kxh_hvezdna_hora.hak`, `kxh_hora_spoje.hak`, `kxh_hora_rimsy.hak` a `kxh_vez_v1.hak`. [Vydání Hvězdné hory](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/hvezdarna-slunovrat)
- **Původní databáze Kandelábrie** pro plné chování jejích serverových funkcí. Lokální kopie bez ní při startu hlásí chybějící tabulky původních systémů, například `module_variables`, `characters_variables` a `IBS_PRICE`. Pro hraní samotné Hvězdárny je k dispozici [samostatný export](../moduly/README.md).

## Sestavení a instalace

1. Rozbal ZIP a ve stejné složce spusť Python 3.10 nebo novější.

   ```bash
   python3 sestav_k1.py "/cesta/ke/Kandelabrie201126.mod"
   ```

2. Výsledný soubor `Kandelabrie - Hvezdna hora.mod` vlož do `modules`, všechny požadované HAKy do `hak` a `kand_002.tlk` do `tlk`.
3. Založ novou hru přes **New → Local → Kandelábrie · Hvězdná hora**. Hra začíná na původním výchozím místě Kandelábrie.

Skript sestaví plný modul z tvé kopie Kandelábrie a zkontroluje otisk výsledku. Archiv úprav obsahuje změněné a doplněné zdroje Aurora, včetně skriptů pro přístup a obnovu výpravy. [Sestavovací skript](sestav_k1.py)

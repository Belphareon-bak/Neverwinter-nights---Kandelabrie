# Kandelábrie I · r23 pro Linux

[Stažení r23](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261228-r23) · [Podrobný report změn](ZMENY.md) · [Bojovník v testu](overeni/overeni.txt)

## Instalace

- **Kompletní ZIP** obsahuje modul, 28 HAKů, český TLK a katalog ATS. Rozbal jej pomocí 7-Zipu. Složky modules, hak a tlk patří do profilu NWN:EE, obvykle ~/.local/share/Neverwinter Nights/.
- **Aktualizace z r22** vyžaduje úplnou r22. Nahrazuje jen modul ve složce modules. HAKy a české texty jsou shodné. Oba balíky obsahují stejný modul.
- Po rozbalení do prázdné složky ověř soubory příkazem `sha256sum -c SHA256SUMS`. Před výměnou zazálohuj původní modul a zastav hru či server. Zachovej provozní databáze a trezor postav.
- Spusť místní hru **Kandelabrie - Finalni sestava** nebo znovu načti modul na serveru. Staré uložené hry mohou obsahovat vlastní kopie oblastí.

## Bojovník z hostince

Od první úrovně bojuje dlouhým mečem s velkým štítem a umí Expertizu. Štít je součástí služební výstroje. Při předání vlastní obouruční zbraně bojovník štít nepoužije.

## Bílá Žíla

Pět minut po odchodu posledního hráče se obnoví poklad, hlídky i důlní zařízení. Obě klece se počítají jako součást hory. Návrat libovolného hráče čekání přeruší.

## Obnovení z r22

V úplném repozitáři spusť z adresáře této verze `python3 sestav.py /cesta/r22.mod ./r23.mod`. Skript ověří [otisky základu, změn a výsledku](zmena.json). Přiložený ERF obsahuje 245 prostředků. Zdrojové skripty v adresáři zdroje zachovávají kódování Windows-1250.

[Zkouška balíků a start serveru](overeni/vydani-r23.txt) · [Kompletní sestava](obsah.json) · [Aktualizace](aktualizace.json)

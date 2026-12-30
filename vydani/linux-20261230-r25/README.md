# Kandelábrie I · r25 pro Linux

[Stáhnout modul a kontrolní součet](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261230-r25) · [Změny proti r24](ZMENY.md) · [Hráčský katalog ATS](Kandelabrie-I-ATS.xlsx)

ZIP obsahuje jediný soubor `modules/Kandelabrie - Finalni sestava.mod`. Celý modul zahrnuje i opravu výkupu u Lanaley. Potřebuje 28 HAKů a český TLK z [plné sestavy r24](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261229-r24). Jejich [kontrolní součty](overeni/haky.log) se nezměnily. Pro novou instalaci nejprve připrav plnou r24, pak nahraď modul souborem z r25.

## Ruční aktualizace z r24

1. Stáhni ZIP s koncovkou `r25-aktualizace.zip` a jeho soubor `.sha256` do stejné složky. Ověř je příkazem `sha256sum -c Kandelabrie-I-Linux-20261230-r25-aktualizace.zip.sha256`.
2. Zastav server a zálohuj modul, aktivní profil včetně `settings.tml`, databáze a trezor postav.
3. Rozbal ZIP mimo profil. V adresáři `modules` nahraď pouze stávající modul. Zachovej jméno, které používá spouštěcí příkaz serveru.
4. **V aktivním souboru `settings.tml` nastav v sekci `[ruleset]` hodnotu `item-level-restrictions = false`.** Nastavení předej jen jednou a zkontroluj případné přepsání při spuštění. [Ukázka](pravidla-r25.tml) je výřez. Nepřepisuj jí celý profil. Zabudovaný limit podle ceny by jinak odmítal část výrobků ještě před kontrolou jejich úrovně v modulu.
5. Spusť server. Ověř načtení modulu a zprávy `K1ATS|DATA_READY` a `K1VYLOHY|READY`. Zkontroluj například lehký žlutý plášť, který má jít nasadit od 8. úrovně.

Při návratu na r24 zastav server, vrať původní modul a původní hodnotu nastavení. Zachovej zálohu dat z doby před aktualizací.

## Ověření a reprodukce

Rozbalený modul má 188 096 345 bajtů a SHA-256 `e852b481334c2282be596ed3c99c9d2d54a26fb3c2ad6f6f7ca2c802fee74e9a`.

[Start serveru](overeni/start.txt) · [Souhrn zkoušek včetně dřívějších sestavení](overeni/kontrola.txt)

Pro sestavení ze zdrojů repozitáře spusť v této složce `python3 sestav.py cesta/k/puvodni-r24.mod vystup-r25.mod`. Vstupem je modul z plného vydání r24 před samostatnou opravou Lanaley. Skript ověří [otisky](zmena.json) vstupu, archivu změn i výsledku. Pro běžnou aktualizaci stačí hotový modul ze ZIPu.

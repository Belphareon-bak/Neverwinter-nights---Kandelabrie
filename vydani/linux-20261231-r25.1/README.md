# Kandelábrie I · r25.1 pro Linux

[ZIP a kontrolní součet](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261231-r25.1) · [Změny proti r25](ZMENY.md)

ZIP obsahuje celý modul včetně oprav r25. HAKy a TLK z r24 zůstávají stejné. Pro přechod ze starší sestavy použij [postup r25](../linux-20261230-r25/README.md) s modulem z r25.1.

## Ruční aktualizace z opravené r25

1. Stáhni ZIP a soubor .sha256 do stejného adresáře. Spusť `sha256sum -c Kandelabrie-I-Linux-20261231-r25.1-aktualizace.zip.sha256`.
2. Zastav server a zálohuj modul, profil, databáze a trezor postav.
3. Rozbal ZIP mimo profil. Nahraď stávající modul souborem `modules/Kandelabrie - Finalni sestava.mod`. Zachovej název používaný při startu.
4. Ponech NWNX:EE Core a Item a nastavení `item-level-restrictions = true`. Spusť server bez hráčů, ověř hlášení `K25ILR|READY`, `K1ATS|DATA_READY` a `K1VYLOHY|READY`. Zkontroluj přihlášení a deník rozehrané zakázky.
5. Pro návrat zastav server a obnov zálohu r25.

## Ověření

[Kontrola modulu](overeni/audit.log) · [Bedna v přístavu](overeni/click.txt) · [Přesvědčení v paláci](overeni/palac.txt) · [Nástěnka](overeni/board.txt) · [Kontrola odměn](overeni/souhrn.log)

V klientu byly použity připravené fáze úkolů. Serverové scénáře simulovaly boj a připsání zkušeností. Po neúspěšném testovacím přesunu se série s výbavou opakovala. Před ukončením běhu se zaznamenalo všech 192 výsledků bez závěrečné značky DONE. Porovnání uložených výsledků s očekávanými kombinacemi prošlo.

Pro sestavení ze zdrojů repozitáře spusť v této složce `python3 sestav.py /cesta/r25.mod /cesta/r25.1.mod`. Výchozí modul musí odpovídat opravené r25. Skript ověří oba moduly podle [manifestu](zmena.json).

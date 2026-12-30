# Kandelábrie I · r25 pro Linux

[Stáhnout modul a kontrolní součet](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261230-r25) · [Změny proti r24](ZMENY.md) · [Hráčský katalog ATS](Kandelabrie-I-ATS.xlsx)

ZIP obsahuje jediný soubor `modules/Kandelabrie - Finalni sestava.mod`. Celý modul zahrnuje i opravu výkupu u Lanaley. Potřebuje 28 HAKů a český TLK z [plné sestavy r24](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261229-r24). Jejich [kontrolní součty](overeni/haky.log) se nezměnily. Pro novou instalaci nejprve připrav plnou r24, pak nahraď modul souborem z r25.

## Ruční aktualizace z r24

1. Stáhni ZIP s koncovkou `r25-aktualizace.zip` a jeho soubor `.sha256` do stejné složky. Ověř je příkazem `sha256sum -c Kandelabrie-I-Linux-20261230-r25-aktualizace.zip.sha256`.
2. Zastav server a zálohuj modul, aktivní profil včetně `settings.tml`, databáze a trezor postav.
3. Rozbal ZIP mimo profil. V adresáři `modules` nahraď pouze stávající modul. Zachovej jméno, které používá spouštěcí příkaz serveru.
4. Připrav [NWNX:EE Core a Item](https://github.com/nwnxee/unified/releases) odpovídající verzi NWServeru. Ověřeno na Linuxu s 8193.37-17. V aktivním `settings.tml` v sekci `[ruleset]` ponech nebo obnov `item-level-restrictions = true`. [Ukázka](pravidla-r25.tml) je jen výřez. Zkontroluj také parametry spuštění.
5. Spusť server bez hráčů a ověř `K25ILR|READY`, `K1ATS|DATA_READY` a `K1VYLOHY|READY`. Při chybě pluginu server neotevírej. Vyzkoušej přihlášení testovací postavy, nasazení zlatého dlouhého meče na 8. úrovni a opětovné přihlášení po restartu. Při návratu ke staršímu modulu zohledni výbavu postav, která by bez výjimky neprošla kontrolou.

Při návratu na r24 zastav server, vrať původní modul a původní hodnotu nastavení. Zachovej zálohu dat z doby před aktualizací.

## Ověření a reprodukce

Rozbalený modul má 188 401 385 bajtů a SHA-256 `5e4b34e7eddf068575944744ce1d0dc5784062b4e3fafce879f63ca6d46b9cc0`.

[Ověření úrovní a restartu](overeni/start.txt) · [Výsledky jednotlivých předloh](overeni/ats.log) · [Souhrn zkoušek včetně dřívějších sestavení](overeni/kontrola.txt)

Pro sestavení ze zdrojů repozitáře spusť v této složce `python3 sestav.py cesta/k/puvodni-r24.mod vystup-r25.mod`. Vstupem je modul z plného vydání r24 před samostatnou opravou Lanaley. Skript ověří [otisky](zmena.json) vstupu, archivu změn i výsledku. Pro běžnou aktualizaci stačí hotový modul ze ZIPu.

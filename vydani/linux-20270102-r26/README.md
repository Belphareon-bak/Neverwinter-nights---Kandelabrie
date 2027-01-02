# Kandelábrie I · aktualizace r26 pro Linux

[Stáhnout ZIP](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/download/kandelabrie-i-linux-20270102-r26/Kandelabrie-I-Linux-20270102-r26-aktualizace.zip) · [Změny od r25.1](ZMENY.md) · [Tabulka ATS](Kandelabrie-I-ATS.xlsx) · [Ověření r26](overeni/souhrn.txt) · [Kontrolní součet ZIPu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/download/kandelabrie-i-linux-20270102-r26/Kandelabrie-I-Linux-20270102-r26-aktualizace.zip.sha256)

Aktualizace z 2. ledna 2027 obsahuje celý modul včetně oprav r25.1. Na stávajícím serveru r25 nebo r25.1 se vyměňuje jen soubor modulu. Zůstává 28 HAKů a český TLK `kand_002` z [plné sestavy r24](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261229-r24). Pro novou instalaci použij tyto datové soubory a modul r26.

## Instalace

1. Ulož ZIP a soubor s příponou `.sha256` do stejné složky a spusť `sha256sum -c Kandelabrie-I-Linux-20270102-r26-aktualizace.zip.sha256`. Pokračuj jen při shodě.
2. Zastav server a zálohuj modul, profil včetně nastavení, databáze a trezor postav. R26 při načtení upravuje starší výrobky ve výstroji i v uložených nabídkách.
3. Rozbal ZIP mimo profil. Soubor `modules/Kandelabrie - Finalni sestava.mod` použij jako náhradu původního modulu. Zachovej jméno používané při startu. Sešit ATS slouží pro přehled výrobků.
4. Zkontroluj [NWNX:EE Core a Item](https://github.com/nwnxee/unified/releases) pro příslušnou verzi NWServeru. V aktivním `settings.tml` v sekci `[ruleset]` má být `item-level-restrictions = true`.
5. Spusť server bez hráčů a zkontroluj hlášení `K25ILR|READY`, `K1ATS|DATA_READY` a `K1VYLOHY|READY`. Pokud některé chybí, před otevřením serveru zkontroluj načtení pluginů. Při zkoušce r25.1 i r26 hlásilo NWNX při startu volání na `OBJECT_INVALID`. Podrobnosti jsou v [protokolu](overeni/souhrn.txt).
6. Přihlas testovací postavu. Zkontroluj nasazení výjimečného zlatého kordu od 12. úrovně, starší výrobek ve výloze, rozehranou zakázku a opětovné přihlášení.

Pro návrat zastav server a obnov společnou zálohu modulu, profilu, databází a trezoru z doby před aktualizací.

## Výsledky zkoušek

[Souhrn a rozsah testů](overeni/souhrn.txt) · [Portály](overeni/portaly.txt) · [Změny úrovní ATS](overeni/urovne.tsv) · [Nasazení výbavy](overeni/nasazeni.tsv) · [Nabídky odměn](overeni/nabidky.txt) · [Pomocníci a váček](overeni/pomocnici.txt)

## Sestavení z repozitáře

V této složce spusť `python3 sestav.py /cesta/r25.1.mod /cesta/r26.mod`. Vstupem je modul z [r25.1](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261231-r25.1). Výstupní cesta musí být volná. Skript využívá nástroje ve složce `dungeony/hvezdarna-druheho-nebe`, ověří [manifest](zmena.json) a použije archiv `zmeny-r26.erf`. Do serverového profilu patří pouze hotový modul.

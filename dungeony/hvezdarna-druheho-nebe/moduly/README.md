# Samostatná Hvězdárna

Dobrodružství začíná přímo v Horském táboře. Pro hru stačí **Neverwinter Nights: Enhanced Edition** a modul s HAKem. Oba soubory aktuální sestavy stáhni z tabulky ze stejné revize Gitu.

## Instalace

| Soubor | Složka uživatelského profilu NWN:EE |
| --- | --- |
| [Hvezdarna druheho nebe.mod](<Hvezdarna druheho nebe.mod>) | `modules` |
| [hvd_obs_v24.hak](hvd_obs_v24.hak) | `hak` |
| [Radan Hvezdar.bic](<Radan Hvezdar.bic>) · volitelná postava na 38. úrovni | `localvault` |

Tyto soubory tvoří úplnou místní instalaci dungeonu. CEP 2, český TLK a databáze patří k napojení na Kandelábrii I. Na Linuxu hra standardně čte profil z `~/.local/share/Neverwinter Nights/`.

Spusť **New → Local → Hvězdárna druhého nebe**. Vyber vlastního dobrodruha nebo Radana v nabídce **Select Premade Character**. Další výpravu spustíš jako novou místní hru. [Půdorys a popisky](../podklady/README.md#půdorys-dungeonu)

Ithrenovy české repliky pro jednotlivce i družinu jsou součástí HAKu. Hlas vychází z předvolby M5 modelu Supertonic 3. [Použitý model](https://huggingface.co/Supertone/supertonic-3/blob/3cadd1ee6394adea1bd021217a0e650ede09a323/README.md)

HAK obsahuje devět načítacích ilustrací pro jedenáct oblastí. Chodby clon sdílejí obraz se Světelným servisem a Schody do nebe s Visutými ochozy. [Přiřazení ilustrací](../zdroje/loadscreens.py)

Dvě přívodní zrcadla ve Filtrovně vedou světlo do Sálu skládání s třinácti optickými stanovišti. Kliknutím se přestavují velké sloupy i malá zrcátka. Na barevném sloupu lze také přetočit rubín na safír a na převodových zrcadlech nastavit obyčejnou odraznou plochu. V pěti rozloženích lze vést všech sedm barev a složit purpur i ve slepé větvi. Správná trasa se vrací kolem obou ramen. Do světlovodu dovede purpur a na čidlo označené tabulkou čistou zelenou.

## Sestavení

K sestavení ze zdrojů použij Python 3.10 nebo novější s knihovnou Pillow, herní složku s `data/` a `ovr/` a kompilátor NWScriptu. Příkaz spusť ze složky tohoto návodu.

```bash
python3 ../zdroje/build.py --game "/cesta/k/Neverwinter Nights/game" \
  --compiler /cesta/k/nwn_script_comp --output ./sestava
```

- `--xp-module` načte `pwfxp.ncs` z lokálního modulu Kandelábrie a zapne její pravidla pro přidělování XP družině. Sólová základní odměna vychází v obou sestavách z křivky Hvězdárny.

Při sestavení se trojice pro všech dvanáct hesel sejfu odvodí z úvodu Deníku hvězdárny. Výpravy střídají hesla v náhodném pořadí, vždy po jednom z celého výběru. [Texty zápisů](../zdroje/knihy.txt) · [Zdroj šifry](../zdroje/mechanismy.py)

[Sestavovací skript](../zdroje/build.py) · [Kompilátor NWScriptu](https://github.com/niv/neverwinter.nim/releases/tag/2.3.2) · [Napojení na Kandelábrii I](../napojeni/README.md)

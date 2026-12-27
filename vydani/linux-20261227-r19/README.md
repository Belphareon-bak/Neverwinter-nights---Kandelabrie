# Kandelábrie I · kompletní vydání r19 pro Linux

**Žoldáci.** Všech 24 předloh ze šesti půjčoven může dosáhnout 30. úrovně. Žoldák dostane stejné XP jako jeho majitel za běžné zabití, pokud je naživu ve stejné oblasti a do 30 metrů od střetu. Na další úroveň potřebuje 100 × současnou úroveň v XP a postoupí po boji. Postup se ukládá pro danou postavu a předlohu žoldáka, včetně opětovného nájmu. Nové nájmy začínají se základní výstrojí podle role.

Při pádu se uloží skutečný stav žoldáka, svěřené věci i nájem. U půjčovny, ubytovny nebo u Andělky zvol **Chci si vyzvednout padlého žoldáka**. Pokračuje stávající nájem. U živého žoldáka se po přihlášení obnoví družina a vypne se režim plížení.

Denní sazby podle výchozího typu jsou 400, 600, 800 a 1 000 zl. Záloha činí 4 000, 6 000, 8 000 nebo 10 000 zl. Ubytovna při vrácení odečte odsloužený čas včetně nejméně jednoho herního dne a vyplatí zbytek. Jeden nepřerušený herní den má v této sestavě 48 minut skutečného času. Po dobu odhlášení nebo čekání na návrat padlého žoldáka se další nájem neúčtuje. [Ověření žoldáků](overeni-zoldaku.txt)

**Železná Věž.** Klíč od pokladu se vydá hráči, který dokončí hlavolam GOLEM. [Inventura pokladů](poklady-zelezne-veze.md) · [Ověření klíče a truhly](overeni-veze.txt)

**Bílá Žíla.** [Srovnání Maugů a orků včetně AB, OČ, životů a XP](maugove-a-orkove.md)

## Instalace

Rozbal ZIP a slouč složky `modules`, `hak` a `tlk` se stejnojmennými složkami herního profilu. Spusť novou hru **Kandelabrie - Finalni sestava**. Při aktualizaci serveru použij stávající trezor postav a databáze včetně `database/k1_hench_v1.sqlite3`.

[ZIP pro Linux](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261227-r19) · [Soupis souborů](obsah.json) · [Ověření vydání](overeni-vydani.txt)

## Sestavení modulu

```bash
python3 sestav.py '/cesta/k/modulu-r18.mod' './Kandelabrie-r19.mod'
```

[Kontrolní součty a změněné prostředky](zmena.json)

Stávající ručně laděné šablony při zkoušce odmítly vestavěný automatický výcvik. Postup r19 používá uložený stav tvora a změní konkrétní pole úrovně a odvozených statistik. Zdroj zahrnuje kontrolované připojení nové instance a návrat ke staré při chybě zápisu. [Omezení LevelUpHenchman v NWN Lexiconu](https://nwnlexicon.com/LevelUpHenchman)

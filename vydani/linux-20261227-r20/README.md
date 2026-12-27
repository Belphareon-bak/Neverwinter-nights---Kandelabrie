# Kandelábrie I · kompletní vydání r20 pro Linux

## Bílá Žíla

V Bílé Žíle je jedna předloha pěšáka a jedna předloha poručíka. Základní životy a odměnu v sólu uvádí [srovnání Maugů a orků](maugove-a-orkove.md).

| Nejsilnější hráč v okolí | Počet v sólu | Příklad běžné hlídky |
| --- | ---: | --- |
| Do 22. úrovně | 3 | Poručík a dva pěšáci |
| 23. úroveň | 4 | Seržant, dva pěšáci a poručík |
| 24. úroveň | 5 | Dva kladivouni, dva seržanti a poručík |
| Od 25. úrovně | 6 | Tři kladivouni a tři seržanti |

Každý další blízký člen družiny přidává jednoho Mauga do stropu šesti. Od 25. úrovně na osmi určených stanovištích nahradí jednoho seržanta kapitán. Pokladnici na P+1 střeží na 21. úrovni kapitán, kladivoun a seržant, na 25. úrovni dva od každého. U přítoku na P+2 jsou na 21. úrovni kladivoun a dva seržanti, na 25. úrovni tři kladivouni, dva seržanti a kapitán.

Obnova se počítá od porážky hlídky a nastává při dalším vstupu po tříminutové prodlevě. Hra kontroluje stav hlídky po šesti sekundách. [Měření v herním klientu](overeni-maugu-r20.txt)

## Instalace

Rozbal ZIP a slouč složky `modules`, `hak` a `tlk` se stejnojmennými složkami herního profilu. Spusť novou hru **Kandelabrie - Finalni sestava**. Při aktualizaci serveru použij stávající trezor postav a databáze včetně `database/k1_hench_v1.sqlite3`.

[ZIP pro Linux](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261227-r20) · [Soupis souborů](obsah.json) · [Ověření vydání](overeni-vydani.txt) · [Předchozí úpravy](../linux-20261227-r19/README.md)

## Sestavení modulu

```bash
python3 sestav.py '/cesta/k/modulu-r19.mod' './Kandelabrie-r20.mod'
```

[Kontrolní součty a změněné prostředky](zmena.json) · [Skript hlídek](zdroje/wbm_enter.nss) · [Přidané pozice](zdroje/seste-pozice.json)

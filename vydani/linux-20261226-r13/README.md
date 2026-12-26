# Kandelábrie I · kompletní vydání r13 pro Linux

Pronajatý pomocník se po přihlášení vrátí ke stejné postavě se svou výbavou, životy a zaplacenou zálohou. Nájem se ukládá při najmutí, při změně inventáře a pravidelně během hry do `database/k1_hench_v1.sqlite3`. Při aktualizaci serveru použij stávající herní profil s databázemi a trezorem postav.

Každá postava může mít jeden pronájem. Podle druhu pomocníka stojí 400 až 1 000 zl. za herní den. Záloha činí 4 000 až 10 000 zl. Při vrácení v ubytovně se odečte odsloužená doba včetně prvního dne. Po dobu odhlášení nájem neběží. Před vrácením si od pomocníka vezmi vlastní výbavu. Obnova začíná u nájmů uložených touto verzí. [Herní zkouška](overeni/pomocnici.txt)

ZIP obsahuje modul, 28 HAKů, českou tabulku textů a průvodce řemesly ATS. Po rozbalení slouč složky `modules`, `hak` a `tlk` se stejnojmennými složkami herního profilu. V NWN:EE otevři **Single Player → Local**, vyber **Kandelabrie - Finalni sestava** a klikni na **Play**. [Kompletní ZIP na GitHubu](https://github.com/Belphareon-bak/Neverwinter-nights---Kandelabrie/releases/tag/kandelabrie-i-linux-20261226-r13) · [Ověření vydání](overeni-vydani.txt)

## Sestavení modulu z vydání r12

```bash
python3 sestav.py '/cesta/k/modulu-r12.mod' ./Kandelabrie-r13.mod
```

[Kontrolní součty a změněné prostředky](zmena.json) · [Soupis souborů](obsah.json)

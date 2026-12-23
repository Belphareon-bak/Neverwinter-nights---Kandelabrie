# Mapy Hvězdárny

[Přehled dungeonu](../README.md) · [Půdorys dungeonu](#půdorys-dungeonu) · [Přístup z Kandelábrie I](#přístup-z-kandelábrie-i) · [Pracovna správkyně](#pracovna-správkyně) · [Filtrovna světla](#filtrovna-světla)

Mapy obsahují místa zápisů a skryté odbočky. Na půdorysech jedno pole odpovídá jedné dlaždici Aurora o rozměru 10 × 10 m. Orientaci ukazuje legenda každého obrázku.

## Půdorys dungeonu

Nástup po trase **1 → 2** vede z tábora přes Výstupovou římsu do vstupní síně Dílen. Zkušebna má do Chodeb clon spojku **3**, horní dílna k Archivu samostatnou spojku **4**. Kopule je mezi dolním a horním okruhem. Brány **6** a **10** vyžadují seřízení. **S1** značí skálu do pracovny, **S2** dveře z pracovny na Ochozy a dvojice **R1** přístup do Světelného servisu. **B1–B9** jsou knihy v pořadí legendy. Značka **H** ukazuje novou hlídku na konci Ochozů. Oba oranžově ohraničené nástupy spouštějí tutéž skupinu.

Půdorys zobrazuje tábor samostatného vydání. V Kandelábrii tábor navazuje na Rozsedlinu přes lávku. Vnitřní trasy dungeonu a místa knih B2–B9 platí pro obě sestavy.

[![Půdorys jedenácti oblastí, přechody a devět knih](pudorys-knih-hvezdarny.png)](pudorys-knih-hvezdarny.png)

## Přístup z Kandelábrie I

Sněhové Sedlo leží v atlasu jihovýchodně od Sněhového Údolí. Z **horního nástupu** vede stezka přes přechod **3** do Údolí, potom přes **4** na sever do Rozsedliny a přes **5** k lávce před táborem. Modré značky **1–2** označují původní dolní přechody. Těm ještě chybí schůdné napojení na horní stezku. Celý dungeon je na této mapě otočený podle jeho napojení na svět Kandelábrie. [Návod k napojení](../napojeni/README.md)

[![Horská stezka v atlasu Kandelábrie a osmnáct přechodů](pudorys-hvezdne-hory.png)](pudorys-hvezdne-hory.png)

Ve finální sestavě s výlohami spojí pěšina na jižním úbočí dolní příchod do Sněhového Údolí s horní stezkou. Ta pokračuje přes Rozsedlinu k lávce před táborem. [Finální sestava](../napojeni/README.md#finální-sestava-s-výlohami)

## Pracovna správkyně

Vlevo je průchod od římsy po Visuté ochozy. Výřezy ukazují oba přístupy, pracovní stůl a sejf v mapovém archivu. Starší výřez zachycuje i někdejší přívod plynu od ochozů. V aktuální sestavě zůstává plynová past s vnitřní pákou na straně římsy. Od ochozů vede řetězový výboj a mráz k rozbitným dveřím s 500 HP a tvrdostí 30. Klíč správkyně deaktivuje pasti v chodbě u odemykaných dveří. [Mechanismy pracovny a sejfu](../pruvodce.md#odbočky-a-odměny)

[![Detail pracovny s popisky, pastmi, stolem a sejfem](pudorys-pracovny.png)](pudorys-pracovny.png)

## Filtrovna světla

Přehled obsahuje řešení všech pěti variant se čtrnácti ovladači. Červená a modrá procházejí vlastními obchvaty a ve směšovači dávají purpurovou pro lucernu. Zelený paprsek vede zvlášť k čidlu Slunce, které otevře výstupní clonu. Přes ni vede paprsek z předávacího zrcadla. Původní přívod a původní modrou větev po sesuvu přerušuje zával.

[![Půdorysy filtrovny, trasy paprsků a polohy ovladačů](filtrovna-vsechny-varianty.png)](filtrovna-vsechny-varianty.png)

## Obnovení půdorysu dungeonu

Generátor používá půdorysy ze zdrojů stavby a kontroluje prahy a místa knih ve skutečném samostatném modulu. K exportu použij Python, ReportLab, písmo DejaVu Sans a pro PNG také `pdftoppm`. Ze složky dungeonu spusť následující příkaz. [Generátor mapy](../zdroje/mapa_hvezdarny.py)

```bash
python3 zdroje/mapa_hvezdarny.py "moduly/Hvezdarna druheho nebe.mod" podklady/pudorys-knih-hvezdarny.png
```

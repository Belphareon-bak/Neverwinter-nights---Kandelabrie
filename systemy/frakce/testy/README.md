# Ověření frakčních válek

| Zkouška | Co je vidět |
| --- | --- |
| Čistý NWN:EE server, režim `--autonomy` | `READY`, sestavení bojové scény, skutečné pády jednotek a zapsaný výsledek. Autonomii projdi i s prázdným seznamem hráčů. |
| Soukromý server s měřicím skriptem, běžný režim `over_engine.py` | Členění výsledků `KFTEST`, rozpočet, smlouvy, skutečné úrovně a vybavení, přesné koncové polohy tras a obnova rozestavěného výpadu po restartu. |
| Klient s postavou alespoň 5. úrovně | Přijď k místnímu gildmistrovi. Zkontroluj pět držitelů a místní podmínku zápisu. Vyzkoušej mistra nemrtvých v Kandaháru, paladina u Olathů a druida nebo hraničáře v Dílnách Hájku. Ověř Kroniku i zápis. |
| Výprava s hráčem | Vyber cizí otisk u vlastního gildmistra. Zkontroluj okamžitý nástup žoldnéřů a jejich doprovod mezi oblastmi. Dojdi k městské bráně, probij se přes stráž a pokračuj původní trasou ke schráně. Zkus vstup do sídla před pádem městské stráže. U schrány sleduj boj a ověř převzetí otisku po pádu obránců. Při obraně ověř, že dvě ze čtyř posil drží linii a dvě provázejí postavu. |
| Kariéra a družina | V nativním serveru načti všech 26 úrovní každého buildu. V klientu klikni na najatého společníka ve světě a sleduj příchod a běžný rozhovor. Před zápisem do místní gildy má postava pouze volbu rozloučení. Po zápisu přidej společníka, zadej hlídání na místě, znovu ho oslov a vyzkoušej následování i návrat na stanoviště. Ověř postup přes hranici XP. S mágem nebo klerikem vyzkoušej posilu před bojem a společný povolený odpočinek. |
| Denní výpravy a záchrana | Na serveru ověř 24hodinový interval, každou dvojici skrýší, odběr kořisti jen jednou, návrat a pozastavení pro přihlášené členy. V klientu se přibliž k oddílu cestou ke kořisti a na zpáteční cestě. Při záchraně poraz stráž a otevři klec. |
| Podtemno | Zvol Otisk Topazu. Přijď k portálu v Temné jeskyni nebo k bráně z předměstí, pak do chrámu přes Yueathindry´nn. Zkouška enginu ověřuje i drowí střelce a kněžku při autonomní ofenzivě, stráž klece a hlídku. |
| Převod rozehraného stavu, režim `--legacy-module` | Server založí DB z předchozí sestavy. Zkouška připraví rozehraný výpad a ověří jeho obnovu po převodu a restartu včetně držby, smluv, historie, ztrát a absence nové trasy u rozehraného staršího výpadu. |
| Model s daným seedem | `python3 testy/simulace.py` vypíše 19 200 kol v každém ze tří režimů stráží. Model sleduje distribuci cílů, změnu držby, zajetí a udržitelnost rozpočtu. Pravděpodobnost výhry je parametr modelu. |

Měřicí skript se připojí jen k dočasné testovací kopii. Klientský ovladač používá soukromý X11 displej, modul a kopii postavy v profilu běhu. Zdrojový MOD a sestava pro hraní mohou být otevřené odděleně.

Zkoušky na serveru počítají s proměnnou `CODEX_SCRATCH_DIR` pro dočasný profil. Zde je příklad spuštění na tomto hostu po nastavení cest `PACK`, `MODULE`, `GAME`, `COMPILER`, `DEPENDENCIES` a `EVIDENCE`.

```bash
~/.local/bin/codex-scratch run -- /usr/bin/python3 -B "$PACK/testy/over_engine.py" \
  --module "$MODULE" --game "$GAME" --compiler "$COMPILER" \
  --dependencies "$DEPENDENCIES" --evidence "$EVIDENCE"
```

Pro převod přidej `--legacy-module "$LEGACY_MODULE"` s předchozí sestavou. Volba `--old-max` připraví před převodem držitele čtyř otisků. Pro běh s běžným plánováním přidej `--autonomy`.

Do soukromé kopie může klientský ovladač volbou `--probe-compiler "$COMPILER"` připojit scénáře pro kontrolu bojových bonusů, původního seslání Haste, dvou způsobů výplaty bodů ATS, krátkých testovacích příchodů a výpisu skutečně vytvořených NPC. Příkazy `qa` jsou dostupné v této zkušební kopii.

Přímé PvP se řídí původním nastavením oblasti. Vyvážení družin s běžnou výbavou a současný vstup dvou skutečných klientů jsou vlastní zkoušky před nasazením na veřejný server.

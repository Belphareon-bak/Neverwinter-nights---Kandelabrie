# Ověření frakčních válek

| Zkouška | Co je vidět |
| --- | --- |
| Čistý NWN:EE server, režim `--autonomy` | `READY`, sestavení bojové scény, skutečné pády jednotek a zapsaný výsledek. Autonomii projdi i s prázdným seznamem hráčů. |
| Soukromý server s měřicím skriptem, běžný režim `over_engine.py` | Členění výsledků `KFTEST`, rozpočet, smlouvy, skutečné úrovně a vybavení, přesné koncové polohy tras a obnova rozestavěného výpadu po restartu. |
| Klient s postavou alespoň 5. úrovně | Přijď k místnímu gildmistrovi. Zkontroluj čtyři držitele a jedinou volbu zápisu. Ověř Kroniku spolku a jako velitel najmi stráž nebo žoldnéře. Porovnej počáteční zlato, zaúčtovanou cenu a soupis po nákupu. |
| Výprava s hráčem | Vyber cizí otisk, svolej výpad a přejdi na bojiště. Zkontroluj nástup všech smluvních jednotek ve své družině. U každého bojovníka sleduj jeho vlastní útok, zásah nebo útočné kouzlo. Po restartu rozehraného výpadu ověř vznik bojiště bez vyčkávání na další hlavní heartbeat. Při obraně ověř, že dvě ze čtyř posil drží linii a dvě provázejí postavu. Schránu zkus se živou posádkou a po jejím pádu. |
| Kariéra a družina | V nativním serveru načti všech 26 úrovní každého buildu. V klientu klikni na najatého společníka ve světě a sleduj příchod a běžný rozhovor. Před zápisem do místní gildy má postava pouze volbu rozloučení. Po zápisu přidej společníka, zadej hlídání na místě, znovu ho oslov a vyzkoušej následování i návrat na stanoviště. Ověř postup přes hranici XP. S mágem nebo klerikem vyzkoušej posilu před bojem a společný povolený odpočinek. |
| Záchrana a náhodná hlídka | Přijmi přesun v registru, projdi normální boj, použij klec nebo truhlu. Opakované otevření má stav i odměnu ponechat podle aktuálního zápisu. Jednou zkus přijít s dalším členem druhé gildy. |
| Podtemno | Zvol Otisk Topazu a nastup do jižní síně chrámu Lloth. Ověř drowí posádku, převzetí otisku na oltáři a návrat přes gildmistra. Zkouška enginu ověřuje i drowí střelce a kněžku při ofenzivě, stráž klece, hlídku a pěší trasy v obou směrech. |
| Převod rozehraného stavu, režim `--legacy-module` | Server nejprve založí DB ze sestavy se třemi frakcemi. Zkouška do její dočasné kopie připraví rozehraný výpad a ověří jeho nástup po převodu a restartu. Kontroluje držbu, rozpočet, smlouvu, historii, ztráty i čtvrtý otisk. |
| Model s daným seedem | `python3 testy/simulace.py` vypíše 19 200 kol v každém ze tří režimů stráží. Model sleduje distribuci cílů, změnu držby, zajetí a udržitelnost rozpočtu. Pravděpodobnost výhry je parametr modelu. |

Měřicí skript se připojí jen k dočasné testovací kopii. Klientský ovladač používá soukromý X11 displej, modul a kopii postavy v profilu běhu. Zdrojový MOD a sestava pro hraní mohou být otevřené odděleně.

Zkoušky na serveru počítají s proměnnou `CODEX_SCRATCH_DIR` pro dočasný profil. Zde je příklad spuštění na tomto hostu po nastavení cest `PACK`, `MODULE`, `GAME`, `COMPILER`, `DEPENDENCIES` a `EVIDENCE`.

```bash
~/.local/bin/codex-scratch run -- /usr/bin/python3 -B "$PACK/testy/over_engine.py" \
  --module "$MODULE" --game "$GAME" --compiler "$COMPILER" \
  --dependencies "$DEPENDENCIES" --evidence "$EVIDENCE"
```

Pro převod přidej `--legacy-module "$LEGACY_MODULE"` s předchozí sestavou. Pro běh s běžným plánováním přidej `--autonomy`.

Přímé PvP se řídí původním nastavením oblasti. Vyvážení družin s běžnou výbavou a současný vstup dvou skutečných klientů jsou vlastní zkoušky před nasazením na veřejný server.

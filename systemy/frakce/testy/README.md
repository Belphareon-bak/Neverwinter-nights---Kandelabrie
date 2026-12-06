# Ověření frakčních válek

| Zkouška | Co je vidět |
| --- | --- |
| Čistý NWN:EE server, režim `--autonomy` | `READY`, sestavení bojové scény, skutečné pády jednotek a zapsaný výsledek. Autonomii projdi i s prázdným seznamem hráčů. |
| Soukromý server s měřicím skriptem, běžný režim `over_engine.py` | Členění výsledků `KFTEST`, rozpočet, smlouvy, skutečné úrovně a vybavení, přesné koncové polohy tras a obnova rozestavěného výpadu po restartu. |
| Klient s postavou alespoň 5. úrovně | Klikni na Válečný registr, zapiš se do spolku a zkontroluj Kroniku spolku. Velení otevři jako velitel. Najmi stráž a dvě různé role, ověř cenu, dostupné úrovně a dva výpady na smlouvu. |
| Výprava s hráčem | Vyber cizí otisk, svolej výpad a přejdi přímo na bojiště. Schránu zkus se živou stráží a po jejím pádu. Ověř držbu v registru i po restartu. Zkoušku zopakuj s výpravou bez smluv. |
| Záchrana a náhodná hlídka | Přijmi přesun v registru, projdi normální boj, použij klec nebo truhlu. Opakované otevření má stav i odměnu ponechat podle aktuálního zápisu. Jednou zkus přijít s dalším členem druhé gildy. |
| Model s daným seedem | `python3 testy/simulace.py` vypíše 19 200 kol v každém ze tří režimů stráží. Model sleduje distribuci cílů, změnu držby, zajetí a udržitelnost rozpočtu. Pravděpodobnost výhry je parametr modelu. |

Měřicí skript se připojí jen k dočasné testovací kopii. Klientský ovladač používá soukromý X11 displej, modul a kopii postavy v profilu běhu. Zdrojový MOD a sestava pro hraní mohou být otevřené odděleně.

Zkoušky na serveru počítají s proměnnou `CODEX_SCRATCH_DIR` pro dočasný profil. Zde je příklad spuštění na tomto hostu po nastavení cest `PACK`, `MODULE`, `GAME`, `COMPILER`, `DEPENDENCIES` a `EVIDENCE`.

```bash
~/.local/bin/codex-scratch run -- /usr/bin/python3 -B "$PACK/testy/over_engine.py" \
  --module "$MODULE" --game "$GAME" --compiler "$COMPILER" \
  --dependencies "$DEPENDENCIES" --evidence "$EVIDENCE"
```

Přímé PvP se řídí původním nastavením oblasti. Vyvážení družin s běžnou výbavou a současný vstup dvou skutečných klientů jsou vlastní zkoušky před nasazením na veřejný server.

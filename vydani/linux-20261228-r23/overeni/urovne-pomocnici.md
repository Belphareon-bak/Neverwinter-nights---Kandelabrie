# Pomocníci na různých úrovních

Pracovní r23 · SHA-256 `bc750ce169f20e0435fc528d7c6348a009aa5cd0cf08bfd02d3b1bf370d6a092`

## 28 pomocníků proti stejnému cíli

Hodnoty jsou součty hlášeného poškození za 42 sekund. Každý pomocník má vlastní instanci mapy, náhradního velitele a stejný nesmrtelný cíl bez výbavy z hospody. U nul je v závorce počet zaznamenaných fyzických útoků. Výsledek závisí na hodech i na pořadí akcí. Poškození může přesáhnout životy cíle. Zkouška měří útočnou aktivitu, čísla nejsou pořadím síly. Půjčovny používají stejné zvýšení nebo snížení úrovně jako při náboru.

- Před změnou pořadí zaznamenal cíl útok nebo kouzlo v 196/196 případech a poškození v 193/196.
- Po změně pořadí zaznamenal cíl útok nebo kouzlo v 196/196 případech a poškození v 196/196.

Tabulka ukazuje poslední běh po změně. Rozdíly v počtu zásahů mezi dvěma běhy nestačí k závěru o změně síly pomocníků.

| Pomocník | 1 | 5 | 10 | 15 | 20 | 25 | 30 |
|---|---:|---:|---:|---:|---:|---:|---:|
| k1tav_f | 12 | 100 | 237 | 555 | 918 | 974 | 1311 |
| k1tav_r | 11 | 73 | 177 | 530 | 1035 | 1236 | 1380 |
| k1tav_s | 8 | 22 | 78 | 193 | 266 | 307 | 273 |
| k1tav_w | 4 | 23 | 67 | 380 | 507 | 496 | 498 |
| hench_drowak_01 | 46 | 74 | 233 | 403 | 680 | 661 | 737 |
| hench_drowak_02 | 59 | 117 | 270 | 393 | 662 | 772 | 743 |
| hench_drowak_03 | 23 | 102 | 289 | 433 | 618 | 636 | 684 |
| hench_drowak_04 | 6 | 20 | 72 | 175 | 311 | 296 | 395 |
| hench_druidy_01 | 35 | 58 | 180 | 408 | 402 | 559 | 670 |
| hench_druidy_02 | 26 | 66 | 157 | 352 | 436 | 452 | 479 |
| hench_druidy_03 | 3 | 35 | 61 | 374 | 578 | 520 | 525 |
| hench_druidy_04 | 8 | 102 | 167 | 298 | 426 | 341 | 387 |
| hench_odpady_01 | 28 | 49 | 200 | 326 | 423 | 480 | 541 |
| hench_odpady_02 | 8 | 10 | 55 | 123 | 318 | 350 | 367 |
| hench_odpady_03 | 27 | 73 | 124 | 120 | 127 | 126 | 126 |
| hench_odpady_04 | 16 | 23 | 142 | 266 | 404 | 429 | 492 |
| hench_straze_01 | 24 | 129 | 436 | 644 | 807 | 1017 | 922 |
| hench_straze_02 | 11 | 77 | 130 | 204 | 452 | 473 | 564 |
| hench_straze_03 | 9 | 47 | 68 | 303 | 349 | 345 | 335 |
| hench_straze_04 | 26 | 70 | 129 | 121 | 116 | 115 | 129 |
| hench_undead_01 | 23 | 103 | 200 | 235 | 379 | 399 | 320 |
| hench_undead_02 | 22 | 26 | 64 | 146 | 206 | 387 | 305 |
| hench_undead_03 | 3 | 30 | 60 | 416 | 533 | 515 | 531 |
| hench_undead_04 | 5 | 6 | 57 | 138 | 205 | 157 | 225 |
| hench_zoldak_01 | 64 | 98 | 238 | 384 | 738 | 692 | 876 |
| hench_zoldak_02 | 27 | 34 | 146 | 294 | 457 | 610 | 535 |
| hench_zoldak_03 | 36 | 33 | 51 | 354 | 513 | 541 | 561 |
| hench_zoldak_04 | 24 | 64 | 116 | 125 | 115 | 131 | 125 |

## Kouzla zaznamenaná na cíli hospodského mága

- **1. úroveň** 1× Magická střela
- **5. úroveň** 2× Magická střela, 1× Sprška kyseliny
- **10. úroveň** 1× Melfův kyselinový šíp, 2× Magická střela, 1× Sprška kyseliny
- **15. úroveň** 2× Isaacova větší bouře střel, 2× Firebrand, 1× Melfův kyselinový šíp, 2× Magická střela
- **20. úroveň** 3× Isaacova větší bouře střel, 2× Firebrand, 2× Bigbyho drtivá ruka
- **25. úroveň** 3× Isaacova větší bouře střel, 2× Firebrand, 2× Bigbyho drtivá ruka
- **30. úroveň** 3× Isaacova větší bouře střel, 2× Firebrand, 2× Bigbyho drtivá ruka

## Souboj čtyř hospodských pomocníků s bojovníkem stejné úrovně

Jeden pokus pro každou kombinaci. Bojovník má služební výbavu a dostane příkaz zaútočit. Oba účastníci jsou smrtelní, žádné dlouhé posilování před začátkem. Po 36 sekundách je uvedeno zbývající HP pomocníka a protivníka v tomto pořadí. Odchod z arény může souviset se systémem smrti, příčinu tento test neurčuje.

| Pomocník / soupeř | 1 | 5 | 10 | 15 | 20 | 25 | 30 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Bojovník | mimo / 14 | 38 / 42 | 51 / 57 | 68 / 94 | 118 / 52 | 22 / 62 | mimo / 50 |
| Tulák | 10 / 14 | mimo / 59 | mimo / 114 | mimo / 128 | mimo / 140 | mimo / 250 | mimo / 256 |
| Klerik | mimo / 14 | 48 / 34 | 94 / 88 | 25 / 143 | 185 / 176 | mimo / 279 | mimo / 334 |
| Mág | mimo / 11 | mimo / 48 | mimo / 100 | mimo / 63 | 16 / padl | mimo / 136 | mimo / 202 |

# Kandelábrie I · Frakční války

Čtyři spolky soupeří o otisky kamenů Nebeské koruny. Vstupní síň s Oprah používá původní obsah Kandelábrie. Držbu, zápis, nábor a velení řeší místní gildmistr. Každý gildmistr zapisuje pouze do svého spolku v původním systému PGS. První člen dosud neobsazeného spolku získá velení. Velitel nebo důstojník platí nábor a vyhlašuje výpady.

| Spolek | Sídlo gildmistra | Původní přístup | Počáteční držba |
| --- | --- | --- | --- |
| Strážci Kandaháru | Síň slávy v Kandaháru | Dvoje dveře z Kandaháru | Perla |
| Žoldáci | Hlavní komnaty Větrovského hradu | Dveře z hradu | Safír |
| Odpadlíci | Doupě zla | Dveře z oblasti Odpadlíci | Opál |
| Rod Olath | Spodní síň v Sídle Olath – Chrámu Lloth | Yueathindry´nn a sousední chrám Lloth | Topaz |

Držba jednoho nebo více otisků dává členům +1 ke všem záchranným hodům. NPC plánovač zahajuje výpady i bez hráčů. Odpadlíci a Olathové častěji přepadají komisaře. Zajatého komisaře lze vysvobodit z klece. Cestovní hlídky lze přemoci a vybrat kořist z jejich truhly. Gildmistr nabízí přesun k zajatci, na hlídku nebo k autonomnímu střetu. Z cizího sídla se člen přes jeho gildmistra vrátí domů.

## Nábor a výcvik

| Stupeň | Nástupní úroveň | Cena za stráž i žoldnéře |
| --- | ---: | ---: |
| Řadový | 15 | 10 000 zl. |
| Silný | 20 | 20 000 zl. |
| Elitní | 25 | 30 000 zl. |
| Profesionální | 30 | 40 000 zl. |

| Build | Povolání při 40. úrovni | Úloha |
| --- | --- | --- |
| Mág | Sorcerer 38 / Blackguard 2 | Ochrany, zrychlení družiny a útočná magie |
| Střelec | Fighter 6 / Wizard 1 / Arcane Archer 33 | Dálková palba a schopnosti arkánového střelce |
| Klerik | Fighter 4 / Cleric 36 | Ochranná kouzla, léčení a boj zblízka |
| Bojovník | Fighter 12 / Weapon Master 25 / Rogue 3 | Přední linie s dlouhým mečem a štítem |
| Zabiják rodu Olath | Rogue 7 / Assassin 23 / Shadowdancer 10 | Skrývání za boje a smrtící útok |

Po náboru stojí posílená stráž u původního nástupu obránců a žoldnéř hlásí službu v sídle. Oslov najaté NPC přímo ve světě jako běžného obchodníka. V nativním rozhovoru uvidíš jeho úroveň a zkušenosti. Podle stavu družiny se může přidat, hlídat na místě, znovu tě následovat nebo se vrátit na stanoviště. Společník v družině získává zkušenosti z hrací odměny K1, když je živý a poblíž. Po dosažení prahu se po boji automaticky použije další předepsaná úroveň včetně povolání, výbavy, schopností a kouzel.

Mág a klerik mají před bojem v rozhovoru příkaz k seslání dostupných posil na družinu. V boji útočí na spatřené nepřátele a používají připravená kouzla nebo třídní schopnosti. Při povoleném odpočinku u postavy spí a při dokončení odpočinku obnoví kouzla.

## Výprava a obrana

- Velitel u vlastního gildmistra vybere cizí otisk a svolá výpad. Všichni dostupní najatí žoldnéři se ihned přidají do jeho družiny a následují ho mezi oblastmi. Smlouva zahrnuje dvě ostrá nasazení.
- Výprava jde po cestách K1 k podporovanému vstupu cílového města. Jakmile velitel dojde k bráně či portálu, družina přejde na místní nástupní bod. Porazí tam dvojici strážných podle původní místní předlohy se silou do 20. úrovně.
- Po pádu městské stráže pokračuje výprava pěšky původními přechody ke schráně. Obránci nastoupí po vstupu vedoucí postavy do sídla. Další účastníci se zapíšou do výpravy či obrany u gildmistra a přijdou po svých. Průchod a stav stráže jsou uložené v databázi.
- Při obraně zůstane polovina najatých stráží v linii u původní posádky a druhá následuje přítomnou postavu obránce. Při lichém počtu má linie o jednoho navíc. Bez přítomné postavy drží linii všichni.
- Po porážce obránců musí útočník ve lhůtě použít schránu. Dobytý otisk přejde do schrány útočníka. U NPC výpadu rozhoduje porážka obrany a příchod k cíli.
- Svolání a boj se vyhodnocují každé dvě sekundy po dobu aktivního výpadu. Běžný heartbeat světa dál zajišťuje plánování výpadů, hlídek a záchran.

| Cíl | Vstupy výpravy | Odtud ke schráně |
| --- | --- | --- |
| Kandahár | Starý Kandahár nebo Kandahárský přístav | Dveře na západní straně města vedou do Síně slávy. |
| Větrov | Západní brána z Cesty do Větrova | Přejdi nádvoří a hrad do Hlavních komnat. |
| Tábor Odpadlíků | Brána z Temného lesa | Dveře v táboře vedou do Doupěte zla. |
| Yueathindry´nn | Portál v Temné jeskyni nebo brána z předměstí | Dveře z města vedou do spodní síně chrámu Lloth. |

Na pochod je 45 minut, na stráž 10 minut, na cestu od brány do sídla 20 minut a na střet u schrány 4 minuty. Čas posledního střetu začíná po vstupu velitele do oblasti se schránou.

## Podklady a sestavení

Původní artefakt, podstavce a reálie dokládají `art_inc_fnc.nss`, `art_nebkor_dlg.dlg` a příslušné oblasti v instalovaném `Kandelabrie201126.mod`. Ve válečném systému se bojuje o čtyři otisky. Původní podstavec Olathů stojí na vyvýšeném kruhu, nová schrána je na východě spodní síně. Návrh pro Hvězdárnu počítá s možným otiskem Korpusu.

Sestavení vychází z instalovaného základu s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`. Do původní výplaty PWFXP přidává předání skutečně vypočtené odměny družině. Ostatní zdroje, role a postupy jsou v `svet.json`, `buildy.py` a ve NWScriptu. Převod dříve koupených stráží a dostupných smluv do soupisu proběhne při startu společně s načtením stávající držby a historie.

```bash
python3 systemy/frakce/postav.py --base "/cesta/Kandelabrie201126.mod" \
  --game "/cesta/Neverwinter Nights Enhanced Edition/game" \
  --compiler "/cesta/nwn_script_comp" --output "/cesta/Kandelabrie - Frakcni valky.mod"
```

[Zkoušky a postup](testy/README.md) · [Engine rozhraní NWN:EE](https://nwn.beamdog.net/docs/)

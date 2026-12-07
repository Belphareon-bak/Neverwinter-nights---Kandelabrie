# Erebor · Mithrilové doly

Horská vesnice leží na břehu Celduinu pod trpasličí branou. Přes strážnici a vstupní síň se prochází do osmi pater. Horní patro zásobuje vodou dva zdvihy. V prostředních patrech se bydlí, obchoduje a zpracovává ruda. Dole navazují dobývky, třídírna mithrilu a úzké hlubinné štoly.

Půdorysy, názvy místností, rozložení šachet a rozvod vody vycházejí z dodaného `Erebor_8pater_DnD.zip` se SHA-256 `64f64bea65e835449a30545c1255a766b964304dcca489573fa492180f67dc4b`. Horské předpolí a vlastní provedení dekorací, ovladačů, brány a zázemí jsou úpravou pro NWN:EE. Jedno pole předlohy má ve hře dva metry. Dlaždice Aurořina Toolsetu zabírá pět těchto polí. Patra mají 15 × 11 dlaždic. Průčelí má šířku přibližně 40 m a šest schodů. Podesty, větve středového schodiště a nájezd koleje v třídírně jsou upravené pro pochozí plochu NWN. V jedné úzké spojce na P−5 je doplněné jedno dvoumetrové pole.

## Spuštění

Hra vyžaduje **Neverwinter Nights: Enhanced Edition**. Sestava má dva soubory.

| Soubor | Umístění v uživatelském profilu NWN:EE |
|---|---|
| `Erebor - Mithrilove doly.mod` | `modules/` |
| `erebor_mithril.hak` | `hak/` |

V menu NWN vyber **New Game → Other Modules → Erebor · Mithrilové doly**. Použij libovolnou postavu z místního trezoru. Launcher `profil.py` na Linuxu umí otevřít stejnou sestavu v samostatném profilu přes `--files` a `--game`. Hra začíná na návsi. Od strážného se jde přímo k mostu a po schodech pod hlavní klenbu. Prahy se aktivují při chůzi.

## Patra

| Patro | Provoz a vybavení |
|---|---|
| P+2 | Sběrná nádrž, obslužná galerie, stavidla, náhony, dvě vodní kola a navijáky s protiváhou. |
| P+1 | Trůnní síň, chrám předků, archivy, královská ložnice, komnaty vyslanců a zamčená pokladnice s truhlami. |
| P0 | Hlavní brána, vstupní síň s kamennými oblouky, strážnice, mýtnice, síň Thróra, přijímací komnaty a pramen Celduinu s lávkami. |
| P−1 | Náměstí, tržiště s pulty, ubikace s palandami, hostinec, lázně a cechovní zázemí. |
| P−2 | Velká kovárna, slévárna, nástrojárna, kádě na praní rudy, třídicí stoly a sklad. |
| P−3 | Staré železné doly, zlaté žíly a dva pěší obchvaty. Koleje propojují pracovní stanoviště s nákladní částí. |
| P−4 | Dvě hlavní mithrilové čelby, třídírna, vozíky, servisní základna a přístup k zavaleným galeriím. |
| P−5 | Úzké ruční štoly, kahany, odběr mithrilu a samostatná sběrná jímka na průsaky. |

## Provoz

- **S** vede mezi sousedními patry. Západní rameno slouží k sestupu a východní k výstupu. V horním a dolním krajním patře je průchozí jen odpovídající rameno.
- **VA** je nákladní zdvih s inventářem přepravní schrány. **VB** je osobní zdvih s lavicí. Na libovolném patře klikni na páku u šachty. Pokud je klec jinde, páka ji přivolá. Další použití po dojezdu tě přesune do klece. V kleci zvol patro v nativním dialogu na levém ovladači, vyčkej na hlášení a použij výstupní ovladač vpravo. Náklad cestuje ve stále stejné schráně.
- Jízda trvá přibližně **2 sekundy + 1,5 sekundy za každé překonané patro**. Každá klec má vlastní stav pohybu, brzdu, náhon a mříže na všech podestách. NWN drží interiéry klecí jako dvě malé oblasti. Pohyb probíhá na časovači a viditelná klec v šachtě odjede ze zdrojové a objeví se na cílové podestě.
- V **P+2** vede každé stavidlo vodu na příslušné kolo nebo do obtoku. Uzávěr nádrže odpojí oba pohony. Rozjetou klec drží brzda. Po obnovení vody dojede do zvoleného patra. Nouzová volba v ovladači vrací odpojenou klec na poslední podestu. Schodiště funguje i při úplné odstávce.
- V **P+1** vede cesta do pokladnice přes královské komnaty. Klíč je skutečný předmět. Odměna je v inventáři truhel. D mezi královskou a technickou částí se otevře odhalením kamenné niky.
- V **P−4** a **P−5** lze kliknutím odštípnout vzorek z označené žíly. Každá žíla vydá téže postavě jeden vzorek za výpravu. Ruda jde uložit do schrány VA.

Klece začínají v P0 a voda teče na obě kola. Nové otevření modulu bez uložené hry zakládá novou výpravu. Vesnice, pět neutrálních obyvatel, vybavení pater a ovládání tvoří průzkumnou sestavu.

## Podklady

Architekturu a mechaniku lze zkontrolovat proti exportovanému Kartografu a HTML atlasu. Zdroje stavby používají binární formáty a geometrii NWN:EE ze společných nástrojů Hvězdárny. Z nástrojů potřebuješ Python 3.12 a `nwn_script_comp`. Atlas navíc používá Kartograf, PyQt a Pillow.

```bash
python3 -B postav.py --plan "$plan" --game "$game" --compiler "$compiler" --output "$output"
QT_QPA_PLATFORM=offscreen python3 -B atlas.py --plan "$plan" --kartograf "$kartograf" \
  --fittings "$output/obsah.json" --output "$atlas"
```

`obsah.json` eviduje otisky obou výstupů, skutečná umístění placeablů a opravy půdorysu. Test `testy/server.py` používá vlastní dočasný profil a ukládá výsledky do zadaného protokolu. Potřebuje `CODEX_SCRATCH_DIR` od `codex-scratch run`. Testovací sondy nejsou obsažené v hrací sestavě.

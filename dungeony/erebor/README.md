# Erebor · Mithrilové doly

Horská vesnice leží na břehu Celduinu pod jižní stěnou Ereboru. Vytesanou branou se vstupuje do klenutého tunelu a přes vstupní síň do osmi pater. Horní patro zásobuje vodou dva zdvihy. V prostředních patrech se bydlí, obchoduje a zpracovává ruda. Dole navazují dobývky, třídírna mithrilu a úzké hlubinné štoly.

Půdorysy, názvy místností, rozložení šachet a rozvod vody vycházejí z dodaného `Erebor_8pater_DnD.zip` se SHA-256 `64f64bea65e835449a30545c1255a766b964304dcca489573fa492180f67dc4b`. Jedno pole má ve hře dva metry. Patra mají 15 × 11 dlaždic Aurora Toolsetu a vesnice s horským masivem 15 × 16. Bránu rámují klínové kameny, dva tesaní strážci a šest schodů. Na klenbu za průčelím navazuje osvětlený tunel. Práh načtení P0 leží 14 metrů za osou průčelí. Podesty, větve středového schodiště a nájezd koleje v třídírně jsou upravené pro pochozí plochu NWN. V jedné úzké spojce na P−5 je doplněné jedno dvoumetrové pole.

Interiér vychází z dodaných referencí trpasličích síní, archivů, komnat a šachet. Vstupní trakt má skládané kamenné klenby s žebry, patkami a kovanými ohništi. V archivech přiléhají dubové police k bočnímu zdivu, v komnatách je krb, stropní rošt, lůžko a pracovní stůl. Klece používají dubová prkna, kované vodicí díly, skleněné lucerny a článková zavěšení. Řemeslná patra přecházejí od tesaného zdiva k hrubé hornině s výdřevou. Ohně využívají animaci a místní osvětlení NWN:EE.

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
- **VA** je nákladní zdvih s přepravní schránou. **VB** je osobní zdvih s lavicí. Pokud je klec jinde, přivolej ji pákou u šachty. Po otevření mříže vykroč přes práh nebo znovu použij páku. Když už čekáš přímo v prahu, nastoupíš po přistavení. Levým ovladačem vybereš cílové patro. Náklad cestuje ve stále stejné schráně. Pro práci s nákladem lze v cíli z podesty opět nastoupit. Pravý ovladač umožňuje vystoupit ze stojící klece bez zahájení jízdy.
- Po volbě patra se zavře mříž. Za ní v průběhu zrychlení, jízdy a brzdění míjejí vyústění šachty. Po srovnání s cílovou podestou se mříž otevře a NWN automaticky načte cílovou oblast. Jedno patro trvá kolem pěti sekund, celá šachta zhruba dvanáct. Interiéry jsou dvě malé technické oblasti se stálou pochozí podlahou klece. Šachta se vykresluje v odpovídající výšce a zvenku je vidět odjezd i příjezd klece.
- V **P+2** vede každé stavidlo vodu na příslušné kolo nebo do obtoku. Uzávěr nádrže odpojí oba pohony. Když brzda drží klec mezi patry, stojí i animace šachty. Po obnovení vody jízda pokračuje ze stejné výšky. Nouzová volba v ovladači vrací klec na poslední podestu. Schodiště slouží i při odstávce.
- V **P+1** vede cesta do pokladnice přes královské komnaty. Klíč je skutečný předmět. Odměna je v inventáři truhel. D mezi královskou a technickou částí se otevře odhalením kamenné niky.
- V **P−4** a **P−5** lze kliknutím odštípnout vzorek z označené žíly. Každá žíla vydá téže postavě jeden vzorek za výpravu. Ruda jde uložit do schrány VA.

Klece začínají v P0 a voda teče na obě kola. Nové otevření modulu bez uložené hry zakládá novou výpravu. Vesnice, pět neutrálních obyvatel, vybavení pater a ovládání tvoří průzkumnou sestavu.

## Podklady

Architekturu a mechaniku lze zkontrolovat proti exportovanému Kartografu a HTML atlasu. Zdroje stavby používají binární formáty a geometrii NWN:EE ze společných nástrojů Hvězdárny. Z nástrojů potřebuješ Python 3.12, Pillow a `nwn_script_comp`. Atlas navíc používá Kartograf a PyQt. Difuzní textury, reliéf a odlesky se balí do HAKu z uložených podkladů. [Zdrojové atlasy a způsob zpracování](textury/README.md)

```bash
python3 -B postav.py --plan "$plan" --game "$game" --compiler "$compiler" --output "$output"
QT_QPA_PLATFORM=offscreen python3 -B atlas.py --plan "$plan" --kartograf "$kartograf" \
  --fittings "$output/obsah.json" --output "$atlas"
```

`obsah.json` eviduje otisky obou výstupů, skutečná umístění placeablů a opravy půdorysu. Test `testy/server.py` používá vlastní dočasný profil a ukládá výsledky do zadaného protokolu. Potřebuje `CODEX_SCRATCH_DIR` od `codex-scratch run`. Testovací sondy nejsou obsažené v hrací sestavě.

# Kandelábrie I · Válka o Nebeskou korunu

Strážci Kandaháru, Žoldáci z Větrova, Odpadlíci a rod Olath soupeří o relikvie. Hráči se zapisují ke Strážcům nebo Žoldákům v původním systému spolků PGS. Velitel nebo důstojník volí cíl, platí obranu a vede výpravu se smluvní družinou nebo s hráči. Když za spolek nikdo nevelí, zvedne výpad jeho posádka. Odpadlíky a Olathy řídí hra.

## Podklady a příběh

| Doloženo v instalované K1 | Rozhodnutí pro prototyp |
| --- | --- |
| Nebeská koruna vzniká spojením korpusu a čtyř kamenů. Původní listina umí díly i rozpojit. | Otisky Perly, Safíru, Opálu a Topazu jsou předmětem bojů. Jsou vedené ve válečném registru a vyvolávají účinek u příslušníků gildy, která je právě drží. |
| Artefaktové skripty přiřazují strážný kámen Odpadlíkům (1), Strážcům Kandaháru (2), slotu 3 s kamenem Olathů a Žoldákům (5). Samostatná šablona existuje také pro kámen Vypovězených. | Zápis hráčů používá sloty 2 a 5. Olath má vlastní stranu ve válečném registru a rozhoduje se automaticky. |
| Podstavce existují v Síni slávy Kandaháru, Hlavních komnatách Větrovského hradu, Doupěti zla a Sídle Olath – Chrámu Lloth. Na několika místech jsou i body původních strážců nebo věštců. | Písaři mají vlastní schrány ve čtyřech stanovištích. Po vyhraném útoku se otisk přesune do schrány vítěze. Komisař cílové strany může zmizet do zajetí. |

První zvědové donesli písařům zprávu, že původní podstavce udrží také ozvěny jednotlivých kamenů. Kandahár chce jejich vliv držet pod dohledem, Větrov nabízí smlouvu na obranu cest a Odpadlíci využívají rozdělené posádky. Kněžky Olathů uložily Topaz na oltář ve spodní síni chrámu Lloth. Olathové vysílají na povrch střelce a při přepadech s sebou berou kněžku. Písaři vedou společný soupis a vypisují protiútoky i záchranné výpravy.

Doklady ve vstupním MODu jsou `art_inc_fnc.nss`, `art_nebkor_dlg.dlg`, `art_guardian.dlg`, šablony `art_nebkor_[a-e]_res`, `repute.fac`, `inc_gsystem.nss` a vlastní instance podstavců v `doustrkam2.git`, `vetr_jednm.git`, `doupstrkam1.git` a `lyc_chramlloth.git`. Dvojice Chrám Lloth a Vypovězení vyžaduje při rekonstrukci živé historie vlastní potvrzení. Vzhled nových drowů vychází z místních šablon `lyc_drowucitel` a `lyc_prvnidcera`. Do sestavy vstupuje instalovaný `Kandelabrie201126.mod` s SHA-256 `c9eea0f0f8d5bbb5205c7787a9ce2aea5741d1cf7ffe8367503f374f64da1b66`.

V chrámu je registr při jižním vstupu, oltář se schránou na východní straně spodní síně a klec na západě. Výprava z registru dorazí ke vstupu do síně a vrací se přes tamní registr. Starý podstavec na vyvýšeném kruhu patří k původnímu úkolu. Jižní dveře spojují sídlo s Yueathindry´nnem. Dvoje severní dveře vedou do sousedního chrámu Lloth.

## Jak se hraje

1. Ve vstupní síni Kandelábrie, u kandahárského náměstí nebo ve Větrově otevři **Válečný registr**. Od 5. úrovně se můžeš zapsat ke Strážcům nebo Žoldákům. První člen nově obsazené gildy dostane velení, další členové dostanou základní hodnost. Povýšení a pozvánky používají Kroniku spolku.
2. Na kartě velení lze utrácet zásoby za dva obranné oddíly a až dva žoldnéře v různých rolích. Štítonoš drží přímý boj, střelec kryje prostor z dálky a ranhojič jednou za střet ošetří zraněného spojence. Cena v zásobách roste s úrovní. Skutečné úrovně NPC jsou v pětiúrovňových krocích od 5 do 30. Po prvním dokončeném nasazení se smluvní žoldnéř ve druhém pokusu vrátí o pět úrovní silnější, nejvýš na 30.
3. Na kartě velení vyber cizí schránu s otiskem a způsob útoku. Svolání otevře čas na přesun. Přes registr přejdi na bojiště a vstup do boje. Obránci i další útočníci ze stejné gildy používají stejný vstup. Po porážce stráže musí útočník použít schránu. NPC útočníci k ní po porážce obrany sami dojdou.
4. V registru je vidět držba, výjezd a stav komisaře. Po úspěšném přepadu se přes registr vydej k vězení, přemoz stráž a otevři klec. Osvobozený komisař se vrátí na původní stanoviště, obnoví nábor a přinese spolku zásoby.
5. Zvědové se občas potkají u západní cesty do Větrova. Registr hlásí aktivní hlídku. Po její porážce lze z truhly vzít nalezené zásoby a spotřební předměty. Každá hlídka má vlastní kořist.

## Pravidla vyvážení

- Čtyři otisky začínají po jednom v každé schráně. Spolek může držet všechny čtyři. U každého člena dává samotná držba jediný bonus +1 ke všem záchranným hodům. Po změně držby se účinek přepočítá na serveru. Další otisk zvyšuje prestiž a počet cílů, které musí vlastník bránit.
- NPC plánovač upřednostňuje útočníky s menší držbou a vybírá mezi bojem o otisk a přepadem komisaře. Odpadlíci a Olathové volí přepad častěji. Olathové nasazují dva střelce, štítonoše a při rozšířeném výpadu i kněžku. Poražená posádka ztrácí jeden koupený obranný oddíl. Smluvní jednotky se spotřebovávají v hráčských výpadech. Rozpočet obou stran se doplňuje po vyhodnocení a má horní mez.
- V daný čas je jeden výpad. Svolání trvá 36 sekund, živý střet nejvýš čtyři minuty a po boji přichází krátká přestávka. Zajetí má vlastní lhůtu. Hodiny běží na serveru i při prázdném seznamu hráčů, pokud server zpracovává modul.
- Vstup na bojiště je výslovný. Aktéři posádek vyhledávají zapojené postavy a protivníky. Velení a výsledky určuje server. Posádky jsou dočasné a jejich inventář se nerozdává jako opakovatelná odměna.

## Další etapa

Přirozené rozšíření vede do **Hvězdárny druhého nebe**. Její výprava na úrovních 35–40 může dodat otisk Korpusu do veřejného oběhu. Před zavedením nové plné Koruny je potřeba rozhodnout, zda se otisky sbírají k jedné korunovaci, nebo dál slouží několika hratelným ohniskům. Při živé hře lze vyzkoušet také přenos relikvie kurýrem po cestě domů, případně držbu s vypsanými časy bitev.

## Stavba

Sestavení vyžaduje uvedený základní MOD, NWN:EE a `nwn_script_comp`. Program `postav.py` změny připojuje k původnímu archivu, překládá NWScript a ověřuje, které záznamy v modulu upravil. Existující `_ev_onmodload` a `_ev_onheartbeat` se spouštějí z nových obalů. SQLite `k1_war_v1.sqlite3` je samostatná kampaňová DB pro držbu, rozpočet, smlouvy a rozpracované výpady. První start sestavy s Podtemnem přidá Rod Olath a Topaz jedním převodem v transakci. Hra obnoví rozpracovanou bitvu se stejnou držbou, rozpočty, smlouvami a už zaznamenanými ztrátami. PGS používá svou původní kampaň. Sestava má samostatný herní profil pro prototyp.

```bash
python3 systemy/frakce/postav.py --base "/cesta/Kandelabrie201126.mod" \
  --game "/cesta/Neverwinter Nights Enhanced Edition/game" \
  --compiler "/cesta/nwn_script_comp" --output "/cesta/Kandelabrie - Frakcni valky.mod"
```

Engine rozhraní popisuje [dokumentace NWN:EE od Beamdogu](https://nwn.beamdog.net/docs/) a dodaný `lang/en/docs/SQLite_README.txt`.

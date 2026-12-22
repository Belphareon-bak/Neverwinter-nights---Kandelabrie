# Výrobní hod, kovové látky a alchymie

Současné recepty jsou v [sešitu](<Kandelábrie I – Finální návrh ATS.xlsx>) na listech **Katalog K1** a **Průchod v K1**. Navazující pilot má vlastní recepty, prahy a ztráty ve [výcviku všech řemesel](vycvik-ats.md).

## Jak ATS přidává řemeslné body

1. Recept má vstupní hodnotu **M** a triviální hranici **T**. U receptů podle materiálu se k oběma přičte příslušný materiálový příplatek. Hráč si může zvolit recept od M. Dosažením T končí u běžné výroby šance na bod z tohoto receptu.
2. Šance uspět roste mezi M a T. Skript vypočte cílovou hodnotu hodu z `100 × (T − dovednost) / (T − M + 1)` a na hod d100 přidá modifikátor vlastnosti řemesla. U krejčího je to Obratnost, u alchymisty Moudrost. U obou proběhne i samostatná 5% šance na selhání.
3. Na úspěšný pokus navazuje vlastní hod o bod. Výchozí šanci tvoří cílová hodnota výrobního hodu plus modifikátor Inteligence a úprava oboru. U krejčovství a alchymie je úprava −10 %. Při neúspěchu pod T je šance na bod 10 %. Blízko T proto může být výroba levná na úspěch a současně drahá na jeden bod.
4. Každý vstup má vlastní ztrátu při neúspěchu. Například všech šest látek velkého pláště má ztrátu 100 %. Alchymistické byliny mají ve stávajících receptech také 100 %, flakony a většina pevných přísad 0 %. Na úspěch se spotřebuje celý recept. [Převod hodu na celé číslo v NWScriptu](https://nwnlexicon.com/FloatToInt)

Podklady jsou `ats_inc_cr_begin.nss:177–289`, `ats_inc_menu_cr.nss:22–58`, `ats_config.nss:41–72` a `ats_inc_cr_comp.nss:134–196,250–263`. Těžba a tavení mají vlastní hody. Při tavení může výjimečně vzniknout bod i při neúspěchu nad triviální hranicí. Stabilní postup posuzuji podle úspěšného tavení.

### Současný craft pro všech 11 řemesel

**Hod a spotřeba v K1** v sešitu uvádí 7 037 vzorků pro konkrétní zručnost. Níže jsou příklady rozdílu mezi výrobou a učením.

| Recept | Zručnost | Úspěch | Bod z jednoho pokusu | Průměr pokusů na bod | Průměr spotřeby na bod |
| --- | ---: | ---: | ---: | ---: | --- |
| Těžba mědi | 25 | 55,00 % | 19,35 % | 5,17 | 5,17 bodu výdrže krumpáče |
| Tavení železa, velký plamen | 95 | 65,55 % | 21,14 % | 4,73 | 4,73 železné rudy |
| Zlatý prsten s lapisem | 95 | 54,15 % | 27,33 % | 3,66 | 5,64 ingotu, 3,24 lapisu a 3,66 formy |
| Velký žlutý plášť | 730 | 84,55 % | 14,23 % | 7,03 | 42,17 velké žluté látky |
| Velký žlutý plášť | 735 | 95,00 % | 0,00 % | — | — |
| Léčitelská výbava +1 | 25 | 54,15 % | 28,41 % | 3,52 | 35,20 jitrocele a 1,91 obinadla |

Referenční vlastnosti postav a souhrnné počty pokusů jsou v [plánu výcviku](vycvik-ats.md#pravidla-postupu) a ve [srovnání řemesel](pruchod-remesly.md). U tavení se bod na triviální rudě může objevit přes neúspěch s šancí 0,595 %. [Tavičský výpočet](taveni-ats.md#jak-funguje-dnešní-k1)

### Krejčovský pilot s kovovou barvou

**Střih určuje hlavní dovednost, látka určuje stupeň.** Lehký, střední a velký střih z rostlinné barvy dávají +3, +6 a +9. Stupeň IV z mithrilu dává +12. Adamantin i myrkandit ve stupni V dávají +15. Celá výbava přispívá nejvýš +45 k jednotlivé dovednosti. [Mapa dovedností a součet s písní](dovednosti.md)

Kovář může pro první zkoušku z jednoho ingotu vyrobit tři úlomky. Krejčí použije jeden úlomek místo květu na jednu dávku kovové barvy. K této barvě přidá jednu ztvrzenou kůži příslušné velikosti. Šití používá už hotovou kovovou látku ve stejném počtu jako příslušný střih. Kov je v nákladech započtený při výrobě barvy.

| Výrobek | Žlutá v K1 | Mithrilový pilot |
| --- | ---: | ---: |
| Barva | 306–320 | 306–370 |
| Látka všech velikostí | 306–330 | 306–380 |
| Velký opasek průzkumníka | 606–635 | 532–630 |
| Velké šermířské rukavice | 656–685 | 551–646 |
| Velké Tiché boty | 686–710 | 562–655 |
| Velký Maskovací plášť | 706–735 | 569–661 |
| Velký kovový Maskovací plášť V | Žlutá je koncová rostlinná látka | Adamantin 675–755, myrkandit 750–800 |

Výběr krejčího prochází `C01–C18`. Pro tři nové barvy je potřeba seznam rozšířit a přidat tři recepty na kovovou barvu a devět předloh látek. Interní čísla 53–55 už patří javoru, akátu a buku. Podkladem jsou `ats_recipes_tail.nss:148–171`, `ats_const_mat.nss:52–67,299–302` a `ats_inc_menu_cr.nss:161–172`.

List **Kovové látky** má 126 záznamů úlomků, barev, látek a výrobků. Pojmenované střihy jsou oddělené podle účelu. Shodné kopie výstroje mají společný výsledný výrobek. Osm kroků výcviku krejčího používá své dosavadní prahy ATS a náklady. U kožené zbroje drží střih základní AC 3 podle `ArmorPart_Torso` a `parts_chest.2da` z `kand_patch_1_71.hak`. Žlutá, mithrilová, adamantinová a myrkanditová látka dává bonus +2/+3/+4/+5. [Účinky lehkých, středních a velkých střihů](remesla.md#krejčovství-a-běžné-dovednostní-řady)

Mithrilový velký střih odpovídá úrovni 20 a plní stupeň IV. Adamantin ve stupni V má úroveň 24 a myrkandit 28. Žlutá a mithrilová příprava látky začínají shodně na 306 ATS. Mithrilová výroba látky má širší učební pásmo a samotné šití končí dřív než nejvyšší adamantinové a myrkanditové střihy.

## Alchymie v K1

Alchymista potřebuje vyučení, **Odolnost a Moudrost alespoň 15** a univerzální pracovní dýku. Moudrost pomáhá úspěchu výroby, Inteligence hodu o bod. Bylina vybírá předlohu a přidává obtížnost k základu receptu. Alchymista běžně spotřebuje bylinu v plném počtu i při nezdaru. Pokročilý přípravek se proto vyplatí hodnotit spolu s cestou ke sběru a dávkou na jeden úspěch. Podklady jsou `ats_adesk_use.nss:28–35`, `ats_recipes_alch.nss:7–90` a `ats_inc_cr_begin.nss:216–289`.

| Řada | Výstupů | Dnešní rozsah ATS | Vstupy na jeden pokus | Dávka při úspěchu |
| --- | ---: | ---: | --- | ---: |
| Léčitelské výbavy | 4 | 10–206 | 10 bylin, obinadlo | **10 sad** |
| Léčivé a očistné lektvary | 15 | 0–286 | 5 bylin, flakon | 1 |
| Lektvary vlastností a vnímání | 15 | 40–316 | 5 bylin, flakon | 1 |
| Ostatní lektvary | 9 | 80–356 | 6 bylin, flakon, netopýří křídlo | 1 |
| Pokročilé lektvary | 15 | 300–571 | 8 bylin, flakon, 2 netopýří křídla, mochomůrka | 1 |
| Alkohol | 8 | 20–296 | 3 byliny, flakon | 1 |
| Jedy | 15 | 40–316 | 5 bylin, základní lihovina | 1 |
| Bomby a vrhací přípravky | 5 | 122–318 | 10 bylin, železný základ na bombu | 1 |
| Polotovary | 4 | 10–55 | Podle výrobku v samostatných receptech níže | 1 |

Násobek u sad vyplývá z `ats_inc_common.nss:38–60`, který předává deset kusů pro `ATS_C_X0…`. U ostatních alchymistických řad předává jeden kus. Výchozí nastavení UTI pro zásobu v inventáři je samostatný údaj. [Tvorba dávky v inventáři](https://nwnlexicon.com/CreateItemOnObject)

### Várky pro postup k 800 ATS

| Pilotní minimum–triviální ATS | Výstup | Vstupy na pokus |
| --- | --- | --- |
| 390–500 | 3× olej na kůže | 3 třezalky, 3 flakony |
| 490–600 | 2× Uzdrav Střední Zranění | 6 kopřiv, 4 jitrocele, 2 flakony |
| 590–700 | 2× Uzdrav Vážná Zranění | 6 meduněk, 4 jitrocele, 2 flakony |
| 690–800 | 2× lektvar proti kletbě | 4 heřmánky, 4 jitrocele, 2 flakony |

Rozpočet používá celé vstupy při úspěchu a ztrátu jednoho kusu první položky při neúspěchu. Várky používají původní předlohy a plánované úrovně sesilatele. [Celá cesta a výnosy alchymie](vycvik-ats.md#alchymie) · [Nové přípravky](alchymie-navrh.md)

## Příloha všech 90 alchymistických výstupů

V **Katalogu K1** vyber ve sloupci Řemeslo hodnotu **Alchymie**. Na listu **Alchymie ATS** jsou postupně změny CL pro všech 51 příslušných lektvarů, stupnice jedů a kandidáti s novými bylinami. [Sešit řemesel ATS](<Kandelábrie I – Finální návrh ATS.xlsx>)

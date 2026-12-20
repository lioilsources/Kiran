# Plán 38: ComCenter pro ovladač a jasné přepínání skinů (zadání pro Opus)

Stav 2026-12-20, ověřeno na `main` (`3d278bcb`, verze 3.10.7 + PR #122). **Jen linie 3.x, rozložení pro desktop a Steam.** Do `release/2.9.x` se neportuje nic. Jednosloupcové rozložení pro telefon s dotykem se nemění.

Zdroj: vlastník hrál 3.10.7 na Steamu s ovladačem (dogfood). Jeho slova jsou v §2, návrh v §3 a §4.

Cíl: hráč s ovladačem v ComCenteru vidí, s čím si hraje, dosáhne na každou věc včetně trezoru a nic není drobné. Výběr skinu nikdy nespustí hru, takže je jasné, kdy poletí kampaň a kdy nekonečná smyčka.

## 1. Kde to stojí (ověřeno v kódu)

### ComCenter (`lib/ui/com_center.dart`, 2 106 řádků)

| Oblast | Dnešní stav | Kde |
|---|---|---|
| Rozložení na desktopu | `_twoColumn` (desktop a šířka ≥ 900): levý sloupec pevných 600 px (STATS, LOADOUT, HANGAR, VAULT pod sebou, roluje), zbytek šířky zabírají skiny v 5 sloupcích | `build`, `_skinColumns` |
| Velikost | žádné škálování. Písmo `_fs(7)` až `_fs(10)`, tedy 11 až 14 px, stejně na 720p i na 4K. Tlačítka UPG/SELL 60 × 48 px | `_fs`, `_button`, `_buttonWidth` |
| Náhled lodi | 110 × 85 px vedle statů | `_buildShipPreview` |
| Kurzor ovladače | `LoadoutCursor`: 4 řádky (FRONT, LEFT, RIGHT, GEN) a spodní lišta. Buňky řádku: čipy zbraní, UPG/BUY, SELL. Třetí oblast jsou skiny přes `GlobalKey` | `lib/ui/loadout_cursor.dart`, `_moveRow`, `_moveCell`, `_enterSkins` |
| Tlačítka ovladače | D-pad a levá páčka pohyb, A potvrdit, X/Y prodat, B skok na tlačítko mise, Start nebo View start mise, LB/RB řádek nahoru a dolů. **Pravá páčka nedělá nic.** | `_pollGamepad` |
| Hangár a trezor | `HangarPanel`: výběr trupu šipkami, čtyři řady socketů (FRONT, SIDE, GEN, HULL), trezor s filtrem a kovárnou. **Jen dotyk a myš: žádný kurzor, žádné klávesy.** Karta modu je `AlertDialog` | `lib/ui/hangar_panel.dart` |
| Popis vybrané věci | jen řádek `poškození × rychlost` pod řadou zbraní. Mod se popíše až v dialogu po klepnutí | `_buildRateLine`, `_showCard` |
| Nápověda | jeden řádek dole (`padControlsHint`), od PR #122 značka ☰ na tlačítku mise | `_buildBottomBar`, `_startKey` |

Data, se kterými návrh počítá:

- `RackKind { front, side, gen, hull }`. Počty socketů podle trupu: FALCON 2/1/1/1, DART 2/0/1/1, BASTION 1/2/1/2, DYNAMO 2/1/2/1, COLOSSUS 3/2/1/2.
- 56 modů (`kMods`), text účinku skládá `ModText.effectLines`.
- `DpsPreview` umí rozdíl DPS pro zbraň (`withDevice`, `chip`), pro mod ne.
- `GamepadState` už nese `rightStickX/Y`. Menu čtou `menuConfirm` (A) a `menuBack` (B nebo View).

### Co chybí

- **G1. Skiny zabírají víc než polovinu obrazovky.** Na 1920 px je to 1 320 px pro skiny a 600 px pro všechno ostatní.
- **G2. Všechno je drobné.** Na televizi nebo Steam Decku se čipy, tlačítka a texty špatně čtou.
- **G3. Do hangáru a trezoru se ovladačem nedá dostat.** Mod nejde nasadit, sundat ani ukovat, trup nejde změnit.
- **G4. Sockety jsou řádky textu, ne místa na lodi.** Není vidět, kam mod patří.
- **G5. Není vidět, co je vybrané a co to dělá.** Popis zbraně, modu, úrovně a trupu chybí nebo je schovaný v dialogu.
- **G6. Jedna páčka dělá všechno.** K tlačítku UPG se musí dojet přes všechny čipy řádku.
- **G7. Staty neukážou dopad předem.** Změna je vidět až po nákupu.

### Skiny a režimy (`lib/ui/skin_selector.dart`, `lib/main.dart`)

„A na skinu“ dělá na třech místech tři různé věci a nikde to není napsané:

| Kde | Co udělá A na skinu | Kde |
|---|---|---|
| Hlavní menu | načte skin a **spustí nekonečnou smyčku** (`_selectAndPlay` → `onPlay` → `_startAsAutoHost`). Tlačítko PLAY neexistuje | `main.dart:980` |
| Pauza → SKINY | načte skin a **pokračuje v rozehrané misi**, ať je to kampaň, nebo smyčka | `main.dart:1062` |
| ComCenter, sloupec skinů | jen přepne skin | `SkinShopSection` |

- **S1. Kampaň je řádek textu pod mřížkou.** V hlavním menu leží CAMPAIGN až pod 24 skiny, obtížností a jazykem. Ovladačem se k ní jede přes šest řad mřížky.
- **S2. Kampaň v jiném skinu nejde zvolit přímo.** `onCampaign` vezme „skin, který je zrovna načtený“. Kdo chce jiný, vybere ho v menu, tím ale spustí smyčku, pak pauza, hlavní menu a dolů na CAMPAIGN. Druhá cesta: spustit uzel kampaně a skin změnit až v ComCenteru nebo v pauze.
- **S3. Mapa kampaně skin přepnout neumí.** `campaign_map.dart` čte skin jen pro barvy. Zpět z mapy vede do hlavního menu, kde A na skinu spustí smyčku, ne kampaň.
- **S4. Stejná obrazovka, jiný výsledek.** Výběr v pauze vypadá stejně jako hlavní menu (titulek SELECT SKIN), jen dělá něco jiného.

## 2. Zadání vlastníka (doslova, 2026-12-20)

> ComCenter - skiny zabírají příliš mnoho obrazovky, stačí 2 sloupce a rolovat dolů; to hlavní se odehrává v 80 % obrazovky; vlevo nahoře stats a hned vedle loadout, který stats mění; pod ním velká změna, loď bude velká a sloty budou tam, kde patří, takže front sloty budou nad ní, side sloty vedle ní a hull a gen pod ní vlevo a vpravo; pod tím bude trezor se všemi itemy a bude se filtrovat podle vybraného slotu, teď tam nejde dokonce ani zajet gamepadem, teď budu jednou páčkou vybírat slot a druhou vhodný item; podobný systém i v loadout, jedna páčka zbraně, druhá akční tlačítka jako upg/sell; dole zbyde spoustu místa na popis vybrané zbraně, itemu, modu, levelu a všeho, co je vybrané, ať je jasné, s čím si hraju; loadout tlačítka a texty musí být větší, je to miniaturní.

> Ještě se podívej na to, jak když jsem v kampani snadno přepínat mezi skiny, přijde mi to krkolomné a nejasné, kdy výběr skinu spustí nekonečný loop a kdy kampaň.

Výklad, se kterým plán počítá: „sloty“ na lodi jsou sockety modů (`RackKind`), „itemy“ v trezoru jsou mody. Řady zbraní (LOADOUT) zůstávají nahoře vedle statů.

## 3. Návrh: ComCenter

### 3.1 Referenční plátno

Nové rozložení se kreslí na plátno vysoké **720 jednotek** a celé se zvětší podle výšky okna (`scale = výška / 720`). Na 1080p je všechno 1,5× větší, na 4K 3×. Šířka plátna je `šířka okna / scale` (1 280 při 16:9, 1 152 při 16:10 na Steam Decku).

Nejmenší velikosti na plátně: běžný text 14, popisky 16, tlačítka 18 tučně. Čip zbraně aspoň 56 vysoký, akční tlačítko 120 × 56, socket 64 × 64, karta modu v trezoru 104 × 72.

Nové rozložení se použije na desktopu, když je plátno aspoň 1 100 široké. Užší okno a telefon dostanou dnešní jeden sloupec beze změny.

### 3.2 Rozložení (plátno 1 280 × 720)

```
┌──────────────────────────────────────────────────────────────┬──────────────┐
│ COMMAND CENTER   pilot   kredity   skóre            (44)     │ SKINY        │
├───────────────┬──────────────────────────────────────────────┤ 2 sloupce    │
│ STATS         │ LOADOUT                                      │ roluje dolů  │
│ HP SH GEN PWR │ FRONT  [čip][čip][čip][čip]   [UPG] [SELL]   │              │
│ DPS  +12      │ LEFT   [čip][čip][čip][čip]   [UPG] [SELL]   │ ┌───┐ ┌───┐  │
│ NEXT WEAPON   │ RIGHT  [čip][čip][čip][čip]   [BUY]          │ │   │ │   │  │
│      (300 š.) │ GEN    [generátor L3 · 450]   [UPG]   (196)  │ └───┘ └───┘  │
├───────────────┴──────────────────────────────────────────────┤ ┌───┐ ┌───┐  │
│ HANGÁR            [F][F]            ← front sockety nad lodí │ │   │ │   │  │
│              [S]  ▲ LOĎ ▲  [S]      ← side vedle lodi        │ └───┘ └───┘  │
│          [H][H]   velká    [G]      ← hull vlevo, gen vpravo │              │
│                   FALCON · perk                       (232)  │              │
├──────────────────────────────────────────────────────────────┤              │
│ TREZOR (filtr: FRONT)  [mod][mod][mod][mod][mod] … [KOVÁRNA] │              │
│                                                       (104)  │              │
├──────────────────────────────────────────────────────────────┤              │
│ POPIS vybrané věci: název, úroveň, čísla, účinky, cena  (80) │              │
├──────────────────────────────────────────────────────────────┴──────────────┤
│ nápověda podle oblasti                [HOST] [JOIN] [☰ LAUNCH MISSION] (64) │
└─────────────────────────────────────────────────────────────────────────────┘
        hlavní část 80 % šířky                                  skiny 20 %
```

Výšky v závorkách jsou rozpočet pro 720. Na Steam Decku (800) dostane 80 navíc popis. Rozpočet je těsný: fáze 0 ho ověří obrázkem, než se cokoli zapojí.

### 3.3 Oblasti a dva kurzory

Čtyři oblasti: **LOADOUT**, **HANGÁR** (loď a trezor dohromady), **SKINY**, **LIŠTA**.

Levá páčka vybírá, **co upravuji**. Pravá páčka vybírá, **čím**. Oba kurzory jsou vidět zároveň, levý bílý rámeček, pravý v barvě akcentu, a každý má malou značku `L` nebo `R`.

| Vstup | LOADOUT | HANGÁR | SKINY |
|---|---|---|---|
| Levá páčka, D-pad | řádek slotu a čip zbraně | socket na lodi nebo trup uprostřed | karta skinu |
| Pravá páčka | akce pro čip pod kurzorem: NASADIT, KOUPIT, UPG, SELL | položka trezoru vhodná do vybraného socketu | rolování |
| A | provede zvýrazněnou akci | nasadí zvýrazněný mod do socketu (obsazený vymění) | použije nebo koupí skin |
| X | prodat nasazenou zbraň řádku | sundat mod ze socketu | |
| Y | | označit mod pro kovárnu | |
| LB / RB | předchozí a další oblast | stejně | stejně |
| B | skok na tlačítko mise (z něj nahoru zpět, kde kurzor byl) | stejně | stejně |
| Start (☰) | start mise odkudkoli | stejně | stejně |

Pravidla:

- Levá páčka přechází mezi oblastmi i přes okraj: dolů z GEN do hangáru, nahoru z front socketů do LOADOUT, vpravo za poslední buňku do skinů, dolů z hangáru na lištu.
- **Najetí levým kurzorem nic nemění.** Čip se jen ukáže v popisu a ve statech (§3.6). Pravý kurzor se sám postaví na nejčastější akci: cizí zbraň KOUPIT, vlastněná nenasazená NASADIT, nasazená UPG.
- Držená páčka opakuje krok (první po 350 ms, další po 120 ms). Dnes je jen jeden krok na vychýlení.
- LB/RB dnes posouvají řádek, nově přepínají oblast. `[X/Y] Sell` v nápovědě zaniká: Y patří kovárně.
- Prodej ovladačem je **podržení X 0,4 s** s plnícím se rámečkem. Krátký stisk nic neprodá. Myš a dotyk prodávají klepnutím jako dnes. (Otázka 3.)
- Klávesnice: šipky a WASD jsou levý kurzor, `Tab` přepíná oblast, `Q`/`E` nebo `[`/`]` krokují pravý kurzor, Enter potvrzuje, Delete sundává a prodává. Myš: všechno jde naklikat, klepnutí na socket nebo čip ho vybere, tlačítka akcí jsou v popisu.

### 3.4 Loď a sockety

Loď je `vesselFramesFor(hull.id)` nakreslená přes celou výšku pásu. Sockety stojí kolem ní:

- **FRONT** v řadě nad přídí (1 až 3).
- **SIDE** po stranách trupu: jeden vlevo, dva po jednom na každé straně, žádný nic (DART).
- **HULL** pod lodí vlevo, **GEN** pod lodí vpravo (1 až 2).
- **Trup** uprostřed je také cíl kurzoru. Když je vybraný, trezor ukáže pět trupů místo modů a A trup nasadí. Zamčený trup ukáže v popisu, čím se odemyká. Šipky ‹ › u trupu zůstávají pro myš.

Navigace mezi sockety je prostorová: krok vede na nejbližší cíl ve směru páčky podle skutečných obdélníků. Model je čistá třída bez widgetů a testuje se pro všech pět trupů (každý socket je dosažitelný, žádná slepá ulička).

Plný socket ukazuje ikonu modu v rámečku barvy rarity, prázdný rámeček přerušovanou čarou a počet modů, které do něj má hráč v trezoru. Mod, který s nasazenou zbraní nefunguje (`_worksHere`), je zašedlý a popis říká proč.

### 3.5 Trezor

- Filtr se řídí levým kurzorem: socket → mody pro jeho rack, trup → trupy, kurzor mimo hangár → všechno. Čipy filtru (ALL, FRONT, SIDE, GEN, HULL) zůstávají pro myš.
- Řazení jako dnes: rarita, pak pořadí v katalogu. Mody, které do socketu nejdou kvůli duplicitě, jsou na konci a zašedlé s důvodem v popisu.
- Poslední buňka je **KOVÁRNA**: `Y` označí mod (nejvýš 3, stejná rarita), A na kovárně kuje. Nahrazuje dlouhý stisk, který ovladač nemá.
- Prázdný filtr řekne, že pro tento slot hráč nic nemá, a jak se mody získávají.
- `AlertDialog` s kartou modu na desktopu končí. Jeho obsah je v popisu (§3.6). Telefon ho má dál.

Pravidla nasazení, sundání, výměny trupu a kování se vytáhnou z `HangarPanelState` do společné třídy bez widgetů (`HangarController`), kterou použije telefon i nové rozložení. Chování na telefonu se tím nesmí změnit.

### 3.6 Popis a náhled ve statech

Spodní pás popisuje věc, na kterou naposledy najel kterýkoli kurzor:

| Věc | Co popis ukáže |
|---|---|
| Zbraň | název a rodina, úroveň z maxima, poškození × rychlost, DPS, spotřeba proti generátoru, cena další úrovně a co přidá, výkupní cena, které mody v racku na ni působí. Varování, když ji generátor neutáhne |
| Mod | název, rarita, prokletí, řádky účinků, pro které rodiny zbraní platí a jestli sedí na nasazenou zbraň, do kterých racků jde |
| Socket | rack, co v něm je, kolik vhodných modů čeká v trezoru |
| Trup | název, perk, násobky HP, štítu, generátoru, obratnosti a zásahové plochy, počty socketů, podmínka odemčení |
| Generátor | úroveň, kapacita, dobíjení, zatížení zbraněmi |
| Skin | název, vlastněný nebo cena |
| Tlačítko mise | sektor nebo uzel kampaně, obtížnost |

V hangáru je popis dvousloupcový: vlevo co je v socketu, vpravo kandidát z trezoru.

**Náhled ve statech:** když pravý kurzor stojí na akci nebo modu, staty ukážou vedle čísla rozdíl (zeleně a červeně): DPS, PWR, HP, SH, GEN. Pro zbraně to `DpsPreview` umí. Pro mody a trupy se přidá výpočet na kopii lodi (`toSaveMap` → dočasná `Vessel`). Když by to bylo drahé nebo nepřesné, fáze 4 to oznámí a rozdíl se ukáže jen u zbraní.

### 3.7 Další nápady (součást plánu, pokud vlastník neřekne jinak)

1. **Výchozí kurzor po otevření** stojí na první zbrani, kterou jde vylepšit za kredity, které hráč má. Když žádná není, na tlačítku mise.
2. **Nápověda podle oblasti** místo jednoho řádku pro všechno: v LOADOUT mluví o zbraních, v hangáru o modech.
3. **Značka tlačítka na každém ovládacím prvku**, na který se vztahuje (A na zvýrazněné akci, X u socketu s modem, Y u kovárny).
4. **Odznak NEW** na modech získaných od poslední návštěvy ComCenteru.
5. **Zvuk** pro krok kurzoru, potvrzení a odmítnutí, pokud skin takové zvuky má. Nové zvuky se negenerují.
6. **Odmítnutí je vidět:** akce, na kterou nejsou kredity, zatřese tlačítkem a popis řekne, kolik chybí. Dnes se nestane nic.

Mimo plán: ikony tlačítek PlayStation (hra neví, jaký ovladač drží), psaní jména pilota ovladačem, automatické nasazení nejlepší výbavy.

## 4. Návrh: skiny a režimy

Pravidlo pro desktop a ovladač: **výběr skinu nikdy nic nespouští.** Skin je vzhled, režim je tlačítko.

### 4.1 Hlavní menu

- Nahoře řada režimů jako velká tlačítka se stavem: `KAMPAŇ · uzel 7/20`, `NEKONEČNÁ · sektor 3`, `ARÉNA`. Kurzor začíná na naposledy hraném režimu.
- Pod ní mřížka skinů. A na skinu ho načte a označí `AKTIVNÍ`, menu zůstává otevřené. Nevlastněný skin se kupuje jako dnes.
- Start (☰) spustí zvýrazněný režim odkudkoli, i z mřížky.
- Obtížnost, jazyk a konec hry zůstávají v patičce.
- Nápověda dole: `[A] vybrat  [☰] spustit <režim>  [LB/RB] režim`.
- Telefon s dotykem se nemění: klepnutí na skin dál rovnou hraje (plán 32, rychlý start).

### 4.2 Mapa kampaně

- `Y` otevře výběr skinu. A skin použije a vrátí na mapu, B vrátí beze změny. Mapa se přebarví podle nového skinu.
- Řádek nápovědy na mapě: `[A] start  [Y] skin  [B] menu`.
- B z mapy vede do hlavního menu s kurzorem na tlačítku KAMPAŇ, takže A vrátí zpět.

### 4.3 Výběr skinu v pauze

- Titulek říká, co se stane: `ZMĚNIT SKIN` a pod ním `[A] použít a pokračovat  [B] zpět`.
- Chování se nemění.

Skin zůstává jeden pro celou hru (`selected_skin`). Kampaň si vlastní skin nepamatuje (otázka 5).

## 5. Fáze

Každá fáze je jeden PR do `main`. Po zeleném CI jde build na Steam větev `beta` a vlastník dostane seznam, co zkusit.

| Fáze | Obsah | Řeší |
|---|---|---|
| 0 | Statická maketa nového rozložení se skutečnými daty, bez ovládání. Obrázky z testu pro 1280×720, 1280×800 a 1920×1080 ve dvou skinech (jeden s pixelovým písmem). Poslat vlastníkovi a **počkat na souhlas s rozložením**. | |
| 1 | Referenční plátno a škálování, nové rozložení, skiny ve 2 sloupcích, větší čipy a tlačítka, pás popisu se základním obsahem. Kurzor zatím dnešní. | G1, G2, G5 |
| 2 | Model oblastí a dvou kurzorů, pravá páčka v LOADOUT, opakování páčky, LB/RB, podržení pro prodej, nápověda podle oblasti. | G6 |
| 3 | `HangarController`, loď se sockety, trezor ovladačem, výběr trupu, kovárna. | G3, G4 |
| 4 | Plný obsah popisu, náhled rozdílu ve statech, body z §3.7. | G5, G7 |
| 5 | Hlavní menu s režimy, skin na mapě kampaně, titulek v pauze. | S1 až S4 |

Fáze 5 na ostatních nezávisí a může jít kdykoli po fázi 0. Fáze 3 potřebuje fázi 2.

## 6. Testy

- **Rozložení:** `testWidgets` pro 1280×720, 1280×800, 1920×1080 a 2560×1440, jazyky en, cs, de, ru, ja, všech pět trupů, plný trezor (56 modů). Žádné přetečení, žádný text pod 14 jednotek plátna.
- **Obrázky pro fázi 0:** test s načtenými písmy hry (jinak jsou místo textu obdélníky) vykreslí obrazovku do PNG. Aplikace se na vývojovém stroji nespustí, obrázek z testu je jediný náhled.
- **Navigace:** čistý model oblastí a kurzorů jako `loadout_cursor_test.dart`: každá buňka je dosažitelná, přechody přes okraj, pět trupů.
- **Ovladač přes kanál** (`com.tyrian/gamepad`, vzor `test/com_center_pad_test.dart`): pravá páčka vybere UPG a A vylepší; levá na socket, pravá na mod, A nasadí; X sundá; krátké X neprodá, držené prodá; Y třikrát a kovárna ukuje; LB/RB přepne oblast; Start spustí odkudkoli; tlačítko držené z letu nic neudělá.
- **Telefon beze změny:** stávající testy `com_center_layout_test.dart` pro 375 pt a `loadout_inventory_test.dart` projdou bez úprav.
- **Skiny a režimy:** A na skinu v hlavním menu na desktopu nezavolá `onPlay`; Start zavolá režim pod kurzorem; `Y` na mapě otevře výběr a A vrátí na mapu; na telefonu klepnutí na skin dál hraje.
- **Brána před pushem** v `tyrian_mobile/`: `flutter analyze --no-fatal-infos` a `flutter test`.

Po buildu fáze 2 a 3 na Steam `beta` napsat vlastníkovi:

1. ComCenter na televizi: přečtu čipy a tlačítka z gauče?
2. Levou páčkou najedu na zbraň, pravou na UPG, A vylepší. Staty ukázaly rozdíl předem.
3. RB do hangáru. Levou páčkou socket nad lodí, trezor ukáže jen mody pro něj.
4. Pravou páčkou mod, A ho nasadí. X ho sundá.
5. Kurzor na trup uprostřed: trezor nabídne trupy, A přesedne.
6. Y na třech modech stejné rarity, A na kovárně.
7. ☰ spustí misi odkudkoli.
8. Steam Deck: dotyk na obrazovce pořád funguje.

## 7. Otázky na vlastníka

1. **Myš a klávesnice na desktopu dostanou stejné nové rozložení?** Doporučení: ano, desktop má jedno rozložení a všechno v něm jde naklikat. Druhá možnost je nové rozložení jen s ovladačem v ruce, pak se udržují dvě.
2. **Telefon s připojeným ovladačem (na šířku).** Doporučení: zatím dnešní sloupec, obrazovka 390 bodů na výšku je na nové rozložení malá. Druhá možnost je zmenšená verze v další fázi.
3. **Prodej ovladačem podržením X.** Doporučení: ano, páčkou se snadno přejede. Druhá možnost je okamžitý prodej jako dnes.
4. **Hlavní menu: skin jen vybere, režimy jsou tlačítka (§4.1).** Doporučení: ano. Druhá možnost je nechat menu být a přidat jen skin na mapu kampaně (§4.2).
5. **Vlastní skin pro kampaň.** Doporučení: ne, jeden skin pro celou hru. Druhá možnost: kampaň si pamatuje skin zvlášť od nekonečné smyčky.

Fáze 0 na odpovědích nestojí. Fáze 1 potřebuje odpověď 1, fáze 2 odpověď 3, fáze 5 odpovědi 4 a 5.

## 8. Pravidla práce

Platí pravidla z plánu 31 §5 a §6, z plánu 32 §6 a z plánu 36 §7. Navíc:

- **Telefon se nemění.** Jednosloupcové rozložení, klepání a dlouhý stisk v hangáru zůstávají. Testy pro 375 pt projdou bez úprav.
- **Žádná herní čísla.** Ceny, úrovně, sockety, účinky modů a parita s VB6 se nemění. Mění se jen obrazovka.
- **Jedno místo pro pravidla.** Nákup, vylepšení, prodej a nasazení volají stejné metody jako dnes (`_buy`, `_upgradeSlot`, `_sellSlot`, `fitMod`, `unfitMod`, `setHull`). Nové rozložení nesmí mít vlastní kopii pravidel.
- `com_center.dart` už má přes 2 000 řádků. Nové věci patří do `lib/ui/comcenter/` (model kurzorů, loď se sockety, trezor, popis). Starý soubor si nechá telefon.
- Menu čtou `menuConfirm` a `menuBack`, nikdy `buttonA` a `buttonB` přímo. Stav `_prev…` začíná na `true`, aby tlačítko držené z letu neplatilo.
- Texty jdou do všech ARB souborů. Názvy modů a trupů se nepřekládají.
- Telemetrie `ComCenterAction` hlásí stejné akce jako dnes.
- `saveVersion` se nezvedá.
- Webové demo se musí dál sestavit.

## 9. Kdy stát a ptát se

- Po fázi 0: bez souhlasu vlastníka s obrázkem se rozložení nezapojuje.
- Merge PR, tag, zvednutí verze, vydání na Steam do `default`.
- Když rozpočet výšky z §3.2 na 720 nevyjde ani po úpravě a něco by muselo zmizet.
- Když by vytažení `HangarController` změnilo chování na telefonu.
- Když náhled rozdílu pro mody (§3.6) dává jiná čísla než skutečné nasazení.
- Před fázemi, které čekají na odpověď z §7.

## 10. Zadání do chatu

> Implementuj podle `tyrian_mobile/Prompts/38-PLAN-comcenter-gamepad.md`. Začni fází 0: statická maketa nového rozložení a obrázky z testu pro tři rozlišení a dva skiny. Pošli mi je a počkej na souhlas. Pak fáze po jedné na vlastních větvích, po zeleném CI PR a build na Steam beta. PR nemerguj a před fázemi, které čekají na odpověď z §7, se zeptej.

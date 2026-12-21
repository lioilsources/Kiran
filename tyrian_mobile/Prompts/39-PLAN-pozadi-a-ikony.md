# Plán 39: Pozadí s variantami a rostoucí hustotou, výrazné ikony v ComCenter (zadání pro Opus)

Stav 2026-12-21, ověřeno na `main` (`bb2ff36a`, verze 3.11.0) a na `release/2.9.x` (verze 2.10.8). **Obě linie** (rozhodnutí vlastníka, §9): vyvíjí se na `main` pro všech 24 skinů, potom se pozadí a ikony zbraní přenesou do 2.x pro jejích 14 skinů (§5, fáze 7). Ikony modů jsou jen ve 3.x, linie 2.x mody nemá.

Zdroj: zadání vlastníka v §2. Čísla v §1 jsou změřená na dnešních assetech skripty v `pipeline/tools/bgcheck/`.

Cíl: pozadí se během hry neopakuje po pár sekundách, s každým levelem je hustší, nikdy nemá barvu nepřátel a nikde v něm není vidět ostrý přechod. V ComCenter jsou zbraně a mody poznat na první pohled.

## 1. Kde to stojí (ověřeno v kódu)

### Pozadí ve hře

| Oblast | Dnešní stav | Kde |
|---|---|---|
| Vrstvy | 4 vrstvy: 0 obloha (neprůhledná), 1 mlhovina, 2 prach, 3 trosky. Každá se kreslí s 60 % krytím (`0x99`) přes černou (`backgroundColor()` je `0xFF000000`) | `lib/rendering/parallax_bg.dart` |
| Rychlosti | `_speeds = [0.5, 1.0, 2.0, 3.5]` × 40 fps = 20, 40, 80, 140 px/s | tamtéž |
| Dlaždice | obrázek 512 × 1024, ve hře široký 632 px (pole 600 + 2 × 16 na náklon), tedy vysoký 1 264 px. Jedna dlaždice proletí za 63, 32, 16 a 9 s | `_layerScale` |
| Opakování | **jedna dlaždice na vrstvu**, opakuje se donekonečna, každá druhá zrcadlově převrácená. Šev tónem nevznikne, ale vzniká osa souměrnosti a každá druhá scéna je vzhůru nohama | `render`, `_drawLayer(mirrored:)` |
| Duel | `_renderTurned` otáčí vrstvy s lodí a dlaždice zrcadlí ve sloupcích i v řadách | tamtéž, Prompts/30 §8.3 |
| Zóny | 7 zón, zóna = level − 1 (`BgZones.forLevel`), level 8+ zůstává na zóně 6 a tónuje se do rudé (`tintFor`) | `lib/rendering/bg_zones.dart` |
| Levely a části | 7 levelů, každý 3 části po asi 60 s (Deep Core má 2). Mise kampaně je jedna část | `lib/systems/sector.dart` `_parts`, `lib/systems/campaign.dart` |
| Načítání | `loadZoneBackgrounds(zone)` načte 4 obrázky a vymění je najednou. Hledá `layer_<i>_z<zóna>.webp`, pak `layer_<i>.webp`, pak `.png` | `lib/services/asset_library.dart` |
| Změna zóny | výměna všech čtyř vrstev v jednom snímku | `requestZoneBackgrounds` v `tyrian_game.dart` |
| Assety | 24 skinů, 659 souborů, 61 MB. Průměr na soubor: vrstva 0 má 41 kB, vrstvy 1 až 3 mají 105 až 121 kB | `assets/skins/*/backgrounds/` |

Za jednu misi (60 s) tedy hráč vidí asi 1,6 dlaždice oblohy, 2,5 mlhoviny, 4,4 prachu a **7 opakování téže dlaždice trosek**.

### Pipeline a výběr

| Oblast | Dnešní stav | Kde |
|---|---|---|
| Zadání vrstev | `backgroundLayers` (popis vrstvy, `perZone`) a `backgroundZones` (7 × `zoneDesc` + `dangerMood`). Vrstvy 2 a 3 nejsou `perZone` | `pipeline/internal/generator/assets.go` |
| Průhlednost | vrstvy 1 až 3 dostávají alfu z jasu (`AlphaFromLuminance`), proto zadání `isolatedOnBlack` | `assets.go`, `pipeline/SKILL.md` |
| Šev | `FlattenVerticalTone` (srovná tón shora dolů) a `FoldSeam` (prolne spodní okraj do horního), měření `EdgeToneGap` | `pipeline/internal/postprocess/seam.go` |
| Zapečení | `cmd/bakebg` bere plán `[{skin, name, src, seam}]`, výběr je v `pipeline/selections/backgrounds/<skin>.json` | `pipeline/cmd/bakebg` |
| Picker | artefakt **„Kirian pozadí levelů“** (https://claude.ai/artifact/UhuiyXsUjZ5J6gcGeMdNEc, veřejný). Soubory `index.html`, `manifest.json`, `sheets/<skin>_L<n>.webp`. Výběr ukládá do kolekce `bgpicks`. **Zdroják pickeru v repu není**, žije jen v artefaktu | `read_artifact`, `list_files` |
| Náhled v pickeru | dvě kopie pod sebou bez zrcadlení a bez nepřátel, tedy už dnes neodpovídá hře | `drawView` v `index.html` |
| Sady v pickeru | A (původní), B (éra), S1 až S4 (FLUX.1-schnell). S3 je obloha zadaná jako „satelitní mapa povrchu shora“ | úvod pickeru |

### Změřeno: hustota neroste

`pipeline/tools/bgcheck/bgdensity.py`, medián přes 24 skinů, zóny 0 až 6:

| Vrstva | Pokrytí (alfa > 0,25) v % | Poznámka |
|---|---|---|
| 1 mlhovina | 5, 6, 20, 25, 29, 38, **23** | poslední zóna padá |
| 2 prach | 3, 4, 6, 4, 4, 10, 6 | prakticky rovná čára |
| 3 trosky | 7, 5, 6, 10, 11, 19, 7 | nahoru a dolů |
| 0 obloha (energie hran) | 4,0 · 7,5 · 4,2 · 9,5 · 10,3 · 10,1 · 11,6 | |

Mezi skiny je ve stejné zóně rozptyl 0 až 72 %. Vrstvy 2 a 3 mají na skin v průměru jen 3 různé obrázky na 7 zón.

### Změřeno: pozadí má barvu nepřátel

`pipeline/tools/bgcheck/bgcontrast.py`: podíl plochy složeného pozadí (4 vrstvy po 60 % přes černou), která je do ΔE 25 od barvy nepřátel (`sprites/falcon*.png`, sytější polovina pixelů, medián v Lab).

| Skin | Odstín nepřátel | Kolize v % po zónách 0 až 6 |
|---|---|---|
| luftrausers | 35° | 99, 90, 87, 86, 98, 90, 99 |
| zaxxon | 239° | 98, 85, 68, 85, 50, 56, 18 |
| gradius_v | 234° | 29, 85, 43, 23, 78, 41, 22 |
| axelay | 213° | 7, 75, 29, 12, 16, 20, 16 |
| nuclear_throne | 31° | 27, 30, 3, 60, 27, 47, 25 |
| fantasy_zone | 307° | 18, 31, 35, 31, 49, 43, 9 |
| rtype | 359° | 2, 5, 8, 7, 39, 39, 12 |
| lords_of_thunder | 30° | 5, 8, 1, 5, 4, 32, 5 |

Dalších 5 skinů má 10 až 25 % aspoň v jedné zóně (star_fox, river_raid, tyrian_dos, default, abadox). Zbylých 11 je nejvýš na 5 % všude. Dva vzorce: (a) pozadí i nepřátelé berou stejnou základní barvu skinu (luftrausers, zaxxon, gradius_v), (b) `dangerMood` tlačí pozdní zóny do rudé a oranžové, kde už jsou teple zbarvení nepřátelé (rtype 39 % v zónách 4 a 5, lords_of_thunder 32 % v zóně 5, nuclear_throne 60 % v zóně 3).

### Ikony v ComCenter

| Věc | Dnešní stav | Kde |
|---|---|---|
| Čip zbraně | sprite střely ze hry v rámečku **18 × 18 px**. Vulcan je tenká čárka, blaster skoro není vidět | `lib/ui/comcenter/loadout_panel.dart:222` (`SpritePainter(sprite, fit: true)`) |
| Barva rodiny | bubble modrá, vulcan oranžová, blaster fialová, star žlutá, laser tyrkysová | `lib/ui/comcenter/weapon_look.dart` |
| Ikony modů | 55 modů, list `ui/mod_icons.webp` (buňka 128 px) + `mod_icons.json` ve všech 24 skinech. V trezoru se kreslí 32 px (kompaktně 26), v socketu 50 (38) | `ModIcon` v `ship_panel.dart`, `ModIconPainter` v `hangar_panel.dart`, `pipeline/cmd/modicons` |
| Proč jsou nevýrazné | v jednom skinu mají všechny stejný odstín, většina má stejnou siluetu (kruh s prstencem) a tenké linky, které se ve 32 px slijí | list skinu `default` |
| Zadání ikon modů | **není v `main`**. Leží necommitnuté v hlavním checkoutu na větvi `feat/mod-icons` (`assets.go`, `prompts.go`, `prompts_test.go`, `cmd/variantsheet`). Viz §9, otázka 3 | `git diff` v hlavním checkoutu |
| Pickery | „Kirian ikony módů“ (novější) a „Kirian ikony modů“, kolekce `modpicks` | `list_artifacts` |

### Linie 2.x (`release/2.9.x`, verze v obchodech)

| Oblast | Stav |
|---|---|
| Skiny | 14: asteroids, blazing_lazers, default, galaga, geometry_wars, gradius_v, ikaruga, luftrausers, nex_machina, nuclear_throne, river_raid, rtype, space_invaders, tyrian_dos |
| Pozadí | starší sada než na `main`: 271 souborů, 16,3 MB, stejné názvy `layer_<i>_z<Z>.webp` |
| Renderer | `parallax_bg.dart` a `bg_zones.dart` existují, stejné rychlosti a 60 % krytí. **Dvě kopie téže dlaždice pod sebou, bez zrcadlení i bez prolnutí**: kde obrázek sám nenavazuje, je ostrý šev. Duel tu není |
| Hra | na výšku, pole je vysoké podle telefonu, takže styk dlaždic je na obrazovce skoro pořád |
| Levely | stejné části (`_parts`), kampaň není |
| ComCenter | čip zbraně kreslí sprite střely ve **14 px** (`_familyIcon` v `lib/ui/com_center.dart`). Mody, trezor a sockety nejsou |
| Pipeline | `bakebg` ani `seam.go` tu nejsou. Assety se pečou z `main` a do 2.x se kopírují |
| Velikost | assety 143 MB, AAB buildu 120 má 150 MB. Základní modul na Google Play smí mít nejvýš 200 MB ke stažení |

## 2. Zadání vlastníka (doslova, 2026-12-21)

> Pozadí v Kirianu není dokonalé, přidej víc variant pro každou vrstvu/level s tím, že s nárůstem levelu se zahušťuje. Prompty podle názvu levelu jsou ok - nízký přelet, kaňon, přistávací plocha, outer space apod. Uprav artefakt. Použij L40S která se teď fláká. Dodělej taky items a bullets v ComCenter jsou nevýrazné - všechny skiny. Pozadí by mělo mít jinou barvu než enemies, jinak se ztrácí. Pozor na přechody, bottom a top pozadí nesmí mít hard přechod, vypadá to blbě.

Výklad: „items“ jsou ikony modů (trezor, sockety), „bullets“ jsou střely na čipech zbraní. Střely přímo ve hře se nemění.

Na otázky 1 až 4 z §9 vlastník odpověděl tentýž den: „1 b 2 a 3 a 4 a“.

## 3. Návrh: pozadí

### 3.1 Pás místo jedné dlaždice

Každá vrstva má pro danou misi **pás**: pořadí dlaždic, které jdou za sebou, všechny nastojato (žádné zrcadlení v řadách).

| Vrstva | Z čeho je pás | Kolik dlaždic na skin |
|---|---|---|
| 0 obloha | 3 scény levelu (§3.2). Mise části I začíná scénou I, pokračuje II, III a dokola | 20 (6 × 3 + 2) + 1 náhradní pro level 8+ |
| 1 mlhovina | 3 varianty na level, začíná tou s číslem části, dokola | 21 |
| 2 prach | zásobník podle stupně hustoty (§3.3), 3 varianty na stupeň | 12 |
| 3 trosky | zásobník podle stupně hustoty, 4 varianty na stupeň | 16 |

U vrstev 2 a 3 se pořadí míchá podle indexu sektoru (stejný sektor, stejné pořadí) a tatáž dlaždice nejde dvakrát po sobě. Level 8 a výš cyklí scény levelu 7 a dál se tónuje.

Soubory: `layer_0_z<Z>_<a|b|c>.webp`, `layer_1_z<Z>_<a|b|c>.webp`, `layer_2_d<G>_<n>.webp`, `layer_3_d<G>_<n>.webp`. Pásy popisuje `backgrounds/strips.json` (píše ho `bakebg`), aby hra nehádala, co existuje. Kde nový soubor nebo `strips.json` chybí, platí dnešní řetěz (`layer_<i>_z<Z>.webp` → `layer_<i>.webp` → `.png`) jako pás o jedné dlaždici. Díky tomu jde renderer vydat dřív než nové obrázky a skiny se dají doplňovat po jednom.

Velikost: 70 obrázků na skin místo 28, podle dnešních průměrů asi 6,2 MB na skin, tedy **asi 150 MB místo 61 MB**. Rozpočet je **110 MB**. Když se nevejde, sniž kvalitu WebP u vrstev 2 a 3 (jsou rychlé a ztlumené), pak uber čtvrtou variantu trosek. Scény oblohy neubírej, jsou nejlevnější (0,9 MB na skin).

Linie 2.x má vlastní, přísnější rozpočet: **40 MB** na pozadí 14 skinů (dnes 16,3 MB), protože AAB už má 150 MB ze 200. Renderer je v obou liniích stejný, liší se jen data ve `strips.json`: obloha zůstává na 3 scénách na level, mlhovina má 2 varianty na level, prach 2 a trosky 3 na stupeň. Zbytek dorovnej nižší kvalitou WebP nebo rozlišením 384 × 768 u vrstev 2 a 3 (renderer měří šířku obrázku, jiné rozlišení mu nevadí).

### 3.2 Scény podle názvu levelu

Všechny scény jsou **pohled kolmo shora**, který se dá posouvat. Horizont, okraj planety ani obzor do dlaždice nepatří (zkušenost ze sad S1 až S3: model po něm sáhne, kdykoli to zadání dovolí, a je z toho šev). Zadání zůstává doménově neutrální, slovo pro prostředí dodá `SceneNoun` skinu, aby tabulka sloužila i `river_raid` a `luftrausers`.

| Level | Název ve hře | Scéna I | Scéna II | Scéna III |
|---|---|---|---|---|
| 1 | System Perimeter | otevřený prostor (outer space), skoro prázdno | totéž s jedním velkým měkkým útvarem v dálce | první bóje a řídké drobky |
| 2 | Inner Zone | pás balvanů shora | vytěžené pole: řezané bloky, hlušina, opuštěné stroje | pole ledových střepů |
| 3 | Planet Perimeter | prstenec shora: soustředné pruhy ledu a kamení | vršky mraků shora | pobřeží z velké výšky |
| 4 | Planet Patrol | obranná síť na zemi: značení, majáky | kaňon: rozvětvená síť roklí | radarové pole a hlídková základna |
| 5 | Planet Orbit | nízký přelet nad krajinou, velké tvary | hluboký kaňon a hřebeny | přistávací plocha: stání, pojezdové čáry |
| 6 | Industry Zone | rafinerie shora: potrubí, nádrže | lávové kanály a slévárna | doky a překladiště |
| 7 | Deep Core | trhlina, anomálie krvácející světlem | útroby jádra: žíly a tunely | nemožná geometrie (pro level 8+) |

Pasti, které už jsou zaplacené: jedno rovné koryto dá svislý pás přes celou výšku (`river_raid` v S3 a S4), proto „rozvětvená síť“. V obrázku nesmí být lodě, střely ani paprsky (S2: galaga, gradius_v, rtype, twinbee). Přistávací plocha je prázdná.

Názvy scén jsou návrh. Vlastník je uvidí v pilotu a může je přepsat.

### 3.3 Hustota roste s levelem

Stupeň hustoty `BgZones.densityFor(level)`: level 1 a 2 má stupeň 0, level 3 a 4 stupeň 1, level 5 a 6 stupeň 2, level 7 a výš stupeň 3. Hustotu nese obrázek, renderer nic nepřikresluje.

Cílová pokrytí (podíl pixelů s alfou nad 0,25 po zapečení, tolerance ±25 % hodnoty). Jsou to výchozí čísla, v pilotu je zkalibruj podle oka vlastníka:

| | Stupeň 0 | Stupeň 1 | Stupeň 2 | Stupeň 3 |
|---|---|---|---|---|
| Vrstva 2 prach | 4 % | 8 % | 13 % | 20 % |
| Vrstva 3 trosky | 3 % | 6 % | 10 % | 15 % |

Vrstva 1 po levelech: 6, 10, 15, 20, 26, 32, 38 %. Vrstva 0: energie hran neklesá s levelem. Součet pokrytí všech vrstev musí být u každého levelu vyšší než u předchozího, ve všech skinech. V zadání počet a velikost prvků piš čísly („3 to 5 small fragments“ až „25 to 40 fragments of mixed sizes“), slovo „dense“ samo nestačí.

Strop: i při stupni 3 musí projít kontrola barvy (§3.4). Hustší pozadí nesmí být důvod, proč zmizí nepřítel.

### 3.4 Jiná barva než nepřátelé

1. **Měření.** Nový `pipeline/cmd/bgcheck` (Go, metrika podle `tools/bgcheck/bgcontrast.py`): barva nepřátel ze spritů `falcon*` a ze spritů nepřátelských střel (dohledej přes `spawnEnemyProjectile`), složené pozadí tak, jak ho kreslí hra, včetně tónování levelu 8+. Výstup: kolize v %, medián ΔE, medián jasu.
2. **Mez.** Kolize nejvýš 15 % u každého levelu každého skinu (dnes až 99 %) a medián ΔE aspoň 30.
3. **Zadání.** `SkinDef` dostane barvy nepřátel slovy (z měření). Do zadání pozadí přijde věta, že tyhle barvy v obrázku nejsou, hned u popisu prvků (zkušenost z `isolatedOnBlack`: omezení v pozdější větě k prvkům nedolehne). Pozadí stojí na vedlejších barvách palety skinu, tmavších a méně sytých.
4. **Rampa nebezpečí.** `dangerMood` dnes končí v rudé. Skin, jehož nepřátelé jsou do 40° od červené nebo oranžové, dostane studenou rampu (od tyrkysové přes fialovou k jedovatě zelené). Totéž pro tónování levelu 8+: `BgZones.tintFor` dostane skin a pro tyto skiny jiný cílový odstín.
5. **Jednobarevné skiny** (space_invaders, solar_striker, luftrausers): odstínem se oddělit nedají. Odděluje jas: medián jasu pozadí aspoň o 25 L* jinde než nepřátelé. U světlých světů (fantasy_zone, twinbee, luftrausers) klidně světlejší pozadí a tmavší nepřátelé, ne naopak za každou cenu.
6. **Když obrázek nevyjde:** nejdřív nový pokus (generování je loterie, to ukázala každá dosavadní dávka), teprve pak posun odstínu nebo jasu při zapečení (`bakebg`, nová volba). Zadání kvůli jednomu obrázku nepřepisuj.

### 3.5 Přechody

Tři místa, kde dnes je nebo by nově vznikl ostrý přechod:

**a) Mezi dlaždicemi v pásu.** Sousední dlaždice se překrývají pruhem 12 % výšky (asi 150 px ve hře) a prolnou se. Okraje se změkčí **jednou při načtení** (obrázek do `PictureRecorder`, svislý přechod alfy přes `BlendMode.dstIn`, `toImage`), ne `saveLayer` v každém snímku.

Pozor na past: vrstva se kreslí s 60 % krytím. Dvě poloprůhledné dlaždice přes sebe dají uprostřed pruhu tmavší pás (0,51 místo 0,60 jasu). Proto:
- **vrstva 0**: dlaždice kresli neprůhledně, změkči jen spodní okraj horní dlaždice a kresli odspodu nahoru. Ztlumení na 60 % přesuň z alfy do barevného filtru (`modulate`, spolu s tónováním levelu). Přes černou je to totéž, jen bez propadu;
- **vrstvy 1 až 3**: změkči oba okraje, horní dlaždice nabíhá, spodní dobíhá.

**b) Tón mezi scénami.** Scény jednoho levelu musí mít na styku podobný tón, jinak je prolnutí vidět jako schod jasu. `bgcheck` měří rozdíl spodního pruhu horní dlaždice a horního pruhu spodní (jako `EdgeToneGap`), mez 12 jako v pickeru. `FlattenVerticalTone` poběží na každé obloze, ne jen na těch se `seam: true`.

**c) Změna levelu a skinu.** Když se sektor změní za letu, nové dlaždice se zařadí do pásu a přijedou shora přes stejné prolnutí, vrstvy se nevymění najednou. Když hráč přichází z ComCenter, z mapy nebo z pauzy, pás začne rovnou nový (střih není vidět). Projdi všechna volání `setLevel`, `loadLayers` a `loadZoneBackgrounds` a u každého rozhodni, který případ to je.

Zachovej: pořadí kroků při výměně obrázků v `AssetLibrary` (komentář o „Cannot use a disposed Image“), `generation`, posun vrstev při náklonu (`bankParallaxShift`) a `_renderTurned` pro duel (řady z pásu, sloupce dál zrcadlově). Dekódovaných dlaždic nejvýš 16 najednou.

### 3.6 Generování na L40S

- Okno na GPU si vyžádej frontou L40S a spojení tunelem podle privátních pravidel (`infra.md`). Adresy, aliasy ani cesty stroje do repa nepiš, repo je veřejné. Po dávce okno uvolni.
- Model a zadání jako sada S3: `go run ./cmd/generate -asset-type background -comfyui-preset schnell`, 4 pokusy na obrázek. Dávku přes 10 minut pouštěj `nohup` + `disown` s logem a PID, výstup do `pipeline/output/bg_c/`.
- Automatický výběr z pokusů: `bgcheck` vyřadí šev nad 12, horizont, široký svislý pás, pokrytí mimo pásmo stupně a kolizi nad 15 %. Z prošlých bere nejlepší skóre. Co neprojde ani jedním pokusem, dostane dalších 4, zadání se nemění. Detektory horizontu a pásu z S3 v repu nejsou, napiš je znovu a otestuj na obrázcích, které S3 vyřadila.
- Rozsah: 70 obrázků × 4 pokusy = 280 na skin, 6 720 celkem. Čas změř na pilotu a zapiš do logu dávky.

### 3.7 Artefakt „Kirian pozadí levelů“

Uprav stávající artefakt (stejná adresa, je veřejný, takže každé uložení potřebuje `shared_live: "public"` a název). Zdroják tentokrát ulož do repa: `pipeline/tools/bgpicker/` (`index.html` a skript, který z výstupu dávky složí listy a `manifest.json`).

- Členění: skin, level, scéna, vrstva. Nová sada má značku **V**. Staré sady zůstávají k porovnání, značka „ve hře“ taky.
- Náhled přehrává skutečný pás tak, jak ho kreslí nový renderer: dlaždice nastojato, prolnutí 12 %, rychlosti a 60 % ztlumení ze hry.
- Přepínač **nepřátelé**: přes náhled letí sprity nepřátel a jejich střel daného skinu. Kolizi barev musí být vidět okem, ne jen v čísle.
- Pruh „celý run“: 7 levelů vedle sebe, aby bylo vidět, že pozadí houstne.
- Pod každou variantou čísla z `bgcheck`: šev, hustota, kolize, jas. Co je mimo mez, červeně.
- Výběr do kolekce `bgpicks` pod novým klíčem (`v2`), staré výběry nepřepisuj. Tlačítko „Zkopírovat výběr“, poznámka a „Skin hotový“ zůstávají.
- Předvybraná je varianta, kterou vybrala automatika. Vlastník mění jen to, co se mu nelíbí.

### 3.8 Zapečení

`bakebg` a `pipeline/selections/backgrounds/<skin>.json` dostanou druhou verzi schématu (pásy, stupně hustoty, zdroj každé dlaždice). `bakebg` zapíše `strips.json`, vypíše velikost skinu a součet a skončí chybou, když je součet nad rozpočtem. Dlaždice, které už žádný pás nepoužívá, smaž (staré `layer_<i>_z<Z>.webp` až poté, co má skin celý nový pás).

## 4. Návrh: ikony v ComCenter

### 4.1 Zbraně

Nový list `ui/weapon_icons.webp` + `.json` na skin, stejný formát jako ikony modů (`cmd/modicons` zobecni volbou druhu). 6 ikon: pět rodin a generátor.

- Motiv: střela dané rodiny **v letu**, ve stylu skinu, jedna tučná silueta přes 70 až 85 % buňky, 2 až 3 plné barvy s tmavým obrysem, žádné tenké linky, žádný rámeček v obrázku. Hlavní barva je barva rodiny z `WeaponLook`, aby čip a ikona říkaly totéž.
- Kreslení: nový widget ikony zbraně, **40 px** v plném plátně (čip vysoký 56) a **30 px** v kompaktním (čip 44), na destičce v barvě rodiny.
- Záloha: skin bez listu ukáže dnešní sprite střely, ale ve stejné velikosti a na stejné destičce.
- Linie 2.x: stejný list, kreslí ho `_familyIcon` (dnes 14 px). Velikost zvol podle výšky čipu ve 2.x, nejméně 28 px.
- Rozsah: 6 ikon × 3 pokusy × 24 skinů = 432 obrázků.

### 4.2 Mody

Jen linie 3.x. Všech 55 ikon znovu, ve všech 24 skinech, s jinými pravidly:

- **Silueta:** jeden předmět na ikonu, pro každý mod jiný. Tabulku motivů (55 řádků) odvoď z `ModSpec` (`lib/systems/mods/mod_spec.dart`: id, název, účinek) a dej ji do repa vedle zadání. Kruh, prstenec, zaměřovač a HUD rámeček v zadání výslovně zakaž, dnes je má většina ikon.
- **Barva podle racku:** `RackKind` (front, side, gen, hull) určuje hlavní barvu ikony, čtyři barvy z palety skinu. Jednobarevné skiny rozliší racky jasem a tvarem. Rámeček karty dál patří raritě.
- **Kresba:** plné plochy a tmavý obrys, čitelné ve 32 px.
- **Velikost v UI:** trezor 44 px (kompaktně 34), socket beze změny.
- **Kontrola `pipeline/cmd/iconcheck`:** po zmenšení na 32 px má ikona pokrytí 35 až 75 % buňky, jas aspoň o 40 L* jiný než výplň karty a žádné dvě ikony jednoho skinu nemají masky podobné nad 0,85. Páry nad mezí vypiš, ty jdou do nového pokusu.
- Rozsah: 55 × 3 × 24 = 3 960 obrázků, jedna noční dávka.
- Picker: novější artefakt „Kirian ikony módů“ dostane novou sadu a oddíl zbraní. Náhled ikon ve skutečné velikosti na kartě trezoru a na čipu, ne jen zvětšeně.

## 5. Fáze

Každá fáze má vlastní větev z `origin/main`, PR a bránu (`flutter analyze --no-fatal-infos`, `flutter test`, u pipeline `go test ./...`). Vlastní PR se zelenou bránou a CI merguj sám. Po fázích 1, 4, 6 a 7 pošli build testerům (Steam beta, TestFlight, Firebase), na to se neptej. Do obchodů ani na Steam `default` nic nejde bez slova vlastníka.

| Fáze | Co | Hotovo, když |
|---|---|---|
| 0 | `bgcheck` (měření §3.3 až §3.5), zadání scén a hustoty, **pilot 3 skinů**: default, luftrausers (nejhorší kolize, světlý svět), river_raid (není ve vesmíru, past svislého pásu). K tomu pilot ikon zbraní a modů pro default a space_invaders (jednobarevný). Picker upravený, pilot v něm | vlastník viděl pilot v pickeru a odpověděl na otázky §9. **Tady stůj** |
| 1 | Renderer: pásy, prolnutí, řazení při změně levelu, záloha na dnešní soubory | hra s dnešními assety nemá zrcadlené dlaždice ani tmavý pruh v prolnutí, testy §6 |
| 2 | Pipeline: scény, stupně hustoty, barvy nepřátel v zadání, studená rampa, automatický výběr, `bakebg` v2 | `go test` a pilotní skiny projdou mezemi §6 |
| 3 | Dávka 24 skinů na L40S, picker se všemi skiny | automatika má pro každou dlaždici variantu v mezích, nebo je výjimka vypsaná |
| 4 | Výběr vlastníka, zapečení, rozpočet velikosti, obrázky z hry po levelech | `bgcheck` zelený na zapečených assetech, součet pod 110 MB |
| 5 | Ikony zbraní: pipeline, list, widget, záloha | testy §6, obrázky ComCenter ve 3 skinech |
| 6 | Ikony modů: tabulka motivů, dávka, `iconcheck`, picker, velikosti v UI | `iconcheck` bez páru nad mezí ve všech skinech |
| 7 | Port do 2.x: renderer pásů (bez duelu), `densityFor` a tónování podle skinu, pozadí 14 skinů v rozpočtu 40 MB, list ikon zbraní a `_familyIcon`. PR do `release/2.9.x`, verze 2.11.0 | brána na 2.x zelená, AAB nejvýš 175 MB, build u testerů. Do obchodů až na slovo vlastníka |

Fáze 1 a 5 jsou jen kód a nečekají na generování, dají se dělat, zatímco běží dávky.

Fáze 0 začíná převzetím zadání ikon modů (rozhodnutí 3): v hlavním checkoutu `git diff -- pipeline/cmd/variantsheet pipeline/internal/generator`, výstup ve worktree přes `git apply`, pak `go test ./...` a samostatný commit. Hlavní checkout se nemění a nic se v něm necommituje.

## 6. Testy a meze

- **Prolnutí (Dart):** pás ze dvou stejných šedých dlaždic vykreslený do obrázku má v pruhu prolnutí každý řádek do ±2/255 od zbytku (žádný tmavý pás). Pás z červené a modré dlaždice přechází plynule, největší skok mezi sousedními řádky je pod 1/40 rozsahu.
- **Bez zrcadlení:** dlaždice se značkou v rohu je ve vykresleném pásu vždy nastojato.
- **Pořadí pásu:** mise části II začíná scénou II, vrstvy 2 a 3 nedají stejnou dlaždici dvakrát po sobě, stejný index sektoru dá stejné pořadí.
- **Záloha:** skin bez `strips.json` a skin jen s `layer_<i>.webp` se vykreslí celý.
- **Změna levelu za letu:** v žádném snímku se nevymění viditelná dlaždice, nová přijíždí shora.
- **Duel:** dnešní testy otočeného pole projdou.
- **`densityFor`, `tintFor(level, skin)`:** tabulkové testy, skiny s červenými nepřáteli nedostanou rudé tónování.
- **Pipeline (Go):** detektory švu, horizontu a svislého pásu na vzorových obrázcích, pokrytí, kolize, test schématu `strips.json`.
- **Assety (test nad repem):** každý skin se `strips.json` má všechny soubory, kolize nejvýš 15 %, hustota roste s levelem, rozdíl tónu na stycích nejvýš 12, součet velikosti pod rozpočtem.
- **ComCenter:** dnešní testy rozložení (4 velikosti telefonu × 5 jazyků, plné plátno) projdou s většími ikonami, nic nepřeteče. Skin bez listu zbraní ukáže zálohu.

Čísla nestačí: ke každé fázi s obrázky pošli vlastníkovi ukázky (picker, obrázky z testu přes `--dart-define=SHOT_OUT=…`).

## 7. Co neměnit a pasti

- Hratelnost, čísla z VB6, `Challenge`. `BgZones` je jen vzhled.
- `BgZones.count` (7) musí sedět s `backgroundZones` v pipeline.
- Střely ve hře a atlas spritů.
- `tyrian_mobile/analysis_options.yaml` má cizí rozdělanou změnu, necommituj ji. Nepouštěj `dart format` na celé soubory.
- Hlavní checkout má necommitnutou práci na `feat/mod-icons`. Pracuj ve worktree z `origin/main`, hlavní checkout neměň.
- Zadání: „bright“ bez barvy znamená pro model bílou, „neutral“ znamená šedou (viz komentáře v `assets.go`). Barvu vždy jmenuj u prvku.
- Klíčování: ikona na purpurovém pozadí může přijít o purpurové části (`mod_aegis`), u nových ikon purpurovou z palety vynech.
- Dvě souběžné `flutter test` se perou, pouštěj jednu.
- Linie 2.x: `com_center.dart` se od `main` liší o stovky řádků, nepřenášej celé soubory UI, jen logiku. Nové texty nepřidávej (2.x má 15 jazyků). Tag `v2.*` spustí i Steam Deploy, ten běh zruš, Steam nese 3.x. Velikost ověř na hotovém AAB, ne odhadem.
- Vydání 2.11.0 má zároveň posunout `ol1n_pass` v `pubspec.yaml` na `e50d21d` (paywall ukazuje „Aktivuji Pass…“, dokud se nákup ověřuje).
- Síťové pády CI (Maven 429, ENOTFOUND) nejsou chyba kódu: `gh run rerun <id> --failed`.

## 8. Co plán neřeší

Hudbu, zvuky, shadery, nové skiny, pozadí ComCenter a hlavy bossů (plán 38), obrys nebo záři nepřátel ve hře. Kdyby ani po fázi 4 nešel některý světlý skin pod mez kolize, napiš to vlastníkovi s obrázkem a návrhem (tmavý obrys nepřátel), nedělej to bez něj.

## 9. Otázky pro vlastníka

Rozhodnuto 2026-12-21 (vlastník: „1 b 2 a 3 a 4 a“):

1. Linie: **obě**, 3.x i 2.x (druhá možnost byla jen 3.x).
2. Ikony zbraní: nové kreslené ikony rodin podle §4.1 (druhá možnost byla jen zvětšit dnešní střelu).
3. Zadání ikon modů z hlavního checkoutu se převezme do PR, checkout se nemění.
4. „Items a bullets“ jsou ikony modů a střely na čipech v ComCenter. Střely přímo ve hře se nemění.

Po pilotu (fáze 0):

5. Sedí názvy scén v §3.2? Které přepsat?
6. Hustota na levelu 7: **a)** dobrá **b)** hustší **c)** řidší.
7. Rozpočet 110 MB na pozadí (dnes 61 MB): **a)** ano **b)** držet dnešní velikost, méně variant.
8. Tři pilotní skiny: je kolize barev pryč i okem? Který skin ne?
9. Linie 2.x dostane kvůli limitu Google Play méně variant (rozpočet 40 MB, §3.1): **a)** ano **b)** stejně variant jako 3.x a velikost řešit zvláštním balíčkem assetů.

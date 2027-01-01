# Plán 40: Kampaň učí sigily po jednom (zadání pro Opus)

Stav 2026-12-23, ověřeno na `main` (`f020a1a1`, verze 3.12.0). **Jen linie 3.x**: `release/2.9.x` sigily nemá (`lib/systems/sigils/` tam není).

Zdroj: zadání a rozhodnutí vlastníka v §2. Podnět přišel od hráče (kamarád vlastníka): hra má sigily dávkovat postupně a provést jimi hráče podobně jako videa.

Cíl: nová kampaň začíná bez sigilů. Každá splněná mise odemkne jednu věc. Hráč se ji hned po misi naučí v krátké lekci, kterou vedou JAX a MIRA z videí Kirian Field Guide, a v další misi ji musí třikrát za sebou použít, jinak ho kampaň dál nepustí. Na konci kampaně umí všechno. Nekonečná hra a aréna zůstávají odemčené celé.

**Předpoklad:** `store/guides/` a `bin/guide_*.py` (scénáře a nástroje Field Guide) jsou dnes jen na větvi `feat/steam-trailer`, na `main` ne. Větev patří session KirianMacBook a do `main` půjde, až vlastník potvrdí Steam videa. Ta session z nich umí udělat samostatný PR dřív, když to vlastník schválí (otázka 3 v §8). Fáze 0 začne, až budou na `main`. Neslučuj je sám.

## 1. Kde to stojí (ověřeno v kódu)

| Oblast | Dnešní stav | Kde |
|---|---|---|
| Sigily | 27 sigilů ve 3 vrstvách: HULL (bez modifikátoru, pozice lodi), ARMS (držené LB, útok), WING (držené RB, společníci a obrana). Každý má `tier` 1 až 5 | `lib/systems/sigils/sigil_catalog.dart`, `sigil_spec.dart` |
| Tvary | 11 tvarů na mřížce 3×3. **Stejný tvar znamená ve všech vrstvách stejný záměr** (středem vpřed = útok, středem vzad = krytí, kruh = dokola) | komentář a konstanty v `SigilCatalog` |
| Odemykání | **žádné**: `SigilRecognizer()` dostane `SigilCatalog.all`. Háček už existuje: `setSpecs(specs)` („the unlocked ones“) | `sigil_recognizer.dart`, `lib/entities/sigil_caster.dart` |
| Další systémy na ovladači | OVERSTREAM (LT, 3 stupně), FOCUS (A), MEGA BLAST (LB+RB), BREAK, NÁBOJ (0 až 100, start 50) a FLOW. Vše zapnuté od první vteřiny | `SigilCaster.input`, `sigil_meter.dart`, `lib/input/pad_scheme.dart` |
| Kde sigily jsou | jen když `platform.fullControls` (obraz na šířku: počítač, nebo telefon s ovladačem), schéma `PadScheme.sigil` a hráč není klient v co-opu. Telefon na výšku a schéma `classic` sigily nemají | `sigilsEnabled` v `lib/game/tyrian_game.dart` |
| Vstupy | ovladač (pravá páčka), klávesnice (numerický blok nebo U I O / J K L / M , .) | `pad_scheme.dart`, `lib/input/keyboard_sigils.dart` |
| Kampaň | 20 misí (`kCampaignNodes`), bossové v misích 5, 10, 15 a 20 (indexy 4, 9, 14, 19). Úkoly: povinné (odemykají další misi) a hvězdy | `lib/systems/campaign.dart`, `campaign_tracker.dart` |
| Konec mise | `_onSectorComplete` → `CampaignResultCard` → `finishCampaignNode` → ComCenter. Boss navíc odemyká třídu zbraní (`applyBossUnlock`) | `tyrian_game.dart`, `lib/ui/campaign_result.dart` |
| Uložení kampaně | `CampaignState`: `currentNode`, `completed`, `stars`, `vessel`, `challenge`. Oddělené od nekonečné hry | `campaign.dart` |
| Boss = duel | s `fullControls` se boss bojuje v duelu: nos vzhůru, pravá páčka míří, sigil se kreslí při drženém modifikátoru | `lib/systems/duel_director.dart`, Prompts/30 |
| Lekce v aréně | `Lesson` s kroky dívej se → obkresli (svět stojí) → pomalu → naostro → pětkrát po sobě. `ArenaGhost` kreslí sigil jako palec, `SigilGlyph` kreslí tvar, `ArenaStrip` ukazuje krok | `lib/systems/training/`, `lib/ui/sigil_glyph.dart`, `lib/ui/arena_panel.dart` |
| Mistrovství | `SigilMastery`: naučeno, nejlepší přesnost a čas, počet použití ve hře | `training/lesson.dart` |
| Nápovědy ve hře | 3 jednorázové (`SigilHints`): HOP při prvním plném NÁBOJI, LOOP u první stěny střel, OVERSTREAM | `sigils/sigil_hints.dart` |
| Tutor | texty nahoře: let, sbírání, obchod, první boss, nízký trup. O sigilech neříká nic. Pro ovladač neříká ani to, čím se střílí | `lib/systems/tutor.dart` |
| Grimoár | přehled všech sigilů, otevírá se tlačítkem na ovladači | `lib/ui/grimoire.dart` |
| **Kirian Field Guide** | videa se dvěma komentátory: **JAX** (muž, barva `#ffb347`) a **MIRA** (žena, `#7fd8ff`). Scénář má ke každému z 27 sigilů 2 repliky (průměr 37 znaků), body tvaru (`dots`) a štítky vrstev POSITION / ATTACK / DEFENCE. Epizody 1 až 4 (sigily) mají 80 replik na jazyk. Angličtina a 7 překladů, namluveno 6 jazyků (en, ja, es, fr, it, pt-BR; obě čínštiny mají anglický hlas), hlasy Kokoro. Sigil do videa kreslí `diagram()` | větev `feat/steam-trailer`: `store/guides/guides.json`, `store/guides/i18n/`, `bin/guide_*.py` |
| Texty hry | 45 jazyků v `lib/l10n/app_*.arb` | |
| Velikost | `tyrian_mobile/assets` má 391 MB | |

Důležitý důsledek: hráči na telefonu hrají celou kampaň bez sigilů už dnes. **Vlny každé mise jsou tedy dohratelné bez nich.** Co plán přidává, je brána navíc: povinné použití nového sigilu.

## 2. Zadání a rozhodnutí vlastníka

Zadání:

> Kamarád říká, že hra by měla sigils dávkovat postupně + měla by obsahovat guide podobně jako videa. Napadlo mě, že kampaň je ideální výukový materiál na to, se sigils postupně naučit a taky je postupně do hry integrovat. Myšlenka: první level je absolutně bez sigils a naučí hráče jen držet trigger pro nekonečnou střelu. Prvním levelem si vysloužím sigil, ten se na konci levelu guidem naučím a od dalšího levelu jej mohu používat, žádný jiný. Vždy jeden pattern přes všechny layers? Tj. jeden pattern použitelný jako position / wing-útok / hull-defence sigil. Líbí se mi guide použitá u videí, dialog muže a ženy, sigil kreslený na obrazovku. Nekonečné single hry se to netýká, tam je vše odemčené od začátku.

Rozhodnutí z 2026-12-23:

| # | Otázka | Rozhodnutí |
|---|---|---|
| 1 | Kde jsou videa s dialogem | Dělala je session KirianMacBook: Kirian Field Guide (§1). Postavy a repliky se převezmou |
| 2 | Vrstvy | Tvar po každé misi, vrstvy se otevírají u bossů |
| 3 | Lekce | „Sigil se musím naučit. Když ho v levelu 3× (za sebou) nepoužiju, tak mě to dál nepustí, budeme tvrdí.“ |
| 4 | Hlas | „Začnem textem.“ Potom hlas; vlastníka zajímá, o kolik hru zvětší. Steamu by to vadit nemělo |
| 5 | Rozehrané kampaně | Zamknout podle postupu |
| 6 | Portréty | Jedna dvojice pro všechny skiny |
| 7 | Úkol se sigilem | „Ten, co se učím, musím 3× za sebou použít.“ Povinný |

Výklad:

- „Level“ = mise kampaně (`CampaignNode`).
- „Pattern“ = tvar z `SigilCatalog` (švih, napříč, vpřed…).
- „Layers“ = vrstvy HULL (pozice), ARMS (útok) a WING (obrana a společníci).
- „Guide“ = lekce po misi: JAX a MIRA spolu mluví a sigil se kreslí na obrazovku.
- „3× za sebou“ = tři úspěšná použití těsně po sobě. Nepovedený pokus i jiný sigil mezi nimi sérii ruší (rozhodnutí 1b v §8). JAX a MIRA to v lekci výslovně řeknou.

## 3. Návrh

### 3.1 Pravidla

1. **Mise 1 je bez sigilů.** Žádný panel sigilů, žádný NÁBOJ, pravá páčka a ramenní tlačítka nedělají nic. Hráč se učí létat a držet palbu.
2. **Jedna mise, jedna nová věc.** Odměnou za splněnou misi je lekce. Co lekce naučí, to platí od další mise.
3. **Jednotkou je tvar.** Naučený tvar funguje ve všech vrstvách, které už hráč má otevřené.
4. **Vrstvy se otevírají u bossů.** Zpočátku jen HULL. Boss 1 otevře ARMS, boss 2 WING, boss 3 MEGA BLAST. Když se vrstva otevře, všechny známé tvary v ní fungují hned.
5. **Dvě brány, obě tvrdé:**
   - **Lekce:** hráč v ní musí novou věc třikrát za sebou provést. Lekci nejde přeskočit. Dokud ji nesplní, mapa nepustí do další mise.
   - **Další mise:** povinný úkol „použij nový sigil 3× za sebou“. Bez něj mise není splněná a další se neotevře.
6. **Brána zkouší ruku, ne zásoby.** První tři použití nového sigilu v jeho misi nestojí NÁBOJ (§3.8).
7. **Co hráč neumí, to nevidí a nejde to omylem spustit.** Zamčený tvar nic neudělá a panel řekne proč.
8. **Nekonečná hra, aréna a co-op se nemění**: vše odemčené, žádné brány.

### 3.2 Tvary a co otevřou

| # | Tvar | Body mřížky | HULL (pozice) | ARMS (útok, LB) | WING (obrana, RB) |
|---|---|---|---|---|---|
| 1 | švih | jeden bod na okraji | HOP | SNAPSHOT | PING |
| 2 | napříč | 3-4-5 | SIDESTEP | BROADSIDE | WINGMAN |
| 3 | vpřed | 7-4-1 | STRIKE | VOLLEY | HUNTER |
| 4 | vzad | 1-4-7 | RETREAT | CALTROP | WARDEN |
| 5 | čtvrtkruh | 1-2-5 | ROLL | FRENZY | FORMATION |
| 6 | úhlopříčka | 6-4-2 | DASH | | |
| 7 | spodní oblouk | 3-6-7-8-5 | ECHO | HALO | SACRIFICE |
| 8 | horní oblouk | 3-0-1-2-5 | SHADOW | STASIS | |
| 9 | kruh | celý obvod | LOOP | RADIAL | WHIRL |
| 10 | zet | 0-1-2-4-6-7-8 | SLALOM | | |
| 11 | dvojitý kruh | obvod dvakrát | CORKSCREW | STORM | |

Názvy v tabulce jsou `SigilKind`. Ve hře se ukazují názvy z ARB.

### 3.3 Osnova kampaně

„Po misi se naučíš“ je lekce po splnění mise. „Povinně v misi“ je úkol, který misi přibývá: věc z předchozí lekce, třikrát za sebou.

| Mise | Název | Povinně v misi (3× za sebou) | Po misi se naučíš |
|---|---|---|---|
| 1 | System Perimeter I | nic (let a palba) | tvar 1: HOP. S ním NÁBOJ: co stojí a jak roste |
| 2 | System Perimeter II | švih (HOP) | tvar 2: SIDESTEP |
| 3 | System Perimeter III | napříč (SIDESTEP) | tvar 3: STRIKE |
| 4 | Inner Zone I | vpřed (STRIKE) | tvar 4: RETREAT |
| 5 | Inner Zone II, **boss 1** | vzad (RETREAT) | **vrstva ARMS (LB)**: SNAPSHOT, BROADSIDE, VOLLEY, CALTROP |
| 6 | Inner Zone III | libovolný sigil s LB | tvar 5: ROLL, FRENZY. S ním nezranitelná fáze |
| 7 | Planet Perimeter I | čtvrtkruh (ROLL nebo FRENZY) | OVERSTREAM (LT) |
| 8 | Planet Perimeter II | 3× přeřadit na třetí stupeň | tvar 6: DASH |
| 9 | Planet Perimeter III | úhlopříčka (DASH) | FOCUS (A) a graze |
| 10 | Planet Patrol I, **boss 2** | 3 grazy ve FOCUSu | **vrstva WING (RB)**: PING, WINGMAN, HUNTER, WARDEN, FORMATION |
| 11 | Planet Patrol II | přivolat společníka a 3× mu ukázat cíl (PING) | tvar 7: ECHO, HALO, SACRIFICE |
| 12 | Planet Patrol III | spodní oblouk | tvar 8: SHADOW, STASIS |
| 13 | Planet Orbit I | horní oblouk | tvar 9: LOOP, RADIAL, WHIRL |
| 14 | Planet Orbit II | kruh | FLOW, navázání sigilů a BREAK |
| 15 | Planet Orbit III, **boss 3** | FLOW C: tři různé sigily za sebou | **MEGA BLAST (LB+RB)** |
| 16 | Industry Zone I | MEGA BLAST 1× | tvar 10: SLALOM |
| 17 | Industry Zone II | zet (SLALOM) | tvar 11: CORKSCREW, STORM |
| 18 | Industry Zone III | dvojitý kruh | trik „Zeď skrz“ (LOOP přes stěnu střel vrátí půlku ceny) |
| 19 | Deep Core I | (hvězda: Zeď skrz 1×) | trik „První S“ (nejkratší řetěz na FLOW S) |
| 20 | Deep Core II, **boss 4** | (hvězda: FLOW S) | závěr: grimoár je úplný, nabídka arény a gauntletu |

Poznámky k tabulce:

- U tvaru se počítá sigil toho tvaru v kterékoli otevřené vrstvě.
- Úkoly triků (mise 19 a 20) jsou hvězdy, ne brány: závisejí na tom, co mise zrovna pošle, a nesmí kampaň zamknout náhodou.
- MEGA BLAST stačí jednou: bere štít i generátor.
- Mimo tabulku je **lekce „Souboj“**. Spustí se při prvním vstupu do duelu v kampani (mise 5), svět při ní stojí. Naučí: nos vzhůru, pravá páčka míří, sigil se kreslí při drženém modifikátoru. Vyjdi z `training/duel_drill.dart`.

Osnova je jedna datová tabulka (`CampaignCurriculum`, §4). Pořadí a počty jdou měnit bez zásahu do kódu.

### 3.4 Průběh

```
mise splněna → karta výsledku → lekce (jen se sigily) → ComCenter → mapa → další mise
```

- Karta výsledku ukáže, co se hráč naučí („NOVÝ SIGIL: HOP“ a jeho tvar). Tlačítko pokračuje do lekce.
- Mise nesplněná (povinné úkoly včetně sigilu) lekci nedává a opakuje se (`retryNode`).
- Lekci jde přerušit jen odchodem do menu. Mise zůstane splněná, ale další se neotevře, dokud lekce neprojde. Mapa ji nabídne znovu.
- Opakování splněné mise lekci znovu nespouští. Každou splněnou lekci jde přehrát z grimoáru.
- Na začátku další mise tutor řekne úkol s tvarem: „Použij HOP 3× za sebou“. Na HUD je počítadlo 0/3, které se po nepovedeném pokusu viditelně vynuluje.
- Při první vhodné chvíli v misi (hrozba na obrazovce) se svět jednou zpomalí na 30 % a nad lodí se ukáže tvar. Použij mechanismus `SigilHints`. Dnešní tři nápovědy se v kampani s osnovou řídí osnovou: LOOP se nesmí napovídat dřív, než je naučený.
- Když mise skončí bez splněného úkolu se sigilem, karta výsledku to řekne jako první a nabídne „Lekce znovu“ vedle opakování mise.

### 3.5 Lekce (guide)

Lekci vedou **JAX a MIRA**. Trvá 30 až 60 s a má 4 kroky. Vychází z `Lesson`, jen je kratší.

| Krok | Svět | Co dělá hráč | Dialog |
|---|---|---|---|
| Dívej se | 50 % | nic, `ArenaGhost` sigil jednou zakreslí a loď ho provede | 2 repliky sigilu z Field Guide (JAX ho pojmenuje, MIRA řekne, k čemu je) |
| Obkresli | 100 %, nic neútočí | nakreslí tvar, loď ho hned provede; stačí 1 správné čtení | 1 replika: jak ho nakreslit |
| Pravidla | 100 %, nic neútočí | potvrzuje repliky | JAX a MIRA řeknou pravidla obou bran: tři za sebou, chyba nebo jiný sigil sérii ruší, další mise chce totéž, do splnění je to zdarma. V první lekci celé, v dalších jen připomenutí |
| Naostro | 100 % | **3× za sebou** ho použije proti hrozbě, kterou právě ten sigil řeší. Nepovedený pokus i jiný sigil počítadlo nulují | krátké reakce na úspěch a na chybu, na konci pochvala |

- **Kreslení na obrazovku:** uprostřed velká mřížka 3×3. Tvar se na ní kreslí tah za tahem podle stopy ducha, potom podle hráčovy páčky. Rozšiř malíře ze `SigilGlyph` o průběh tahu. Vzhled drž podle `diagram()` z videí, ať hra a videa vypadají stejně.
- **Dialog:** pruh dole, vlevo JAX, vpravo MIRA, jméno v jejich barvě, text se vypisuje. Replika má nejvýš 70 znaků. Pruh nesmí zakrýt loď ani mřížku.
- **Repliky:** základ jsou řádky sigilu z `store/guides/guides.json` (`episodes.hull|arms|wing.items[].lines`). Nově se píší jen ty, které videa nemají: pokyn ke kreslení, reakce, lekce systémů (OVERSTREAM, FOCUS, FLOW, MEGA BLAST), „Souboj“, triky a závěr. Stejný tón: krátce, JAX hlásí, MIRA vysvětluje.
- **Pozor na repliky psané k záběru.** Některé řádky videí mluví o tom, co je zrovna ve videu vidět („watch the boss…“). Před převzetím projdi všech 54 řádků sigilů. Řádek, který ve hře nedává smysl, dostane ve scénáři herní variantu (`lines_game`), video si nechá původní.
- **Při chybě řekni proč.** Dnešní důvody z rozpoznávače (pomalu, vynechaný bod, pustil jsi dřív, obráceně, špatné rameno) se ukážou u mřížky.
- **Ovládání podle zařízení:** lekce ukazuje to, co má hráč v ruce (`LastInput`): pravou páčku a LB/RB, nebo klávesy.
- **Lekce vrstvy** (ARMS, WING) předvede jeden sigil (VOLLEY; WINGMAN a po něm PING). Zbytek ukáže jako řadu známých tvarů s novými jmény. Zazní pravidlo z prvního dílu videí: stejný tvar, stejný záměr.
- **Lekce systému** nemají krok „obkresli“. Hráč drží tlačítko a třikrát vyvolá účinek.
- **Hřiště:** pevně dané pole jako v aréně: bez smrti, NÁBOJ nekonečný, stejné při každém spuštění. Nic z lekce se nezapisuje do lodi kampaně (kredity, trup, zbraně).
- **Hlas:** v první verzi žádný, jen text (§3.11).

### 3.6 Mise 1 bez sigilů

- `caster.enabled = false`: panel sigilů i ukazatel NÁBOJE jsou skryté.
- Tutor pro ovladač a klávesnici řekne, čím se letí a čím se střílí („Drž RT a střílíš, dokud držíš“). Dotyk a myš už svůj text mají (`tutFly`, `tutFlyMouse`).
- Úkoly mise se nemění.

### 3.7 Zamčené věci

- **Rozpoznávač** zná celý katalog a k němu množinu odemčených. Zamčený tvar vrátí nový důvod `SigilMiss.locked`, ne „neznámý tvar“. Zamčený tvar počítadlo „3× za sebou“ nenuluje.
- **Panel** při zamčeném tvaru napíše „ještě neumíš“ a po které misi se ho hráč naučí.
- **LB a RB** před otevřením vrstvy nedělají nic. Totéž LT, A, LB+RB a BREAK před svou lekcí. Tlačítko grimoáru funguje vždy.
- **Grimoár** v kampani ukazuje zamčené sigily ztlumeně, bez popisu, s číslem mise. Naučené mají tlačítko „Lekce znovu“.
- **Mapa kampaně** ukazuje u každé mise malý tvar toho, co se po ní hráč naučí, a u další mise čekající lekci.

### 3.8 Povinný úkol se sigilem

- Nový druh úkolu `ObjectiveKind.castSigil` se sérií: „Použij HOP 3× za sebou“. Je `required`.
- **Počítání:** úspěšné použití přičte 1. Nepovedený pokus (rozpoznávač vrátí chybu kreslení) i jiný sigil, který se provedl, sérii vynulují. Co se neprovedlo, ji nenuluje: zamčený tvar, „málo NÁBOJE“ a „předchozí ještě běží“.
- **Zdarma:** dokud úkol není splněný, použití nového sigilu v jeho misi nestojí NÁBOJ. HUD to ukáže u počítadla. Brána tak nezávisí na generátoru ani na délce mise.
- **Existuje jen tam, kde sigily jsou.** Telefon na výšku a schéma `classic` úkol nemají a kampaň tam běží jako dnes. Kdo na počítači přepne schéma na `classic`, hraje kampaň bez sigilů a bez bran. Je to stávající volba ovládání, ne chyba.
- Vlny misí se nemění (`sector_parts.dart` a jeho test zůstávají). Test musí doložit, že každý povinný úkol jde v misi splnit: mise trvá dost dlouho na tři provedení nejdelšího sigilu toho tvaru a na jeho přípravu (WINGMAN před PINGem).

### 3.9 Okrajové případy

| Případ | Chování |
|---|---|
| Telefon na výšku nebo schéma `classic` | Kampaň je jako dnes: žádné lekce, žádné úkoly se sigily |
| Hráč připojí ovladač uprostřed kampaně | Odemčené je jen to, čí lekci splnil. Lekce za už splněné mise čekají ve frontě a mapa nepustí do další mise, dokud je neprojde, jednu po druhé. Povinný úkol v další misi platí jen pro tu poslední |
| Rozehraná kampaň ze starší verze | Uložení bez pole `lessons`: věci za už splněné mise se zapíšou jako naučené (hráč je měl), ostatní se zamknou. Od další mise platí lekce i brány. Hra to při prvním otevření mapy jednou oznámí |
| Nová kampaň, hráč už sigily umí z nekonečné hry | Osnova i brány platí stejně |
| Co-op | Lekce se nespouštějí a brány neplatí, platí dnešní pravidla (klient sigily nekreslí) |
| Klávesnice | Stejná osnova a brány. Lekce ukazuje klávesy místo páčky |
| Smrt v misi | Nic se nemění, `retryNode`. Série se počítá od nuly |
| Hráč se zasekne | Žádná úleva (rozhodnutí 3). Telemetrie musí ukázat, kde se to děje (§4), aby šla osnova ladit daty |

### 3.10 Co se nemění

- Nekonečná hra: vše odemčené od začátku.
- Aréna a gauntlet: celý katalog (pravidlo z Prompts/28: každé kombo musí jít vyzkoušet v aréně).
- Hodnoty sigilů, ceny, NÁBOJ, FLOW. VB6 parita se netýká.

### 3.11 Hlas a velikost hry

První verze je jen text. Hlas je samostatná fáze 4. Čísla změřila session KirianMacBook na hotových nahrávkách videí (WAV 48 kHz mono, mimo repo):

| Co | Hodnota |
|---|---|
| Repliky epizod 1 až 4 | 80 na jazyk |
| Délka | angličtina 198 s, japonština 220 s, španělština 263 s |
| Velikost v Opusu 32 kb/s mono (stejný formát jako herní zvuky) | 1,0 až 1,3 MB na jazyk |
| Namluvené jazyky | 6: en, ja, es, fr, it, pt-BR |

Odhad pro hru:

- Lekce přidají asi 60 nových replik, tedy celkem kolem 140 replik a asi **2 MB na jazyk**.
- Šest namluvených jazyků: asi **12 MB**, to jsou 3 % dnešních 391 MB assetů.
- Kdyby se namluvilo všech 45 jazyků hry, bylo by to asi 90 MB. TTS je ale všechny neumí; jazyky bez hlasu zůstanou u textu.
- Fáze 4 číslo přeměří na skutečných souborech a ohlásí ho vlastníkovi před zapečením. Na Steamu velikost nevadí. Na telefonech se hlas týká jen hráčů s ovladačem a rozhodne se podle změřeného čísla.

## 4. Technický návrh

| Co | Kde | Poznámka |
|---|---|---|
| `CampaignCurriculum` | nový `lib/systems/campaign_curriculum.dart` | Čistý Dart. Seznam `CurriculumStep(afterNode, kind, shape?, layer?, system?, lessonId, practice)`. Z něj `accessFor(lessons)` a povinný úkol mise |
| `SigilAccess` | nový `lib/systems/sigils/sigil_access.dart` | Čistý Dart: `shapes`, `layers`, `overstream`, `focus`, `mega`, `flowAndBreak`. `SigilAccess.all` pro nekonečnou hru, arénu a co-op |
| Brána v casteru | `SigilCaster.input`, `inputDots`, `_updateGear`, `_cast` | Jediné místo, kde se přístup a cena zdarma uplatní. Žádné další `if` roztroušené po hře |
| Rozpoznávač | `SigilRecognizer` | Dostane přístup a vrací `SigilMiss.locked` |
| Uložení | `CampaignState` | Nové pole `lessons` (množina splněných `lessonId`). Chybějící pole = stará kampaň, doplní se podle `completed` (§3.9) |
| Lekce | nový `lib/systems/training/campaign_lesson.dart`, UI `lib/ui/lesson_overlay.dart` | Staví na `Lesson`, `ArenaGhost`, `SigilGlyph`. Skript lekce jsou data (kroky, klíče replik, hrozba) |
| Repliky | `lib/l10n/app_*.arb`, nástroj `bin/guide_to_arb.py` | Nástroj převede řádky z `store/guides/guides.json` a `store/guides/i18n/` na klíče ARB (`guide<Sigil>Jax`, `guide<Sigil>Mira`). Scénář videí zůstává jediným zdrojem, ARB se z něj generuje. Zbylé jazyky a nové repliky zavedeným postupem repa |
| Postavy | `lib/ui/guide_cast.dart`, `assets/ui/guide/` | Jména a barvy z `guides.json` (`voices`). Jedna dvojice portrétů pro všechny skiny, výběr přes picker. Do schválení jen jmenovky v barvě |
| Úkol | `campaign.dart`, `campaign_tracker.dart` | `castSigil` se sérií, filtr podle `sigilsAvailable`, počítadlo na HUD |
| Telemetrie | `telemetry_dictionary.dart`, `telemetry_probe.dart` | `lesson_start`, `lesson_done` (délka, pokusy), `lesson_left`, `sigil_gate_failed` (mise, sigil, nejlepší série), první použití naučeného sigilu v misi |

Pravidla pro implementaci:

- Přístup se čte z jednoho místa. Nekonečná hra a aréna musí hrát stejně jako před změnou. Ověří to stávající testy bez úprav.
- Lekce nesmí zapsat nic do `CampaignState.vessel`.
- Žádné Flutter widgety uvnitř herního plátna. Dialog a mřížka jsou overlay.
- Všech 45 jazyků musí projít testem šířky jako u ComCenter (Prompts/38).

## 5. Fáze dodávky

Každá fáze je jeden PR se zelenou bránou (`flutter analyze --no-fatal-infos`, `flutter test`).

| Fáze | Obsah | Výstup |
|---|---|---|
| 0 | **Pilot.** `SigilAccess`, brána v casteru, mise 1 bez sigilů, lekce HOP a SIDESTEP s JAXem a MIROU (jmenovky, texty jen cs a en), povinný úkol 3× za sebou v misích 2 a 3, karta výsledku s novým sigilem | Build testerům. **Tady se stojí a čeká na verdikt vlastníka** k délce lekce, dialogu, kreslení a tvrdosti brány |
| 1 | Celá osnova: 11 tvarů, 2 vrstvy, systémy, lekce „Souboj“. Zamčené stavy v panelu, grimoáru a na mapě | Build testerům |
| 2 | Fronta lekcí při změně zařízení, staré kampaně, nápovědy v misi, telemetrie | |
| 3 | `guide_to_arb.py`, texty ve všech 45 jazycích, portréty (picker), test šířek | Build testerům, potom vydání na slovo vlastníka |
| 4 | **Hlas.** Přeměření velikosti (§3.11), ohlášení čísla vlastníkovi, potom hlasy JAXe a MIRY v 6 jazycích, které Field Guide namluvené má | Samostatné vydání |

Nová videa nejsou součástí plánu. Lekce a videa ale sdílejí scénář, takže nový sigil se píše jednou.

## 6. Testy

| Test | Co hlídá |
|---|---|
| `test/campaign_curriculum_test.dart` | Každý tvar a systém se odemyká právě jednou. Každý sigil katalogu je na konci odemčený. Vrstva se neotevře dřív, než má aspoň jeden tvar. PING není dostupný dřív než WINGMAN. Každá mise 2 až 18 má právě jeden povinný úkol z osnovy |
| `test/sigil_access_test.dart` | Zamčený tvar se neprovede a vrátí `locked`. LB a RB před otevřením vrstvy nedělají nic. `SigilAccess.all` se chová jako dnešní hra |
| `test/sigil_streak_test.dart` | Série: úspěch přičte, chyba kreslení a jiný sigil nulují, zamčený tvar, „málo NÁBOJE“ a „běží“ ne. Použití nového sigilu je zdarma do splnění úkolu a potom už ne |
| `test/campaign_lesson_test.dart` | Kroky lekce, tři za sebou, chyba nuluje, lekce nejde přeskočit, nic nezapíše do lodi kampaně |
| `test/campaign_save_test.dart` (rozšířit) | Uložení bez `lessons` se doplní podle `completed`. Uložení a načtení `lessons`. Nesplněná lekce drží další misi zamčenou |
| `test/campaign_tracker_test.dart` (rozšířit) | `castSigil` je povinný jen se sigily. Bez sigilů úkol neexistuje a mise jde splnit jako dnes |
| `test/campaign_nodes_test.dart` (rozšířit) | Mise 1 se spustí s vypnutým casterem. Každý povinný úkol jde v misi splnit (délka mise, příprava) |
| `test/guide_lines_test.dart` | Každý sigil katalogu má repliku JAXe i MIRY ve všech jazycích ARB. Klíče sedí na `guides.json` |
| `test/lesson_overlay_test.dart` | 45 jazyků × 3 šířky: nic nepřetéká, pruh nezakrývá mřížku |
| stávající `arena_test`, `sigil_*_test`, `keyboard_sigils_test` | Beze změny zelené |

## 7. Co plán nedělá

- Nemění vlny, nepřátele ani obtížnost misí.
- Nepřidává sigily na telefon bez ovladače.
- Netočí nová videa.
- Nemění nekonečnou hru, arénu ani co-op.

## 8. Rozhodnuté otázky (vlastník, 2026-12-23)

1. **Co znamená „za sebou“ v misi:** b) tři použití těsně po sobě, bez jiného sigilu mezi nimi. „Vysvětli v guide, že takové jsou pravidla.“ → krok „Pravidla“ v §3.5.
2. **MEGA BLAST v misi 16:** a) stačí jednou.
3. **Scénáře Field Guide na `main`:** a) session KirianMacBook udělá hned samostatný PR jen se `store/guides/` a `bin/guide_*.py`.

## 9. Stav

| Fáze | Stav |
|---|---|
| 0, pilot | Hotovo (3.13.0), vlastník schválil 2026-12-25 |
| 1, celá osnova | Hotovo: 20 lekcí v `CampaignCurriculum.steps` a rozhovor před prvním soubojem (`CampaignCurriculum.duel`) |
| 2, fronta, staré kampaně, nápověda v misi | Hotovo (3.14.0) |
| 2, telemetrie lekcí | Hotovo (3.15.0) po souhlasu vlastníka (2026-12-26): `lesson_start`, `lesson_end` (výsledek, fáze, doba, chyby), `docs/telemetry.md` a `docs/privacy.html` |
| 3, jazyky | Hotovo: `bin/guide_to_arb.py`, všech 45 jazyků, test šířek |
| 3, portréty | Hotovo (3.15.0): výběr vlastníka JAX 5, MIRA 9, `assets/ui/guide/` |
| 4, hlas | Hotovo (3.15.0), vlastník: do všech verzí. 124 nahrávek na jazyk (en, ja, es, fr, it, pt-BR), Opus 32 kb/s mono, dohromady 9,4 MB, `assets/voice/`. `bin/guide_game_voice.py`: namluvení, kontrola Whisperem (`--check`), zapečení (`--bake`). Hraje `GuideVoice`, řídí se vypínačem ZVUK a ztlumí hudbu. Ostatní jazyky včetně pt-PT zůstávají u textu |

Odchylky od návrhu:

- Z událostí v §4 jsou jen ty o lekcích. `sigil_gate_failed` a první použití v misi se neposílají: souhlas byl k lekcím; opakování mise je vidět ze `sector_start` a `sector_end`.
- Zamčený tvar pozná caster (`SigilCaster.lastLocked`), ne rozpoznávač; `SigilMiss.locked` není. Rozpoznávač se nemění a brána je opravdu na jednom místě.
- Lekce „Souboj“ je jen rozhovor nad zastaveným světem při nástupu prvního bosse, nic se v ní neplní.
- Od 3.17.0 (zpětná vazba vlastníka 1. 1. 2027): zkušební pokus loď opravdu provede (svět nestojí),
  předváděcí pilot při lekci nestřílí (jen u ECHO a OVERSTREAM, kde je střelba podstatou) a naostro
  přilétají střely jen u úhybných sigilů. STRIKE, RETREAT a ostatní útočné dostanou tři neozbrojené
  terče (`CampaignLesson.targets`).
- BREAK a FLOW se otevírají spolu (`SigilAccess.flow`).
- „Lekce znovu“ je na mapě u splněné mise (klávesa L, na ovladači LB), ne v grimoáru.
- Triky (THROUGH, první S) jsou hvězda navíc; odměna za čistou misi počítá jen hvězdy samotné mise.
- Sérii testuje `sigil_access_test.dart`, šířky jazyků `campaign_lesson_test.dart`.

Rozehraná kampaň ze starší verze: co je odlétané, platí jako naučené. Kdo chce projít všechny lekce, začne novou kampaň.

Při práci se našla chyba mimo osnovu: střela, která letí pod lodí ve fázi sigilu, má dát +6 NÁBOJE (plán 28 §6.1), ale skoro nikdy nedala, protože se cestou dovnitř už započetla jako těsné minutí. Opraveno, platí i v nekonečné hře a v aréně.

# Plán 40: Kampaň učí sigily po jednom (zadání pro Opus)

Stav 2026-12-23, ověřeno na `main` (`f020a1a1`, verze 3.12.0). **Jen linie 3.x**: `release/2.9.x` sigily nemá (`lib/systems/sigils/` tam není).

Zdroj: zadání vlastníka v §2, podnět přišel od hráče (kamarád vlastníka): hra má sigily dávkovat postupně a provést jimi hráče podobně jako videa.

Cíl: nová kampaň začíná bez sigilů. Každá splněná mise odemkne jednu věc, hráč se ji hned po misi naučí v krátké lekci s dialogem dvou instruktorů a od další mise ji smí používat. Na konci kampaně umí všechno. Nekonečná hra a aréna zůstávají odemčené celé.

## 1. Kde to stojí (ověřeno v kódu)

| Oblast | Dnešní stav | Kde |
|---|---|---|
| Sigily | 27 sigilů ve 3 vrstvách: HULL (bez modifikátoru, pohyb lodi), ARMS (držené LB, zbraně a časové efekty), WING (držené RB, společníci). Každý má `tier` 1 až 5 („pořadí odemykání a osnovy“) | `lib/systems/sigils/sigil_catalog.dart`, `sigil_spec.dart` |
| Tvary | 11 tvarů na mřížce 3×3. **Stejný tvar znamená ve všech vrstvách stejný záměr** (středem vpřed = útok, středem vzad = krytí, kruh = dokola) | komentář a konstanty v `SigilCatalog` |
| Odemykání | **žádné**: `SigilRecognizer()` dostane `SigilCatalog.all`. Háček už existuje: `setSpecs(specs)` („the unlocked ones“) | `sigil_recognizer.dart`, `lib/entities/sigil_caster.dart` |
| Další systémy na ovladači | OVERSTREAM (LT, 3 stupně), FOCUS (A), MEGA BLAST (LB+RB), BREAK, NÁBOJ a FLOW. Vše zapnuté od první vteřiny | `SigilCaster.input`, `sigil_meter.dart`, `lib/input/pad_scheme.dart` |
| Kde sigily jsou | jen když `platform.fullControls` (obraz na šířku: počítač, nebo telefon s ovladačem), schéma `PadScheme.sigil` a hráč není klient v co-opu. Telefon na výšku sigily nemá | `sigilsEnabled` v `lib/game/tyrian_game.dart` |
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
| Videa | v repu je jeden pilot (LOOP) s **jedním** hlasem instruktora. Dialog muže a ženy v repu není | `tutorial/`, `bin/tutorial_*.py`, Prompts/29 |
| Texty | 45 jazyků v `lib/l10n/app_*.arb` | |

Důležitý důsledek: hráči na telefonu hrají celou kampaň bez sigilů už dnes. **Každá mise je tedy dohratelná bez nich** a osnova nemůže nikoho zablokovat.

## 2. Zadání vlastníka

> Kamarád říká, že hra by měla sigils dávkovat postupně + měla by obsahovat guide podobně jako videa. Napadlo mě, že kampaň je ideální výukový materiál na to, se sigils postupně naučit a taky je postupně do hry integrovat. Myšlenka: první level je absolutně bez sigils a naučí hráče jen držet trigger pro nekonečnou střelu. Prvním levelem si vysloužím sigil, ten se na konci levelu guidem naučím a od dalšího levelu jej mohu používat, žádný jiný. Vždy jeden pattern přes všechny layers? Tj. jeden pattern použitelný jako position / wing-útok / hull-defence sigil. Líbí se mi guide použitá u videí, dialog muže a ženy, sigil kreslený na obrazovku. Nekonečné single hry se to netýká, tam je vše odemčené od začátku.

Výklad:

- „Level“ = mise kampaně (`CampaignNode`).
- „Pattern“ = tvar z `SigilCatalog` (švih, napříč, vpřed…).
- „Layers“ = vrstvy HULL, ARMS a WING.
- „Guide“ = lekce po misi: dva instruktoři spolu mluví a sigil se kreslí na obrazovku.

## 3. Návrh

### 3.1 Pravidla

1. **Mise 1 je bez sigilů.** Žádný panel sigilů, žádný NÁBOJ, pravá páčka a ramenní tlačítka nedělají nic. Hráč se učí létat a držet palbu.
2. **Jedna mise, jedna nová věc.** Odměnou za splněné povinné úkoly je lekce. Co lekce naučí, to platí od další mise.
3. **Jednotkou je tvar.** Naučený tvar funguje ve všech vrstvách, které už hráč má otevřené.
4. **Vrstvy se otevírají u bossů.** Zpočátku jen HULL. Boss 1 otevře ARMS, boss 2 WING, boss 3 MEGA BLAST. Důvody:
   - WING potřebuje společníky. PING bez přivolaného WINGMANA nedělá nic.
   - Tři sigily a dva modifikátory po první misi nejsou postupné dávkování.
   - Když se vrstva otevře, všechny známé tvary v ní fungují hned. To je odměna za bosse a v lekci to má zaznít.
5. **Nikdo se nezasekne.** Úkol se sigilem není nikdy povinný. Lekci jde po 60 s opustit a sigil zůstane odemčený.
6. **Co hráč neumí, to nevidí a nejde to omylem spustit.** Zamčený tvar nic neudělá a panel řekne proč.
7. **Nekonečná hra, aréna a co-op se nemění**: vše odemčené.

### 3.2 Tvary a co otevřou

| # | Tvar | Body mřížky | HULL | ARMS (LB) | WING (RB) |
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

Sloupec „Po misi se naučíš“ je lekce po splnění mise. Platí od další mise.

| Mise | Název | V misi nově smíš | Po misi se naučíš |
|---|---|---|---|
| 1 | System Perimeter I | nic (let a palba) | tvar 1: HOP. S ním NÁBOJ: co stojí a jak roste |
| 2 | System Perimeter II | HOP | tvar 2: SIDESTEP |
| 3 | System Perimeter III | SIDESTEP | tvar 3: STRIKE |
| 4 | Inner Zone I | STRIKE | tvar 4: RETREAT |
| 5 | Inner Zone II, **boss 1** | RETREAT | **vrstva ARMS (LB)**: SNAPSHOT, BROADSIDE, VOLLEY, CALTROP |
| 6 | Inner Zone III | ARMS | tvar 5: ROLL, FRENZY. S ním nezranitelná fáze |
| 7 | Planet Perimeter I | čtvrtkruh | OVERSTREAM (LT) |
| 8 | Planet Perimeter II | OVERSTREAM | tvar 6: DASH |
| 9 | Planet Perimeter III | DASH | FOCUS (A) a graze |
| 10 | Planet Patrol I, **boss 2** | FOCUS | **vrstva WING (RB)**: PING, WINGMAN, HUNTER, WARDEN, FORMATION |
| 11 | Planet Patrol II | WING | tvar 7: ECHO, HALO, SACRIFICE |
| 12 | Planet Patrol III | spodní oblouk | tvar 8: SHADOW, STASIS |
| 13 | Planet Orbit I | horní oblouk | tvar 9: LOOP, RADIAL, WHIRL |
| 14 | Planet Orbit II | kruh | FLOW, navázání sigilů a BREAK |
| 15 | Planet Orbit III, **boss 3** | FLOW, BREAK | **MEGA BLAST (LB+RB)** |
| 16 | Industry Zone I | MEGA BLAST | tvar 10: SLALOM |
| 17 | Industry Zone II | SLALOM | tvar 11: CORKSCREW, STORM |
| 18 | Industry Zone III | dvojitý kruh | trik „Zeď skrz“ (LOOP přes stěnu střel vrátí půlku ceny). Nic neodemyká |
| 19 | Deep Core I | | trik „První S“ (nejkratší řetěz na FLOW S). Nic neodemyká |
| 20 | Deep Core II, **boss 4** | vše | závěr: grimoár je úplný, nabídka arény a gauntletu |

Mimo tabulku je **lekce „Souboj“**. Spustí se při prvním vstupu do duelu v kampani (mise 5), svět při ní stojí. Naučí: nos vzhůru, pravá páčka míří, sigil se kreslí při drženém modifikátoru. Bez ní by první boss přišel s neznámým ovládáním. Vyjdi z `training/duel_drill.dart`.

Osnova je jedna datová tabulka (`CampaignCurriculum`, §4). Pořadí jde měnit bez zásahu do kódu.

### 3.4 Průběh

```
mise splněna → karta výsledku → lekce (jen se sigily) → ComCenter → mapa → další mise
```

- Karta výsledku ukáže, co se hráč naučí („NOVÝ SIGIL: HOP“ a jeho tvar). Tlačítko pokračuje do lekce.
- Mise nesplněná (povinné úkoly) lekci nedává.
- Opakování splněné mise lekci znovu nespouští. Každou viděnou lekci jde přehrát z grimoáru.
- Na začátku další mise tutor jednou připomene novou věc jejím tvarem.
- Při první vhodné chvíli v misi (plný NÁBOJ a hrozba na obrazovce) se svět jednou zpomalí na 30 % a nad lodí se ukáže tvar. Použij mechanismus `SigilHints`. Dnešní tři nápovědy se v kampani s osnovou řídí osnovou: LOOP se nesmí napovídat dřív, než je naučený.

### 3.5 Lekce (guide)

Lekce trvá 30 až 45 s a má 3 kroky. Vychází z `Lesson`, jen je kratší.

| Krok | Svět | Co dělá hráč | Dialog |
|---|---|---|---|
| Dívej se | 50 % | nic, `ArenaGhost` sigil jednou zakreslí a loď ho provede | 2 repliky: k čemu to je |
| Obkresli | stojí | nakreslí tvar, stačí 2 správná čtení | 1 replika: jak ho nakreslit |
| Naostro | 100 % | 2× ho použije proti hrozbě, kterou právě ten sigil řeší | 1 replika: pochvala a cena v NÁBOJI |

- **Kreslení na obrazovku:** uprostřed velká mřížka 3×3. Tvar se na ní kreslí tah za tahem podle stopy ducha, potom podle hráčovy páčky. Rozšiř malíře ze `SigilGlyph` o průběh tahu.
- **Dialog:** pruh dole, vlevo a vpravo portréty dvou instruktorů (žena a muž), text se vypisuje. Replika má nejvýš 70 znaků. Pruh nesmí zakrýt loď ani mřížku.
- **Ovládání podle zařízení:** lekce ukazuje to, co má hráč v ruce (`LastInput`): pravou páčku a LB/RB, nebo klávesy.
- **Lekce vrstvy** (ARMS, WING) předvede jeden sigil (VOLLEY, WINGMAN a po něm PING). Zbytek ukáže jako řadu známých tvarů s novými jmény.
- **Lekce systému** (OVERSTREAM, FOCUS, FLOW, MEGA BLAST) nemají krok „obkresli“. Hráč drží tlačítko a vidí účinek.
- **Hřiště:** pevně dané pole jako v aréně: bez smrti, NÁBOJ nekonečný, stejné při každém spuštění. Nic z lekce se nezapisuje do lodi kampaně (kredity, trup, zbraně).
- **Únik:** po 60 s bez úspěchu se nabídne „Pokračovat“. Sigil je odemčený a v grimoáru má značku „nenatrénováno“.
- **Hlas:** v první verzi žádný. Texty musí být ve 45 jazycích. Namluvení je otázka 4 v §8.

### 3.6 Mise 1 bez sigilů

- `caster.enabled = false`: panel sigilů i ukazatel NÁBOJE jsou skryté.
- Tutor pro ovladač a klávesnici řekne, čím se letí a čím se střílí („Drž RT a střílíš, dokud držíš“). Dotyk a myš už svůj text mají (`tutFly`, `tutFlyMouse`).
- Úkoly mise se nemění.

### 3.7 Zamčené věci

- **Rozpoznávač** zná celý katalog a k němu množinu odemčených. Zamčený tvar vrátí nový důvod `SigilMiss.locked`, ne „neznámý tvar“.
- **Panel** při zamčeném tvaru napíše „ještě neumíš“ a po které misi se ho hráč naučí.
- **LB a RB** před otevřením vrstvy nedělají nic. Totéž LT, A, LB+RB a BREAK před svou lekcí. Tlačítko grimoáru funguje vždy.
- **Grimoár** v kampani ukazuje zamčené sigily ztlumeně, bez popisu, s číslem mise. Naučené mají tlačítko „Lekce znovu“.
- **Mapa kampaně** ukazuje u každé mise malý tvar toho, co se po ní hráč naučí.

### 3.8 Úkoly misí

- Nový druh úkolu `ObjectiveKind.castSigil`: „Použij HOP 3×“. Je v misi, která přišla po jeho lekci.
- Je to **hvězda, nikdy povinný úkol**.
- Existuje jen tam, kde sigily jsou. Součty hvězd (mapa, odměny v `ModRewards.campaignNode`) se počítají přes stejný filtr, aby telefon neměl nedosažitelnou hvězdu.
- Vlny misí se nemění (`sector_parts.dart` a jeho test zůstávají).

### 3.9 Okrajové případy

| Případ | Chování |
|---|---|
| Telefon na výšku, bez sigilů | Kampaň je jako dnes: žádné lekce, žádné úkoly se sigily |
| Hráč připojí ovladač uprostřed kampaně | Odemčené je jen to, čí lekci viděl. Lekce za už splněné mise čekají ve frontě: jedna se nabídne po každé další misi a tlačítko „Výcvik“ na mapě dovolí projít jich víc najednou |
| Rozehraná kampaň ze starší verze | Uložení bez pole `lessons` znamená kampaň bez osnovy: vše odemčené jako dosud, lekce jsou k přehrání v grimoáru. Osnova platí pro nově založené kampaně |
| Nová kampaň, hráč už sigily umí z nekonečné hry | Osnova platí stejně. Lekce jsou krátké a jdou opustit |
| Co-op | Lekce se nespouštějí, platí dnešní pravidla (klient sigily nekreslí). Hostitel má v co-opu vše odemčené |
| Klávesnice | Stejná osnova. Lekce ukazuje klávesy místo páčky |
| Smrt v misi | Nic se nemění, `retryNode` |

### 3.10 Co se nemění

- Nekonečná hra: vše odemčené od začátku.
- Aréna a gauntlet: celý katalog (pravidlo z Prompts/28: každé kombo musí jít vyzkoušet v aréně).
- Hodnoty sigilů, ceny, NÁBOJ, FLOW. VB6 parita se netýká.

## 4. Technický návrh

| Co | Kde | Poznámka |
|---|---|---|
| `CampaignCurriculum` | nový `lib/systems/campaign_curriculum.dart` | Čistý Dart. Seznam `CurriculumStep(afterNode, kind, shape?, layer?, system?, lessonId)`. Z něj `accessFor(lessonsSeen)` |
| `SigilAccess` | nový `lib/systems/sigils/sigil_access.dart` | Čistý Dart: `shapes`, `layers`, `overstream`, `focus`, `mega`, `flowAndBreak`. `SigilAccess.all` pro nekonečnou hru, arénu, co-op a kampaň bez osnovy |
| Brána v casteru | `SigilCaster.input`, `inputDots`, `_updateGear` | Jediné místo, kde se přístup uplatní. Žádné další `if` roztroušené po hře |
| Rozpoznávač | `SigilRecognizer` | Dostane přístup a vrací `SigilMiss.locked` |
| Uložení | `CampaignState` | Nové pole `lessons` (množina `lessonId`). Chybějící pole = kampaň bez osnovy (§3.9) |
| Lekce | nový `lib/systems/training/campaign_lesson.dart`, UI `lib/ui/lesson_overlay.dart` | Staví na `Lesson`, `ArenaGhost`, `SigilGlyph`. Skript lekce jsou data (kroky, klíče replik, hrozba) |
| Texty | `lib/l10n/app_*.arb` | Asi 19 lekcí × 4 repliky a asi 15 textů rozhraní. Česky a anglicky ručně, ostatní jazyky zavedeným postupem repa |
| Portréty | `assets/ui/guide/` | Dva portréty, jedna dvojice pro všechny skiny. Výběr přes picker jako u ikon |
| Úkol | `campaign.dart`, `campaign_tracker.dart` | `castSigil`, filtr podle `sigilsAvailable` |
| Telemetrie | `telemetry_dictionary.dart`, `telemetry_probe.dart` | `lesson_start`, `lesson_done` (délka, pokusy), `lesson_left`, první použití naučeného sigilu v misi |

Pravidla pro implementaci:

- Přístup se čte z jednoho místa. Nekonečná hra a aréna musí hrát stejně jako před změnou. Ověří to stávající testy bez úprav.
- Lekce nesmí zapsat nic do `CampaignState.vessel`.
- Žádné Flutter widgety uvnitř herního plátna. Dialog a mřížka jsou overlay.
- Všech 45 jazyků musí projít testem šířky jako u ComCenter (Prompts/38).

## 5. Fáze dodávky

Každá fáze je jeden PR se zelenou bránou (`flutter analyze --no-fatal-infos`, `flutter test`).

| Fáze | Obsah | Výstup |
|---|---|---|
| 0 | **Pilot.** `SigilAccess`, brána v casteru, mise 1 bez sigilů, lekce HOP a SIDESTEP, karta výsledku s novým sigilem, zástupné portréty (siluety), texty jen cs a en | Build testerům. **Tady se stojí a čeká na verdikt vlastníka** k délce lekce, dialogu a kreslení |
| 1 | Celá osnova: 11 tvarů, 2 vrstvy, systémy, lekce „Souboj“. Zamčené stavy v panelu, grimoáru a na mapě | Build testerům |
| 2 | Úkoly `castSigil`, nápovědy v misi, fronta lekcí při změně zařízení, staré kampaně, telemetrie | |
| 3 | Finální portréty (picker), texty ve všech 45 jazycích, test šířek | Build testerům, potom vydání na slovo vlastníka |

Videa nejsou součástí plánu. Skripty lekcí ale piš tak, aby z nich šla složit (Prompts/29 §1: jedna lekce, dva výstupy).

## 6. Testy

| Test | Co hlídá |
|---|---|
| `test/campaign_curriculum_test.dart` | Každý tvar a systém se odemyká právě jednou. Každý sigil katalogu je na konci odemčený. Vrstva se neotevře dřív, než má aspoň jeden tvar. PING není dostupný dřív než WINGMAN |
| `test/sigil_access_test.dart` | Zamčený tvar se neprovede a vrátí `locked`. LB a RB před otevřením vrstvy nedělají nic. `SigilAccess.all` se chová jako dnešní hra |
| `test/campaign_lesson_test.dart` | Kroky lekce, únik po 60 s, lekce nic nezapíše do lodi kampaně |
| `test/campaign_save_test.dart` (rozšířit) | Uložení bez `lessons` = vše odemčené. Uložení a načtení `lessons` |
| `test/campaign_tracker_test.dart` (rozšířit) | `castSigil` se počítá. Bez sigilů úkol neexistuje a součet hvězd sedí |
| `test/lesson_overlay_test.dart` | 45 jazyků × 3 šířky: nic nepřetéká, pruh nezakrývá mřížku |
| `test/campaign_nodes_test.dart` (rozšířit) | Mise 1 se spustí s vypnutým casterem. Každá mise jde splnit bez sigilů |
| stávající `arena_test`, `sigil_*_test`, `keyboard_sigils_test` | Beze změny zelené |

## 7. Co plán nedělá

- Nemění vlny, nepřátele ani obtížnost misí.
- Nepřidává sigily na telefon bez ovladače.
- Nenamlouvá lekce a netočí videa.
- Nemění nekonečnou hru, arénu ani co-op.

## 8. Otázky pro vlastníka

První volba je doporučená. Bez odpovědi platí ona.

1. **Kde jsou videa s dialogem muže a ženy?** V repu je jen jednohlasý pilot LOOP. a) pošlu odkaz, postavy a tón se převezmou · b) vymysli dvojici sám a ukaž ji v pilotu.
2. **Vrstvy:** a) tvar po každé misi, vrstvy se otevírají u bossů (§3.1) · b) každý tvar se otevře ve všech třech vrstvách najednou.
3. **Lekce:** a) povinná, po 60 s jde opustit · b) vždy jde přeskočit · c) bez úspěchu nepustí dál.
4. **Hlas ve hře:** a) jen text · b) namluvit cs a en · c) namluvit vše, co umí TTS.
5. **Rozehrané kampaně:** a) nechat vše odemčené · b) zamknout podle postupu.
6. **Portréty:** a) jedna dvojice pro všechny skiny · b) dvojice na skin.
7. **Úkol se sigilem:** a) hvězda · b) povinný u prvních čtyř tvarů.

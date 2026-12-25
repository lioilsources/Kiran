# Plán 41: Boss kampaně sílí po stupních (zadání pro Opus)

Stav 2026-12-25, ověřeno na `main` (`6639eec5`, verze 3.13.2). Čísla v §1 a §3 jsou spočítaná ze zdrojáků sondou nad `Campaign.poweredDps` a vzorci v `Sector.addBossWave`.

Zdroj: dogfooding vlastníka (§2).

Cíl: první boss kampaně (mise 5) je zvládnutelný s lodí, jakou hráč v té chvíli má, a každý další boss přidá jednu věc navíc. Dnes je to naopak: všichni čtyři bossové dávají stejné rány a první je vůči hráči nejtužší.

## 1. Kde to stojí (ověřeno v kódu)

| Oblast | Dnešní stav | Kde |
|---|---|---|
| Bossové kampaně | 4, v misích 5, 10, 15 a 20 (`bossOrdinal` 1 až 4, levely 2, 4, 5, 7) | `kCampaignNodes` v `lib/systems/campaign.dart` |
| Stavba bosse | `Campaign.buildNode` volá `Sector.addBossWave(ordinal: n, dps: max(poweredDps, 100), ttk: 15 + 4n, hpFloor: 6000 + 4000n, parts: bossPartsForOrdinal(n))` | `campaign.dart`, `lib/systems/sector.dart` |
| HP jádra | `max(dps × ttk, hpFloor)`. Roste s palebnou silou hráče, ale nikdy neklesne pod minimum | `addBossWave` |
| Rána jádra | `9 × 5,555 × dcf × 1,5`. `dcf` je 1 pro každý level pod 20, takže **všichni čtyři bossové kampaně dávají 75** | `addBossWave`, `_damageCoefficient` |
| Kadence jádra | `130 − 6n` snímků při 40 fps: 124, 118, 112, 106. Ve fázi 2 × 0,75, ve fázi 3 × 0,55 | `addBossWave`, `Boss._cadence` |
| Fáze | 1 (nad 66 % HP): mířená střela. 2: vějíř 3 střel. 3: vějíř 5 střel a po každé třetí salvě dávka 3 mířených | `Boss._fireVolley` |
| Části | boss 1 turret, boss 2 + shield pod, boss 3 + thruster, boss 4 + cannon | `kBossPartProgression`, `bossPartsForOrdinal` v `lib/entities/boss.dart` |
| Síla částí | pancíř `max(16 % HP jádra, 800)`, rána 60 % jádra (45), turret pálí každých 110 snímků, cannon vějíř 3 každých 150. Dokud žije shield pod, jádro nedostává nic | `Boss.createParts`, `BossPart` |
| Náraz | `20 + 2n` | `addBossWave` |
| Duel | s plným ovládáním se boss bojuje v duelu. Pohyby podle pořadí: boss 1 vznášení, přelet a výpad; 2 přidá posed; 3 oblet; 4 průlet středem | `lib/systems/duel_brain.dart`, Prompts/30 |
| Obtížnost | `Challenge` násobí HP, ránu a kadenci na čtyřech místech. `normal` je 1,0. Kampaň si obtížnost drží od založení | `lib/game/challenge.dart` |
| Úkoly u bosse | hvězdy „znič všechny části dřív než jádro“ (`strip`) a „znič jádro do 25/30/35/40 s“ (`bossfast`). Za `bossfast` je vzácný mod, za trojici `bossfast` + `strip` + `untouched` další odměna | `campaign.dart`, `lib/systems/mods/mod_rewards.dart` |
| Jinde | nekonečná hra staví bosse od levelu 10 vlastním voláním, aréna má vlastní číselníky | `sector.dart:140`, `lib/systems/training/arena.dart` |

Hráč v misi 5:

| Co | Hodnota |
|---|---|
| Trup a štít | 125 + 100, tedy 225 bodů, než štít doroste |
| Zbraň | Bubble Gun, třída 0. Další třídu otevře až boss 1 |
| Palebná síla (`poweredDps`) | 133 holá loď, 144 až 250 po 1 až 7 vylepšeních |
| Na co má | bonusy misí 1 až 4 dají 7 000 kreditů a k tomu sestřely. Vylepšení stojí 2 000, 2 500, 3 125, 3 906… |

## 2. Zadání vlastníka

> Dogfood: boss v pátém levelu je moc tuhý, navrhuji buď: 1 snížit HP, 2 snížit DMG, 3 odebrat mu první companion, aby byl poprvé „nahý“. Připrav plán pro Opus, jak stupňovat v kampani jeho sílu, ať to není hned od začátku tak frustrující.

Výklad: „pátý level“ je mise 5 (první boss), „companion“ je část přišroubovaná k bossovi (u bosse 1 turret).

Rozhodnutí z 2026-12-25 („1 a 2 b 3 a“):

| # | Otázka | Rozhodnutí |
|---|---|---|
| 1 | Co ze tří návrhů | Všechny tři naráz u bosse 1 a odstupňovaně u dalších (§4.2) |
| 2 | Výpad v duelu u bosse 1 | První boss jen vznášení a přelet, výpad až od bosse 2 |
| 3 | Vylepšení zbraní a boss | Nechat jako dnes: HP roste s palebnou silou hráče naplno |

## 3. Proč je první boss tuhý

**Minimální HP je nastavené na loď, jakou hráč v misi 5 mít nemůže.** Cílová doba boje je 19 s, jenže minimum 10 000 HP odpovídá palebné síle 526. Hráč má 133 až 250.

| Palebná síla hráče | HP jádra bosse 1 | Čistý čas střelby do jádra | S turretem (1 600) |
|---|---|---|---|
| 133 (holá loď) | 10 000 | 75 s | 87 s |
| 200 | 10 000 | 50 s | 58 s |
| 400 | 10 000 | 25 s | 29 s |
| 800 | 15 200 | 19 s | 22 s |

Totéž platí pro další bosse: se silou 400 trvá boss 2 celkem 46 s, boss 3 67 s a boss 4 90 s čisté střelby. Skutečný boj je delší, protože hráč uhýbá a boss se hýbe.

**Rány se nestupňují vůbec.** Jádro dává 75 od prvního bosse do posledního. Hráč s 225 body tedy padne po třech zásazích, zatímco potřebuje 50 až 75 s střílet. Od fáze 2 letí tři střely naráz, ve fázi 3 pět a dávka k tomu.

**Důsledek navíc:** hvězda „znič jádro do 25 s“ je v misi 5 s běžnou lodí nedosažitelná, a s ní i mod, který se za ni dává.

Dnes se mezi bossy stupňuje jen počet částí, minimum HP a o pár snímků kadence. Křivka obtížnosti proto vůči hráči klesá: jeho loď sílí rychleji než boss.

## 4. Návrh

### 4.1 Pravidla

1. **Každý boss přidá jednu novou věc.** První je holé jádro: hráč se na něm učí souboj.
2. **Stupňují se tři věci zároveň:** části, rána a vzorec střelby. Ne jen HP.
3. **Doba boje je cíl, ne vedlejší produkt.** Minimum HP odpovídá lodi, jakou hráč v té misi reálně má, takže cílovou dobu dostane každý.
4. **Jedna tabulka.** Sílu všech čtyř bossů určuje jedna datová tabulka; ladí se v ní, ne ve vzorcích.
5. **Jen kampaň.** Nekonečná hra a aréna se nemění ani o bod.

### 4.2 Křivka

| | Boss 1 (mise 5) | Boss 2 (mise 10) | Boss 3 (mise 15) | Boss 4 (mise 20) |
|---|---|---|---|---|
| Části | **žádné** | turret | turret, shield pod | turret, shield pod, thruster, cannon |
| Cílová doba boje | 16 s | 20 s | 24 s | 30 s |
| Minimum HP jádra | 2 500 | 5 000 | 9 000 | 14 000 |
| Rána jádra | 30 (40 %) | 45 (60 %) | 60 (80 %) | 75 (100 %) |
| Zásahů do zničení holé lodi | 8 | 5 | 4 | 3 |
| Kadence fáze 1 | 130 snímků | 124 | 118 | 106 |
| Fáze 2 | vějíř 3 | vějíř 3 | vějíř 3 | vějíř 3 |
| Fáze 3 | vějíř 3, bez dávky | vějíř 5, bez dávky | vějíř 5 a dávka | vějíř 5 a dávka |
| Pohyby v souboji | vznášení, přelet. **Bez výpadu** | + výpad, posed | + oblet | + průlet středem |
| Co je nové | souboj sám | střílí i turret, boss dělá výpady | jádro kryje štít | zrychlení a kanón, plná síla |
| Dnes pro srovnání | 10 000 HP, rána 75, turret | 14 000, 75, 2 části | 18 000, 75, 3 části | 22 000, 75, 4 části |

Poznámky:

- Čísla platí pro obtížnost `normal`. `Challenge` je násobí jako dosud.
- Minimum HP je cílová doba × palebná síla, se kterou hráč do mise nejspíš přijde (150, 250, 375, 470). Silnější loď dostane HP podle vzorce `dps × ttk` jako dnes.
- Rána částí zůstává 60 % rány jádra, takže se stupňuje sama: turret u bosse 2 dá 27, u bosse 4 dá 45.
- Boss 4 dostává dvě části naráz. Je poslední a skok má být znát.
- Pohyby v souboji se mění jen u bosse 1: nemá výpad (rozhodnutí 2). Od bosse 2 je vše jako dnes. Výpad přichází až ve fázi 2 boje, takže boss 2 ho ukáže, až když ztratí třetinu HP.
- Čísla jsou výchozí odhad. Po prvním hraní se ladí v tabulce (§6, fáze 1).

### 4.3 Úkoly a odměny

- **Mise 5 nemá hvězdu `strip`**, boss nemá co ustřelit. Nahradí ji `hull(50)`.
- Hvězda `strip` je jen u bossů, kteří části mají. Test to hlídá.
- Limity `bossfast` (25, 30, 35, 40 s) zůstávají. S novou křivkou jsou dosažitelné: jsou asi o třetinu delší než cílová doba boje.
- Odměna za trojici hvězd v `mod_rewards.dart` počítá se `strip`. U mise 5 ji přepiš tak, aby se počítaly jen hvězdy, které mise má; jinak by byla nedosažitelná.
- Kredit a odměna za bosse se nemění.

### 4.4 Souvislost s plánem 40

V misi 5 hráč poprvé vstupuje do duelu a má tam povinný úkol se sigilem (RETREAT třikrát za sebou). Holý a pomalejší boss mu na to dává prostor. Pořadí prací: plán 41 nezávisí na dalších fázích plánu 40 a může jít hned.

## 5. Technický návrh

| Co | Kde | Poznámka |
|---|---|---|
| Tabulka `kCampaignBosses` | `lib/systems/campaign.dart` | `CampaignBoss(ordinal, ttk, hpFloor, damageMul, rechargeFrames, parts, phase3Fan, burst, dive)`. Jediný zdroj čísel z §4.2 |
| `Sector.addBossWave` | `lib/systems/sector.dart` | Nové volitelné parametry `damageMul = 1`, `rechargeFrames`, `phase3Fan = 5`, `phase3Burst = true`. Výchozí hodnoty dávají přesně dnešního bosse |
| `BossSpec` | `lib/entities/boss.dart` | Nese `phase3Fan` a `phase3Burst`; `Boss._fireVolley` je čte místo pevných hodnot |
| `Campaign.buildNode` | `campaign.dart` | Čte tabulku místo vzorců `15 + 4n` a `6000 + 4000n` |
| Výpad | `lib/systems/duel_brain.dart`, `Boss._enterDuel` | `DuelBrain` dostane volitelnou množinu zakázaných pohybů; kampaň ji plní z tabulky (`CampaignBoss.dive == false` u bosse 1). `minOrdinal` se nemění, protože podle něj jede i aréna |
| Části v kampani | všude, kde se pro kampaň volá `bossPartsForOrdinal` | `campaign.dart`, `campaign_tracker.dart` (`allBossParts`), náhled bosse na mapě a v ComCenteru. Kampaň čte části z tabulky; `bossPartsForOrdinal` zůstává aréně |
| Úkoly | `kCampaignNodes` | Mise 5: `strip` → `hull(50)` |
| Odměny | `lib/systems/mods/mod_rewards.dart` | Trojice hvězd podle toho, co mise má |

Pravidla pro implementaci:

- **Žádné páté místo škálování.** Rána se sníží už při stavbě bosse (`BossSpec.weapDamage`), ne za běhu. `Challenge` dál násobí jen na svých čtyřech místech a každá střela jde přes `spawnEnemyProjectile` (CLAUDE.md).
- Nekonečná hra a aréna volají `addBossWave` bez nových parametrů. Test porovná jejich bosse před změnou a po ní.
- Co-op: počet částí se přenáší jako dosud, nic se nemění.

## 6. Fáze dodávky

Každá fáze je jeden PR se zelenou bránou (`flutter analyze --no-fatal-infos`, `flutter test`).

| Fáze | Obsah | Výstup |
|---|---|---|
| 0 | Tabulka, parametry `addBossWave`, všichni čtyři bossové podle §4.2, úkoly a odměny, testy | Build testerům. Vlastník zahraje bosse 1 a 2 |
| 1 | Ladění čísel v tabulce podle hraní a podle telemetrie (`sector_end` s výsledkem `death` u misí 5, 10, 15 a 20 před změnou a po ní) | Build testerům |

## 7. Testy

| Test | Co hlídá |
|---|---|
| `test/campaign_boss_curve_test.dart` | Křivka neklesá: minimum HP, rána, počet částí a tempo střelby každého bosse jsou aspoň jako u předchozího. Boss 1 nemá části. Poslední boss má plnou ránu 75 |
| tamtéž | Holá loď (palebná síla 133, 225 bodů) zničí jádro bosse 1 do 20 s čisté střelby a vydrží aspoň 7 zásahů. U bosse 4 vydrží 3 |
| tamtéž | S palebnou silou, se kterou tabulka u dané mise počítá, nebo vyšší, je čistý čas na jádro roven cílové době boje. Holá loď u bosse 1 nepřekročí její 1,25násobek |
| tamtéž | Boss nekonečné hry (level 10, 15, 20) a boss arény (0 až 4 části) mají stejné HP, ránu, kadenci i části jako před změnou |
| `test/duel_brain_test.dart` (rozšířit) | Boss 1 kampaně nevybere výpad v žádné fázi. Boss arény se stejným pořadím ho dál má |
| `test/campaign_nodes_test.dart` (rozšířit) | Hvězdu `strip` mají jen mise, jejichž boss má části. Limit `bossfast` je aspoň 1,3× cílová doba boje |
| `test/composite_boss_test.dart` (upravit) | Dnes čeká `ordinal` částí; nově čte tabulku |
| `test/mods_test.dart` (rozšířit) | Každá odměna za hvězdy u bosse je dosažitelná |
| `test/campaign_tracker_test.dart` | `allBossParts` počítá podle tabulky |

## 8. Co plán nedělá

- Nemění bosse v nekonečné hře ani v aréně.
- Nemění vlny před bossem ani běžné nepřátele. Z pohybů v souboji mění jen výpad u bosse 1.
- Nemění `Challenge` ani ceny a zbraně hráče.

## 9. Otázky

Všechny tři jsou rozhodnuté, viz tabulka v §2. Otevřená zůstávají jen čísla v §4.2: ladí se ve fázi 1 podle hraní.

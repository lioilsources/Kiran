# 45 — Handoff: balanc kampaně podle headless měření

Stav 2026-12-29. Měřeno na tagu `v3.15.0`, místa v kódu ověřena na `main` (`6f0cee59`). Herní logika se mezi nimi neměnila: v `campaign.dart` přibyla jen brána dema.

Pro session, která upravuje hru. Napsala ho session, která na hře trénuje RL agenta a má na to headless sondu. Do repa Kiran nic nepushla; číslo souboru si přiděl podle `main`.

Zadání vlastníka (2026-12-28):

> Můžeš udělat i statistiky jednotlivých levelů? Tj. Jak dlouho trvá, kolik vln, kolik dps je nutné na sestřelení fleet a kolik dps vessel disponuje. Jak dlouho trvá fleet od zobrazení po zmizení a jestli dps vessel stačí? Ještě něco tě napadá? Musíme trochu potunit gameplay.

Cíl: kampaň jde na telefonu na výšku dohrát, povinné úkoly jsou splnitelné s lodí, jakou hráč v té misi má, a každou úpravu jde přeměřit stejnou sondou.

## 0. Jak s tím pracovat

1. Sonda z přílohy (§5) patří do repa jako první krok, aby šel každý úkol přeměřit.
2. Úkol A (§3) je chyba, která na výšku zavírá kampaň v misi 15. Dělej ho hned po sondě.
3. Úkoly B až F mají rozhodnutí vlastníka (§2).
4. Jeden úkol je jeden PR. Do každého PR napiš čísla ze sondy před úpravou a po ní.
5. Po vydání verze s úpravami napiš číslo tagu. RL prostředí se přenese na novou verzi a celé měření se zopakuje.

### Stav

| Krok | Stav |
|---|---|
| Sonda v repu | hotovo; na `main` dala stejné výsledky jako přílohy |
| A | hotovo; mise 15 a 20 jdou na výšku dohrát. Střela v pruhu dílu proletí nad jádrem až k němu: spodní hrana jádra je níž než pod, takže samotné „překrývá obojí“ by nestačilo |
| B | hotovo; mise 1 chce 16 sestřelů, s mířením jich padne 21 |
| C | hotovo; zámek „jednou" je záznam mise v kampani, ne `ModsState.claim`: ten patří účtu a po restartu kampaně by zbraň už nedal. Mise 7 je v pořádku, ale nákupní simulace `b70` teď koupí v misi 11 Blaster a na povinný Star Gun mise 12 jí chybí 3 208 kreditů. Vyřešeno rozhodnutím 9 |
| D | hotovo; boss 1 `b70` 18,5 s, boss 2 23,2 s. Boss se přeměří při zavření obchodu (`Sector.refitBoss`) |
| E | hotovo; tři poslední vlny přilétají dřív (mise 16: 32 → 29,4 s, mise 18: 32 → 29,5 s, mise 20: 34 → 29,5 s), aby se skript vešel do 60 s. Hvězda mise 18 chce 26 sestřelů z 30 |
| F | hotovo, ceny potvrzené (rozhodnutí 7). Na telefonu na výšku dva nové řádky, v širokém rozložení stojí trup a štít vedle generátoru, protože výška na šest řádků nestačí. Sonda: `BAL_DEFENCE` je váha obrany v nákupní simulaci (výchozí 0,5; 0 = jen zbraně) |

Měření F, výbava `b70`, bot `aim`, výdrž ve špičce podle `vydrz_s_peak5`:

| Mise | Trup + štít (stupně) | DPS bez obrany → s obranou | Výdrž bez → s |
|---|---|---|---|
| 7 | 4 + 2 | 495 → 454 | 4,3 → 6,9 s |
| 14 | 7 + 6 | 921 → 581 | 7,1 → 6,2 s |
| 16 | 9 + 7 | 979 → 620 | 8,6 → 9,5 s |
| 18 | 9 + 8 | 997 → 654 | 20,7 → 7,6 s |

Od mise 14 výdrž neroste, protože slabší zbraně nechávají nepřátele déle střílet. Pokles DPS přehání simulace: utrácí po malých částkách a na Blaster za 60 000 nenašetří. Mise 19 pak `b70` nevyjde (19 sestřelů, potřeba 21); s dárkem od bosse 2 už ano (37 ze 44). Poloviční cena (1 000) na DPS nic nezmění, jen přidá 2 až 3 stupně.

## 1. Jak se měřilo

Sonda `balance_stats_test.dart` odlétá bez okna všech 20 misí kampaně a nekonečné sektory 0 až 19.

| Co | Nastavení |
|---|---|
| Obtížnost | `Challenge.normal` |
| Ovládání | telefon na výšku, klasické schéma: `duelEnabled` i `sigilsEnabled` jsou `false` |
| Loď | trup FALCON, bez modů. Nesmrtelná: po změření zásahu se HP doplní, takže každá mise doběhne celá |
| Výbavy | `a` startovní Bubble Gun 0 bez nákupů. `b70` a `b100` nakupují po každé misi to, co dá nejvíc DPS za kredit, s příjmem při 70 % a 100 % sestřelů; povinný nákup mise jde napřed. `c` je maximum (Laser 25, 2× Small Laser 25, generátor 25) |
| Boti | `aim` se staví pod nejnižšího nepřítele a u bosse se štítem pod štítový pod. `sway` se kývá do stran. `static` stojí uprostřed dole. `pac` nestřílí, měří přirozené časy vln |
| DPS lodi | skutečné DPS zbraní: `Campaign.sustainedDps` bez čísla generátoru (úkol D) |

Co měření neumí:

- Boti míří hůř než člověk. Sestřely jsou spodní odhad, pořadí obtížnosti misí sedí.
- Nepočítá mody, jiné trupy, hvězdy ani růst HP a štítu z pickupů (úkol F).
- Duel s bossem neběží. Úkol A proto platí pro hru bez duelu: telefon na výšku a co-op.
- Potřeba DPS vlny je HP vlny děleno dobou, kdy je na obrazovce. U formací, které zaparkují (`freezeFleet`), se počítá do příchodu další vlny, takže poměr pod 1 u nich neznamená, že vlna uletí.

## 2. Rozhodnutí vlastníka

Rozhodnutí z 2026-12-29 („1 a 2 a 3 a 4 vysvetli 5 a+b 6 b“, po vysvětlení čtyřky a otázce na nekonečnou hru „1 a 2 b“):

| # | Otázka | Rozhodnutí |
|---|---|---|
| 1 | Štít bosse 3 a 4 bez duelu (úkol A) | Díly bosse se zasahují dřív než jádro a boss parkuje uprostřed |
| 2 | Mise 1, povinné sestřely (úkol B) | 22 → 16 |
| 3 | Povinný Vulcan Cannon v misi 7 (úkol C) | Boss 1 ho dá hráči do hangáru |
| 4 | Generátor v čísle DPS (úkol D) | Vynechat z HP bosse i z DPS v HUD a STATS |
| 5 | Těžké vlny Falcon X-III (úkol E) | Obojí: prodloužit dráhu o 40 % a ubrat kusy ve vlně |
| 6 | Obrana lodi (úkol F) | Rovnou prodávat HP a štít v ComCenteru, v kampani i v nekonečné hře |
| 7 | Cena trupu a štítu | 2 000, každý další stupeň o 35 % dražší |
| 8 | Limit `bossfast` u bosse 4 | 40 → 45 s |
| 9 | Povinný Star Gun v misi 12 | Boss 2 ho dá hráči do hangáru, na stranu, kde chybí |

Rozhodnutí 7 až 9 jsou z odpovědi „1 a 2 a 3 a“ po měření úkolů A až F.

Rozhodnutí z Prompts/41, která tenhle handoff nemění: HP bosse roste s palebnou silou hráče naplno; boss 1 je holé jádro.

## 3. Úkoly

### A. Štít bosse 3 a 4 nejde bez duelu sestřelit (P0)

**Co je špatně.** Mise 15 a 20 nedohrál žádný bot s žádnou výbavou. Po 540 s palby měl štítový pod 95 až 100 % HP a jádro 100 %. Platí to i pro výbavu `c` s 34 230 DPS a pro bota `aim`, který míří přímo na vyčnívající kus podu.

Geometrie z běhu (šířka pole 600):

| Co | x |
|---|---|
| Jádro bosse 3 | 389 až 578 |
| Štítový pod | 527 až 598 |
| Kus podu mimo box jádra | 578 až 598, tedy 20 px u pravého okraje |
| Nejpravější poloha lodi | `position.x` 558; bot mířil na 588 a dál ho hra nepustila |

Proč:

- `Vessel._checkProjectileCollisions` skončí u prvního nepřítele, kterého střela překrývá, v pořadí `fleet.hostiles`. Jádro je v seznamu před díly (`Fleet` je přidává hned po bossovi).
- `Boss.takeDamage` u jádra se štítem střelu spotřebuje a neudělá nic.
- Paprsky a naváděné střely míří na `closestEnemy`, a to je jádro.
- Boss ve fázi 1 stojí (`PathAction.stay`) a fázi 2 spustí až úbytek HP jádra, takže se nikdy nepohne.
- Stojí vpravo: dráha `cosinus` s amplitudou 120 končí 89 px za `w/2` a tahle souřadnice je levý okraj jádra, ne jeho střed.

**Koho se to týká.** Každého, komu `duelEnabled` vrátí `false`: telefon na výšku a co-op. Duel (na šířku, desktop) změřený není.

**Kde.** `lib/entities/vessel.dart` (`_checkProjectileCollisions`, `_processBeamCollision`, výběr `closestEnemy`), `lib/entities/boss.dart` (`shielded`, `takeDamage`, `BossPart.offsetFor`), `lib/systems/sector.dart` (`addBossWave`), `lib/systems/fleet.dart` (pořadí dílů).

**Návrh.**

1. Nejdřív test, který chybu ukáže: boss 3 z `Campaign.buildNode(14, game)`, loď pod podem, 20 s palby, pod musí ztrácet HP. Dnes neztrácí.
2. Střela, která překrývá jádro se štítem i jeho díl, zasáhne díl. Když překrývá jen jádro, spotřebuje se a jádro blikne jako dnes.
3. Paprsek a naváděná střela si u bosse se štítem vyberou pod, ne jádro.
4. Boss ve fázi 1 parkuje středem jádra na `w/2` (rozhodnutí 1). Parkování je v `addBossWave`, které staví i nekonečného bosse. Ten je holé jádro bez štítu, takže chybu nemá, ale zaparkuje taky uprostřed; napiš to do PR.
5. Ověř, že úprava nezmění duel (Prompts/30) ani arénu, kde boss díly má.

**Hotovo, když.**

- Nový test projde a bez opravy padá.
- Sonda s `BAL_NODES=14,19`: bot `aim` s výbavou `b70` i `b100` má u obou misí `done=true`.
- Do PR napiš naměřené časy boje. Hvězda `bossfast` má limit 35 s (boss 3) a 40 s (boss 4); teoretický čas `b70` včetně všech dílů je 34 s a 52 s. Když limit nestihne ani `b100`, navrhni vlastníkovi nový.

### B. Mise 1: 22 povinných sestřelů ze 48 se startovní lodí (P1)

**Co je špatně.** V misi 1 nejde nic koupit a bot `aim` sestřelí 21, `sway` 10, `static` 8. Bubble Gun 0 má 93 DPS a každá vlna sama potřebuje 52 až 61, jenže vlny se překrývají:

| Vlna | Typ | Kusů × HP | Vstup s | Na obrazovce s | Potřeba DPS | Sestřely `aim` |
|---|---|---|---|---|---|---|
| 0 | falcon1 | 14 × 100 | 1 | 26,8 | 52 | 13/14 |
| 1 | falcon2 | 12 × 120 | 9 | 24,8 | 58 | 4/12 |
| 2 | falcon1 | 12 × 100 | 20 | 21,4 | 56 | 2/12 |
| 3 | falcon3 | 10 × 140 | 30 | 23,0 | 61 | 2/10 |

**Kde.** `kCampaignNodes[0]` v `lib/systems/campaign.dart`: `ObjectiveSpec.kills(22, required: true)`. Vlny v `lib/systems/sector_parts.dart`; stejný díl letí i jako nekonečný sektor 0.

**Návrh.** `ObjectiveSpec.kills(16, required: true)` (rozhodnutí 2). Vlny se nemění. Oprav testy, které číslo 22 citují.

**Hotovo, když.** Bot `aim` se startovní výbavou splní povinné úkoly mise 1 (dnes 21 sestřelů, rezerva 31 %).

### C. Mise 7: povinný Vulcan Cannon je past na kredity (P1)

**Co je špatně.** Mise 7 má povinný úkol letět s Vulcan Cannonem za 16 000. Výbava `b70` má před obchodem mise 6 28 996 kreditů a utratí je za dva Small Vulcany a generátor, protože o úkolu další mise neví. Do mise 7 pak přijde s 10 565. Bez Vulcanu sestřelí 18 ze 40 při 20 povinných, takže mise propadne dvakrát.

Slepá ulička to není: boční zbraně jdou prodat (`Vessel.sellFitted`) a kumulativní příjem do mise 7 je 52 950. Hra to ale hráči neřekne.

**Kde.** `kCampaignNodes[6]`: `ObjectiveSpec.flyWith('Vulcan Cannon', required: true)`. Cena v `DevType.vulcanCannon` (`lib/systems/dev_type.dart`). Stupeň otevírá `Campaign.applyBossUnlock` po bossovi 1.

**Návrh** (rozhodnutí 3).

1. Po první výhře nad bossem 1 dostane hráč Vulcan Cannon úrovně 0 do hangáru. Jen jednou: použij stejný zámek jako odměny modů (`ModsState.claim`, vzor `boss:$ordinal` v `lib/systems/mods/mod_rewards.dart`), aby opakování mise nic nepřidalo.
2. Karta výsledku mise to řekne vedle odemčeného stupně z `Campaign.applyBossUnlock`. Nový text patří do všech jazyků.
3. Povinný úkol mise 7 zůstává: hráč si zbraň z hangáru nasadí.
4. Cena v obchodě se nemění (16 000), boční Small Vulcan se dál kupuje.
5. Sonda: nákupní simulace musí zbraň z hangáru nasadit, jinak úkol dál hlásí jako nesplněný.

**Hotovo, když.** Test: po bossovi 1 je v hangáru právě jeden Vulcan Cannon a po opakování mise pořád jeden. Sonda: výbava `b70` má ve všech misích `povinne_nakupy_ok_70 = 1` (`economy.csv`) a v misi 7 sestřelí aspoň povinných 20.

### D. HP bosse: generátor v DPS a okamžik výpočtu (P2)

**Co je špatně.**

1. `Campaign.poweredDps` přičítá u generátoru `d.dps`, i když generátor nestřílí (poznámka u `DevType.generatorBasic` říká, že fantomová střela už z `Device.fire` zmizela). `sustainedDps` z toho vychází a HP bosse je `max(sustainedDps × ttk, hpFloor)`. Generátor úrovně 0 přidá 40 DPS, úrovně 25 709 DPS.

| Boss | Skutečné DPS `b70` | HP jádra dnes | HP jádra bez generátoru | Rozdíl |
|---|---|---|---|---|
| 1 | 212 | 4 029 | 3 389 | +19 % |
| 2 | 510 | 11 312 | 10 208 | +11 % |
| 3 | 702 | 18 310 | 16 855 | +9 % |
| 4 | 1 085 | 34 356 | 32 538 | +6 % |

Stejné číslo ukazuje HUD a STATS (`lib/systems/dps_preview.dart`): holá loď má napsáno 133, střílí 93. Prompts/41 §1 s číslem 133 počítá.

2. `TyrianGame.launchCampaignNode` postaví misi (`loadSector`) a teprve pak otevře ComCenter. Co hráč koupí v obchodě před bossem, se do HP bosse nepočítá. U `b70` je rozdíl do 6 % (boss 3: 17 141 místo 18 310 HP). Kdo na bosse šetří a nový stupeň koupí až v tom obchodě, má bosse výrazně lehčího.

**Kde.** `lib/systems/campaign.dart` (`poweredDps`, `sustainedDps`, `buildNode`), `lib/entities/vessel.dart` (stejný vzor ve výpočtu celkového DPS), `lib/systems/sector.dart` (nekonečný boss), `lib/game/tyrian_game.dart` (`launchCampaignNode`, `resumeFromComCenter`, aréna).

**Návrh** (rozhodnutí 4).

1. Generátor do DPS lodi nepočítej nikde: v `Campaign.poweredDps` ani ve stejném vzoru ve `Vessel`. HUD, STATS, HP bosse kampaně i nekonečné hry a síla arény z toho čísla vycházejí, takže se změní všechny naráz. Holá loď pak ukazuje 93, ne 133.
2. Oprav testy a texty, které se starým číslem počítají (Prompts/41 §1 uvádí 133 jako palebnou sílu holé lodi).
3. HP bosse počítej při startu mise v `resumeFromComCenter`, ne při `loadSector`. `hpFloor` z Prompts/41 neměň; po úpravě jen ověř, že boss 1 s výbavou `b70` zůstane nad ním.

**Hotovo, když.** Test: HP jádra bosse 1 je stejné s generátorem úrovně 0 i 5 při stejných zbraních, které uživí už úroveň 0. Test: holá loď má v HUD i ve STATS 93 DPS. Test: nákup v obchodě před bossem změní jeho HP. Sonda: čas boje s bossem 1 a 2 u `b70` klesne pod limit `bossfast` s rezervou (dnes 23,8 s z 25 s a 26,5 s z 30 s).

### E. Těžké vlny Falcon X-III ulétají (P2)

**Co je špatně.** Falcon X-III má 3 000 HP a v misích 14, 16, 18 a 20 přilétá ve vlnách, na které typická výbava stačí jen těsně. Povinné sestřely tím neprojdou pod limit, ale těžké lodě odlétají i při dobré hře a s nimi bonus za vyčištěnou vlnu.

| Mise | Vlna | Kusů | Dráha s | Na obrazovce s | Potřeba DPS | DPS `b70` | Poměr | Sestřely `b70` | Sestřely `b100` |
|---|---|---|---|---|---|---|---|---|---|
| 14 | 2 | 4 | 20 | 22,1 | 542 | 654 | 1,21 | 1/4 | 2/4 |
| 16 | 0 | 10 | 24 | 41,8 | 717 | 721 | 1,00 | 5/10 | 9/10 |
| 16 | 3 | 4 | 17 | 19,9 | 602 | 721 | 1,20 | 1/4 | 2/4 |
| 18 | 0 | 7 | 20 | 24,6 | 852 | 985 | 1,16 | 4/7 | 4/7 |
| 18 | 3 | 5 | 17 | 18,9 | 792 | 985 | 1,24 | 2/5 | 2/5 |
| 20 | 1 | 6 | 15 | 17,8 | 1 014 | 1 085 | 1,07 | 3/6 | 5/6 |
| 20 | 3 | 6 | 16 | 21,2 | 850 | 1 085 | 1,28 | 5/6 | 6/6 |

**Kde.** `lib/systems/sector_parts.dart`. Mise 1 až 18 jsou tytéž díly jako nekonečné sektory 0 až 17, mise 19 a 20 staví `Sector.buildCampaignExtra`.

**Návrh** (rozhodnutí 5: obojí). U sedmi vln z tabulky prodluž `durationSec` o 40 % a uber kusy:

| Mise | Vlna | Kusů dnes → nově | Dráha s dnes → nově | Odhad poměru `b70` po úpravě |
|---|---|---|---|---|
| 14 | 2 | 4 → 3 | 20 → 28 | 2,2 |
| 16 | 0 | 10 → 8 | 24 → 34 | 1,8 |
| 16 | 3 | 4 → 3 | 17 → 24 | 2,2 |
| 18 | 0 | 7 → 5 | 20 → 28 | 2,3 |
| 18 | 3 | 5 → 4 | 17 → 24 | 2,2 |
| 20 | 1 | 6 → 5 | 15 → 21 | 1,8 |
| 20 | 3 | 6 → 5 | 16 → 22 | 2,1 |

- Odhad počítá, že se doba na obrazovce prodlouží stejně jako dráha. Sonda řekne, jak to dopadlo.
- Nepřátel ubude (mise 14 o 1, mise 16 o 3, mise 18 o 3, mise 20 o 2). Povinné sestřely přepočítej, aby zůstaly na 48 % nového počtu.
- Delší dráha posune konec mise. Ohlídej vstup dalších vln a bosse v misi 20 (`addBossWave` čeká na konec poslední vlny) a hvězdu `under` tam, kde je.
- Mise 14, 16 a 18 jsou i nekonečné sektory 13, 15 a 17, změní se tedy obojí.
- HP neměň: 3 000 → 2 000 je mimo paritu s VB6 (±20 %).

**Hotovo, když.** Bot `aim` sestřelí z každé z těch sedmi vln aspoň 70 % s výbavou `b70` a 85 % s `b100`. `test/sector_parts_test.dart` projde. V PR je příjem za mise 14, 16, 18 a 20 před úpravou a po ní (`economy.csv`).

### F. Obrana lodi: prodávat HP a štít v ComCenteru (P2)

**Co víme.** Loď začíná s HP 125, štítem 100 a dobíjením 4/s. Obchod HP ani štít neprodává. Rostou jen z pickupů za vyčištěné vlny (`healthUpgrade` zvedne `hpMax` o 5 %, `shieldUpgrade` zvedne `shieldMax` i dobíjení o 10 %), z trupů a z modů. Bot `b70` `aim`, kdyby sebral každý pickup, který mu vypadl, skončí kampaň na 168 + 345 a 13,8/s. To je 2,3× víc než na startu.

Zásahy do lodi rostou rychleji. Nejhorší pětivteřinové špičky u `b70` `aim`:

| Mise | Zásahy ve špičce dmg/s | Výdrž se startovní obranou | Výdrž s pickupy |
|---|---|---|---|
| 7 | 79 | 3,0 s | 3,8 s |
| 14 | 110 | 2,1 s | 3,8 s |
| 16 | 107 | 2,2 s | 4,3 s |
| 18 | 86 | 2,7 s | 6,0 s |

Bot neuhýbá, takže člověk dopadne líp. Mise 11 má šest zaparkovaných Falcon X-II s dávkou; proti botu, který nestřílí, dávají v průměru 107 dmg/s, osmkrát víc než sousední mise. Boss 2 trefuje `b70` za 24 dmg/s po dobu 26 s.

**Návrh** (rozhodnutí 6). ComCenter prodává dvě vylepšení lodi. V původní hře obchod obranu neprodával, je to vědomá odchylka.

| Položka | Co udělá jeden stupeň | Výchozí cena |
|---|---|---|
| Trup | `hpMax` +10 % | 2 000, každý další stupeň o 35 % dražší |
| Štít | `shieldMax` +10 % a `shieldRegen` ×1,1, stejně jako pickup `shieldUpgrade` | 2 000, každý další stupeň o 35 % dražší |

- Ceny jsou výchozí bod: stejný žebřík má generátor. Konečné ceny navrhni v PR podle sondy a potvrdí je vlastník.
- Nákup mění základ lodi, ne násobky trupu a modů. Ulož ho tam, kde už `hpMax`, `shieldMax` a `shieldRegen` jsou (`Vessel.toSaveMap`, `_baseStats`), a přidej počet koupených stupňů, ze kterého se počítá cena.
- Co-op: `_cloneVesselStats` už `hpMax`, `shieldMax` a `shieldRegen` na druhou loď přenáší.
- Dva nové řádky v ComCenteru, i pro ovládání gamepadem (Prompts/38). Nové texty do všech jazyků.
- Prodává se v kampani i v nekonečné hře. Nekonečný boss má strop rány `(hpMax + shieldMax) ~/ 3` (`lib/systems/sector.dart`), takže s koupenou obranou bije víc; ověř to a oprav komentář, který říká, že obrana roste jen z pickupů.
- Sonda: nes `hpMax`, `shieldMax` a `shieldRegen` z mise do mise (pickupy i nákupy) a nauč nákupní simulaci obranu kupovat. Bez toho nejde změřit, kolik kreditu obrana ubere zbraním.

**Hotovo, když.** `missions.csv` má výdrž s přenesenou obranou. V PR je tabulka pro `b70`: kolik stupňů trupu a štítu koupila, o kolik kvůli tomu kleslo DPS a jaká je výdrž ve špičkách misí 7, 14, 16 a 18. Mise 11 a bosse 2 nech, dokud tahle čísla nebudou.

## 4. Co neměnit a co je v pořádku

- Parita s VB6: HP, poškození a ceny v pásmu ±20 %. Úkoly výš ji drží; jediná vědomá odchylka je prodej obrany v úkolu F, který platí i pro nekonečnou hru.
- `Challenge.normal` je 1,0. Žádné páté místo škálování.
- Výplata za zbraňový pickup na maximální úrovni (`sectorLevel × 125 000` v `lib/systems/device.dart`) je chování z VB6. V kampani se k němu hráč nedostane: výbava `c` má 30× víc DPS než `b70` v misi 20. Týká se jen nekonečné hry.
- Mrtvá místa nejsou. Nejdelší pauza bez nepřítele je 3,0 s (mise 18).
- Délky sedí: běžná mise 50 až 66 s, mise s bossem 85 až 91 s.
- Startovní loď přestane stačit od mise 4. To je záměr, hráč má nakupovat.
- Stojící bot nedokončí mise s bossem, protože formace parkují mimo střed. Hráč musí létat a to je v pořádku.
- Nekonečné sektory 18 a 19 se generují: 145 a 160 nepřátel, 134 až 168 s, bot `sway` s výbavou `b100` sestřelí 80 až 83 %.

## 5. Sonda a přílohy

Přílohy leží vedle tohoto souboru.

| Soubor | Co to je | Kam v repu |
|---|---|---|
| `bot_input.patch` | 26 řádků do `lib/game/tyrian_game.dart`: pole `botInput` a `_processBotInput`. Když je `botInput` `null`, hra se chová jako dnes. Na `main` (`6f0cee59`) se aplikuje čistě | `git apply` z kořene repa |
| `balance_stats_test.dart` | sonda | `tyrian_mobile/test/balance/` |
| `data/analyze.py` | ze surových CSV sondy postaví `missions.csv`, `fleets.csv`, `bosses.csv` a `economy.csv` | `tyrian_mobile/tool/analyze.py` |
| `data/*.csv`, `data/raw/` | měření z `v3.15.0`, základ pro srovnání | necommitovat, nebo jako `docs/balance/` |
| `data/BALANCE_315.md` | původní zpráva se všemi čísly | podle uvážení |

Spuštění:

```bash
cd tyrian_mobile
BAL_OUT=build/balance/raw flutter test test/balance/balance_stats_test.dart   # asi 3,5 min na M2
python3 tool/analyze.py build/balance                                         # čte build/balance/raw, píše CSV vedle
```

- Bez `BAL_OUT` se test přeskočí, takže běžná sada testů zůstane rychlá.
- `BAL_NODES=14,19` odlétá jen vybrané mise (číslo mise mínus 1). `BAL_ENDLESS=0` vynechá nekonečnou hru.
- Sloupce: `potreba_dps` je HP vlny děleno `okno_s`; `pomer_*` je DPS výbavy děleno potřebou; `verdikt_*` je `OK` od 1,5, `tesne` od 1,0, jinak `NESTACI`.

## 6. Čísla

Mise kampaně. Délka je přirozená délka (bot `pac`). Potřeba DPS je medián a maximum přes vlny. Sestřely a povinné úkoly jsou bot `aim`.

| Mise | Boss | Vln | Nepřátel | Povinné sestřely | Délka s | Potřeba DPS med / max | DPS `a` / `b70` / `b100` | Nejhorší poměr `b70` | Sestřely `a` / `b70` / `b100` | Povinné úkoly `b70` | Zásahy ve špičce `b70` dmg/s |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 |  | 4 | 48 | 22 | 55 | 57 / 61 | 93 / 93 / 93 | 1,53 | 21/48 / 21/48 / 21/48 | NE | 17 |
| 2 |  | 4 | 54 | 26 | 55 | 69 / 101 | 93 / 167 / 178 | 1,66 | 18/54 / 43/54 / 37/54 | ano | 32 |
| 3 |  | 4 | 39 | 19 | 64 | 69 / 76 | 93 / 195 / 213 | 2,58 | 13/39 / 34/39 / 34/39 | ano | 4 |
| 4 |  | 4 | 60 | 28 | 55 | 108 / 118 | 93 / 212 / 251 | 1,80 | 4/60 / 38/60 / 42/60 | ano | 14 |
| 5 | 1 | 6 | 48 | 22 | 90 | 83 / 341 | 93 / 212 / 257 | 0,62 | 24/48 / 48/48 / 48/48 | ano | 12 |
| 6 |  | 4 | 43 | 21 | 64 | 96 / 112 | 93 / 309 / 454 | 2,76 | 11/43 / 43/43 / 43/43 | ano | 6 |
| 7 |  | 4 | 40 | 20 | 50 | 180 / 233 | 93 / 327 / 480 | 1,40 | 2/40 / 18/40 / 31/40 | NE | 79 |
| 8 |  | 4 | 54 | 26 | 54 | 130 / 205 | 93 / 480 / 510 | 2,34 | 2/54 / 53/54 / 49/54 | ano | 31 |
| 9 |  | 4 | 46 | 22 | 55 | 213 / 306 | 93 / 495 / 510 | 1,62 | 7/46 / 43/46 / 43/46 | ano | 44 |
| 10 | 2 | 6 | 67 | 30 | 88 | 137 / 292 | 93 / 510 / 510 | 1,75 | 5/67 / 66/67 / 66/67 | ano | 42 |
| 11 |  | 9 | 37 | 18 | 66 | 400 / 628 | 93 / 581 / 889 | 0,92 | 8/37 / 36/37 / 37/37 | ano | 50 |
| 12 |  | 4 | 50 | 24 | 66 | 171 / 384 | 93 / 581 / 928 | 1,51 | 18/50 / 50/50 / 50/50 | ano | 24 |
| 13 |  | 6 | 55 | 26 | 72 | 126 / 235 | 93 / 620 / 967 | 2,64 | 20/55 / 55/55 / 55/55 | ano | 8 |
| 14 |  | 4 | 46 | 22 | 62 | 348 / 2 146 | 93 / 654 / 967 | 0,30 | 13/46 / 43/46 / 44/46 | ano | 110 |
| 15 | 3 | 5 | 53 | 24 | 86 | 105 / 309 | 93 / 702 / 1 048 | 2,27 | 9/53 / 53/53 / 53/53 | boss nepadl | 52 |
| 16 |  | 4 | 50 | 24 | 55 | 371 / 717 | 93 / 721 / 1 085 | 1,00 | 1/50 / 36/50 / 47/50 | ano | 107 |
| 17 |  | 5 | 60 | 28 | 53 | 111 / 436 | 93 / 985 / 1 104 | 2,26 | 10/60 / 60/60 / 60/60 | ano | 9 |
| 18 |  | 4 | 33 | 16 | 62 | 822 / 1 217 | 93 / 985 / 1 123 | 0,81 | 5/33 / 27/33 / 27/33 | ano | 86 |
| 19 |  | 4 | 44 | 21 | 55 | 591 / 671 | 93 / 1 066 / 1 383 | 1,59 | 0/44 / 42/44 / 44/44 | ano | 37 |
| 20 | 4 | 5 | 34 | 16 | 91 | 932 / 1 290 | 93 / 1 085 / 1 383 | 0,84 | 4/34 / 30/34 / 33/34 | boss nepadl | 57 |

Bossové. HP jádra podle vzorce pro výbavu `b70`, HP celkem včetně dílů. Časy v sekundách.

| Mise | Boss | Cílový čas `ttk` | `hpFloor` | Limit `bossfast` | HP jádra `b70` | HP celkem `b70` | Teoretický čas `b70` | Naměřeno `a` / `b70` / `b100` / `c` (bot `aim`) | Zbývá podu `b70` | Zásahy do lodi `b70` dmg/s |
|---|---|---|---|---|---|---|---|---|---|---|
| 5 | 1 | 16 | 2 500 | 25 | 4 029 | 4 029 | 19,0 | 32,8 / 23,8 / 23,9 / 16,8 | bez štítu | 9 |
| 10 | 2 | 20 | 5 000 | 30 | 11 312 | 13 122 | 25,7 | 61,4 / 26,5 / 26,5 / 20,8 | bez štítu | 24 |
| 15 | 3 | 24 | 9 000 | 35 | 18 310 | 24 170 | 34,4 | nepadl / nepadl / nepadl / nepadl | 95 % | 34 |
| 20 | 4 | 30 | 14 000 | 40 | 34 356 | 56 344 | 52,0 | nepadl / nepadl / nepadl / nepadl | 95 % | 44 |

Ekonomika při 70 % sestřelů: příjem za misi roste z 5,3 tis. na 77,6 tis., za kampaň 475 tis. Další stupeň přední zbraně stojí 16 000 (Vulcan), 60 000 (Blaster) a 175 000 (Laser). Na Laser se v misi 17 šetří 8,9 mise.

## 7. Co není součástí

- Duel s bossem, aréna a sigily: sonda je nelétá.
- Obtížnosti jiné než `normal`.
- Texty, grafika, zvuk.

# Report 42: Boss v nekonečné hře

Stav 2026-12-25, k plánu 41 (§4.5). Nic se tu nemění, jen měří a navrhuje. O úpravě rozhoduje vlastník.

## Verdikt

| # | Podezření | Výsledek |
|---|---|---|
| 1 | Minimum HP je na příchozí loď moc vysoké | **Vyvráceno.** Minimum nezabralo ani u nejslabšího pilota. Na level 10 přichází s palebnou silou 986, minimum odpovídá 652 |
| 2 | HP se počítá ze síly, kterou loď nemá | **Potvrzeno.** S vyváženou lodí nevadí. S neutaženými zbraněmi nebo po výměně zbraně trvá boj 1,5× až 4× déle, než má (opraveno, viz konec) |
| 3 | Rána od levelu 25 skáče | **Potvrzeno.** Na levelu 20 vydrží nejslabší pilot 4 zásahy, na 25 dva a na 30 jediný |

První boss nekonečné hry (level 10) tedy tuhý jako v kampani není, pokud loď utáhne svoje zbraně.

## Jak se měřilo

`test/endless_boss_report_test.dart` nechá čtyři piloty proletět nekonečnou hru až po level 35 na skutečných vlnách, cenách a vylepšeních hry:

```
flutter test test/endless_boss_report_test.dart --dart-define=BOSS_REPORT=true
```

| Pilot | Sestřelí | Vyčistí formací a chytí drop | Utratí z kreditů |
|---|---|---|---|
| slabý | 35 % | 10 % | 25 % |
| úsporný | 55 % | 25 % | 50 % |
| průměrný | 75 % | 50 % | 80 % |
| dobrý | 90 % | 75 % | 100 % |

„Skutečná síla“ je palebná síla, kterou generátor stíhá dobíjet při držené spoušti: `poweredDps`, dělené vytížením generátoru, když je nad 100 %.

**Omezení:**

- **Telemetrie v tom není.** Odsud se na ni nedalo dostat, takže úmrtnost ani skutečné lodě hráčů report nezná.
- Piloti letí jednou a neumírají. Skutečný hráč se po smrti vrací na začátek se vším, co má, a na bosse přichází silnější.
- Nákupy vybírá výpočet podle okamžitého zisku. Proto všichni zůstanou u Bubble Gun na nejvyšším stupni; hráč zbraně mění dřív. Mody, sigily a trupy se nepočítají.
- Čas je čistá střelba do jádra, bez uhýbání.

## 1. Minimum HP

| Pilot | Level | Skutečná síla | HP bosse | Čistý čas | Cíl |
|---|---|---|---|---|---|
| slabý | 10 | 986 | 19 003 | 19 s | 23 s |
| úsporný | 10 | 1 565 | 27 655 | 18 s | 23 s |
| průměrný | 10 | 2 177 | 38 161 | 18 s | 23 s |
| dobrý | 10 | 3 150 | 54 041 | 17 s | 23 s |
| slabý | 15 | 1 918 | 47 635 | 25 s | 26 s |
| slabý | 20 | 2 936 | 80 427 | 27 s | 29 s |

Na levelu 10 je boj dokonce kratší než cíl: sektor se staví před obchodem, takže boss nezná poslední nákupy.

## 2. Z čeho se HP počítá

`lastMaxDps` je špička `totalDps`. `totalDps` sčítá i zbraně, které generátor neutáhne, a špička nikdy neklesne. Boss na levelu 10, cíl 23 s:

| Loď | `totalDps` | Skutečná síla | Vytížení generátoru | HP bosse | Čistý čas |
|---|---|---|---|---|---|
| Laser VI, generátor VIII | 3 936 | 3 845 | 102 % | 90 537 | 24 s |
| Vulcan V, generátor V | 964 | 587 | 164 % | 22 177 | 38 s |
| Blaster VIII, generátor VIII | 2 523 | 1 622 | 156 % | 58 028 | 36 s |
| po výměně Bubble XXV za Blaster | 877 | 877 | 12 % | 79 856 | **91 s** |
| Laser VI, generátor III | 3 893 | 590 | 315 % | 89 542 | **152 s** |
| Blaster VIII, generátor III | 2 480 | 167 | 481 % | 57 034 | **341 s** |

Nejhorší je to pro hráče, který si koupí novou třídu zbraně: boss je stavěný na tu starou, vylepšenou. Přesně to ale hra odemykáním tříd chce.

Kampaň má slabší verzi téhož. Bere `poweredDps` současné lodi, takže výměna zbraně nevadí, ale vytížení generátoru taky nepočítá.

## 3. Rána

| Level | Rána | slabý: body lodi / zásahů | úsporný | průměrný | dobrý |
|---|---|---|---|---|---|
| 10 | 75 | 246 / 4 | 299 / 4 | 437 / 6 | 594 / 8 |
| 15 | 75 | 271 / 4 | 366 / 5 | 603 / 9 | 933 / 13 |
| 20 | 94 | 299 / 4 | 404 / 5 | 753 / 9 | 1 506 / 17 |
| 25 | 232 | 306 / **2** | 479 / 3 | 974 / 5 | 2 036 / 9 |
| 30 | 446 | 366 / **1** | 632 / 2 | 1 660 / 4 | 2 583 / 6 |
| 35 | 795 | 366 / **1** | 753 / 1 | 2 066 / 3 | 3 076 / 4 |

Trup a štít rostou jen z power-upů. Kdo jich chytá málo, tomu od levelu 25 rána bosse uteče. Měřítko plánu (aspoň 3 zásahy) neplní slabý pilot od levelu 25 a úsporný od levelu 30. Stejný koeficient (`_damageCoefficient`, z VB6) používají i běžní nepřátelé, tady jde jen o bosse.

## Návrh

1. **HP podle skutečné síly současné lodi.** Místo `lastMaxDps` použít `poweredDps` sníženou o vytížení generátoru. `lastMaxDps` zůstane tam, kde určuje složení vln (parita s VB6). Stejný výpočet dát i kampani. Vyvážené lodi se nic nezmění, po výměně zbraně klesne boj z 91 na 23 s.
2. **Strop rány jádra: třetina bodů lodi** (trup + štít), nejméně dnešních 75. Boss tak nikoho nezabije dřív než třetím zásahem. Dobrému pilotovi se až do levelu 35 nezmění nic, průměrnému až na levelu 35 (z 795 na 689).
3. Minimum HP nechat.

Práce na jeden malý PR: `Sector.create`, `Campaign.poweredDps`, testy. Před vydáním do obchodů stojí za to ověřit podle telemetrie, kolik hráčů na levelech 25 a výš umírá na bosse.

## Rozhodnutí a výsledek

Vlastník 2026-12-25: **a)** obojí, HP podle skutečné síly i strop rány. Hotovo ve verzi 3.13.4 (`Campaign.sustainedDps`, `maxDamage` v `Sector.addBossWave`).

**Oprava čísel v §2:** report dělil sílu i vytížením od zbraní, které generátor neutáhne vůbec. Ty ale nestřílí a nic neberou. Skutečná síla obou nejhorších lodí je proto vyšší a boj před úpravou byl kratší, než uvádí tabulka: 101 s místo 341 s a 67 s místo 152 s. Závěr se nemění.

| Loď (boss na levelu 10, cíl 23 s) | Před | Po |
|---|---|---|
| Vulcan V, generátor V | 36 s | 24 s |
| Blaster VIII, generátor VIII | 35 s | 23 s |
| po výměně Bubble XXV za Blaster | 91 s | 23 s |
| Laser VI, generátor III | 67 s | 23 s |
| Blaster VIII, generátor III | 101 s | 26 s (platí minimum HP) |

Zásahů do zničení lodi:

| Level | slabý | úsporný | průměrný | dobrý |
|---|---|---|---|---|
| 25 | 2 → 4 | 3 → 4 | 5 | 9 |
| 30 | 1 → 4 | 2 → 4 | 4 | 6 |
| 35 | 1 → 4 | 1 → 4 | 3 → 4 | 4 |

Platí pro obtížnost `normal`. Hard a Lord ránu násobí až po stropu.

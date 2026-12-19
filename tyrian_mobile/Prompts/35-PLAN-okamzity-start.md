# Plán 35: okamžitý start — po zapnutí se rovnou hraje (linka 2.x)

Stav 2026-12-19, větev `feat/instant-start-2.10` z `release/2.9.x`. Navazuje na plán 32 (Q1) a nahrazuje jeho `ComCenterGate`.

## Zadání vlastníka

Start musí být rychlý: žádný výběr skinů a žádný ComCenter před hrou. Po zapnutí se hraje od levelu, kde hráč skončil, se skinem a zbraněmi z minula. Měnit jde něco až v pauze a po konci levelu. První spuštění jde taky rovnou do hry, s volným skinem Kirian; ComCenter se vysvětlí později.

Rozhodnutí z 2026-12-19:

1. Jen linka 2.x. `main` (3.x, Steam) se nemění.
2. V pauze jde jen přepnout zbraně, které hráč už má. Nákup a vylepšení zůstávají v ComCenteru po levelu.
3. Pokračuje se od začátku levelu, ne z místa uprostřed.
4. Hlavní menu se ruší. Skiny, obnovení nákupů a Ukončit (desktop) jsou v pauze.

## Jak to funguje

- `main()` přečte `selected_skin` a předá ho `AssetLibrary.startWith`, takže se načítá jediný atlas. Při prvním spuštění se klíč **nezapisuje**: `SkinStoreService.init` bere uložený výběr jako znak staré instalace a odemkl by všechny skiny.
- `_startAtLaunch` (`lib/main.dart`) spustí misi, až je načtený save, hra má skutečnou velikost (iOS začíná na 0×0 a za letu se hrací pole nepřepočítává) a appka je v popředí.
- `PauseMenu` (`lib/ui/pause_menu.dart`) má řádek pro každý slot, kde je z čeho vybírat. Klepnutí přepne na další vlastněnou zbraň (`Vessel.cycleWeapon`).
- `SaveService.saveFitted` zapíše do savu jen to, která zbraň je osazená. Kredity a skóre nasbírané od začátku levelu do něj nepatří, protože level se po zapnutí hraje znovu.

## Co zkusit na telefonu

1. Nová instalace: po ikoně rovnou první level se skinem Kirian.
2. Ukončit hru uprostřed levelu a zapnout: stejný level od začátku, stejný skin a zbraně.
3. Pauza: přepnout zbraň, ukončit, zapnout; přepnutá zbraň zůstala.
4. Přihlášení do Game Center při prvním spuštění: hra pod ním neběží.

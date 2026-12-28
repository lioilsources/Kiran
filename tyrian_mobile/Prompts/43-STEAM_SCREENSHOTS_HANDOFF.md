# 43 — Handoff pro MacBook: nové snímky obrazovky na Steam (3.15)

Snímky na stránce Steamu jsou z verze 3.8.6 (4. 11. 2026) a neodpovídají hře: starý Command
Center, starý výběr skinů, prázdná mapa kampaně, loď letí zleva doprava. Steam navíc ukáže
před snímky jen první dvě videa, i když mají zapnuté „před snímky obrazovky“; Field Guide je
až za nimi. Snímky proto vidí každý hned po traileru.

## Co vznikne

Devět PNG 1920×1080 v `store/steam/screenshots/`, náhrada za dnešní. Pořadí je pořadí
v obchodě, první čtyři jsou vidět bez posouvání.

| # | Soubor | Co na něm je |
|---|---|---|
| 1 | `01_boss_duel.png` | Souboj s bossem, plno střel, nakreslený sigil |
| 2 | `02_sigil.png` | Sigil v akci uprostřed vlny (Storm nebo Halo) |
| 3 | `03_neon.png` | Hustá vlna, skin `geometry_wars` |
| 4 | `04_comcenter.png` | Dnešní Command Center s koupenou výbavou a mody |
| 5 | `05_lesson.png` | Lekce v kampani: JAX nebo MIRA s textem a tahem sigilu |
| 6 | `06_campaign.png` | Mapa kampaně s hotovými misemi a hvězdami, ne prázdná |
| 7 | `07_arcade.png` | Hustá vlna, skin `galaga` |
| 8 | `08_skins.png` | Dnešní výběr skinů |
| 9 | `09_coop.png` | Dvě lodě proti bossovi |

## Postup

1. Větev z aktuálního `main` (3.15.0 a novější). Nástroje na natáčení (`bin/promo_run.sh`,
   `bin/promo_ui.sh`, `PromoDirector`) jsou na větvi `feat/steam-trailer`, která je starší než 3.15:
   použij je lokálně nad `main`, aby snímky ukazovaly dnešní hru.
2. macOS build, angličtina, okno 16:9. Herní scény z `PromoDirector`, obrazovky menu ze záznamu
   okna. U menu stačí uložený postup s rozehranou kampaní.
3. Nic mimo hru: žádný kurzor, okraj okna, debug banner, cheaty ani nápis KIRIAN z titulku okna.
   Loď letí zprava doleva. Jen to, co hráč ve 3.15 opravdu uvidí.
4. Zmenši na 1920×1080, zkontroluj každý snímek v plné velikosti a přepiš
   `store/steam/screenshots/README.md` (verze, postup, pořadí).
5. PR s náhledem všech devíti. Do Steamworks nahraj až po schválení Olinem.

## Steamworks

Záznam 1324936 → Grafické prvky → Snímky obrazovky. Zveřejnění stránky bere najednou všechny
změny, tedy i rozpracované trailery. Snímky a trailery proto zveřejni společně, až budou hotové
obojí, a jen na slovo Olina.

## Hotovo, když

Devět snímků je v repu, Olin je schválil, jsou v konceptu ve Steamworks a staré jsou odebrané.

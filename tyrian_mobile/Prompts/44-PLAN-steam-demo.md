# 44 — Plán: demo na Steamu

Rozhodnutí vlastníka (28. 12. 2026): Kirian dostane na Steamu demo a kratší AI disclosure.
Demo má na stránce s jednou recenzí ukázat hru dřív, než za ni člověk zaplatí.

## Co demo obsahuje (schváleno 28. 12. 2026)

- **Kampaň: mise 1–5** včetně prvního bosse a lekcí s JAXem a MIROU. Pátá mise je první
  boss (`kCampaignNodes`), takže demo má vlastní vrchol.
- **Endless: první 3 sektory** (dnešní `webDemoSectors`).
- **3 skiny z 24** (Kiran, Arcade Formation, Neon Grid), ostatní jsou ve výběru vidět zamčené s textem „v plné hře“.
- **Souboj s bossem** (rozhodnuto 1. 1. 2027): tlačítko v hlavním menu vedle kampaně. První tři
  bossové kampaně za sebou, na čas, v jedné ze tří hotových lodí s mody (DYNAMO, DART, COLOSSUS);
  každá má vlastní nejlepší čas. Výdrž bossů je pro všechny stejná (`BossRush.dps`), aby volba
  lodi něco znamenala. Poprvé předchází lekce HOP a rozhovor o míření. Dokud hráč neumí vrstvu
  ARMS nebo WING, kreslí LB a RB totéž co RT, jinak by mu místo HOP vyšel PING. Porážka vrátí téhož bosse a stojí jen čas. Na konci čas, nejlepší čas
  a odkaz na plnou hru. Kód: `lib/systems/training/boss_rush.dart`, testy `test/boss_rush_test.dart`.
  Druhé demo nebude: dělilo by hráče a všechno kolem by bylo dvakrát.
- Bez tréninkové arény (cvičení, kata) a LAN co-opu.
- Konec dema: obrazovka „Pokračuj v plné hře“. Postup se přenese.

## Uložená hra

Plná hra ukládá do složky podle `CompanyName` a `ProductName` (Windows), `APPLICATION_ID`
(Linux) a bundle id (macOS). Když je demo nezmění, čte plná hra stejný soubor a postup se
přenese sám. Ověřit na každém systému, i opačný směr: demo nesmí poškodit pozici plné hry
(sektor za hranicí dema, zamčený skin jako vybraný).

## Stav

- **Fáze 0 a 1 hotové (28. 12. 2026):** `lib/game/demo.dart`, `lib/ui/demo_end.dart`,
  testy `test/demo_test.dart`. Mise 6 a dál vedou na mapě do obchodu, zamčený skin také.
  Endless se po 3. sektoru uloží na začátek 4., kde plná hra pokračuje.
- **Fáze 2 rozpracovaná (28. 12. 2026):** aplikace „Kirian Demo“ založená, App ID 6005440,
  bez poplatku a bez vlastní stránky v obchodě. Depoty 6005441 (Windows), 6005442 (Linux),
  6005443 (macOS), spouštění a Linux runtime (sniper) jsou stejné jako u plné hry.
  Technické nastavení čeká na zveřejnění ve Steamworks, bez něj nejde nahrát build.
  Zbývá: dotazník o obsahu, obrázky pro výběry a knihovnu, ikony, vývojář a vydavatel,
  datum vydání, systémové požadavky, podpůrné programy.
- **Fáze 3 v CI:** `steam-deploy.yml` spuštěný ručně se zaškrtnutým `demo` staví a nahraje demo.
  První běh nech bez `releaseBranch`.
- **Na skutečném buildu neověřeno:** odkaz `steam://store/…` na Windows, Linuxu a v sandboxu
  macOS, a přenos uložené hry mezi demem a plnou hrou na každém systému.
- Demo builduj **bez `TELEMETRY_KEY`**: statistika nepozná demo od plné hry a nová hodnota
  by byla změna zásad soukromí.

## Fáze

0. **Přepínač `STEAM_DEMO`** (`--dart-define`) vedle `webDemo`. Limity na jednom místě
   (`lib/game/demo.dart`), web demo je používá také. Testy: mise 6 je zamčená, konec po misi 5,
   zamčené skiny, uložená hra oběma směry.
1. **Obrazovky:** konec dema a zamčené položky ve všech jazycích, ovládání padem i klávesnicí.
   Odkaz do obchodu otevře stránku ve Steamu; ověřit, že na Windows a Linuxu odkaz funguje.
2. **Steamworks:** základní aplikace → All associated packages, DLC, demos and tools → Add Demo.
   Demo má vlastní App ID, depoty a dotazník o obsahu. Vlastní stránku nepotřebuje, tlačítko
   „Stáhnout demo“ bude na stránce hry. Založení a případné potvrzení v mobilu dělá vlastník.
3. **CI:** `steam-deploy.yml` umí demo jako druhou aplikaci (vlastní App ID, stejný build účet
   s právy na demo). Nikdy ne na `default` samo.
4. **Kontrola Valve**, pak vydání na slovo vlastníka. Po vydání dema se musí znovu zveřejnit
   stránka hry, jinak se tlačítko neobjeví.
5. **Oznámení:** Steam dovolí jednou, do dvou týdnů od vydání, poslat zprávu lidem, kteří mají
   hru na seznamu přání. Poslat až s novými snímky a trailery na stránce.

## Kontrola Valve

Podle Steamworks (28. 12. 2026): stránka a obrázky 2–3 pracovní dny, build až 14 pracovních dnů.
Poplatek se při založení dema neplatil.

## Hotovo, když

Demo jde stáhnout ze stránky hry, končí po prvním bossovi, postup se přenese do plné hry a gate
i CI jsou zelené.

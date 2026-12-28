# TapFun build

TapFun je cloudová herní služba: hra běží na jejich Windows serveru a streamuje se do
prohlížeče. Pro ni je samostatná varianta Windows buildu, přepínač
`--dart-define=TAPFUN=true` (`tapfunBuild` v `lib/game/platform_config.dart`).

## Jak vyrobit ZIP

GitHub Actions → **TapFun Build** → Run workflow. Artefakt obsahuje
`Kirian-tapfun-<verze>.zip`. Workflow běží i na PR, který mění `tapfun.yml` nebo
`tool/package_tapfun.ps1`.

Ručně na Windows:

```
cd tyrian_mobile
flutter build windows --release --dart-define=TAPFUN=true
pwsh tool/bundle_vcruntime.ps1
pwsh tool/package_tapfun.ps1 -Version 3.15.0
```

## Údaje do formuláře TapFun

- Spustitelný soubor: `Kirian\Kirian.exe`. Název složky i exe se mezi buildy nemění, verze je
  jen v názvu ZIPu.
- Uložená hra: `%APPDATA%\ol1n\Kirian\shared_preferences.json`. Jeden soubor s veškerým postupem
  i nastavením. Cestu skládá `path_provider_windows` z `CompanyName` a `ProductName`
  v `windows/runner/Runner.rc`, proto se ty dvě hodnoty nesmí měnit.

## Čím se liší od Steam buildu

- Bez LAN co-opu: tlačítka JOIN a HOST v ComCenteru nejsou, žádné sockety ani discovery.
- Vždy fullscreen, F11 ani Alt+Enter ho nevypnou.
- Bez ukončení hry: menu ani pauza ho nenabízejí a Esc v menu hru nezavře (`canQuit`).
  Hráč končí v prohlížeči.
- Bez telemetrie (žádný `TELEMETRY_*`, a `tapfunBuild` ji vypíná i s klíčem).
- `google_fonts` nic nestahuje (`allowRuntimeFetching = false`). Písma skinů jsou
  přibalená z `assets/google_fonts/` (licence OFL, viz `NOTICE.txt`). Do pubspec je přidá až
  workflow, takže ostatní buildy a testy se nemění. Ruční build: přidej
  `- assets/google_fonts/` do `flutter: assets:` sám.
- Vedle exe jsou knihovny Visual C++ (`tool/bundle_vcruntime.ps1`, stejně jako v ostatních
  Windows buildech), takže není potřeba VC++ redistributable.

Steamworks SDK hra nepoužívá v žádném buildu, takže TapFun varianta nemusí nic odstraňovat.
Odkazy ven se na Windows neotevírají ani ve Steam buildu.

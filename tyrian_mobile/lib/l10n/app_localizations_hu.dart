// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'MÉGSE';

  @override
  String get connect => 'CSATLAKOZÁS';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Nem sikerült csatlakozni: $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'A gazda látható volt, de a kapcsolat nem jött létre.\n\nA közeli játékhoz peer-to-peer Wi-Fi kell, amelyet az iOS kikapcsol, amíg a Személyes hotspot be van kapcsolva — kapcsolja ki a hotspotot mindkét eszközön, és próbálja újra, vagy csatlakoztassa mindkét eszközt ugyanahhoz a Wi-Fi-hez.';

  @override
  String get gameOverCampaign =>
      'A küldetés elbukott — a felszerelés és a kreditek megmaradnak. Próbálja újra a Parancsnoki központból.';

  @override
  String get gameOverEndless =>
      'Újjáépítés az 1. szektorban — a felszerelés és a kreditek megmaradnak';

  @override
  String get waitingForHost => 'Várakozás a gazdára...';

  @override
  String get waitingForHostHint => 'A játék akkor indul, amikor a gazda kész';

  @override
  String get vesselLost => 'A HAJÓ ELVESZETT';

  @override
  String scoreValue(String score) {
    return 'Pontszám: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Kredit: $credits';
  }

  @override
  String get creditsPrefix => 'Kredit: ';

  @override
  String get leaderboard => 'RANGLISTA';

  @override
  String get achievements => 'EREDMÉNYEK';

  @override
  String get redeploy => 'VISSZA A HARCBA';

  @override
  String get resume => 'FOLYTATÁS';

  @override
  String get pause => 'SZÜNET';

  @override
  String get paused => 'SZÜNETEL';

  @override
  String get skins => 'SKINEK';

  @override
  String get skin => 'SKIN';

  @override
  String get soundOn => 'HANG: BE';

  @override
  String get soundOff => 'HANG: KI';

  @override
  String get musicOn => 'ZENE: BE';

  @override
  String get musicOff => 'ZENE: KI';

  @override
  String get statsOn => 'STATISZTIKA: BE';

  @override
  String get statsOff => 'STATISZTIKA: KI';

  @override
  String get mainMenu => 'FŐMENÜ';

  @override
  String get quitToDesktop => 'KILÉPÉS AZ ASZTALRA';

  @override
  String get selectSkin => 'VÁLASSZ SKINT';

  @override
  String get difficulty => 'NEHÉZSÉG';

  @override
  String get language => 'NYELV';

  @override
  String get languageAuto => 'AUTOMATIKUS';

  @override
  String get difficultyEasy => 'KÖNNYŰ';

  @override
  String get difficultyNormal => 'NORMÁL';

  @override
  String get difficultyHard => 'NEHÉZ';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'HADJÁRAT';

  @override
  String get quit => 'KILÉPÉS';

  @override
  String get restorePurchases => 'VÁSÁRLÁSOK VISSZAÁLLÍTÁSA';

  @override
  String get locked => 'ZÁROLVA';

  @override
  String get mainMenuTooltip => 'Főmenü';

  @override
  String nodeLevel(int level) {
    return '$level. SZINT';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return '$level. SZINT · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint =>
      'Zárolva. Előbb teljesítse az előző csomópontot.';

  @override
  String get flyAgain => 'REPÜLÉS ÚJRA';

  @override
  String get launch => 'INDÍTÁS';

  @override
  String zoneLabel(int zone) {
    return '$zone. ZÓNA';
  }

  @override
  String get objectiveStar => 'CSILLAG';

  @override
  String get continueButton => 'TOVÁBB';

  @override
  String get replayNode => 'CSOMÓPONT ÚJRA';

  @override
  String get retry => 'ÚJRA';

  @override
  String get nodeCleared => 'CSOMÓPONT TELJESÍTVE';

  @override
  String get nodeFailed => 'CSOMÓPONT ELBUKVA';

  @override
  String get weaponTierUnlocked => 'ÚJ FEGYVERSZINT FELOLDVA';

  @override
  String get onSaleInComCenter => 'Megvásárolható a Parancsnoki központban.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: ajándék, a hangárban várja.';
  }

  @override
  String get requiredTasksHint =>
      'A kötelező feladatok döntenek a csomópontról. Repüljön újra — amit megszerzett, megmarad.';

  @override
  String get objClear => 'Tisztítsa meg a szektort';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lőjön le $count ellenséget',
      one: 'Lőjön le 1 ellenséget',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Ne sérüljön a hajótest';

  @override
  String objHull(int percent) {
    return 'Fejezze be $percent% feletti hajótesttel';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semmisítsen meg $count ellenséget ezzel: $weapon',
      one: 'Semmisítsen meg 1 ellenséget ezzel: $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semmisítsen meg $count ellenséget az oldalágyúkkal',
      one: 'Semmisítsen meg 1 ellenséget az oldalágyúkkal',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Induljon $weapon fegyverrel elöl';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Induljon $weapon fegyverrel oldalt';
  }

  @override
  String get objBuySideGun => 'Vegyen oldalágyút a Parancsnoki központban';

  @override
  String objUpgradeGenerator(int level) {
    return 'Fejlessze a generátort $level. szintre';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Fejlessze az elülső ágyút $level. szintre';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Fejlesszen egy oldalágyút $level. szintre';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gyűjtsön be $count bónuszt',
      one: 'Gyűjtsön be 1 bónuszt',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semmisítsen meg $count teljes alakzatot',
      one: 'Semmisítsen meg 1 teljes alakzatot',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Ne ütközzön aszteroidának';

  @override
  String objUnderTime(int seconds) {
    return 'Fejezze be $seconds mp alatt';
  }

  @override
  String get objStripBoss => 'Semmisítse meg a boss minden részét a mag előtt';

  @override
  String get joinCoopTitle => 'Csatlakozás co-ophoz';

  @override
  String get cannotSearchNetwork => 'Ezen a hálózaton nem lehet keresni';

  @override
  String get joinHintNearby =>
      'Ugyanaz a Wi-Fi minden eszközön működik. Az iPhone, az iPad és a Mac a közelben nélküle is megtalálja egymást — mindkettőn kikapcsolt Személyes hotspottal.';

  @override
  String get joinHintWifi =>
      'Mindkét játékosnak ugyanazon a Wi-Fi-n kell lennie — a Személyes hotspot is megfelel.';

  @override
  String noHostsYet(String hint) {
    return 'Még nincs gazda. $hint';
  }

  @override
  String get lookingForHosts => 'Gazdák keresése ezen a Wi-Fi-n és a közelben…';

  @override
  String get hostNearby => 'Közel · Bluetooth / peer-to-peer Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · ugyanaz a Wi-Fi';
  }

  @override
  String get enterIpManually => 'IP megadása kézzel';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'PAJ';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — PAJZS VÉDI';
  }

  @override
  String get bossPartTurret => 'Lövegtorony';

  @override
  String get bossPartShieldPod => 'Pajzsmodul';

  @override
  String get bossPartThruster => 'Hajtómű';

  @override
  String get bossPartCannon => 'Ágyú';

  @override
  String sectorUnknownSpace(int level) {
    return '$level. szektor — Ismeretlen űr';
  }

  @override
  String get player2Joined => 'A 2. játékos csatlakozott!';

  @override
  String get player2Disconnected => 'A 2. játékos kilépett';

  @override
  String get hostDisconnected => 'A gazda kilépett';

  @override
  String maxLevelSold(String amount) {
    return 'Max. szint! Eladva: \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return '$tier. fegyverszint feloldva';
  }

  @override
  String get cheatsEnabled => 'Csalások bekapcsolva';

  @override
  String get cheatsDisabled => 'Csalások kikapcsolva';

  @override
  String get cheatsMaxed =>
      'CSALÁS: kredit a maximumon, minden fegyver feloldva';

  @override
  String get cheats => 'CSALÁSOK';

  @override
  String get maxCredits => 'MAX. KREDIT';

  @override
  String get sectionStats => 'STATISZTIKA';

  @override
  String get sectionLoadout => 'FELSZERELÉS';

  @override
  String levelShort(int level) {
    return 'Sz.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'FEJL';

  @override
  String get sell => 'ELAD';

  @override
  String get buy => 'VESZ';

  @override
  String get commandCenter => 'PARANCSNOKI KÖZPONT';

  @override
  String get pilot => 'Pilóta';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'PONTSZÁM';

  @override
  String get nextWeapon => 'KÖVETKEZŐ FEGYVER';

  @override
  String pointsValue(String points) {
    return '$points pont';
  }

  @override
  String get slotFront => 'Elöl';

  @override
  String get slotLeft => 'Bal';

  @override
  String get slotRight => 'Jobb';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Pajzs';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'KÜLDETÉS INDÍTÁSA';

  @override
  String get startMission => 'KÜLDETÉS KEZDÉSE';

  @override
  String get continueMission => 'KÜLDETÉS FOLYTATÁSA';

  @override
  String get padControlsHint =>
      '[↑↓] Sor   [←→] Választás   [A] Vesz/Fejleszt/Vált   [X/Y] Elad   [OPTIONS] Küldetés folytatása';

  @override
  String get host => 'GAZDA';

  @override
  String hostingAs(String name) {
    return 'GAZDA: $name';
  }

  @override
  String get join => 'CSATLAKOZÁS';

  @override
  String get familyBubble => 'BUBBLE';

  @override
  String get familyVulcan => 'VULCAN';

  @override
  String get familyBlaster => 'BLASTER';

  @override
  String get familyStar => 'STAR';

  @override
  String get familyLaser => 'LASER';

  @override
  String get overload => 'TÚLTERHELÉS';

  @override
  String weaponOff(String weapon) {
    return '$weapon KI — túl gyenge a generátor';
  }

  @override
  String unlocksAt(String points) {
    return 'Feloldás $points pontnál';
  }

  @override
  String joinConnecting(String target) {
    return 'Csatlakozás: $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'A gazda nem válaszolt: $reason.\n\nMindkét játékosnak ugyanazon a Wi-Fi-n kell lennie (a Személyes hotspot is megfelel), és a gazdának meg kell nyomnia a GAZDA gombot. Ellenőrizze a címet, és próbálja újra.';
  }

  @override
  String get lanJoinNoAnswer => 'nincs válasz';

  @override
  String objBossUnder(int seconds) {
    return 'Semmisítse meg a boss magját $seconds mp-en belül a megjelenése után';
  }

  @override
  String get sectionHangar => 'HANGÁR';

  @override
  String get sectionVault => 'TREZOR';

  @override
  String get rackSide => 'Oldal';

  @override
  String get rackHull => 'Hajótest';

  @override
  String get rarityCommon => 'GYAKORI';

  @override
  String get rarityRare => 'RITKA';

  @override
  String get rarityMythic => 'MITIKUS';

  @override
  String get curse => 'ÁTOK';

  @override
  String get modFit => 'BESZERELÉS';

  @override
  String get modUnfit => 'KISZERELÉS';

  @override
  String get modForge => 'KOVÁCSMŰHELY';

  @override
  String get forgeHint =>
      'Válasszon 3 egyforma ritkaságút, hogy 1 következőt kovácsoljon';

  @override
  String get vaultEmpty =>
      'Még nincs mod. Teljesítsen egy csomópontot minden csillaggal, győzzön le gyorsan egy bosst, vagy lőjön le egy bosst a végtelen módban.';

  @override
  String modNeeds(String families) {
    return 'Működik ezekkel: $families';
  }

  @override
  String get modRackFull => 'A tartó megtelt';

  @override
  String get modAlreadyFitted => 'Már beszerelve';

  @override
  String get modWrongRack => 'Nem illik ebbe a tartóba';

  @override
  String modsSpilled(int n) {
    return '$n mod vissza a trezorba';
  }

  @override
  String get hullLocked => 'Zárolva';

  @override
  String hullUnlockBoss(int n) {
    return 'Győzze le a hadjárat $n. bossát';
  }

  @override
  String get hullUnlockFinish =>
      'Fejezze be a hadjáratot, vagy érje el a 30. szektort';

  @override
  String get statAgility => 'MOZ';

  @override
  String get statHitbox => 'TAL';

  @override
  String get perkNone => 'Gyári hajó';

  @override
  String get perkAfterimage => 'Álljon meg: lövések ×1,5';

  @override
  String get perkBulwark => 'A pajzson átjutó sebzés felére csökken';

  @override
  String get perkOverclock => 'A kapacitás 130 %-áig lő, lassabban';

  @override
  String get perkBattery => 'Egy ingyenes harci drón kíséri';

  @override
  String get rewardTitle => 'JUTALOM';

  @override
  String newHull(String name) {
    return 'Új hajótest: $name';
  }

  @override
  String get socketEmpty => 'üres';

  @override
  String fxStreams(int n) {
    return '$n párhuzamos sugár';
  }

  @override
  String fxFan(int n) {
    return '$n lövéses legyező';
  }

  @override
  String fxSalvo(int n) {
    return '$n lövéses sortűz';
  }

  @override
  String fxFireRate(String x) {
    return 'Tűzgyorsaság ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Sebzés ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Lövedéksebesség ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Lövedékméret ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Energiafogyasztás ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Célkövetés +$n';
  }

  @override
  String fxPierce(int n) {
    return '$n célponton hatol át';
  }

  @override
  String get fxPierceAll => 'Mindenen áthatol';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % esély ×$x sebzésre';
  }

  @override
  String fxBossCrit(String x) {
    return '×$x kritikus a bossokon';
  }

  @override
  String fxFork(int n) {
    return 'A találatok $n lövést szórnak szét';
  }

  @override
  String get fxChain => 'A szórt lövések újra szóródnak';

  @override
  String get fxSplit => 'Találatkor kettéválik';

  @override
  String get fxFrost => 'A találatok lelassítják az ellenséget';

  @override
  String get fxCrossfire => 'Az oldalágyúk befelé céloznak';

  @override
  String get fxRearguard => 'Az oldalágyúk hátrafelé is lőnek';

  @override
  String get fxOrbit => 'A lövések kígyóznak';

  @override
  String fxBounce(int n) {
    return '$n× visszapattan a falakról';
  }

  @override
  String get fxBounceTop => '…és a tetejéről is';

  @override
  String get fxOverdrive => 'Energiaadósságra is lő';

  @override
  String get fxReactor => 'A kapacitás feletti fegyverek is lőnek, lassan';

  @override
  String fxGenPower(String x) {
    return 'Generátortöltés ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Generátorkapacitás ×$x';
  }

  @override
  String get fxSurge => 'Teli generátor: lövések ×2';

  @override
  String fxSiphon(int pct) {
    return 'A találatok $pct % energiát töltenek vissza';
  }

  @override
  String fxHp(String x) {
    return 'Hajótest ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Pajzs ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Pajzsregeneráció ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'A találatok $n HP-t gyógyítanak';
  }

  @override
  String get fxMagnet => 'Magához vonzza a bónuszokat';

  @override
  String get fxMagnetAll => 'Minden bónuszt magához vonz';

  @override
  String fxReflect(int pct) {
    return 'A pajzsról a lövések $pct %-a visszarepül';
  }

  @override
  String get fxReflectGuided => 'A visszavert lövések célt követnek';

  @override
  String fxGhost(String sec) {
    return 'Sérthetetlen $sec mp-ig a hajótest találata után';
  }

  @override
  String get fxNova => 'Megtört pajzs: robbanás az egész képernyőn';

  @override
  String fxAgility(String x) {
    return 'Mozgékonyság ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Találati zóna ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Kredit ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Pontszám ×$x';
  }

  @override
  String get fxSatellite => 'Egy harci drón kíséri';

  @override
  String get fxTimewarp => 'A hajótest találata lelassítja az időt';

  @override
  String get fxGambler => 'Minden lövés véletlen fegyver';

  @override
  String get vaultAll => 'MIND';

  @override
  String get sigilMissUnknown => 'ismeretlen alakzat';

  @override
  String get sigilMissTooSlow => 'túl lassú';

  @override
  String get sigilMissSkippedDot => 'kihagyott egy pontot';

  @override
  String get sigilMissLeftRimEarly => 'túl korán elengedted';

  @override
  String get sigilMissWrongDirection => 'fordítva rajzolva';

  @override
  String get sigilMissWrongLayer => 'rossz vállgomb';

  @override
  String get sigilDry => 'nincs elég töltés';

  @override
  String get sigilBusy => 'az előző még fut';

  @override
  String get arena => 'ARÉNA';

  @override
  String get arenaBossParts => 'BOSS RÉSZEK';

  @override
  String get arenaBareCore => 'csupasz mag';

  @override
  String get arenaCompanions => 'KÍSÉRŐK';

  @override
  String get arenaCharge => 'TÖLTÉS';

  @override
  String get arenaChargeNormal => 'NORMÁL';

  @override
  String get arenaSpeed => 'VILÁG SEBESSÉGE';

  @override
  String get arenaDrill => 'GYAKORLÁS';

  @override
  String get arenaFreePlay => 'SZABAD JÁTÉK';

  @override
  String get arenaFight => 'HARC';

  @override
  String get arenaNewBoss => 'ÚJ BOSS';

  @override
  String get arenaLeave => 'ARÉNA ELHAGYÁSA';

  @override
  String get arenaHint =>
      'A boss halála pillanatában visszatér. Itt semmi sem mentődik.';

  @override
  String get arenaColCast => 'VARÁZS';

  @override
  String get arenaColMiss => 'HIBA';

  @override
  String get arenaColAvg => 'ÁTL';

  @override
  String get arenaColBest => 'LEGJOBB';

  @override
  String get arenaColTime => 'LEGGYORSABB';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bossok $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: JELEK';

  @override
  String get padSchemeClassic => 'PAD: KLASSZIKUS';

  @override
  String get padSouthpawOn => 'BALKEZES: BE';

  @override
  String get padSouthpawOff => 'BALKEZES: KI';

  @override
  String get sigilDescHop => 'Gyors szökkenés a pöccintés irányába';

  @override
  String get sigilDescSidestep => 'Hosszú oldallépés a pályán át';

  @override
  String get sigilDescStrike => 'Előrerontás három erős lövéssel, majd vissza';

  @override
  String get sigilDescRetreat => 'Hátrálás, miközben a fedezőtűz előre megy';

  @override
  String get sigilDescDash => 'Átlós kitörés a tűzön át, közben sérthetetlen';

  @override
  String get sigilDescRoll => 'Orsózás oldalra, sérthetetlen';

  @override
  String get sigilDescShadow => 'Rátapad a legközelebbi ellenség alá és tüzel';

  @override
  String get sigilDescEcho =>
      'Egy árny félsebzéssel ismétli az utolsó két másodperced';

  @override
  String get sigilDescLoop => 'Bukfenc felül: a lövések alattad mennek el';

  @override
  String get sigilDescSlalom => 'S-kanyar a pályán át legyezőtűzzel';

  @override
  String get sigilDescCorkscrew => 'Dugóhúzó előre, körkörös tűz, sérthetetlen';

  @override
  String get sigilDescSnapshot => 'Egy erős lövés a pöccintés irányába';

  @override
  String get sigilDescBroadside => 'Sortűz mindkét oldalról';

  @override
  String get sigilDescVolley => 'Öt feltöltött sugár előre';

  @override
  String get sigilDescCaltrop => 'Akna, ami elnyeli a lövéseket és felrobban';

  @override
  String get sigilDescFrenzy =>
      'Pár másodpercig gyorsabban tüzelnek a fegyverek';

  @override
  String get sigilDescStasis =>
      'Az ellenség és lövései fél sebességre lassulnak';

  @override
  String get sigilDescHalo =>
      'A pajzs négyszer gyorsabban töltődik, és semmi sem jut át';

  @override
  String get sigilDescRadial => 'Tizenhat lövésből álló gyűrű';

  @override
  String get sigilDescStorm => 'Minden fegyver teljes erővel tüzel, ingyen';

  @override
  String get sigilDescPing => 'A kísérők oda tüzelnek, ahová pöccintesz';

  @override
  String get sigilDescWingman => 'Szárnysegéd hívása a rajzolt oldalra';

  @override
  String get sigilDescHunter =>
      'Vadász hívása, ami előre repül és célt választ';

  @override
  String get sigilDescWarden =>
      'Őrző hívása, ami felfogja a neked szánt lövéseket';

  @override
  String get sigilDescFormation =>
      'A kísérők széles és ék alakzat között váltanak';

  @override
  String get sigilDescWhirl =>
      'A kísérők körülötted keringenek és elnyelik a lövéseket';

  @override
  String get sigilDescSacrifice =>
      'A kísérők lecsapnak és felrobbannak, töltést visszaadva';

  @override
  String get grimoire => 'GRIMOÁR';

  @override
  String get grimoireHint =>
      'Rajzolj a jobb karral. LB: ARMS, RB: WING, mindkettő: MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'ár $cost';
  }

  @override
  String get sigilUntouchable => 'sérthetetlen';

  @override
  String get lessonWatch => 'NÉZD';

  @override
  String get lessonTrace => 'RAJZOLD UTÁNA';

  @override
  String get lessonSlow => 'LASSÚ';

  @override
  String get lessonLive => 'TELJES SEBESSÉG';

  @override
  String get lessonStreak => 'ÖTÖT EGYMÁS UTÁN';

  @override
  String get lessonLearned => 'MEGTANULVA';

  @override
  String lessonTempo(int pct) {
    return 'TEMPÓ $pct %';
  }

  @override
  String get hintHop => 'Pöccintsd a jobb kart';

  @override
  String get hintLoop => 'Rajzolj kört: átrepülsz a lövések felett';

  @override
  String get hintStream => 'Nyomd az LT-t: két-három sugár';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'NINCS';

  @override
  String kataNext(String sigil, String secs) {
    return 'következő $sigil $secs mp múlva';
  }

  @override
  String get arenaGauntlet => 'KESZTYŰ';

  @override
  String get arenaOn => 'BE';

  @override
  String get arenaOff => 'KI';

  @override
  String gauntletRating(int rating, int best) {
    return 'Értékelés $rating · legjobb $best';
  }

  @override
  String get duelWarning => 'FIGYELEM';

  @override
  String get duelHintPad1 => 'A jobb kar céloz és tüzel';

  @override
  String get duelHintPad2Rt =>
      'Tartsd az RT-t, LB-t vagy RB-t: a jobb kar jeleket rajzol';

  @override
  String get duelHintPad2Lt =>
      'Tartsd az LT-t, LB-t vagy RB-t: a jobb kar jeleket rajzol';

  @override
  String get duelHintClassic =>
      'Bal kar repül · B, RB vagy RT az orr irányába tüzel';

  @override
  String get duelHintKeys1 => 'Nyilak: célzás és tűz · WASD: repülés';

  @override
  String get duelHintKeys2 =>
      'Szóköz az orr irányába tüzel · a numerikus billentyűzet jeleket rajzol';

  @override
  String get arenaDuelBinding => 'PÁRBAJ TARTÁS';

  @override
  String get duelBindingRt => 'RT + KAR';

  @override
  String get duelBindingLt => 'LT + KAR';

  @override
  String get arenaDuelFrame => 'PAD ELŐRE';

  @override
  String get duelFrameNose => 'AZ ORR';

  @override
  String get duelFrameUp => 'FEL';

  @override
  String get arenaDuelAimFires => 'CÉLZÁS TÜZEL';

  @override
  String get duelCutInFirst => 'BOSS KÖZELI: ELSŐ ALKALOM';

  @override
  String get duelCutInAlways => 'BOSS KÖZELI: MINDIG';

  @override
  String get duelCutInNever => 'BOSS KÖZELI: SOHA';

  @override
  String get arenaDuelDrill => 'PÁRBAJ GYAKORLÁS';

  @override
  String get duelDrillOff => 'NINCS';

  @override
  String get duelDrillAim => 'CÉLOZZ ÉS LŐJ';

  @override
  String get duelDrillAimHow => 'Fordítsd a jobb kart a bossra és találd el';

  @override
  String get duelDrillHold => 'TARTSD AZ ORRT';

  @override
  String get duelDrillHoldHow =>
      'Tarts egy tartásgombot és repülj: az orr helyben marad';

  @override
  String get duelDrillDraw => 'RAJZOLJ ELŐRE';

  @override
  String get duelDrillDrawHow => 'Tartásban rajzolj jelet a boss felé';

  @override
  String get duelDrillTurn => 'FORDULJ MEG';

  @override
  String get duelDrillTurnHow =>
      'A boss alattad van: fordítsd az orrt és találd el';

  @override
  String get duelDrillDone => 'KÉSZ';

  @override
  String get swapHint => 'Két ujjal a második fegyverkészleteddel lősz';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: erősebb lövések';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: a hajótest megjavítva';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount pajzs, gyorsabban töltődik';
  }

  @override
  String get pickupGenerator =>
      'Erősebb generátor: több energia a fegyvereknek';

  @override
  String pickupCredits(String amount) {
    return '+$amount kredit a ComCenterbe';
  }

  @override
  String get tutPickupWeapon =>
      'A fegyverbónusz emeli a szintet: több sebzés, gyorsabb tűz';

  @override
  String get tutPickupHealth =>
      'A javítás foltozza a törzset; épen a max. HP-t is növeli';

  @override
  String get tutPickupShield =>
      'A pajzs a törzs előtt fogja fel a találatokat, és magától töltődik';

  @override
  String get tutPickupGenerator =>
      'A generátor táplálja a fegyvereket: több energia, több tűz';

  @override
  String get tutPickupCredits =>
      'Kreditből fegyvert és fejlesztést veszel a ComCenterben';

  @override
  String get tutBoss =>
      'BOSS! Az élete a felső sáv. Mozogj és lőj folyamatosan';

  @override
  String get tutLowHp => 'Gyenge a törzs! Javítás vagy a ComCenter segít';

  @override
  String get tutGenStarved =>
      'A fegyvereid több energiát kérnek, mint a generátor ad: fejleszd';

  @override
  String get tutCanAfford =>
      'Futja egy fejlesztésre: kör után nézz be a ComCenterbe';

  @override
  String get tutFly =>
      'Húzd az ujjad a repüléshez. Amíg érinted, a fegyverek lőnek';

  @override
  String get introCollect => 'Kapd el az ellenségek ejtette ikonokat';

  @override
  String get introShop => 'Körök között költsd a kreditet a ComCenterben';

  @override
  String get objBoss => 'Cél: éld túl a hullámokat és győzd le a bosst';

  @override
  String get objSurvive => 'Cél: éld túl a hullámokat';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits kredit · $kills kilövés';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Legjobb fegyver: $weapon';
  }

  @override
  String get deathBoss => 'A boss lövései fájnak: erősebb pajzs időt nyer';

  @override
  String get deathShield =>
      'Fejleszd a pajzsot a ComCenterben: a törzs előtt fogja fel a találatot';

  @override
  String get deathGuns =>
      'Erősebb fegyverek letarolják a hullámokat, mielőtt ártanának';

  @override
  String get allSkins => 'ALL SKINS';

  @override
  String allSkinsCredited(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You already own $count skins, we\'ve credited them',
      one: 'You already own 1 skin, we\'ve credited it',
    );
    return '$_temp0';
  }

  @override
  String get keysControlsHint =>
      '[↑↓] Sor   [←→] Választás   [ENTER] Vétel/Fejlesztés/Csere   [DEL] Eladás   [ESC] Tovább';

  @override
  String get swapHintMouse =>
      'Tartsd lenyomva a jobb egérgombot vagy a Shiftet, és a második fegyvereiddel lősz';

  @override
  String get tutFlyMouse =>
      'Mozgasd az egeret a repüléshez. Tartsd lenyomva a bal gombot a lövéshez';

  @override
  String get grimoireHintKeys =>
      'Írd be az alakzatokat a numerikus billentyűzeten vagy az U I O / J K L / M , . gombokon. Shift az ARMS, Ctrl a WING, mindkettő a MEGA BLAST.';

  @override
  String get hintHopKeys => 'Nyomj meg egy numerikus gombot: arra ugrasz';

  @override
  String get hintLoopKeys =>
      'Írj egy kört a numerikus billentyűzeten: átrepülsz a lövések fölött';

  @override
  String get hintStreamKeys =>
      'Nyomd meg az E-t: két vagy három sugár. Q visszavesz';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'ÚJRA JÁTSZOM';

  @override
  String get hintWeapon => 'Fegyver';

  @override
  String get hintAction => 'Művelet';

  @override
  String get hintConfirm => 'Megerősítés';

  @override
  String get hintHold => 'tartsd nyomva';

  @override
  String get hintArea => 'Szakasz';

  @override
  String get hintScroll => 'Görgetés';

  @override
  String missingCredits(String amount) {
    return 'Hiányzik $amount kredit';
  }

  @override
  String get newBadge => 'ÚJ';

  @override
  String get skinOwned => 'Megvan';

  @override
  String get skinActive => 'Aktív';

  @override
  String get modeEndless => 'VÉGTELEN';

  @override
  String get changeSkin => 'SKIN CSERÉJE';

  @override
  String get hintApplyResume => 'Használat és folytatás';

  @override
  String get hintBack => 'Vissza';

  @override
  String get hintMode => 'Mód';

  @override
  String objSigilRow(String name, int count) {
    return 'Használd $count× egymás után: $name';
  }

  @override
  String get newSigil => 'ÚJ JEL';

  @override
  String lessonStart(String name) {
    return 'GYAKORLÁS: $name';
  }

  @override
  String get lessonAgain => 'LECKE ÚJRA';

  @override
  String get lessonNext => 'TOVÁBB';

  @override
  String sigilLocked(int mission) {
    return 'még nem tudod: $mission. küldetés után';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · ingyen';
  }

  @override
  String practiceDone(String name) {
    return '$name: megvan!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Bal kar: repülés. Folyamatos tűzhöz tartsd nyomva: $trigger';
  }

  @override
  String get guideHopJax => 'Hop! Csak egy pöccintés, semmi több.';

  @override
  String get guideHopMira => 'Ennél olcsóbb kitérés nincs.';

  @override
  String get guideCharge =>
      'A jelek töltésbe kerülnek. A generátor fölös ereje pótolja.';

  @override
  String get guideSidestepJax => 'Sidestep, egy vonal oldalra.';

  @override
  String get guideSidestepMira => 'Fél képernyő fél másodperc alatt.';

  @override
  String get guideDrawHop =>
      'Te jössz. Pöccintsd a jobb kart, amerre csak akarod.';

  @override
  String get guideDrawHopKeys =>
      'Te jössz. Nyomj meg egy numerikus gombot, bármelyik irányba.';

  @override
  String get guideDrawAgain =>
      'Nem egészen. Kövesd a vonalat, és próbáld újra.';

  @override
  String get guideRulesRow => 'Most élesben: háromszor egymás után.';

  @override
  String get guideRulesReset =>
      'Ha elrontod, vagy más jelet rajzolsz közben, kezdheted elölről.';

  @override
  String get guideRulesMission =>
      'A következő küldetés is hármat kér egymás után. Anélkül nincs tovább.';

  @override
  String get guideRulesFree =>
      'Ezek a szabályok. Amíg nem sikerül, nem kerül töltésbe.';

  @override
  String get guideRulesAgain =>
      'A szabály ugyanaz: itt is, és a következő küldetésben is.';

  @override
  String get guideGo => 'Rajta!';

  @override
  String guideHit(int count) {
    return 'Megvan: $count!';
  }

  @override
  String get guideSlip => 'Mellément. Vissza nullára.';

  @override
  String get guideOther => 'Más jel jött közbe. Vissza nullára.';

  @override
  String get guideDoneJax => 'Három egymás után. Mostantól a tiéd.';

  @override
  String get guideDoneMira =>
      'A következő küldetésben ugyanez. Találkozunk odakint.';

  @override
  String get newCampaign => 'ÚJ HADJÁRAT';

  @override
  String get newCampaignConfirm => 'MINDEN HALADÁS ELVÉSZ. NYOMD MEG ÚJRA';

  @override
  String objLayerRow(String name, int count) {
    return 'Használj $count× egymás után bármilyen $name jelet';
  }

  @override
  String objPing(int count) {
    return 'Hívj egy kísérőt, majd $count× egymás után PING';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: kapcsolj $count× harmadik fokozatba';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: hagyd, hogy $count lövés súroljon';
  }

  @override
  String objChain(int count) {
    return 'FLOW: fűzz össze $count különböző jelet';
  }

  @override
  String get objFlowS => 'Érj el FLOW S fokozatot';

  @override
  String get objMega => 'Lőj egyet: MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Repülj át $count lövés felett egyetlen LOOP alatt';
  }

  @override
  String get newSkill => 'ÚJ KÉPESSÉG';

  @override
  String get campaignTeaches =>
      'A hadjárat mostantól egyenként tanítja a jeleket. Amit már lerepültél, az megtanultnak számít.';

  @override
  String get guideDrawShape =>
      'Te jössz. Rajzold le ezt az alakzatot a jobb karral.';

  @override
  String get guideDrawShapeKeys =>
      'Te jössz. Üsd be a pontjait a numerikus gombokon, végétől végéig.';

  @override
  String guideDrawHeld(String button) {
    return 'Te jössz. Tartsd nyomva: $button, és rajzolj.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Tartsd nyomva: $button. Így Arms jelet rajzolsz.';
  }

  @override
  String get guideArmsMira =>
      'Ugyanaz a forma, ugyanaz az ötlet. Csak most támad.';

  @override
  String guideWingJax(String button) {
    return 'A Wing réteghez tartsd nyomva: $button.';
  }

  @override
  String get guideWingMira => 'Nem vagy egyedül odakint. A Wing kísérőket hív.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Tüzelés közben húzd be: $button.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E: felkapcsol, Q: visszakapcsol.';

  @override
  String get guideOverstreamMira =>
      'Két sugár, aztán három. A generátorod fizeti.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Tartsd nyomva: $button.';
  }

  @override
  String get guideFocusMira =>
      'Lelassulsz, és látod a hitboxodat. A súroló lövés töltést ad.';

  @override
  String get guideFlowJax => 'Flow. Soha kétszer ugyanaz a jel.';

  @override
  String get guideFlowMira =>
      'Minden új jel emeli a fokozatot: több pont, több töltés.';

  @override
  String guideBreakMira(String button) {
    return 'Meggondoltad magad? $button: megszakítja a jelet.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Tartsd nyomva: $button, és várj.';
  }

  @override
  String get guideMegaMira =>
      'Pajzs és generátor egyetlen sugárba megy. Engedd el, és lő.';

  @override
  String get guideThroughJax =>
      'Egy trükk: Loop, egyenesen a lövések fala fölött.';

  @override
  String get guideThroughMira =>
      'Minden lövés alattad töltést ad. Öt visszahozza a Loop árának felét.';

  @override
  String get guideFirstSJax =>
      'Az utolsó trükk: a legolcsóbb út az S fokozathoz.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Pöccints. $arms és pöccints. $wing és pöccints. Háromszor körbe.';
  }

  @override
  String get guideFinaleJax => 'Ennyi volt. Teljes a grimoárod.';

  @override
  String get guideFinaleMira =>
      'Az Aréna és a Kesztyű nyitva áll. Mutasd meg, mit tudsz!';

  @override
  String get guideDuelJax => 'Egy boss! Ez most párbaj.';

  @override
  String get guideDuelMira =>
      'A hajód orra most már fordul. A jobb karral célzol.';

  @override
  String get guideDuelMiraKeys =>
      'A hajód orra most már fordul. A nyilakkal célzol.';

  @override
  String guideDuelDraw(String button) {
    return 'Jelhez tartsd nyomva: $button. Előre az van, amerre célzol.';
  }

  @override
  String get guideDuelDrawKeys =>
      'A jeleket ugyanúgy ütöd be. Előre az van, amerre célzol.';

  @override
  String get guideRulesNext => 'A következő küldetés ugyanezt kéri tőled.';

  @override
  String get guideRulesStar =>
      'A következő küldetésben ez csillagot ér, de nem kötelező.';

  @override
  String guideGoLayer(String button) {
    return 'Rajta! $button és bármelyik három, egymás után.';
  }

  @override
  String guideGoPing(String button) {
    return 'Hívj egyet. Aztán $button és pöccintés, háromszor egymás után.';
  }

  @override
  String get guideGoGear => 'Nyomd ütközésig, háromszor. Közben engedd el.';

  @override
  String get guideGoGearKeys =>
      'Fel harmadikba, háromszor. Közben kapcsolj vissza.';

  @override
  String get guideGoGraze =>
      'Tartsd nyomva, és hagyd, hogy három lövés elsüvítsen melletted.';

  @override
  String get guideGoChain => 'Három különböző, közvetlenül egymás után!';

  @override
  String get guideGoMega => 'Egy elég. Engedd el!';

  @override
  String get guideGoThrough => 'Itt jön a fal. Loop!';

  @override
  String get guideGoFirstS => 'Te jössz, egészen az S fokozatig!';

  @override
  String get guideAlone => 'Nincs, aki hallja. Előbb hívj egy kísérőt.';

  @override
  String get guideBroken => 'Megszakadt a lánc. Kezdd újra.';

  @override
  String get guideDoneSystem => 'Ez az. Mostantól a tiéd.';

  @override
  String get guideStrikeJax => 'Strike, hátulról előre!';

  @override
  String get guideStrikeMira =>
      'Kitörés előre, három erős lövés, aztán vissza.';

  @override
  String get guideRetreatJax => 'Retreat, elölről hátra.';

  @override
  String get guideRetreatMira => 'Hátrálsz, de a fegyverek tovább beszélnek.';

  @override
  String get guideDashJax => 'Dash, saroktól sarokig.';

  @override
  String get guideDashMira =>
      'Egyenesen át a tűzön. Félúton sérthetetlen vagy.';

  @override
  String get guideRollJax => 'Roll, egy negyedkör.';

  @override
  String get guideRollMira => 'Egy orsó. A lövések simán átmennek rajtad.';

  @override
  String get guideShadowJax => 'Shadow, félkör felül.';

  @override
  String get guideShadowMira =>
      'A legközelebbi ellenség alá tapaszt, és közben tüzelsz tovább.';

  @override
  String get guideEchoJax => 'Echo, félkör alul.';

  @override
  String get guideEchoMira =>
      'Egy árny megismétli az utolsó két másodperced. Dupla tűzerő.';

  @override
  String get guideLoopJax => 'Loop! Egy teljes kör.';

  @override
  String get guideLoopMira => 'Fel és át. A lövéseik alattad mennek el.';

  @override
  String get guideSlalomJax => 'Slalom: rajzolj egy Z-t.';

  @override
  String get guideSlalomMira => 'S-kanyar át a pályán, legyezőtűzzel.';

  @override
  String get guideCorkscrewJax => 'És Corkscrew, két teljes kör!';

  @override
  String get guideCorkscrewMira =>
      'Pörögsz előre, lősz mindenfelé, és semmi sem talál el.';

  @override
  String get guideSnapshotMira =>
      'Egy erős lövés, pontosan oda, ahová pöccintesz.';

  @override
  String get guideBroadsideMira =>
      'Mindkét oldalad tüzet nyit. Az oldalról jövő rajok ellen.';

  @override
  String get guideVolleyJax => 'Volley, hátulról előre.';

  @override
  String get guideVolleyMira =>
      'Öt feltöltött sugár előre. Ettől olvadnak a bossok.';

  @override
  String get guideCaltropMira =>
      'Egy akna, ami elnyeli a lövéseket, aztán felrobban.';

  @override
  String get guideFrenzyJax => 'Frenzy, egy negyedkör.';

  @override
  String get guideFrenzyMira =>
      'Három másodpercig gyorsabb tűz. Tartogasd egy friss hullámra.';

  @override
  String get guideStasisJax => 'Stasis! Félkör felül.';

  @override
  String get guideStasisMira =>
      'Minden fél sebességre lassul. Lélegezz, célozz, térj ki.';

  @override
  String get guideHaloJax => 'Halo, félkör alul.';

  @override
  String get guideHaloMira =>
      'Semmi sem jut át, és a pajzs négyszer gyorsabban töltődik.';

  @override
  String get guideRadialJax => 'Radial: egy teljes kör.';

  @override
  String get guideRadialMira =>
      'Tizenhat lövés körben. Bekerítettek? Már nem sokáig.';

  @override
  String get guideStormJax => 'És most a nagy. Storm, két teljes kör!';

  @override
  String get guideStormMira =>
      'Minden fegyver teljes erővel, ingyen. Ezt nézd!';

  @override
  String get guideWingmanJax => 'Wingman! Egy vonal oldalra.';

  @override
  String get guideWingmanMira =>
      'Szárnysegéd csatlakozik azon az oldalon, amerre rajzolsz.';

  @override
  String get guideHunterMira =>
      'Előtted repül, és leszedi helyetted a célpontokat.';

  @override
  String get guideWardenMira => 'A testőröd. Elnyeli a neked szánt lövéseket.';

  @override
  String get guidePingJax => 'Ping, csak egy pöccintés.';

  @override
  String get guidePingMira => 'Minden kísérő oda tüzel, ahová mutatsz.';

  @override
  String get guideFormationMira =>
      'Széles, hogy lefedje a pályát, ék, hogy áttörjön.';

  @override
  String get guideWhirlJax => 'Whirl, egy teljes kör.';

  @override
  String get guideWhirlMira =>
      'A kísérők körülötted keringenek, és elnyelik a lövéseket.';

  @override
  String get guideSacrificeJax => 'És Sacrifice, félkör alul.';

  @override
  String get guideSacrificeMira =>
      'Lecsapnak, felrobbannak, te pedig visszakapod a töltésed.';

  @override
  String get bossFight => 'BOSSHARC';

  @override
  String get bossFightWon => 'MINDEN BOSS LEGYŐZVE';

  @override
  String get bossFightBuild =>
      'A teljes játékban te magad építesz ilyen hajókat.';

  @override
  String get demoEndTitle => 'A DEMÓ VÉGE';

  @override
  String get demoFullGame =>
      'A teljes játékban benne van mind a 20 küldetés, az összes skin, az aréna és a co-op. Az előrehaladásod megmarad.';

  @override
  String get demoGetFull => 'A TELJES JÁTÉK MEGSZERZÉSE';

  @override
  String get demoLocked => 'TELJES JÁTÉK';
}

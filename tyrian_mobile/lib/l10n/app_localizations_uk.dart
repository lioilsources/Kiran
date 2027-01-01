// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'СКАСУВАТИ';

  @override
  String get connect => 'ПІДКЛЮЧИТИ';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Не вдалося підключитися до $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Хост був видимий, але з\'єднання не встановилося.\n\nГра поруч потребує Wi-Fi peer-to-peer, який iOS вимикає, поки увімкнено Режим модема — вимкніть його на обох пристроях і спробуйте знову або підключіть обидва пристрої до однієї Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Місію провалено — спорядження й кредити збережено. Спробуйте знову з Командного центру.';

  @override
  String get gameOverEndless =>
      'Відновлення в Секторі 1 — спорядження й кредити збережено';

  @override
  String get waitingForHost => 'Очікування хоста...';

  @override
  String get waitingForHostHint => 'Гра почнеться, коли хост буде готовий';

  @override
  String get vesselLost => 'КОРАБЕЛЬ ВТРАЧЕНО';

  @override
  String scoreValue(String score) {
    return 'Рахунок: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Кредити: $credits';
  }

  @override
  String get creditsPrefix => 'Кредити: ';

  @override
  String get leaderboard => 'РЕЙТИНГ';

  @override
  String get achievements => 'ДОСЯГНЕННЯ';

  @override
  String get redeploy => 'ДО БОЮ';

  @override
  String get resume => 'ПРОДОВЖИТИ';

  @override
  String get pause => 'ПАУЗА';

  @override
  String get paused => 'ПАУЗА';

  @override
  String get skins => 'СКІНИ';

  @override
  String get skin => 'СКІН';

  @override
  String get soundOn => 'ЗВУК: УВІМК.';

  @override
  String get soundOff => 'ЗВУК: ВИМК.';

  @override
  String get musicOn => 'МУЗИКА: УВІМК.';

  @override
  String get musicOff => 'МУЗИКА: ВИМК.';

  @override
  String get statsOn => 'СТАТИСТИКА: УВІМК.';

  @override
  String get statsOff => 'СТАТИСТИКА: ВИМК.';

  @override
  String get mainMenu => 'ГОЛОВНЕ МЕНЮ';

  @override
  String get quitToDesktop => 'ВИЙТИ НА РОБОЧИЙ СТІЛ';

  @override
  String get selectSkin => 'ВИБЕРІТЬ СКІН';

  @override
  String get difficulty => 'СКЛАДНІСТЬ';

  @override
  String get language => 'МОВА';

  @override
  String get languageAuto => 'АВТО';

  @override
  String get difficultyEasy => 'ЛЕГКО';

  @override
  String get difficultyNormal => 'НОРМАЛЬНО';

  @override
  String get difficultyHard => 'ВАЖКО';

  @override
  String get difficultyLord => 'ЛОРД';

  @override
  String get campaign => 'КАМПАНІЯ';

  @override
  String get quit => 'ВИЙТИ';

  @override
  String get restorePurchases => 'ВІДНОВИТИ ПОКУПКИ';

  @override
  String get locked => 'ЗАБЛОКОВАНО';

  @override
  String get mainMenuTooltip => 'Головне меню';

  @override
  String nodeLevel(int level) {
    return 'РІВЕНЬ $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'РІВЕНЬ $level · БОС $ordinal';
  }

  @override
  String get nodeLockedHint => 'Заблоковано. Спершу пройдіть попередній вузол.';

  @override
  String get flyAgain => 'ЛЕТІТИ ЗНОВУ';

  @override
  String get launch => 'СТАРТ';

  @override
  String zoneLabel(int zone) {
    return 'ЗОНА $zone';
  }

  @override
  String get objectiveStar => 'ЗІРКА';

  @override
  String get continueButton => 'ДАЛІ';

  @override
  String get replayNode => 'ПОВТОРИТИ ВУЗОЛ';

  @override
  String get retry => 'ЩЕ РАЗ';

  @override
  String get nodeCleared => 'ВУЗОЛ ПРОЙДЕНО';

  @override
  String get nodeFailed => 'ВУЗОЛ ПРОВАЛЕНО';

  @override
  String get weaponTierUnlocked => 'ВІДКРИТО РІВЕНЬ ЗБРОЇ';

  @override
  String get onSaleInComCenter => 'У продажу в Командному центрі.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: подарунок, чекає в ангарі.';
  }

  @override
  String get requiredTasksHint =>
      'Долю вузла вирішують обов\'язкові завдання. Летіть знову — здобуте залишається з вами.';

  @override
  String get objClear => 'Очистіть сектор';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збийте $count ворога',
      many: 'Збийте $count ворогів',
      few: 'Збийте $count ворогів',
      one: 'Збийте $count ворога',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Не отримайте пошкоджень корпусу';

  @override
  String objHull(int percent) {
    return 'Завершіть із корпусом понад $percent%';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Знищте $count ворога зброєю $weapon',
      many: 'Знищте $count ворогів зброєю $weapon',
      few: 'Знищте $count ворогів зброєю $weapon',
      one: 'Знищте $count ворога зброєю $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Знищте $count ворога бічними гарматами',
      many: 'Знищте $count ворогів бічними гарматами',
      few: 'Знищте $count ворогів бічними гарматами',
      one: 'Знищте $count ворога бічними гарматами',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Вилетіть зі зброєю $weapon спереду';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Вилетіть зі зброєю $weapon на боці';
  }

  @override
  String get objBuySideGun => 'Купіть бічну гармату в Командному центрі';

  @override
  String objUpgradeGenerator(int level) {
    return 'Покращте генератор до рівня $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Покращте передню гармату до рівня $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Покращте бічну гармату до рівня $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зберіть $count бонусу',
      many: 'Зберіть $count бонусів',
      few: 'Зберіть $count бонуси',
      one: 'Зберіть $count бонус',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Знищте $count формації повністю',
      many: 'Знищте $count формацій повністю',
      few: 'Знищте $count формації повністю',
      one: 'Знищте $count формацію повністю',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Не тараньте астероїди';

  @override
  String objUnderTime(int seconds) {
    return 'Завершіть за $seconds с';
  }

  @override
  String get objStripBoss => 'Знищте всі частини боса до ядра';

  @override
  String get joinCoopTitle => 'Приєднатися до кооперативу';

  @override
  String get cannotSearchNetwork => 'У цій мережі неможливо шукати';

  @override
  String get joinHintNearby =>
      'Спільна Wi-Fi працює на всіх пристроях. iPhone, iPad і Mac також знаходять одне одного поруч без неї — з вимкненим Режимом модема на обох.';

  @override
  String get joinHintWifi =>
      'Обидва гравці мають бути в одній Wi-Fi — Режим модема теж підходить.';

  @override
  String noHostsYet(String hint) {
    return 'Хостів поки немає. $hint';
  }

  @override
  String get lookingForHosts => 'Пошук хостів у цій Wi-Fi і поруч…';

  @override
  String get hostNearby => 'Поруч · Bluetooth / Wi-Fi peer-to-peer';

  @override
  String hostSameWifi(String address) {
    return '$address · та сама Wi-Fi';
  }

  @override
  String get enterIpManually => 'Ввести IP вручну';

  @override
  String get hudHp => 'МЦ';

  @override
  String get hudShield => 'ЩИТ';

  @override
  String get hudPower => 'ЕН';

  @override
  String get hudGen => 'ГЕН';

  @override
  String bossShielded(String name) {
    return '$name — ПІД ЩИТОМ';
  }

  @override
  String get bossPartTurret => 'Турель';

  @override
  String get bossPartShieldPod => 'Щитовий модуль';

  @override
  String get bossPartThruster => 'Двигун';

  @override
  String get bossPartCannon => 'Гармата';

  @override
  String sectorUnknownSpace(int level) {
    return 'Сектор $level — Невідомий космос';
  }

  @override
  String get player2Joined => 'Гравець 2 приєднався!';

  @override
  String get player2Disconnected => 'Гравець 2 відключився';

  @override
  String get hostDisconnected => 'Хост відключився';

  @override
  String maxLevelSold(String amount) {
    return 'Макс. рівень! Продано за \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Відкрито рівень зброї $tier';
  }

  @override
  String get cheatsEnabled => 'Чити увімкнено';

  @override
  String get cheatsDisabled => 'Чити вимкнено';

  @override
  String get cheatsMaxed => 'ЧИТ: кредити на максимумі, уся зброя відкрита';

  @override
  String get cheats => 'ЧИТИ';

  @override
  String get maxCredits => 'МАКС. КРЕДИТИ';

  @override
  String get sectionStats => 'СТАТИСТИКА';

  @override
  String get sectionLoadout => 'СПОРЯДЖЕННЯ';

  @override
  String levelShort(int level) {
    return 'Р.$level';
  }

  @override
  String get max => 'МАКС';

  @override
  String get upgradeShort => 'ПОКР';

  @override
  String get sell => 'ПРОДАТИ';

  @override
  String get buy => 'КУПИТИ';

  @override
  String get commandCenter => 'КОМАНДНИЙ ЦЕНТР';

  @override
  String get pilot => 'Пілот';

  @override
  String get dps => 'ШВУ';

  @override
  String get score => 'РАХУНОК';

  @override
  String get nextWeapon => 'НАСТУПНА ЗБРОЯ';

  @override
  String pointsValue(String points) {
    return '$points оч.';
  }

  @override
  String get slotFront => 'Перед';

  @override
  String get slotLeft => 'Ліво';

  @override
  String get slotRight => 'Право';

  @override
  String get slotGen => 'Ген';

  @override
  String get slotShield => 'Щит';

  @override
  String get power => 'ЕН';

  @override
  String get launchMission => 'ПОЧАТИ МІСІЮ';

  @override
  String get startMission => 'РОЗПОЧАТИ МІСІЮ';

  @override
  String get continueMission => 'ПРОДОВЖИТИ МІСІЮ';

  @override
  String get padControlsHint =>
      '[↑↓] Ряд   [←→] Вибір   [A] Купити/Покращити/Змінити   [X/Y] Продати   [OPTIONS] Продовжити місію';

  @override
  String get host => 'ХОСТ';

  @override
  String hostingAs(String name) {
    return 'ХОСТ як $name';
  }

  @override
  String get join => 'ПРИЄДНАТИСЯ';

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
  String get overload => 'ПЕРЕВАНТАЖЕННЯ';

  @override
  String weaponOff(String weapon) {
    return '$weapon ВИМК. — слабкий генератор';
  }

  @override
  String unlocksAt(String points) {
    return 'Відкриється на $points оч.';
  }

  @override
  String joinConnecting(String target) {
    return 'Підключення до $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Хост не відповів: $reason.\n\nОбидва гравці мають бути в одній Wi-Fi (Режим модема теж підходить), а хост має натиснути ХОСТ. Перевірте адресу й спробуйте знову.';
  }

  @override
  String get lanJoinNoAnswer => 'немає відповіді';

  @override
  String objBossUnder(int seconds) {
    return 'Знищте ядро боса за $seconds с після його появи';
  }

  @override
  String get sectionHangar => 'АНГАР';

  @override
  String get sectionVault => 'СХОВИЩЕ';

  @override
  String get rackSide => 'Бік';

  @override
  String get rackHull => 'Корпус';

  @override
  String get rarityCommon => 'ЗВИЧАЙНИЙ';

  @override
  String get rarityRare => 'РІДКІСНИЙ';

  @override
  String get rarityMythic => 'МІФІЧНИЙ';

  @override
  String get curse => 'ПРОКЛЯТТЯ';

  @override
  String get modFit => 'ВСТАНОВИТИ';

  @override
  String get modUnfit => 'ЗНЯТИ';

  @override
  String get modForge => 'КУЗНЯ';

  @override
  String get forgeHint =>
      'Виберіть 3 однієї рідкісності, щоб викувати 1 наступної';

  @override
  String get vaultEmpty =>
      'Модів поки немає. Пройдіть вузол на всі зірки, швидко переможіть боса або збийте боса в нескінченному режимі.';

  @override
  String modNeeds(String families) {
    return 'Працює з: $families';
  }

  @override
  String get modRackFull => 'Стійка заповнена';

  @override
  String get modAlreadyFitted => 'Уже встановлено';

  @override
  String get modWrongRack => 'Не підходить до цієї стійки';

  @override
  String modsSpilled(int n) {
    return 'Модів повернуто в сховище: $n';
  }

  @override
  String get hullLocked => 'Заблоковано';

  @override
  String hullUnlockBoss(int n) {
    return 'Переможіть боса кампанії $n';
  }

  @override
  String get hullUnlockFinish => 'Пройдіть кампанію або досягніть сектора 30';

  @override
  String get statAgility => 'СПР';

  @override
  String get statHitbox => 'ВРАЗ';

  @override
  String get perkNone => 'Серійний корабель';

  @override
  String get perkAfterimage => 'Завмріть: постріли ×1,5';

  @override
  String get perkBulwark => 'Шкода крізь щит удвічі менша';

  @override
  String get perkOverclock => 'Стріляє до 130 % потужності, повільніше';

  @override
  String get perkBattery => 'З вами летить безкоштовний бойовий дрон';

  @override
  String get rewardTitle => 'НАГОРОДА';

  @override
  String newHull(String name) {
    return 'Новий корпус: $name';
  }

  @override
  String get socketEmpty => 'порожньо';

  @override
  String fxStreams(int n) {
    return 'Паралельних потоків: $n';
  }

  @override
  String fxFan(int n) {
    return 'Віяло з $n пострілів';
  }

  @override
  String fxSalvo(int n) {
    return 'Залп із $n пострілів';
  }

  @override
  String fxFireRate(String x) {
    return 'Скорострільність ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Шкода ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Швидкість пострілів ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Розмір пострілів ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Витрата енергії ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Наведення +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Пробиває цілей: $n';
  }

  @override
  String get fxPierceAll => 'Пробиває все';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % шанс на шкоду ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Крити ×$x по босах';
  }

  @override
  String fxFork(int n) {
    return 'Знищення розкидають $n пострілів';
  }

  @override
  String get fxChain => 'Розкидані постріли розкидаються знову';

  @override
  String get fxSplit => 'При влучанні ділиться надвоє';

  @override
  String get fxFrost => 'Влучання сповільнюють ворогів';

  @override
  String get fxCrossfire => 'Бічні гармати цілять усередину';

  @override
  String get fxRearguard => 'Бічні гармати стріляють і назад';

  @override
  String get fxOrbit => 'Постріли петляють';

  @override
  String fxBounce(int n) {
    return 'Відбивається від стін $n×';
  }

  @override
  String get fxBounceTop => '…і від верху';

  @override
  String get fxOverdrive => 'Стріляє в борг енергії';

  @override
  String get fxReactor => 'Перевантажена зброя все одно стріляє, повільно';

  @override
  String fxGenPower(String x) {
    return 'Заряджання генератора ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Ємність генератора ×$x';
  }

  @override
  String get fxSurge => 'Повний генератор: постріли ×2';

  @override
  String fxSiphon(int pct) {
    return 'Знищення відновлюють $pct % енергії';
  }

  @override
  String fxHp(String x) {
    return 'Корпус ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Щит ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Регенерація щита ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Знищення лікують $n МЦ';
  }

  @override
  String get fxMagnet => 'Притягує бонуси';

  @override
  String get fxMagnetAll => 'Притягує всі бонуси';

  @override
  String fxReflect(int pct) {
    return '$pct % пострілів відбиваються від щита назад';
  }

  @override
  String get fxReflectGuided => 'Відбиті постріли самонавідні';

  @override
  String fxGhost(String sec) {
    return 'Невразливість $sec с після влучання в корпус';
  }

  @override
  String get fxNova => 'Щит пробито: вибух на весь екран';

  @override
  String fxAgility(String x) {
    return 'Спритність ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Зона ураження ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Кредити ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Рахунок ×$x';
  }

  @override
  String get fxSatellite => 'З вами летить бойовий дрон';

  @override
  String get fxTimewarp => 'Влучання в корпус сповільнює час';

  @override
  String get fxGambler => 'Кожен постріл — випадкова зброя';

  @override
  String get vaultAll => 'УСІ';

  @override
  String get sigilMissUnknown => 'невідома форма';

  @override
  String get sigilMissTooSlow => 'надто повільно';

  @override
  String get sigilMissSkippedDot => 'пропущено точку';

  @override
  String get sigilMissLeftRimEarly => 'відпущено зарано';

  @override
  String get sigilMissWrongDirection => 'намальовано навпаки';

  @override
  String get sigilMissWrongLayer => 'не та плечова кнопка';

  @override
  String get sigilDry => 'замало заряду';

  @override
  String get sigilBusy => 'попередній ще діє';

  @override
  String get arena => 'АРЕНА';

  @override
  String get arenaBossParts => 'ЧАСТИНИ БОСА';

  @override
  String get arenaBareCore => 'оголене ядро';

  @override
  String get arenaCompanions => 'СУПУТНИКИ';

  @override
  String get arenaCharge => 'ЗАРЯД';

  @override
  String get arenaChargeNormal => 'ЗВИЧАЙНИЙ';

  @override
  String get arenaSpeed => 'ШВИДКІСТЬ СВІТУ';

  @override
  String get arenaDrill => 'ТРЕНУВАННЯ';

  @override
  String get arenaFreePlay => 'ВІЛЬНА ГРА';

  @override
  String get arenaFight => 'БІЙ';

  @override
  String get arenaNewBoss => 'НОВИЙ БОС';

  @override
  String get arenaLeave => 'ПОКИНУТИ АРЕНУ';

  @override
  String get arenaHint =>
      'Бос повертається, щойно гине. Тут нічого не зберігається.';

  @override
  String get arenaColCast => 'ЗАСТОСУВ.';

  @override
  String get arenaColMiss => 'ПРОМАХИ';

  @override
  String get arenaColAvg => 'СЕРЕД.';

  @override
  String get arenaColBest => 'НАЙКРАЩЕ';

  @override
  String get arenaColTime => 'НАЙШВИДШЕ';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Боси $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'ГЕЙМПАД: СИГІЛИ';

  @override
  String get padSchemeClassic => 'ГЕЙМПАД: КЛАСИКА';

  @override
  String get padSouthpawOn => 'ЛІВША: УВІМК.';

  @override
  String get padSouthpawOff => 'ЛІВША: ВИМК.';

  @override
  String get sigilDescHop => 'Швидкий стрибок у бік ривка';

  @override
  String get sigilDescSidestep => 'Довгий крок убік через поле';

  @override
  String get sigilDescStrike =>
      'Випад уперед із трьома важкими пострілами й назад';

  @override
  String get sigilDescRetreat =>
      'Відступ, поки прикривальний вогонь летить уперед';

  @override
  String get sigilDescDash =>
      'Діагональний ривок крізь вогонь, невразливий посередині';

  @override
  String get sigilDescRoll => 'Бочка вбік, невразливий';

  @override
  String get sigilDescShadow => 'Зачепися під найближчим ворогом і стріляй';

  @override
  String get sigilDescEcho =>
      'Тінь повторює твої останні дві секунди з половинною шкодою';

  @override
  String get sigilDescLoop => 'Петля згори: постріли проходять під тобою';

  @override
  String get sigilDescSlalom => 'S-подібна крива через поле з віялом вогню';

  @override
  String get sigilDescCorkscrew =>
      'Штопор уперед із вогнем довкола, невразливий';

  @override
  String get sigilDescSnapshot => 'Один важкий постріл у бік ривка';

  @override
  String get sigilDescBroadside => 'Залп з обох флангів';

  @override
  String get sigilDescVolley => 'П\'ять заряджених променів уперед';

  @override
  String get sigilDescCaltrop => 'Скинь міну, що ковтає постріли й вибухає';

  @override
  String get sigilDescFrenzy => 'Гармати кілька секунд стріляють швидше';

  @override
  String get sigilDescStasis => 'Вороги та їхні постріли сповільнюються вдвічі';

  @override
  String get sigilDescHalo =>
      'Щит заряджається вчетверо швидше й нічого не проходить';

  @override
  String get sigilDescRadial => 'Кільце з шістнадцяти пострілів';

  @override
  String get sigilDescStorm => 'Усі гармати на повну, безкоштовно';

  @override
  String get sigilDescPing => 'Супутники зосереджують вогонь у бік ривка';

  @override
  String get sigilDescWingman => 'Виклич веденого на фланг, куди малював';

  @override
  String get sigilDescHunter =>
      'Виклич мисливця, що летить попереду й обирає цілі';

  @override
  String get sigilDescWarden =>
      'Виклич вартового, що приймає постріли замість тебе';

  @override
  String get sigilDescFormation =>
      'Супутники перемикаються між широким строєм і клином';

  @override
  String get sigilDescWhirl =>
      'Супутники кружляють довкола й поглинають постріли';

  @override
  String get sigilDescSacrifice =>
      'Супутники пікірують і вибухають, повертаючи заряд';

  @override
  String get grimoire => 'ГРИМУАР';

  @override
  String get grimoireHint =>
      'Малюй правим стіком. LB — ЗБРОЯ, RB — КРИЛО, обидві — МЕГАВИБУХ.';

  @override
  String sigilCost(int cost) {
    return 'ціна $cost';
  }

  @override
  String get sigilUntouchable => 'невразливий';

  @override
  String get lessonWatch => 'ДИВИСЬ';

  @override
  String get lessonTrace => 'ОБВЕДИ';

  @override
  String get lessonSlow => 'ПОВІЛЬНО';

  @override
  String get lessonLive => 'ПОВНА ШВИДКІСТЬ';

  @override
  String get lessonStreak => 'П\'ЯТЬ ПОСПІЛЬ';

  @override
  String get lessonLearned => 'ВИВЧЕНО';

  @override
  String lessonTempo(int pct) {
    return 'ТЕМП $pct %';
  }

  @override
  String get hintHop => 'Різко хитни правий стік';

  @override
  String get hintLoop => 'Намалюй коло: ти пролетиш над пострілами';

  @override
  String get hintStream => 'Натисни LT: два або три потоки';

  @override
  String get arenaKata => 'КАТА';

  @override
  String get arenaKataOff => 'НЕМАЄ';

  @override
  String kataNext(String sigil, String secs) {
    return 'наступний $sigil за $secs с';
  }

  @override
  String get arenaGauntlet => 'ВИПРОБУВАННЯ';

  @override
  String get arenaOn => 'УВІМК.';

  @override
  String get arenaOff => 'ВИМК.';

  @override
  String gauntletRating(int rating, int best) {
    return 'Рейтинг $rating · рекорд $best';
  }

  @override
  String get duelWarning => 'УВАГА';

  @override
  String get duelHintPad1 => 'Правий стік цілиться й стріляє';

  @override
  String get duelHintPad2Rt => 'Тримай RT, LB або RB: правий стік малює сигіли';

  @override
  String get duelHintPad2Lt => 'Тримай LT, LB або RB: правий стік малює сигіли';

  @override
  String get duelHintClassic =>
      'Лівий стік — політ · B, RB або RT стріляють, куди дивиться ніс';

  @override
  String get duelHintKeys1 => 'Стрілки цілять і стріляють · WASD — політ';

  @override
  String get duelHintKeys2 =>
      'Пробіл стріляє, куди дивиться ніс · цифрова клавіатура малює сигіли';

  @override
  String get arenaDuelBinding => 'ДУЕЛЬНА СТІЙКА';

  @override
  String get duelBindingRt => 'RT + СТІК';

  @override
  String get duelBindingLt => 'LT + СТІК';

  @override
  String get arenaDuelFrame => 'ВПЕРЕД НА ГЕЙМПАДІ';

  @override
  String get duelFrameNose => 'НІС';

  @override
  String get duelFrameUp => 'ВГОРУ';

  @override
  String get arenaDuelAimFires => 'ПРИЦІЛ СТРІЛЯЄ';

  @override
  String get duelCutInFirst => 'КРУПНИЙ ПЛАН БОСА: УПЕРШЕ';

  @override
  String get duelCutInAlways => 'КРУПНИЙ ПЛАН БОСА: ЗАВЖДИ';

  @override
  String get duelCutInNever => 'КРУПНИЙ ПЛАН БОСА: НІКОЛИ';

  @override
  String get arenaDuelDrill => 'ДУЕЛЬНЕ ТРЕНУВАННЯ';

  @override
  String get duelDrillOff => 'НЕМАЄ';

  @override
  String get duelDrillAim => 'ЦІЛЬСЯ Й СТРІЛЯЙ';

  @override
  String get duelDrillAimHow => 'Наведи правий стік на боса й влуч';

  @override
  String get duelDrillHold => 'ТРИМАЙ НІС';

  @override
  String get duelDrillHoldHow =>
      'Тримай кнопку стійки й лети: ніс не рухається';

  @override
  String get duelDrillDraw => 'МАЛЮЙ УПЕРЕД';

  @override
  String get duelDrillDrawHow => 'У стійці намалюй сигіл у бік боса';

  @override
  String get duelDrillTurn => 'РОЗВЕРНИСЬ';

  @override
  String get duelDrillTurnHow => 'Бос під тобою: розверни ніс і влуч';

  @override
  String get duelDrillDone => 'ГОТОВО';

  @override
  String get swapHint => 'Двома пальцями стріляєш другим набором зброї';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: потужніші постріли';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: корпус полагоджено';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount щита, заряджається швидше';
  }

  @override
  String get pickupGenerator =>
      'Потужніший генератор: більше енергії для зброї';

  @override
  String pickupCredits(String amount) {
    return '+$amount кредитів на покупки в ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Бонуси зброї підвищують рівень: більше шкоди, швидший вогонь';

  @override
  String get tutPickupHealth =>
      'Ремонт лагодить корпус; при повному здоров\'ї підвищує макс. HP';

  @override
  String get tutPickupShield =>
      'Щит приймає удари раніше за корпус і сам відновлюється';

  @override
  String get tutPickupGenerator =>
      'Генератор живить зброю: більше енергії — більше стволів у бою';

  @override
  String get tutPickupCredits =>
      'За кредити купуй зброю й покращення в ComCenter між раундами';

  @override
  String get tutBoss => 'БОС! Його здоров\'я — смуга вгорі. Рухайся і стріляй';

  @override
  String get tutLowHp =>
      'Корпус майже знищено! Допоможуть ремонт або ComCenter';

  @override
  String get tutGenStarved => 'Зброї бракує енергії генератора: покращ його';

  @override
  String get tutCanAfford =>
      'Вистачає на покращення: зазирни в ComCenter після раунду';

  @override
  String get tutFly =>
      'Веди пальцем, щоб летіти. Поки палець на екрані — вогонь';

  @override
  String get introCollect => 'Лови значки, які кидають вороги';

  @override
  String get introShop => 'Між раундами витрачай кредити в ComCenter';

  @override
  String get objBoss => 'Мета: переживи хвилі й переможи боса';

  @override
  String get objSurvive => 'Мета: переживи хвилі';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits кредитів · $kills збито';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Найкраща зброя: $weapon';
  }

  @override
  String get deathBoss => 'Бос б\'є боляче: міцніший щит дасть тобі час';

  @override
  String get deathShield =>
      'Покращ щит у ComCenter: він приймає удари раніше за корпус';

  @override
  String get deathGuns => 'Потужна зброя змете хвилі, перш ніж вони зашкодять';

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
      '[↑↓] Ряд   [←→] Вибір   [ENTER] Купити/Покращити/Змінити   [DEL] Продати   [ESC] Продовжити';

  @override
  String get swapHintMouse =>
      'Тримай праву кнопку миші або Shift, щоб стріляти другим набором зброї';

  @override
  String get tutFlyMouse =>
      'Рухай мишею, щоб летіти. Тримай ліву кнопку, щоб стріляти';

  @override
  String get grimoireHintKeys =>
      'Набирай фігури на цифровій клавіатурі або на U I O / J K L / M , . Тримай Shift для ARMS, Ctrl для WING, обидві для MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Натисни одну клавішу цифрового блоку: стрибок у той бік';

  @override
  String get hintLoopKeys =>
      'Набери коло на цифровому блоці: пролетиш над пострілами';

  @override
  String get hintStreamKeys => 'Натисни E: два або три потоки. Q зменшує';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'ГРАТИ ЗНОВУ';

  @override
  String get hintWeapon => 'Зброя';

  @override
  String get hintAction => 'Дія';

  @override
  String get hintConfirm => 'Підтвердити';

  @override
  String get hintHold => 'утримувати';

  @override
  String get hintArea => 'Розділ';

  @override
  String get hintScroll => 'Прокрутка';

  @override
  String missingCredits(String amount) {
    return 'Бракує $amount кредитів';
  }

  @override
  String get newBadge => 'НОВЕ';

  @override
  String get skinOwned => 'Придбано';

  @override
  String get skinActive => 'Активний';

  @override
  String get modeEndless => 'НЕСКІНЧЕННИЙ';

  @override
  String get changeSkin => 'ЗМІНИТИ СКІН';

  @override
  String get hintApplyResume => 'Застосувати й летіти далі';

  @override
  String get hintBack => 'Назад';

  @override
  String get hintMode => 'Режим';

  @override
  String objSigilRow(String name, int count) {
    return 'Застосуйте $name $count× поспіль';
  }

  @override
  String get newSigil => 'НОВИЙ СИГІЛ';

  @override
  String lessonStart(String name) {
    return 'ТРЕНУВАННЯ: $name';
  }

  @override
  String get lessonAgain => 'ПОВТОРИТИ УРОК';

  @override
  String get lessonNext => 'ДАЛІ';

  @override
  String sigilLocked(int mission) {
    return 'ще не вивчено: після місії $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · безкоштовно';
  }

  @override
  String practiceDone(String name) {
    return '$name: готово!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Лівий стік — політ. Тримай $trigger, щоб стріляти без упину';
  }

  @override
  String get guideHopJax => 'Hop! Короткий ривок стіком, та й усе.';

  @override
  String get guideHopMira => 'Дешевшого ухилення не буває.';

  @override
  String get guideCharge =>
      'Сигіли коштують заряду. Його поповнює надлишок генератора.';

  @override
  String get guideSidestepJax => 'Sidestep, риска впоперек.';

  @override
  String get guideSidestepMira => 'Пів екрана за пів секунди.';

  @override
  String get guideDrawHop => 'Тепер ти. Хитни правий стік у будь-який бік.';

  @override
  String get guideDrawHopKeys =>
      'Тепер ти. Натисни клавішу цифрового блоку, напрямок будь-який.';

  @override
  String get guideDrawAgain => 'Майже. Веди по лінії та спробуй ще раз.';

  @override
  String get guideRulesRow => 'А тепер серйозно: тричі поспіль.';

  @override
  String get guideRulesReset =>
      'Помилка чи інший сигіл посередині — і все спочатку.';

  @override
  String get guideRulesMission =>
      'Наступна місія теж вимагає трьох поспіль. Інакше далі не пройти.';

  @override
  String get guideRulesFree =>
      'Такі правила. Поки не вийде, заряд не витрачається.';

  @override
  String get guideRulesAgain =>
      'Правила ті самі: тут і знову в наступній місії.';

  @override
  String get guideGo => 'Уперед!';

  @override
  String guideHit(int count) {
    return 'Є $count!';
  }

  @override
  String get guideSlip => 'Зірвалося. Знову з нуля.';

  @override
  String get guideOther => 'Посередині інший сигіл. Знову з нуля.';

  @override
  String get guideDoneJax => 'Три поспіль. Тепер він твій.';

  @override
  String get guideDoneMira => 'У наступній місії те саме. Побачимося в бою.';

  @override
  String get newCampaign => 'НОВА КАМПАНІЯ';

  @override
  String get newCampaignConfirm =>
      'УВЕСЬ ПРОГРЕС БУДЕ ВТРАЧЕНО. НАТИСНІТЬ ЩЕ РАЗ';

  @override
  String objLayerRow(String name, int count) {
    return 'Застосуйте будь-який сигіл $name $count× поспіль';
  }

  @override
  String objPing(int count) {
    return 'Викличте супутника й застосуйте PING $count× поспіль';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: увімкніть третю передачу $count×';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: пропустіть постріли впритул $count×';
  }

  @override
  String objChain(int count) {
    return 'FLOW: з\'єднайте $count різні сигіли';
  }

  @override
  String get objFlowS => 'Дійдіть до FLOW S';

  @override
  String get objMega => 'Випустіть MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Один LOOP над пострілами: $count за раз';
  }

  @override
  String get newSkill => 'НОВА НАВИЧКА';

  @override
  String get campaignTeaches =>
      'Кампанія тепер навчає сигілів по одному. Усе, що вже пройдено, вважається вивченим.';

  @override
  String get guideDrawShape => 'Тепер ти. Намалюй цю форму правим стіком.';

  @override
  String get guideDrawShapeKeys =>
      'Тепер ти. Набери її точки на цифровому блоці, від краю до краю.';

  @override
  String guideDrawHeld(String button) {
    return 'Тепер ти. Тримай $button і малюй.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Тримай $button — і малюєш Arms.';
  }

  @override
  String get guideArmsMira =>
      'Та сама форма, та сама ідея. Тільки тепер вона атакує.';

  @override
  String guideWingJax(String button) {
    return 'Тримай $button — це шар Wing.';
  }

  @override
  String get guideWingMira =>
      'Тут ніхто не літає наодинці. Wing кличе супутників.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Стріляй і дотискай $button.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E — передача вгору, Q — вниз.';

  @override
  String get guideOverstreamMira =>
      'Два потоки, потім три. Платить за них твій генератор.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Тримай $button.';
  }

  @override
  String get guideFocusMira =>
      'Сповільнюєшся й бачиш свій хітбокс. Постріли впритул дають заряд.';

  @override
  String get guideFlowJax => 'Flow. Ніколи той самий сигіл двічі.';

  @override
  String get guideFlowMira =>
      'Кожен новий підвищує оцінку: більше очок, більше заряду.';

  @override
  String guideBreakMira(String button) {
    return 'Інший план? $button обриває сигіл.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Тримай $button і чекай.';
  }

  @override
  String get guideMegaMira =>
      'Щит і генератор ідуть в один промінь. Відпусти — і залп.';

  @override
  String get guideThroughJax => 'Є трюк: Loop просто над стіною пострілів.';

  @override
  String get guideThroughMira =>
      'Кожен постріл під тобою дає заряд. П\'ять — це пів ціни за Loop.';

  @override
  String get guideFirstSJax => 'Останній трюк: найдешевший шлях до S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Ривок. $arms і ривок. $wing і ривок. І так три кола.';
  }

  @override
  String get guideFinaleJax => 'Оце й усе. Твій гримуар повний.';

  @override
  String get guideFinaleMira => 'Арена й випробування відкриті. Покажи себе.';

  @override
  String get guideDuelJax => 'Бос! Цього разу — дуель.';

  @override
  String get guideDuelMira =>
      'Ніс корабля тепер обертається. Цілься правим стіком.';

  @override
  String get guideDuelMiraKeys =>
      'Ніс корабля тепер обертається. Цілься стрілками.';

  @override
  String guideDuelDraw(String button) {
    return 'Щоб намалювати сигіл, тримай $button. Уперед — це куди цілишся.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Сигіли набираєш, як і раніше. Уперед — це куди цілишся.';

  @override
  String get guideRulesNext =>
      'Наступна місія вимагатиме від тебе того самого.';

  @override
  String get guideRulesStar => 'У наступній місії це зірка, а не обов\'язок.';

  @override
  String guideGoLayer(String button) {
    return 'Уперед! Три будь-які з $button, поспіль.';
  }

  @override
  String guideGoPing(String button) {
    return 'Виклич напарника. Потім $button і ривок, тричі поспіль.';
  }

  @override
  String get guideGoGear => 'До упору, тричі. Між ними відпускай.';

  @override
  String get guideGoGearKeys => 'На третю передачу, тричі. Між ними знижуй.';

  @override
  String get guideGoGraze => 'Тримай, і хай три постріли пройдуть упритул.';

  @override
  String get guideGoChain => 'Три різні, один за одним!';

  @override
  String get guideGoMega => 'Одного досить. Вогонь!';

  @override
  String get guideGoThrough => 'Стіна летить. Loop!';

  @override
  String get guideGoFirstS => 'Тепер ти, аж до S!';

  @override
  String get guideAlone => 'Тебе нікому почути. Спершу виклич супутника.';

  @override
  String get guideBroken => 'Ланцюжок розірвався. Почни знову.';

  @override
  String get guideDoneSystem => 'Отак. Тепер це твоє.';

  @override
  String get guideStrikeJax => 'Strike, ззаду наперед!';

  @override
  String get guideStrikeMira => 'Випад, три важкі постріли — і назад.';

  @override
  String get guideRetreatJax => 'Retreat, спереду назад.';

  @override
  String get guideRetreatMira => 'Відступаєш, а гармати й далі говорять.';

  @override
  String get guideDashJax => 'Dash, з кутка в куток.';

  @override
  String get guideDashMira =>
      'Просто крізь їхній вогонь. Посередині тебе не дістати.';

  @override
  String get guideRollJax => 'Roll, чверть кола.';

  @override
  String get guideRollMira => 'Бочка. Постріли проходять наскрізь.';

  @override
  String get guideShadowJax => 'Shadow, півколо поверху.';

  @override
  String get guideShadowMira =>
      'Тримає тебе під найближчим ворогом, а вогонь не вщухає.';

  @override
  String get guideEchoJax => 'Echo, півколо понизу.';

  @override
  String get guideEchoMira =>
      'Тінь повторює твої останні дві секунди. Подвійний вогонь.';

  @override
  String get guideLoopJax => 'Loop! Одне повне коло.';

  @override
  String get guideLoopMira =>
      'Угору й понад ними. Постріли проходять під тобою.';

  @override
  String get guideSlalomJax => 'Slalom: намалюй Z.';

  @override
  String get guideSlalomMira =>
      'Змійкою через усе поле, ще й з віялом пострілів.';

  @override
  String get guideCorkscrewJax => 'І Corkscrew, два повні кола!';

  @override
  String get guideCorkscrewMira =>
      'Штопор уперед, вогонь навсібіч, і тебе не дістати.';

  @override
  String get guideSnapshotMira =>
      'Один важкий постріл, точно туди, куди хитнеш стік.';

  @override
  String get guideBroadsideMira =>
      'Вогонь з обох флангів. Саме те проти роїв збоку.';

  @override
  String get guideVolleyJax => 'Volley, ззаду наперед.';

  @override
  String get guideVolleyMira =>
      'П\'ять заряджених променів уперед. Боси від такого тануть.';

  @override
  String get guideCaltropMira => 'Міна: ковтає постріли, а потім вибухає.';

  @override
  String get guideFrenzyJax => 'Frenzy, чверть кола.';

  @override
  String get guideFrenzyMira =>
      'Три секунди швидшого вогню. Прибережи для свіжої хвилі.';

  @override
  String get guideStasisJax => 'Stasis! Півколо поверху.';

  @override
  String get guideStasisMira =>
      'Усе сповільнюється вдвічі. Вдихни, прицілься, ухились.';

  @override
  String get guideHaloJax => 'Halo, півколо понизу.';

  @override
  String get guideHaloMira =>
      'Ніщо не пройде, а щит заряджається вчетверо швидше.';

  @override
  String get guideRadialJax => 'Radial: одне повне коло.';

  @override
  String get guideRadialMira =>
      'Шістнадцять пострілів кільцем. Оточення? Це ненадовго.';

  @override
  String get guideStormJax => 'А тепер головний. Storm, два повні кола!';

  @override
  String get guideStormMira =>
      'Усі гармати на повну, ще й безкоштовно. Ти лише глянь!';

  @override
  String get guideWingmanJax => 'Wingman! Риска впоперек.';

  @override
  String get guideWingmanMira => 'Ведений стане з того боку, куди ведеш риску.';

  @override
  String get guideHunterMira => 'Летить попереду й знімає цілі за тебе.';

  @override
  String get guideWardenMira =>
      'Твій охоронець. Ковтає постріли, що летять у тебе.';

  @override
  String get guidePingJax => 'Ping, просто ривок.';

  @override
  String get guidePingMira => 'Усі супутники б\'ють туди, куди вкажеш.';

  @override
  String get guideFormationMira =>
      'Широкий стрій — накрити поле, клин — пробитися.';

  @override
  String get guideWhirlJax => 'Whirl, повне коло.';

  @override
  String get guideWhirlMira =>
      'Супутники кружляють довкола тебе й ковтають ворожий вогонь.';

  @override
  String get guideSacrificeJax => 'І Sacrifice, півколо понизу.';

  @override
  String get guideSacrificeMira =>
      'Вони пікірують і вибухають, а заряд повертається до тебе.';

  @override
  String get bossFight => 'БІЙ ІЗ БОСОМ';

  @override
  String get bossFightWon => 'УСІХ БОСІВ ПЕРЕМОЖЕНО';

  @override
  String get bossFightBuild =>
      'У повній грі такі кораблі ти збираєш власноруч.';

  @override
  String get demoEndTitle => 'КІНЕЦЬ ДЕМОВЕРСІЇ';

  @override
  String get demoFullGame =>
      'У повній грі всі 20 місій, усі скіни, арена та кооператив. Твій прогрес збережеться.';

  @override
  String get demoGetFull => 'ОТРИМАТИ ПОВНУ ГРУ';

  @override
  String get demoLocked => 'ПОВНА ГРА';
}

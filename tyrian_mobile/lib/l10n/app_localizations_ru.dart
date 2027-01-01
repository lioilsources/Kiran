// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ОТМЕНА';

  @override
  String get connect => 'ПОДКЛЮЧИТЬ';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Не удалось подключиться к $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Хост был виден, но связь не установилась.\n\nДля игры рядом нужен Wi-Fi peer-to-peer, а iOS отключает его, пока включён режим модема. Выключите режим модема на обоих устройствах и попробуйте снова или подключите оба устройства к одной сети Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Миссия провалена — снаряжение и кредиты сохранены. Повторите из Командного центра.';

  @override
  String get gameOverEndless =>
      'Восстановление в секторе 1 — снаряжение и кредиты сохранены';

  @override
  String get waitingForHost => 'Ожидание хоста...';

  @override
  String get waitingForHostHint => 'Игра начнётся, когда хост будет готов';

  @override
  String get vesselLost => 'КОРАБЛЬ ПОТЕРЯН';

  @override
  String scoreValue(String score) {
    return 'Очки: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Кредиты: $credits';
  }

  @override
  String get creditsPrefix => 'Кредиты: ';

  @override
  String get leaderboard => 'РЕЙТИНГ';

  @override
  String get achievements => 'ДОСТИЖЕНИЯ';

  @override
  String get redeploy => 'СНОВА В БОЙ';

  @override
  String get resume => 'ПРОДОЛЖИТЬ';

  @override
  String get pause => 'ПАУЗА';

  @override
  String get paused => 'ПАУЗА';

  @override
  String get skins => 'СКИНЫ';

  @override
  String get skin => 'СКИН';

  @override
  String get soundOn => 'ЗВУК: ВКЛ';

  @override
  String get soundOff => 'ЗВУК: ВЫКЛ';

  @override
  String get musicOn => 'МУЗЫКА: ВКЛ';

  @override
  String get musicOff => 'МУЗЫКА: ВЫКЛ';

  @override
  String get statsOn => 'СТАТИСТИКА: ВКЛ';

  @override
  String get statsOff => 'СТАТИСТИКА: ВЫКЛ';

  @override
  String get mainMenu => 'ГЛАВНОЕ МЕНЮ';

  @override
  String get quitToDesktop => 'ВЫЙТИ ИЗ ИГРЫ';

  @override
  String get selectSkin => 'ВЫБОР СКИНА';

  @override
  String get difficulty => 'СЛОЖНОСТЬ';

  @override
  String get language => 'ЯЗЫК';

  @override
  String get languageAuto => 'АВТО';

  @override
  String get difficultyEasy => 'ЛЕГКО';

  @override
  String get difficultyNormal => 'НОРМАЛЬНО';

  @override
  String get difficultyHard => 'СЛОЖНО';

  @override
  String get difficultyLord => 'ЛОРД';

  @override
  String get campaign => 'КАМПАНИЯ';

  @override
  String get quit => 'ВЫХОД';

  @override
  String get restorePurchases => 'ВОССТАНОВИТЬ ПОКУПКИ';

  @override
  String get locked => 'ЗАКРЫТО';

  @override
  String get mainMenuTooltip => 'Главное меню';

  @override
  String nodeLevel(int level) {
    return 'УРОВЕНЬ $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'УРОВЕНЬ $level · БОСС $ordinal';
  }

  @override
  String get nodeLockedHint => 'Закрыто. Сначала пройдите предыдущую миссию.';

  @override
  String get flyAgain => 'ЛЕТЕТЬ СНОВА';

  @override
  String get launch => 'СТАРТ';

  @override
  String zoneLabel(int zone) {
    return 'ЗОНА $zone';
  }

  @override
  String get objectiveStar => 'ЗВЕЗДА';

  @override
  String get continueButton => 'ДАЛЕЕ';

  @override
  String get replayNode => 'ПОВТОРИТЬ МИССИЮ';

  @override
  String get retry => 'ЕЩЁ РАЗ';

  @override
  String get nodeCleared => 'МИССИЯ ПРОЙДЕНА';

  @override
  String get nodeFailed => 'МИССИЯ ПРОВАЛЕНА';

  @override
  String get weaponTierUnlocked => 'НОВЫЙ УРОВЕНЬ ОРУЖИЯ';

  @override
  String get onSaleInComCenter => 'Уже в продаже в Командном центре.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: подарок, ждёт в ангаре.';
  }

  @override
  String get requiredTasksHint =>
      'Исход миссии решают обязательные задачи. Пролетите её снова — заработанное останется с вами.';

  @override
  String get objClear => 'Зачистите сектор';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сбейте $count врага',
      many: 'Сбейте $count врагов',
      few: 'Сбейте $count врагов',
      one: 'Сбейте $count врага',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Не получите урона по корпусу';

  @override
  String objHull(int percent) {
    return 'Завершите с корпусом выше $percent%';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уничтожьте $count врага оружием $weapon',
      many: 'Уничтожьте $count врагов оружием $weapon',
      few: 'Уничтожьте $count врагов оружием $weapon',
      one: 'Уничтожьте $count врага оружием $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уничтожьте $count врага боковыми орудиями',
      many: 'Уничтожьте $count врагов боковыми орудиями',
      few: 'Уничтожьте $count врагов боковыми орудиями',
      one: 'Уничтожьте $count врага боковыми орудиями',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Вылетите с $weapon спереди';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Вылетите с $weapon на боковом креплении';
  }

  @override
  String get objBuySideGun => 'Купите боковое орудие в Командном центре';

  @override
  String objUpgradeGenerator(int level) {
    return 'Улучшите генератор до уровня $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Улучшите переднее орудие до уровня $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Улучшите боковое орудие до уровня $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Подберите $count бонуса',
      many: 'Подберите $count бонусов',
      few: 'Подберите $count бонуса',
      one: 'Подберите $count бонус',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уничтожьте $count формации целиком',
      many: 'Уничтожьте $count формаций целиком',
      few: 'Уничтожьте $count формации целиком',
      one: 'Уничтожьте $count формацию целиком',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Не тараньте астероиды';

  @override
  String objUnderTime(int seconds) {
    return 'Уложитесь в $seconds с';
  }

  @override
  String get objStripBoss => 'Уничтожьте все части босса раньше ядра';

  @override
  String get joinCoopTitle => 'Присоединиться к кооперативу';

  @override
  String get cannotSearchNetwork => 'Поиск в этой сети невозможен';

  @override
  String get joinHintNearby =>
      'Одна сеть Wi-Fi работает на любом устройстве. iPhone, iPad и Mac находят друг друга рядом и без неё, если на обоих выключен режим модема.';

  @override
  String get joinHintWifi =>
      'Оба игрока должны быть в одной сети Wi-Fi — режим модема тоже подойдёт.';

  @override
  String noHostsYet(String hint) {
    return 'Хостов пока нет. $hint';
  }

  @override
  String get lookingForHosts => 'Поиск хостов в этой сети Wi-Fi и рядом…';

  @override
  String get hostNearby => 'Рядом · Bluetooth / Wi-Fi peer-to-peer';

  @override
  String hostSameWifi(String address) {
    return '$address · та же Wi-Fi';
  }

  @override
  String get enterIpManually => 'Ввести IP вручную';

  @override
  String get hudHp => 'ОЗ';

  @override
  String get hudShield => 'ЩИТ';

  @override
  String get hudPower => 'ЭН';

  @override
  String get hudGen => 'ГЕН';

  @override
  String bossShielded(String name) {
    return '$name — ПОД ЩИТОМ';
  }

  @override
  String get bossPartTurret => 'Турель';

  @override
  String get bossPartShieldPod => 'Щитовой модуль';

  @override
  String get bossPartThruster => 'Двигатель';

  @override
  String get bossPartCannon => 'Пушка';

  @override
  String sectorUnknownSpace(int level) {
    return 'Сектор $level — Неизведанный космос';
  }

  @override
  String get player2Joined => 'Игрок 2 присоединился!';

  @override
  String get player2Disconnected => 'Игрок 2 отключился';

  @override
  String get hostDisconnected => 'Хост отключился';

  @override
  String maxLevelSold(String amount) {
    return 'Макс. уровень! Продано за \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Открыт уровень оружия $tier';
  }

  @override
  String get cheatsEnabled => 'Читы включены';

  @override
  String get cheatsDisabled => 'Читы выключены';

  @override
  String get cheatsMaxed => 'ЧИТ: кредиты на максимум, всё оружие открыто';

  @override
  String get cheats => 'ЧИТЫ';

  @override
  String get maxCredits => 'МАКС. КРЕДИТЫ';

  @override
  String get sectionStats => 'ПАРАМЕТРЫ';

  @override
  String get sectionLoadout => 'ВООРУЖЕНИЕ';

  @override
  String levelShort(int level) {
    return 'Ур.$level';
  }

  @override
  String get max => 'МАКС';

  @override
  String get upgradeShort => 'УЛУЧ';

  @override
  String get sell => 'ПРОДАТЬ';

  @override
  String get buy => 'КУПИТЬ';

  @override
  String get commandCenter => 'КОМАНДНЫЙ ЦЕНТР';

  @override
  String get pilot => 'Пилот';

  @override
  String get dps => 'УВС';

  @override
  String get score => 'ОЧКИ';

  @override
  String get nextWeapon => 'СЛЕД. ОРУЖИЕ';

  @override
  String pointsValue(String points) {
    return '$points очк.';
  }

  @override
  String get slotFront => 'Перед';

  @override
  String get slotLeft => 'Лево';

  @override
  String get slotRight => 'Право';

  @override
  String get slotGen => 'Ген';

  @override
  String get slotShield => 'Щит';

  @override
  String get power => 'ЭН';

  @override
  String get launchMission => 'НАЧАТЬ МИССИЮ';

  @override
  String get startMission => 'НАЧАТЬ МИССИЮ';

  @override
  String get continueMission => 'ПРОДОЛЖИТЬ МИССИЮ';

  @override
  String get padControlsHint =>
      '[↑↓] Ряд   [←→] Выбор   [A] Купить/Улучшить/Сменить   [X/Y] Продать   [OPTIONS] Продолжить';

  @override
  String get host => 'СОЗДАТЬ';

  @override
  String hostingAs(String name) {
    return 'ХОСТ: $name';
  }

  @override
  String get join => 'ВОЙТИ';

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
  String get overload => 'ПЕРЕГРУЗКА';

  @override
  String weaponOff(String weapon) {
    return '$weapon ОТКЛ. — генератор слишком слаб';
  }

  @override
  String unlocksAt(String points) {
    return 'Откроется при $points очк.';
  }

  @override
  String joinConnecting(String target) {
    return 'Подключение к $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Хост не ответил: $reason.\n\nОба игрока должны быть в одной сети Wi-Fi (подойдёт и режим модема), а хост должен нажать HOST. Проверьте адрес и попробуйте снова.';
  }

  @override
  String get lanJoinNoAnswer => 'нет ответа';

  @override
  String objBossUnder(int seconds) {
    return 'Уничтожь ядро босса за $seconds с после его появления';
  }

  @override
  String get sectionHangar => 'АНГАР';

  @override
  String get sectionVault => 'ХРАНИЛИЩЕ';

  @override
  String get rackSide => 'Борт';

  @override
  String get rackHull => 'Корпус';

  @override
  String get rarityCommon => 'ОБЫЧНЫЙ';

  @override
  String get rarityRare => 'РЕДКИЙ';

  @override
  String get rarityMythic => 'МИФИЧЕСКИЙ';

  @override
  String get curse => 'ПРОКЛЯТИЕ';

  @override
  String get modFit => 'УСТАНОВИТЬ';

  @override
  String get modUnfit => 'СНЯТЬ';

  @override
  String get modForge => 'КУЗНЯ';

  @override
  String get forgeHint => 'Выбери 3 одной редкости, чтобы выковать 1 следующей';

  @override
  String get vaultEmpty =>
      'Модов пока нет. Пройди узел на все звёзды, быстро убей босса или сбей босса в бесконечном режиме.';

  @override
  String modNeeds(String families) {
    return 'Работает с $families';
  }

  @override
  String get modRackFull => 'Стойка заполнена';

  @override
  String get modAlreadyFitted => 'Уже установлен';

  @override
  String get modWrongRack => 'Не подходит для этой стойки';

  @override
  String modsSpilled(int n) {
    return '$n модов вернулись в хранилище';
  }

  @override
  String get hullLocked => 'Закрыто';

  @override
  String hullUnlockBoss(int n) {
    return 'Победи босса кампании $n';
  }

  @override
  String get hullUnlockFinish => 'Пройди кампанию или дойди до сектора 30';

  @override
  String get statAgility => 'ЛОВ';

  @override
  String get statHitbox => 'ПОП';

  @override
  String get perkNone => 'Стандартный корабль';

  @override
  String get perkAfterimage => 'Замри: выстрелы ×1,5';

  @override
  String get perkBulwark => 'Урон за щитом вдвое меньше';

  @override
  String get perkOverclock => 'Стреляет оружием до 130 % мощности, медленнее';

  @override
  String get perkBattery => 'С тобой летит бесплатный дрон';

  @override
  String get rewardTitle => 'НАГРАДА';

  @override
  String newHull(String name) {
    return 'Новый корпус: $name';
  }

  @override
  String get socketEmpty => 'пусто';

  @override
  String fxStreams(int n) {
    return '$n параллельных потока';
  }

  @override
  String fxFan(int n) {
    return 'Веер из $n выстрелов';
  }

  @override
  String fxSalvo(int n) {
    return 'Очередь из $n выстрелов';
  }

  @override
  String fxFireRate(String x) {
    return 'Скорострельность ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Урон ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Скорость выстрела ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Размер выстрела ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Расход энергии ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Наведение +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Пробивает $n цели';
  }

  @override
  String get fxPierceAll => 'Пробивает всё';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % шанс на урон ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Криты ×$x по боссам';
  }

  @override
  String fxFork(int n) {
    return 'Убийства разбрасывают $n выстрела';
  }

  @override
  String get fxChain => 'Осколки разлетаются снова';

  @override
  String get fxSplit => 'При попадании делится надвое';

  @override
  String get fxFrost => 'Попадания замедляют врага';

  @override
  String get fxCrossfire => 'Бортовые пушки бьют к центру';

  @override
  String get fxRearguard => 'Бортовые пушки стреляют и назад';

  @override
  String get fxOrbit => 'Выстрелы виляют';

  @override
  String fxBounce(int n) {
    return 'Отскакивает от стен $n×';
  }

  @override
  String get fxBounceTop => '…и от верхнего края';

  @override
  String get fxOverdrive => 'Стреляет даже в долг по энергии';

  @override
  String get fxReactor => 'Перегруженное оружие стреляет, но медленно';

  @override
  String fxGenPower(String x) {
    return 'Зарядка генератора ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Ёмкость генератора ×$x';
  }

  @override
  String get fxSurge => 'Полный генератор: выстрелы ×2';

  @override
  String fxSiphon(int pct) {
    return 'Убийства восполняют $pct % энергии';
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
    return 'Восстановление щита ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Убийства лечат $n ОЗ';
  }

  @override
  String get fxMagnet => 'Притягивает бонусы';

  @override
  String get fxMagnetAll => 'Притягивает все бонусы';

  @override
  String fxReflect(int pct) {
    return '$pct % выстрелов отражаются от щита';
  }

  @override
  String get fxReflectGuided => 'Отражённые выстрелы самонаводятся';

  @override
  String fxGhost(String sec) {
    return 'Неуязвимость $sec с после удара по корпусу';
  }

  @override
  String get fxNova => 'Щит пробит: взрыв на весь экран';

  @override
  String fxAgility(String x) {
    return 'Ловкость ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Зона попадания ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Кредиты ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Очки ×$x';
  }

  @override
  String get fxSatellite => 'С тобой летит боевой дрон';

  @override
  String get fxTimewarp => 'Удар по корпусу замедляет время';

  @override
  String get fxGambler => 'Каждый выстрел — случайное оружие';

  @override
  String get vaultAll => 'ВСЕ';

  @override
  String get sigilMissUnknown => 'неизвестная фигура';

  @override
  String get sigilMissTooSlow => 'слишком медленно';

  @override
  String get sigilMissSkippedDot => 'пропущена точка';

  @override
  String get sigilMissLeftRimEarly => 'отпущено слишком рано';

  @override
  String get sigilMissWrongDirection => 'нарисовано задом наперёд';

  @override
  String get sigilMissWrongLayer => 'не та плечевая кнопка';

  @override
  String get sigilDry => 'мало заряда';

  @override
  String get sigilBusy => 'предыдущий ещё идёт';

  @override
  String get arena => 'АРЕНА';

  @override
  String get arenaBossParts => 'ЧАСТИ БОССА';

  @override
  String get arenaBareCore => 'голое ядро';

  @override
  String get arenaCompanions => 'КОМПАНЬОНЫ';

  @override
  String get arenaCharge => 'ЗАРЯД';

  @override
  String get arenaChargeNormal => 'ОБЫЧНЫЙ';

  @override
  String get arenaSpeed => 'СКОРОСТЬ МИРА';

  @override
  String get arenaDrill => 'ОТРАБОТКА';

  @override
  String get arenaFreePlay => 'СВОБОДНО';

  @override
  String get arenaFight => 'В БОЙ';

  @override
  String get arenaNewBoss => 'НОВЫЙ БОСС';

  @override
  String get arenaLeave => 'ПОКИНУТЬ АРЕНУ';

  @override
  String get arenaHint =>
      'Босс возвращается, как только падёт. Здесь ничего не сохраняется.';

  @override
  String get arenaColCast => 'ЕСТЬ';

  @override
  String get arenaColMiss => 'МИМО';

  @override
  String get arenaColAvg => 'СРЕДН.';

  @override
  String get arenaColBest => 'ЛУЧШ.';

  @override
  String get arenaColTime => 'БЫСТРЕЕ';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Боссов $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'ГЕЙМПАД: СИГИЛЫ';

  @override
  String get padSchemeClassic => 'ГЕЙМПАД: КЛАССИКА';

  @override
  String get padSouthpawOn => 'ЛЕВША: ВКЛ';

  @override
  String get padSouthpawOff => 'ЛЕВША: ВЫКЛ';

  @override
  String get sigilDescHop => 'Быстрый скачок туда, куда дёрнешь стик';

  @override
  String get sigilDescSidestep => 'Длинный шаг в сторону через всё поле';

  @override
  String get sigilDescStrike =>
      'Выпад вперёд с тремя тяжёлыми выстрелами и назад';

  @override
  String get sigilDescRetreat => 'Отход, пока прикрывающий огонь идёт вперёд';

  @override
  String get sigilDescDash =>
      'Рывок по диагонали сквозь огонь, на полпути неуязвим';

  @override
  String get sigilDescRoll => 'Бочка в сторону, неуязвим';

  @override
  String get sigilDescShadow =>
      'Зацепись под ближайшим врагом и стреляй дальше';

  @override
  String get sigilDescEcho =>
      'Тень повторяет твои последние две секунды с половинным уроном';

  @override
  String get sigilDescLoop => 'Петля через верх: выстрелы проходят под тобой';

  @override
  String get sigilDescSlalom => 'Змейка через поле с веерным огнём';

  @override
  String get sigilDescCorkscrew =>
      'Штопор вперёд с огнём во все стороны, неуязвим';

  @override
  String get sigilDescSnapshot =>
      'Один тяжёлый выстрел туда, куда дёрнешь стик';

  @override
  String get sigilDescBroadside => 'Залп с обоих бортов';

  @override
  String get sigilDescVolley => 'Пять заряженных лучей вперёд';

  @override
  String get sigilDescCaltrop =>
      'Брось мину, что глотает выстрелы и взрывается';

  @override
  String get sigilDescFrenzy => 'Оружие несколько секунд стреляет быстрее';

  @override
  String get sigilDescStasis => 'Враги и их выстрелы замедляются вдвое';

  @override
  String get sigilDescHalo =>
      'Щит заряжается вчетверо быстрее и ничего не пропускает';

  @override
  String get sigilDescRadial => 'Кольцо из шестнадцати выстрелов';

  @override
  String get sigilDescStorm => 'Все пушки бьют на полную, бесплатно';

  @override
  String get sigilDescPing => 'Компаньоны бьют туда, куда дёрнешь стик';

  @override
  String get sigilDescWingman =>
      'Вызови ведомого на фланг, к которому ты чертил';

  @override
  String get sigilDescHunter =>
      'Вызови охотника, что летит впереди и выбирает цели';

  @override
  String get sigilDescWarden =>
      'Вызови стража, что ловит выстрелы, летящие в тебя';

  @override
  String get sigilDescFormation =>
      'Компаньоны переключаются между широким строем и клином';

  @override
  String get sigilDescWhirl =>
      'Компаньоны кружат вокруг тебя и глотают выстрелы';

  @override
  String get sigilDescSacrifice =>
      'Компаньоны пикируют и взрываются, возвращая заряд';

  @override
  String get grimoire => 'ГРИМУАР';

  @override
  String get grimoireHint =>
      'Рисуй правым стиком. Держи LB для ARMS, RB для WING, обе для MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'цена $cost';
  }

  @override
  String get sigilUntouchable => 'неуязвим';

  @override
  String get lessonWatch => 'СМОТРИ';

  @override
  String get lessonTrace => 'ОБВЕДИ';

  @override
  String get lessonSlow => 'МЕДЛЕННО';

  @override
  String get lessonLive => 'В ПОЛНУЮ СИЛУ';

  @override
  String get lessonStreak => 'ПЯТЬ ПОДРЯД';

  @override
  String get lessonLearned => 'ОСВОЕНО';

  @override
  String lessonTempo(int pct) {
    return 'ТЕМП $pct %';
  }

  @override
  String get hintHop => 'Резко толкни правый стик';

  @override
  String get hintLoop => 'Нарисуй круг — пролетишь над выстрелами';

  @override
  String get hintStream => 'Нажми LT: две или три струи';

  @override
  String get arenaKata => 'КАТА';

  @override
  String get arenaKataOff => 'НЕТ';

  @override
  String kataNext(String sigil, String secs) {
    return 'дальше $sigil через $secs с';
  }

  @override
  String get arenaGauntlet => 'ИСПЫТАНИЕ';

  @override
  String get arenaOn => 'ВКЛ';

  @override
  String get arenaOff => 'ВЫКЛ';

  @override
  String gauntletRating(int rating, int best) {
    return 'Рейтинг $rating · лучший $best';
  }

  @override
  String get duelWarning => 'ВНИМАНИЕ';

  @override
  String get duelHintPad1 => 'Правый стик целится и стреляет';

  @override
  String get duelHintPad2Rt => 'Держи RT, LB или RB: правый стик рисует сигилы';

  @override
  String get duelHintPad2Lt => 'Держи LT, LB или RB: правый стик рисует сигилы';

  @override
  String get duelHintClassic =>
      'Левый стик — полёт · B, RB или RT стреляют туда, куда смотрит нос';

  @override
  String get duelHintKeys1 => 'Стрелки целятся и стреляют · WASD — полёт';

  @override
  String get duelHintKeys2 =>
      'Пробел стреляет туда, куда смотрит нос · цифровой блок рисует сигилы';

  @override
  String get arenaDuelBinding => 'СТОЙКА В ДУЭЛИ';

  @override
  String get duelBindingRt => 'RT + СТИК';

  @override
  String get duelBindingLt => 'LT + СТИК';

  @override
  String get arenaDuelFrame => 'ВПЕРЁД НА ГЕЙМПАДЕ';

  @override
  String get duelFrameNose => 'НОС';

  @override
  String get duelFrameUp => 'ВВЕРХ';

  @override
  String get arenaDuelAimFires => 'ПРИЦЕЛ СТРЕЛЯЕТ';

  @override
  String get duelCutInFirst => 'КРУПНЫЙ ПЛАН БОССА: ПЕРВЫЙ РАЗ';

  @override
  String get duelCutInAlways => 'КРУПНЫЙ ПЛАН БОССА: ВСЕГДА';

  @override
  String get duelCutInNever => 'КРУПНЫЙ ПЛАН БОССА: НИКОГДА';

  @override
  String get arenaDuelDrill => 'ТРЕНИРОВКА ДУЭЛИ';

  @override
  String get duelDrillOff => 'НЕТ';

  @override
  String get duelDrillAim => 'ЦЕЛЬСЯ И СТРЕЛЯЙ';

  @override
  String get duelDrillAimHow => 'Наведи правый стик на босса и попадай';

  @override
  String get duelDrillHold => 'ДЕРЖИ НОС';

  @override
  String get duelDrillHoldHow =>
      'Держи кнопку стойки и лети: нос остаётся на месте';

  @override
  String get duelDrillDraw => 'РИСУЙ ВПЕРЁД';

  @override
  String get duelDrillDrawHow => 'В стойке нарисуй сигил в сторону босса';

  @override
  String get duelDrillTurn => 'РАЗВЕРНИСЬ';

  @override
  String get duelDrillTurnHow => 'Босс под тобой: разверни нос и попадай';

  @override
  String get duelDrillDone => 'ГОТОВО';

  @override
  String get swapHint => 'Двумя пальцами стреляешь вторым набором оружия';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: выстрелы мощнее';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: корпус починен';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount щита, заряжается быстрее';
  }

  @override
  String get pickupGenerator => 'Генератор мощнее: больше энергии для оружия';

  @override
  String pickupCredits(String amount) {
    return '+$amount кредитов на покупки в ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Бонусы оружия повышают уровень: больше урона, быстрее огонь';

  @override
  String get tutPickupHealth =>
      'Ремонт чинит корпус; при полном здоровье повышает макс. HP';

  @override
  String get tutPickupShield =>
      'Щит принимает удары раньше корпуса и сам восстанавливается';

  @override
  String get tutPickupGenerator =>
      'Генератор питает оружие: больше энергии — больше стволов в бою';

  @override
  String get tutPickupCredits =>
      'На кредиты покупай оружие и улучшения в ComCenter между раундами';

  @override
  String get tutBoss =>
      'БОСС! Его здоровье — полоса вверху. Двигайся и стреляй';

  @override
  String get tutLowHp => 'Корпус на исходе! Помогут ремонт или ComCenter';

  @override
  String get tutGenStarved =>
      'Оружию не хватает энергии генератора: улучши его';

  @override
  String get tutCanAfford =>
      'Хватает на улучшение: загляни в ComCenter после раунда';

  @override
  String get tutFly =>
      'Веди пальцем, чтобы лететь. Пока палец на экране — огонь';

  @override
  String get introCollect => 'Лови значки, которые роняют враги';

  @override
  String get introShop => 'Между раундами трать кредиты в ComCenter';

  @override
  String get objBoss => 'Цель: переживи волны и победи босса';

  @override
  String get objSurvive => 'Цель: переживи волны';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits кредитов · $kills сбито';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Лучшее оружие: $weapon';
  }

  @override
  String get deathBoss => 'Босс бьёт больно: щит посильнее даст тебе время';

  @override
  String get deathShield =>
      'Улучши щит в ComCenter: он принимает удары раньше корпуса';

  @override
  String get deathGuns => 'Мощное оружие сметёт волны, пока они не навредили';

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
      '[↑↓] Ряд   [←→] Выбор   [ENTER] Купить/Улучшить/Сменить   [DEL] Продать   [ESC] Продолжить';

  @override
  String get swapHintMouse =>
      'Держи правую кнопку мыши или Shift, чтобы стрелять вторым набором оружия';

  @override
  String get tutFlyMouse =>
      'Двигай мышью, чтобы лететь. Держи левую кнопку, чтобы стрелять';

  @override
  String get grimoireHintKeys =>
      'Набирай фигуры на цифровой клавиатуре или на U I O / J K L / M , . Держи Shift для ARMS, Ctrl для WING, оба для MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Нажми одну клавишу цифрового блока: прыжок в ту сторону';

  @override
  String get hintLoopKeys =>
      'Набери круг на цифровом блоке: пролетишь над выстрелами';

  @override
  String get hintStreamKeys => 'Нажми E: два или три потока. Q убавляет';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'ИГРАТЬ СНОВА';

  @override
  String get hintWeapon => 'Оружие';

  @override
  String get hintAction => 'Действие';

  @override
  String get hintConfirm => 'Подтвердить';

  @override
  String get hintHold => 'удерживать';

  @override
  String get hintArea => 'Раздел';

  @override
  String get hintScroll => 'Прокрутка';

  @override
  String missingCredits(String amount) {
    return 'Не хватает $amount кредитов';
  }

  @override
  String get newBadge => 'НОВОЕ';

  @override
  String get skinOwned => 'Куплено';

  @override
  String get skinActive => 'Активен';

  @override
  String get modeEndless => 'БЕСКОНЕЧНЫЙ';

  @override
  String get changeSkin => 'СМЕНИТЬ СКИН';

  @override
  String get hintApplyResume => 'Применить и лететь дальше';

  @override
  String get hintBack => 'Назад';

  @override
  String get hintMode => 'Режим';

  @override
  String objSigilRow(String name, int count) {
    return 'Примените $name $count× подряд';
  }

  @override
  String get newSigil => 'НОВЫЙ СИГИЛ';

  @override
  String lessonStart(String name) {
    return 'ТРЕНИРОВКА: $name';
  }

  @override
  String get lessonAgain => 'ПОВТОРИТЬ УРОК';

  @override
  String get lessonNext => 'ДАЛЕЕ';

  @override
  String sigilLocked(int mission) {
    return 'ещё не изучен: после миссии $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · бесплатно';
  }

  @override
  String practiceDone(String name) {
    return '$name: готово!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Левый стик — полёт. Держи $trigger, чтобы стрелять без остановки';
  }

  @override
  String get guideHopJax => 'Hop! Короткий рывок стиком, и всё.';

  @override
  String get guideHopMira => 'Дешевле уклонения не бывает.';

  @override
  String get guideCharge =>
      'Сигилы тратят заряд. Его пополняет излишек энергии генератора.';

  @override
  String get guideSidestepJax => 'Sidestep, черта поперёк.';

  @override
  String get guideSidestepMira => 'Пол-экрана за полсекунды.';

  @override
  String get guideDrawHop => 'Теперь ты. Дёрни правый стик в любую сторону.';

  @override
  String get guideDrawHopKeys =>
      'Теперь ты. Нажми клавишу цифрового блока, любое направление.';

  @override
  String get guideDrawAgain => 'Почти. Веди по линии и попробуй ещё раз.';

  @override
  String get guideRulesRow => 'А теперь всерьёз: три раза подряд.';

  @override
  String get guideRulesReset =>
      'Ошибка или другой сигил между ними — и всё сначала.';

  @override
  String get guideRulesMission =>
      'В следующей миссии тоже нужно три подряд. Иначе дальше не пройти.';

  @override
  String get guideRulesFree =>
      'Такие правила. Пока не получится, заряд не тратится.';

  @override
  String get guideRulesAgain =>
      'Правила те же: здесь и снова в следующей миссии.';

  @override
  String get guideGo => 'Вперёд!';

  @override
  String guideHit(int count) {
    return 'Есть $count!';
  }

  @override
  String get guideSlip => 'Сорвалось. Снова с нуля.';

  @override
  String get guideOther => 'Между ними другой сигил. Снова с нуля.';

  @override
  String get guideDoneJax => 'Три подряд. Теперь он твой.';

  @override
  String get guideDoneMira =>
      'В следующей миссии — то же самое. Увидимся в бою.';

  @override
  String get newCampaign => 'НОВАЯ КАМПАНИЯ';

  @override
  String get newCampaignConfirm =>
      'ВЕСЬ ПРОГРЕСС БУДЕТ УТЕРЯН. НАЖМИТЕ ЕЩЁ РАЗ';

  @override
  String objLayerRow(String name, int count) {
    return 'Примените любой сигил $name $count× подряд';
  }

  @override
  String objPing(int count) {
    return 'Вызовите компаньона и примените PING $count× подряд';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: включите третью передачу $count×';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: пропустите выстрелы впритирку $count×';
  }

  @override
  String objChain(int count) {
    return 'FLOW: свяжите $count разных сигила';
  }

  @override
  String get objFlowS => 'Дойдите до FLOW S';

  @override
  String get objMega => 'Выпустите MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Один LOOP над выстрелами: $count за раз';
  }

  @override
  String get newSkill => 'НОВЫЙ НАВЫК';

  @override
  String get campaignTeaches =>
      'Кампания теперь учит сигилам по одному. Всё, что уже пройдено, считается изученным.';

  @override
  String get guideDrawShape => 'Теперь ты. Нарисуй эту фигуру правым стиком.';

  @override
  String get guideDrawShapeKeys =>
      'Теперь ты. Набери её точки на цифровом блоке, от края до края.';

  @override
  String guideDrawHeld(String button) {
    return 'Теперь ты. Держи $button и рисуй.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Держи $button — и рисуешь Arms.';
  }

  @override
  String get guideArmsMira =>
      'Та же фигура, та же идея. Только теперь она атакует.';

  @override
  String guideWingJax(String button) {
    return 'Держи $button — это слой Wing.';
  }

  @override
  String get guideWingMira =>
      'Здесь никто не летает в одиночку. Wing зовёт компаньонов.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Стреляй и дожимай $button.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E — передача вверх, Q — вниз.';

  @override
  String get guideOverstreamMira =>
      'Два потока, потом три. Платит за них твой генератор.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Держи $button.';
  }

  @override
  String get guideFocusMira =>
      'Замедляешься и видишь свой хитбокс. Промахи впритирку дают заряд.';

  @override
  String get guideFlowJax => 'Flow. Никогда не повторяй сигил дважды.';

  @override
  String get guideFlowMira =>
      'Каждый новый поднимает оценку: больше очков, больше заряда.';

  @override
  String guideBreakMira(String button) {
    return 'Планы изменились? $button обрывает сигил.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Держи $button и жди.';
  }

  @override
  String get guideMegaMira =>
      'Щит и генератор уходят в один луч. Отпусти — и залп.';

  @override
  String get guideThroughJax => 'Есть трюк: Loop прямо над стеной выстрелов.';

  @override
  String get guideThroughMira =>
      'Каждый выстрел под тобой даёт заряд. Пять — это полцены за Loop.';

  @override
  String get guideFirstSJax => 'Последний трюк: самый дешёвый путь к S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Рывок. $arms и рывок. $wing и рывок. И так три круга.';
  }

  @override
  String get guideFinaleJax => 'Вот и всё. Твой гримуар собран.';

  @override
  String get guideFinaleMira => 'Арена и испытание открыты. Покажи себя.';

  @override
  String get guideDuelJax => 'Босс! На этот раз — дуэль.';

  @override
  String get guideDuelMira =>
      'Нос корабля теперь поворачивается. Целься правым стиком.';

  @override
  String get guideDuelMiraKeys =>
      'Нос корабля теперь поворачивается. Целься стрелками.';

  @override
  String guideDuelDraw(String button) {
    return 'Чтобы нарисовать сигил, держи $button. Вперёд — это куда целишься.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Сигилы набираешь как раньше. Вперёд — это куда целишься.';

  @override
  String get guideRulesNext => 'Следующая миссия потребует от тебя того же.';

  @override
  String get guideRulesStar =>
      'В следующей миссии это звезда, а не обязанность.';

  @override
  String guideGoLayer(String button) {
    return 'Вперёд! Три любых с $button, подряд.';
  }

  @override
  String guideGoPing(String button) {
    return 'Вызови напарника. Потом $button и рывок, три раза подряд.';
  }

  @override
  String get guideGoGear => 'До упора, три раза. Между ними отпускай.';

  @override
  String get guideGoGearKeys =>
      'На третью передачу, три раза. Между ними сбрасывай.';

  @override
  String get guideGoGraze => 'Держи, и пусть три выстрела пройдут впритирку.';

  @override
  String get guideGoChain => 'Три разных, один за другим!';

  @override
  String get guideGoMega => 'Одного хватит. Пли!';

  @override
  String get guideGoThrough => 'Стена летит. Loop!';

  @override
  String get guideGoFirstS => 'Теперь ты, до самой S!';

  @override
  String get guideAlone => 'Тебя некому услышать. Сначала вызови компаньона.';

  @override
  String get guideBroken => 'Цепочка порвалась. Начни заново.';

  @override
  String get guideDoneSystem => 'Вот так. Теперь это твоё.';

  @override
  String get guideStrikeJax => 'Strike, сзади вперёд!';

  @override
  String get guideStrikeMira => 'Выпад, три тяжёлых выстрела — и назад.';

  @override
  String get guideRetreatJax => 'Retreat, спереди назад.';

  @override
  String get guideRetreatMira => 'Отходишь, а пушки всё ещё говорят.';

  @override
  String get guideDashJax => 'Dash, из угла в угол.';

  @override
  String get guideDashMira =>
      'Прямо сквозь их огонь. На полпути тебя не достать.';

  @override
  String get guideRollJax => 'Roll, четверть круга.';

  @override
  String get guideRollMira => 'Бочка. Выстрелы проходят насквозь.';

  @override
  String get guideShadowJax => 'Shadow, полукруг поверху.';

  @override
  String get guideShadowMira =>
      'Держит тебя под ближайшим врагом, а огонь не стихает.';

  @override
  String get guideEchoJax => 'Echo, полукруг понизу.';

  @override
  String get guideEchoMira =>
      'Тень повторяет твои последние две секунды. Огонь вдвойне.';

  @override
  String get guideLoopJax => 'Loop! Один полный круг.';

  @override
  String get guideLoopMira => 'Вверх и через них. Выстрелы проходят под тобой.';

  @override
  String get guideSlalomJax => 'Slalom: нарисуй Z.';

  @override
  String get guideSlalomMira =>
      'Змейкой через всё поле, да ещё с веером выстрелов.';

  @override
  String get guideCorkscrewJax => 'И Corkscrew, два полных круга!';

  @override
  String get guideCorkscrewMira =>
      'Штопор вперёд, огонь во все стороны, и тебя не достать.';

  @override
  String get guideSnapshotMira =>
      'Один тяжёлый выстрел, точно туда, куда дёрнешь стик.';

  @override
  String get guideBroadsideMira =>
      'Огонь с обоих бортов. Самое то против роя с флангов.';

  @override
  String get guideVolleyJax => 'Volley, сзади вперёд.';

  @override
  String get guideVolleyMira =>
      'Пять заряженных лучей вперёд. Боссы от такого плавятся.';

  @override
  String get guideCaltropMira => 'Мина: глотает выстрелы, а потом взрывается.';

  @override
  String get guideFrenzyJax => 'Frenzy, четверть круга.';

  @override
  String get guideFrenzyMira =>
      'Три секунды ускоренного огня. Прибереги для свежей волны.';

  @override
  String get guideStasisJax => 'Stasis! Полукруг поверху.';

  @override
  String get guideStasisMira =>
      'Всё замедляется вдвое. Вдохни, прицелься, уклонись.';

  @override
  String get guideHaloJax => 'Halo, полукруг понизу.';

  @override
  String get guideHaloMira =>
      'Ничто не пройдёт, а щит заряжается вчетверо быстрее.';

  @override
  String get guideRadialJax => 'Radial: один полный круг.';

  @override
  String get guideRadialMira =>
      'Шестнадцать выстрелов кольцом. Окружение? Это ненадолго.';

  @override
  String get guideStormJax => 'А теперь главный. Storm, два полных круга!';

  @override
  String get guideStormMira =>
      'Все пушки на полную, и бесплатно. Ты только глянь!';

  @override
  String get guideWingmanJax => 'Wingman! Черта поперёк.';

  @override
  String get guideWingmanMira =>
      'Ведомый встанет с той стороны, куда ведёшь черту.';

  @override
  String get guideHunterMira => 'Летит впереди и снимает цели за тебя.';

  @override
  String get guideWardenMira =>
      'Твой телохранитель. Глотает выстрелы, летящие в тебя.';

  @override
  String get guidePingJax => 'Ping, просто рывок.';

  @override
  String get guidePingMira => 'Все компаньоны бьют туда, куда укажешь.';

  @override
  String get guideFormationMira =>
      'Широкий строй — накрыть поле, клин — пробиться.';

  @override
  String get guideWhirlJax => 'Whirl, полный круг.';

  @override
  String get guideWhirlMira =>
      'Компаньоны кружат вокруг тебя и глотают вражеский огонь.';

  @override
  String get guideSacrificeJax => 'И Sacrifice, полукруг понизу.';

  @override
  String get guideSacrificeMira =>
      'Они пикируют и взрываются, а заряд возвращается к тебе.';

  @override
  String get bossFight => 'БОЙ С БОССОМ';

  @override
  String get bossFightWon => 'ВСЕ БОССЫ ПОБЕЖДЕНЫ';

  @override
  String get bossFightBuild => 'В полной игре такие корабли собираешь ты.';

  @override
  String get demoEndTitle => 'КОНЕЦ ДЕМОВЕРСИИ';

  @override
  String get demoFullGame =>
      'В полной игре все 20 миссий, все скины, арена и кооператив. Твой прогресс сохранится.';

  @override
  String get demoGetFull => 'ПОЛУЧИТЬ ПОЛНУЮ ИГРУ';

  @override
  String get demoLocked => 'ПОЛНАЯ ИГРА';
}

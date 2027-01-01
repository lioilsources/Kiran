// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get ok => 'אישור';

  @override
  String get cancel => 'ביטול';

  @override
  String get connect => 'התחברות';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'לא ניתן להתחבר אל $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'המארח היה גלוי, אבל החיבור לא הוקם.\n\nמשחק בקרבת מקום דורש Wi-Fi עמית לעמית, ש-iOS מכבה כל עוד נקודה חמה אישית פעילה — כבו את הנקודה החמה בשני המכשירים ונסו שוב, או חברו את שני המכשירים לאותה רשת Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'המשימה נכשלה — הציוד והקרדיטים נשמרו. נסו שוב ממרכז הפיקוד.';

  @override
  String get gameOverEndless => 'בנייה מחדש בגזרה 1 — הציוד והקרדיטים נשמרו';

  @override
  String get waitingForHost => 'ממתינים למארח...';

  @override
  String get waitingForHostHint => 'המשחק יתחיל כשהמארח יהיה מוכן';

  @override
  String get vesselLost => 'הספינה אבדה';

  @override
  String scoreValue(String score) {
    return 'ניקוד: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'קרדיטים: $credits';
  }

  @override
  String get creditsPrefix => 'קרדיטים: ';

  @override
  String get leaderboard => 'טבלת מובילים';

  @override
  String get achievements => 'הישגים';

  @override
  String get redeploy => 'בחזרה לקרב';

  @override
  String get resume => 'המשך';

  @override
  String get pause => 'השהיה';

  @override
  String get paused => 'מושהה';

  @override
  String get skins => 'סקינים';

  @override
  String get skin => 'סקין';

  @override
  String get soundOn => 'צליל: מופעל';

  @override
  String get soundOff => 'צליל: כבוי';

  @override
  String get musicOn => 'מוזיקה: מופעלת';

  @override
  String get musicOff => 'מוזיקה: כבויה';

  @override
  String get statsOn => 'סטטיסטיקה: מופעלת';

  @override
  String get statsOff => 'סטטיסטיקה: כבויה';

  @override
  String get mainMenu => 'תפריט ראשי';

  @override
  String get quitToDesktop => 'יציאה לשולחן העבודה';

  @override
  String get selectSkin => 'בחירת סקין';

  @override
  String get difficulty => 'רמת קושי';

  @override
  String get language => 'שפה';

  @override
  String get languageAuto => 'אוטומטי';

  @override
  String get difficultyEasy => 'קל';

  @override
  String get difficultyNormal => 'רגיל';

  @override
  String get difficultyHard => 'קשה';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'מערכה';

  @override
  String get quit => 'יציאה';

  @override
  String get restorePurchases => 'שחזור רכישות';

  @override
  String get locked => 'נעול';

  @override
  String get mainMenuTooltip => 'תפריט ראשי';

  @override
  String nodeLevel(int level) {
    return 'שלב $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'שלב $level · בוס $ordinal';
  }

  @override
  String get nodeLockedHint => 'נעול. השלימו קודם את הצומת הקודם.';

  @override
  String get flyAgain => 'טיסה חוזרת';

  @override
  String get launch => 'המראה';

  @override
  String zoneLabel(int zone) {
    return 'אזור $zone';
  }

  @override
  String get objectiveStar => 'כוכב';

  @override
  String get continueButton => 'המשך';

  @override
  String get replayNode => 'שחקו שוב את הצומת';

  @override
  String get retry => 'ניסיון חוזר';

  @override
  String get nodeCleared => 'הצומת הושלם';

  @override
  String get nodeFailed => 'הצומת נכשל';

  @override
  String get weaponTierUnlocked => 'דרגת נשק חדשה נפתחה';

  @override
  String get onSaleInComCenter => 'למכירה במרכז הפיקוד.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: מתנה, ממתינה בהאנגר.';
  }

  @override
  String get requiredTasksHint =>
      'משימות החובה מכריעות את הצומת. טוסו שוב — מה שהרווחתם נשאר אצלכם.';

  @override
  String get objClear => 'טהרו את הגזרה';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הפילו $count אויבים',
      two: 'הפילו $count אויבים',
      one: 'הפילו אויב אחד',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'אל תספגו נזק לגוף הספינה';

  @override
  String objHull(int percent) {
    return 'סיימו עם גוף ספינה מעל $percent%';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'השמידו $count עם $weapon',
      two: 'השמידו $count עם $weapon',
      one: 'השמידו אחד עם $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'השמידו $count עם התותחים הצדדיים',
      two: 'השמידו $count עם התותחים הצדדיים',
      one: 'השמידו אחד עם התותחים הצדדיים',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'המריאו עם $weapon מקדימה';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'המריאו עם $weapon בתושבת צד';
  }

  @override
  String get objBuySideGun => 'קנו תותח צד במרכז הפיקוד';

  @override
  String objUpgradeGenerator(int level) {
    return 'שדרגו את הגנרטור לרמה $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'שדרגו את התותח הקדמי לרמה $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'שדרגו תותח צד לרמה $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'אספו $count בונוסים',
      two: 'אספו $count בונוסים',
      one: 'אספו בונוס אחד',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'חסלו $count מבנים שלמים',
      two: 'חסלו $count מבנים שלמים',
      one: 'חסלו מבנה שלם אחד',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'אל תתנגשו באף אסטרואיד';

  @override
  String objUnderTime(int seconds) {
    return 'סיימו בתוך $seconds שנ׳';
  }

  @override
  String get objStripBoss => 'השמידו כל חלק של הבוס לפני הליבה';

  @override
  String get joinCoopTitle => 'הצטרפות לשיתופי';

  @override
  String get cannotSearchNetwork => 'לא ניתן לחפש ברשת זו';

  @override
  String get joinHintNearby =>
      'אותה רשת Wi-Fi עובדת בכל מכשיר. iPhone,‏ iPad ו-Mac מוצאים זה את זה בקרבת מקום גם בלעדיה — כשהנקודה החמה האישית כבויה בשניהם.';

  @override
  String get joinHintWifi =>
      'שני השחקנים חייבים להיות באותה רשת Wi-Fi — גם נקודה חמה אישית מתאימה.';

  @override
  String noHostsYet(String hint) {
    return 'עדיין אין מארחים. $hint';
  }

  @override
  String get lookingForHosts => 'מחפשים מארחים ב-Wi-Fi הזה ובקרבת מקום…';

  @override
  String get hostNearby => 'בקרבת מקום · Bluetooth / Wi-Fi עמית לעמית';

  @override
  String hostSameWifi(String address) {
    return '$address · אותה רשת Wi-Fi';
  }

  @override
  String get enterIpManually => 'הזנת IP ידנית';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'מגן';

  @override
  String get hudPower => 'אנר';

  @override
  String get hudGen => 'גנר';

  @override
  String bossShielded(String name) {
    return '$name — מוגן';
  }

  @override
  String get bossPartTurret => 'צריח';

  @override
  String get bossPartShieldPod => 'תרמיל מגן';

  @override
  String get bossPartThruster => 'מדחף';

  @override
  String get bossPartCannon => 'תותח';

  @override
  String sectorUnknownSpace(int level) {
    return 'גזרה $level — חלל לא ידוע';
  }

  @override
  String get player2Joined => 'שחקן 2 הצטרף!';

  @override
  String get player2Disconnected => 'שחקן 2 התנתק';

  @override
  String get hostDisconnected => 'המארח התנתק';

  @override
  String maxLevelSold(String amount) {
    return 'רמה מרבית! נמכר ב-\$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'דרגת נשק $tier נפתחה';
  }

  @override
  String get cheatsEnabled => 'צ׳יטים מופעלים';

  @override
  String get cheatsDisabled => 'צ׳יטים כבויים';

  @override
  String get cheatsMaxed => 'צ׳יט: קרדיטים במקסימום, כל הנשקים פתוחים';

  @override
  String get cheats => 'צ׳יטים';

  @override
  String get maxCredits => 'קרדיטים מרביים';

  @override
  String get sectionStats => 'נתונים';

  @override
  String get sectionLoadout => 'ציוד';

  @override
  String levelShort(int level) {
    return 'רמה $level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'שדרג';

  @override
  String get sell => 'מכירה';

  @override
  String get buy => 'קנייה';

  @override
  String get commandCenter => 'מרכז הפיקוד';

  @override
  String get pilot => 'טייס';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'ניקוד';

  @override
  String get nextWeapon => 'הנשק הבא';

  @override
  String pointsValue(String points) {
    return '$points נק׳';
  }

  @override
  String get slotFront => 'קדמי';

  @override
  String get slotLeft => 'שמאל';

  @override
  String get slotRight => 'ימין';

  @override
  String get slotGen => 'גנר';

  @override
  String get slotShield => 'מגן';

  @override
  String get power => 'אנר';

  @override
  String get launchMission => 'שיגור משימה';

  @override
  String get startMission => 'התחלת משימה';

  @override
  String get continueMission => 'המשך משימה';

  @override
  String get padControlsHint =>
      '[↑↓] שורה   [←→] בחירה   [A] קנייה/שדרוג/החלפה   [X/Y] מכירה   [OPTIONS] המשך משימה';

  @override
  String get host => 'אירוח';

  @override
  String hostingAs(String name) {
    return 'מארחים בתור $name';
  }

  @override
  String get join => 'הצטרפות';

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
  String get overload => 'עומס יתר';

  @override
  String weaponOff(String weapon) {
    return '$weapon כבוי — הגנרטור חלש מדי';
  }

  @override
  String unlocksAt(String points) {
    return 'נפתח ב-$points נק׳';
  }

  @override
  String joinConnecting(String target) {
    return 'מתחברים אל $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'המארח לא ענה: $reason.\n\nשני השחקנים צריכים להיות באותה רשת Wi-Fi (גם נקודה חמה אישית מתאימה), והמארח צריך ללחוץ על אירוח. בדקו את הכתובת ונסו שוב.';
  }

  @override
  String get lanJoinNoAnswer => 'אין תשובה';

  @override
  String objBossUnder(int seconds) {
    return 'השמידו את ליבת הבוס בתוך $seconds שנ׳ מהגעתו';
  }

  @override
  String get sectionHangar => 'האנגר';

  @override
  String get sectionVault => 'כספת';

  @override
  String get rackSide => 'צד';

  @override
  String get rackHull => 'גוף';

  @override
  String get rarityCommon => 'נפוץ';

  @override
  String get rarityRare => 'נדיר';

  @override
  String get rarityMythic => 'מיתי';

  @override
  String get curse => 'קללה';

  @override
  String get modFit => 'התקנה';

  @override
  String get modUnfit => 'הסרה';

  @override
  String get modForge => 'נפחייה';

  @override
  String get forgeHint => 'בחרו 3 מאותה נדירות כדי לחשל 1 מהנדירות הבאה';

  @override
  String get vaultEmpty =>
      'אין עדיין מודים. השלימו צומת עם כל הכוכבים, הביסו בוס מהר או הפילו בוס במצב האינסופי.';

  @override
  String modNeeds(String families) {
    return 'עובד עם $families';
  }

  @override
  String get modRackFull => 'המתקן מלא';

  @override
  String get modAlreadyFitted => 'כבר מותקן';

  @override
  String get modWrongRack => 'לא מתאים למתקן הזה';

  @override
  String modsSpilled(int n) {
    return '$n מודים חזרו לכספת';
  }

  @override
  String get hullLocked => 'נעול';

  @override
  String hullUnlockBoss(int n) {
    return 'הביסו את בוס המערכה $n';
  }

  @override
  String get hullUnlockFinish => 'סיימו את המערכה או הגיעו לגזרה 30';

  @override
  String get statAgility => 'זריז';

  @override
  String get statHitbox => 'פגיע';

  @override
  String get perkNone => 'ספינה סטנדרטית';

  @override
  String get perkAfterimage => 'עמדו במקום: יריות ×1.5';

  @override
  String get perkBulwark => 'נזק שעובר את המגן נחצה';

  @override
  String get perkOverclock => 'יורה עד 130 % מהקיבולת, לאט יותר';

  @override
  String get perkBattery => 'רחפן תותח חינמי טס איתכם';

  @override
  String get rewardTitle => 'פרס';

  @override
  String newHull(String name) {
    return 'גוף חדש: $name';
  }

  @override
  String get socketEmpty => 'ריק';

  @override
  String fxStreams(int n) {
    return '$n זרמים מקבילים';
  }

  @override
  String fxFan(int n) {
    return 'מניפה של $n יריות';
  }

  @override
  String fxSalvo(int n) {
    return 'מטח של $n יריות';
  }

  @override
  String fxFireRate(String x) {
    return 'קצב אש ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'נזק ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'מהירות יריות ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'גודל יריות ×$x';
  }

  @override
  String fxPower(String x) {
    return 'צריכת אנרגיה ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'התבייתות +$n';
  }

  @override
  String fxPierce(int n) {
    return 'חודר דרך $n מטרות';
  }

  @override
  String get fxPierceAll => 'חודר דרך הכול';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % סיכוי לנזק ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'קריטיות ×$x על בוסים';
  }

  @override
  String fxFork(int n) {
    return 'הפלות מפזרות $n יריות';
  }

  @override
  String get fxChain => 'יריות מפוזרות מתפזרות שוב';

  @override
  String get fxSplit => 'מתפצל לשניים בפגיעה';

  @override
  String get fxFrost => 'פגיעות מאטות אויבים';

  @override
  String get fxCrossfire => 'התותחים הצדדיים נוטים פנימה';

  @override
  String get fxRearguard => 'התותחים הצדדיים יורים גם אחורה';

  @override
  String get fxOrbit => 'היריות מתפתלות';

  @override
  String fxBounce(int n) {
    return 'ניתר מהקירות $n×';
  }

  @override
  String get fxBounceTop => '…וגם מהחלק העליון';

  @override
  String get fxOverdrive => 'יורה על חשבון חוב אנרגיה';

  @override
  String get fxReactor => 'נשקים מעל הקיבולת עדיין יורים, לאט';

  @override
  String fxGenPower(String x) {
    return 'טעינת גנרטור ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'קיבולת גנרטור ×$x';
  }

  @override
  String get fxSurge => 'גנרטור מלא: יריות ×2';

  @override
  String fxSiphon(int pct) {
    return 'הפלות ממלאות $pct % אנרגיה';
  }

  @override
  String fxHp(String x) {
    return 'גוף ×$x';
  }

  @override
  String fxShield(String x) {
    return 'מגן ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'התחדשות מגן ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'הפלות מרפאות $n HP';
  }

  @override
  String get fxMagnet => 'מושך בונוסים';

  @override
  String get fxMagnetAll => 'מושך כל בונוס';

  @override
  String fxReflect(int pct) {
    return '$pct % מהיריות ניתזות מהמגן בחזרה';
  }

  @override
  String get fxReflectGuided => 'יריות מוחזרות מתבייתות';

  @override
  String fxGhost(String sec) {
    return 'בלתי פגיע $sec שנ׳ אחרי פגיעה בגוף';
  }

  @override
  String get fxNova => 'המגן נשבר: פיצוץ על כל המסך';

  @override
  String fxAgility(String x) {
    return 'זריזות ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'אזור פגיעה ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'קרדיטים ×$x';
  }

  @override
  String fxScore(String x) {
    return 'ניקוד ×$x';
  }

  @override
  String get fxSatellite => 'רחפן תותח טס איתכם';

  @override
  String get fxTimewarp => 'פגיעה בגוף מאטה את הזמן';

  @override
  String get fxGambler => 'כל ירייה היא נשק אקראי';

  @override
  String get vaultAll => 'הכול';

  @override
  String get sigilMissUnknown => 'צורה לא מוכרת';

  @override
  String get sigilMissTooSlow => 'איטי מדי';

  @override
  String get sigilMissSkippedDot => 'דילגת על נקודה';

  @override
  String get sigilMissLeftRimEarly => 'שחררת מוקדם מדי';

  @override
  String get sigilMissWrongDirection => 'צויר הפוך';

  @override
  String get sigilMissWrongLayer => 'כפתור כתף שגוי';

  @override
  String get sigilDry => 'אין מספיק טעינה';

  @override
  String get sigilBusy => 'הקודם עדיין פועל';

  @override
  String get arena => 'זירה';

  @override
  String get arenaBossParts => 'חלקי הבוס';

  @override
  String get arenaBareCore => 'ליבה חשופה';

  @override
  String get arenaCompanions => 'מלווים';

  @override
  String get arenaCharge => 'טעינה';

  @override
  String get arenaChargeNormal => 'רגילה';

  @override
  String get arenaSpeed => 'מהירות העולם';

  @override
  String get arenaDrill => 'תרגול';

  @override
  String get arenaFreePlay => 'משחק חופשי';

  @override
  String get arenaFight => 'קרב';

  @override
  String get arenaNewBoss => 'בוס חדש';

  @override
  String get arenaLeave => 'צא מהזירה';

  @override
  String get arenaHint => 'הבוס חוזר ברגע שהוא מת. דבר כאן לא נשמר.';

  @override
  String get arenaColCast => 'הטלות';

  @override
  String get arenaColMiss => 'החטאות';

  @override
  String get arenaColAvg => 'ממוצע';

  @override
  String get arenaColBest => 'שיא';

  @override
  String get arenaColTime => 'המהיר';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'בוסים $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'שלט: סמלים';

  @override
  String get padSchemeClassic => 'שלט: קלאסי';

  @override
  String get padSouthpawOn => 'שמאלי: פעיל';

  @override
  String get padSouthpawOff => 'שמאלי: כבוי';

  @override
  String get sigilDescHop => 'קפיצה מהירה לכיוון ההנפה';

  @override
  String get sigilDescSidestep => 'צעד צד ארוך לרוחב השדה';

  @override
  String get sigilDescStrike => 'הסתערות עם שלוש יריות כבדות וחזרה';

  @override
  String get sigilDescRetreat => 'נסיגה בזמן שאש חיפוי יוצאת קדימה';

  @override
  String get sigilDescDash => 'זינוק אלכסוני דרך האש, בלתי פגיע באמצע';

  @override
  String get sigilDescRoll => 'גלגול חבית הצידה, בלתי פגיע';

  @override
  String get sigilDescShadow => 'ננעל מתחת לאויב הקרוב וממשיך לירות';

  @override
  String get sigilDescEcho => 'צל משחזר את שתי השניות האחרונות בחצי נזק';

  @override
  String get sigilDescLoop => 'לולאה מלמעלה: היריות עוברות מתחתיך';

  @override
  String get sigilDescSlalom => 'עיקול S לרוחב השדה עם אש במניפה';

  @override
  String get sigilDescCorkscrew => 'חולץ פקקים קדימה עם אש לכל עבר, בלתי פגיע';

  @override
  String get sigilDescSnapshot => 'ירייה כבדה אחת לכיוון ההנפה';

  @override
  String get sigilDescBroadside => 'מטח משני האגפים';

  @override
  String get sigilDescVolley => 'חמש קרניים טעונות קדימה';

  @override
  String get sigilDescCaltrop => 'הטל מוקש שבולע יריות ומתפוצץ';

  @override
  String get sigilDescFrenzy => 'הנשקים יורים מהר יותר לכמה שניות';

  @override
  String get sigilDescStasis => 'אויבים ויריותיהם מאטים לחצי מהירות';

  @override
  String get sigilDescHalo => 'המגן נטען פי ארבעה מהר ושום דבר לא חודר';

  @override
  String get sigilDescRadial => 'טבעת של שש עשרה יריות';

  @override
  String get sigilDescStorm => 'כל הנשקים במלוא העוצמה, בחינם';

  @override
  String get sigilDescPing => 'המלווים מרכזים אש לכיוון ההנפה';

  @override
  String get sigilDescWingman => 'זמן מלווה כנף לאגף שציירת אליו';

  @override
  String get sigilDescHunter => 'זמן צייד שטס קדימה ובוחר מטרות';

  @override
  String get sigilDescWarden => 'זמן שומר שסופג את היריות במקומך';

  @override
  String get sigilDescFormation => 'המלווים מתחלפים בין מבנה רחב לחץ';

  @override
  String get sigilDescWhirl => 'המלווים מקיפים אותך ובולעים יריות';

  @override
  String get sigilDescSacrifice => 'המלווים צוללים ומתפוצצים ומחזירים טעינה';

  @override
  String get grimoire => 'ספר הסמלים';

  @override
  String get grimoireHint =>
      'צייר עם הסטיק הימני. החזק LB לנשק, RB לכנף, שניהם ל-MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'עלות $cost';
  }

  @override
  String get sigilUntouchable => 'בלתי פגיע';

  @override
  String get lessonWatch => 'צפה';

  @override
  String get lessonTrace => 'עקוב';

  @override
  String get lessonSlow => 'לאט';

  @override
  String get lessonLive => 'מהירות מלאה';

  @override
  String get lessonStreak => 'חמש ברצף';

  @override
  String get lessonLearned => 'נלמד';

  @override
  String lessonTempo(int pct) {
    return 'קצב $pct %';
  }

  @override
  String get hintHop => 'הנף את הסטיק הימני';

  @override
  String get hintLoop => 'צייר עיגול: אתה טס מעל היריות';

  @override
  String get hintStream => 'לחץ LT: שניים או שלושה זרמים';

  @override
  String get arenaKata => 'קאטה';

  @override
  String get arenaKataOff => 'ללא';

  @override
  String kataNext(String sigil, String secs) {
    return 'הבא $sigil בעוד $secs ש׳';
  }

  @override
  String get arenaGauntlet => 'מסלול מכשולים';

  @override
  String get arenaOn => 'פעיל';

  @override
  String get arenaOff => 'כבוי';

  @override
  String gauntletRating(int rating, int best) {
    return 'דירוג $rating · שיא $best';
  }

  @override
  String get duelWarning => 'אזהרה';

  @override
  String get duelHintPad1 => 'הסטיק הימני מכוון ויורה';

  @override
  String get duelHintPad2Rt => 'החזק RT, LB או RB: הסטיק הימני מצייר סמלים';

  @override
  String get duelHintPad2Lt => 'החזק LT, LB או RB: הסטיק הימני מצייר סמלים';

  @override
  String get duelHintClassic =>
      'הסטיק השמאלי מטיס · B, RB או RT יורים לכיוון החרטום';

  @override
  String get duelHintKeys1 => 'החצים מכוונים ויורים · WASD מטיס';

  @override
  String get duelHintKeys2 =>
      'רווח יורה לכיוון החרטום · המקלדת הנומרית מציירת סמלים';

  @override
  String get arenaDuelBinding => 'עמדת דו-קרב';

  @override
  String get duelBindingRt => 'RT + סטיק';

  @override
  String get duelBindingLt => 'LT + סטיק';

  @override
  String get arenaDuelFrame => 'קדימה בשלט';

  @override
  String get duelFrameNose => 'החרטום';

  @override
  String get duelFrameUp => 'למעלה';

  @override
  String get arenaDuelAimFires => 'כיוון יורה';

  @override
  String get duelCutInFirst => 'תקריב בוס: פעם ראשונה';

  @override
  String get duelCutInAlways => 'תקריב בוס: תמיד';

  @override
  String get duelCutInNever => 'תקריב בוס: אף פעם';

  @override
  String get arenaDuelDrill => 'תרגול דו-קרב';

  @override
  String get duelDrillOff => 'ללא';

  @override
  String get duelDrillAim => 'כוון וירה';

  @override
  String get duelDrillAimHow => 'כוון את הסטיק הימני לבוס ופגע בו';

  @override
  String get duelDrillHold => 'החזק את החרטום';

  @override
  String get duelDrillHoldHow => 'החזק כפתור עמדה וטוס: החרטום נשאר במקום';

  @override
  String get duelDrillDraw => 'צייר קדימה';

  @override
  String get duelDrillDrawHow => 'בעמדה, צייר סמל לכיוון הבוס';

  @override
  String get duelDrillTurn => 'הסתובב';

  @override
  String get duelDrillTurnHow => 'הבוס מתחתיך: סובב את החרטום ופגע בו';

  @override
  String get duelDrillDone => 'הושלם';

  @override
  String get swapHint => 'בשתי אצבעות יורים עם ערכת הנשק השנייה';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: יריות חזקות יותר';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: הגוף תוקן';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount מגן, נטען מהר יותר';
  }

  @override
  String get pickupGenerator => 'גנרטור משופר: יותר אנרגיה לנשק';

  @override
  String pickupCredits(String amount) {
    return '+$amount קרדיטים ל-ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'שדרוגי נשק מעלים את רמתו: יותר נזק, ירי מהיר יותר';

  @override
  String get tutPickupHealth =>
      'תיקונים משקמים את הגוף; כשהוא שלם הם מעלים את ה-HP המרבי';

  @override
  String get tutPickupShield => 'המגן סופג פגיעות לפני הגוף ונטען מעצמו';

  @override
  String get tutPickupGenerator =>
      'הגנרטור מזין את הנשקים: יותר אנרגיה, יותר נשקים יורים';

  @override
  String get tutPickupCredits =>
      'בקרדיטים קונים נשקים ושדרוגים ב-ComCenter בין הסבבים';

  @override
  String get tutBoss => 'BOSS! החיים שלו הם הפס למעלה. תמשיך לזוז ולירות';

  @override
  String get tutLowHp => 'הגוף חלש! תיקון או ה-ComCenter יתקנו אותו';

  @override
  String get tutGenStarved =>
      'הנשקים רוצים יותר אנרגיה ממה שהגנרטור נותן: שדרג אותו';

  @override
  String get tutCanAfford => 'יש לך מספיק לשדרוג: קפוץ ל-ComCenter אחרי הסבב';

  @override
  String get tutFly => 'גרור כדי לטוס. הנשקים יורים כל עוד האצבע על המסך';

  @override
  String get introCollect => 'תפוס את הסמלים שהאויבים מפילים';

  @override
  String get introShop => 'בין הסבבים, בזבז קרדיטים ב-ComCenter';

  @override
  String get objBoss => 'מטרה: לשרוד את הגלים ולנצח את הבוס';

  @override
  String get objSurvive => 'מטרה: לשרוד את הגלים';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits קרדיטים · $kills הפלות';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'הנשק הטוב ביותר: $weapon';
  }

  @override
  String get deathBoss => 'יריות הבוס כואבות: מגן חזק יותר קונה לך זמן';

  @override
  String get deathShield => 'שדרג את המגן ב-ComCenter: הוא סופג לפני הגוף';

  @override
  String get deathGuns => 'נשקים חזקים מנקים גלים לפני שהם פוגעים בך';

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
      '[↑↓] שורה   [←→] בחירה   [ENTER] קנייה/שדרוג/החלפה   [DEL] מכירה   [ESC] המשך';

  @override
  String get swapHintMouse =>
      'החזק את לחצן העכבר הימני או Shift כדי לירות בכלי הנשק השניים';

  @override
  String get tutFlyMouse =>
      'הזז את העכבר כדי לטוס. החזק את הלחצן השמאלי כדי לירות';

  @override
  String get grimoireHintKeys =>
      'הקלד את הצורות במקלדת המספרים או על U I O / J K L / M , . החזק Shift ל-ARMS, Ctrl ל-WING, את שניהם ל-MEGA BLAST.';

  @override
  String get hintHopKeys => 'הקש מקש אחד במקלדת המספרים: אתה קופץ לכיוון הזה';

  @override
  String get hintLoopKeys => 'הקלד עיגול במקלדת המספרים: אתה טס מעל היריות';

  @override
  String get hintStreamKeys => 'לחץ E: שניים או שלושה זרמים. Q מוריד';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'לשחק שוב';

  @override
  String get hintWeapon => 'נשק';

  @override
  String get hintAction => 'פעולה';

  @override
  String get hintConfirm => 'אישור';

  @override
  String get hintHold => 'החזקה';

  @override
  String get hintArea => 'אזור';

  @override
  String get hintScroll => 'גלילה';

  @override
  String missingCredits(String amount) {
    return 'חסרים $amount קרדיטים';
  }

  @override
  String get newBadge => 'חדש';

  @override
  String get skinOwned => 'בבעלותך';

  @override
  String get skinActive => 'פעיל';

  @override
  String get modeEndless => 'אינסופי';

  @override
  String get changeSkin => 'החלפת סקין';

  @override
  String get hintApplyResume => 'השתמש והמשך';

  @override
  String get hintBack => 'חזרה';

  @override
  String get hintMode => 'מצב';

  @override
  String objSigilRow(String name, int count) {
    return 'השתמשו ב-$name $count פעמים ברצף';
  }

  @override
  String get newSigil => 'סמל חדש';

  @override
  String lessonStart(String name) {
    return 'אימון: $name';
  }

  @override
  String get lessonAgain => 'שיעור חוזר';

  @override
  String get lessonNext => 'הלאה';

  @override
  String sigilLocked(int mission) {
    return 'עוד לא נלמד: אחרי משימה $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · חינם';
  }

  @override
  String practiceDone(String name) {
    return '$name: בוצע!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'הסטיק השמאלי מטיס. להחזיק $trigger כדי לירות ברצף';
  }

  @override
  String get guideHopJax => 'Hop! הנפה קטנה, זה הכול.';

  @override
  String get guideHopMira => 'אין התחמקות זולה מזו.';

  @override
  String get guideCharge =>
      'סמלים עולים טעינה. עודף האנרגיה של הגנרטור ממלא אותה.';

  @override
  String get guideSidestepJax => 'Sidestep, קו לרוחב.';

  @override
  String get guideSidestepMira => 'חצי מסך בחצי שנייה.';

  @override
  String get guideDrawHop => 'תורך. הנפה של הסטיק הימני, לאן שבא לך.';

  @override
  String get guideDrawHopKeys => 'תורך. הקשה אחת במקלדת המספרים, לכל כיוון.';

  @override
  String get guideDrawAgain => 'לא בדיוק. לעקוב אחרי הקו ולנסות שוב.';

  @override
  String get guideRulesRow => 'ועכשיו ברצינות: שלוש פעמים ברצף.';

  @override
  String get guideRulesReset => 'פספוס, או סמל אחר באמצע, ומתחילים מאפס.';

  @override
  String get guideRulesMission =>
      'גם המשימה הבאה דורשת שלוש ברצף. בלי זה לא ממשיכים.';

  @override
  String get guideRulesFree => 'אלה הכללים. עד שזה מצליח, זה לא עולה טעינה.';

  @override
  String get guideRulesAgain => 'אותם כללים: כאן, ושוב במשימה הבאה.';

  @override
  String get guideGo => 'קדימה!';

  @override
  String guideHit(int count) {
    return 'יש כבר $count!';
  }

  @override
  String get guideSlip => 'פספוס. חוזרים לאפס.';

  @override
  String get guideOther => 'סמל אחר באמצע. חוזרים לאפס.';

  @override
  String get guideDoneJax => 'שלוש ברצף. עכשיו הוא שלך.';

  @override
  String get guideDoneMira => 'אותו דבר במשימה הבאה. נתראה בשטח.';

  @override
  String get newCampaign => 'קמפיין חדש';

  @override
  String get newCampaignConfirm => 'כל ההתקדמות תימחק. לחצו שוב';

  @override
  String objLayerRow(String name, int count) {
    return 'השתמשו בסמלי $name כלשהם $count פעמים ברצף';
  }

  @override
  String objPing(int count) {
    return 'זמנו מלווה, ואז PING $count פעמים ברצף';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: העלו להילוך שלישי $count פעמים';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: תנו ל-$count יריות לחלוף ממש לידכם';
  }

  @override
  String objChain(int count) {
    return 'FLOW: שרשרו $count סמלים שונים';
  }

  @override
  String get objFlowS => 'הגיעו ל-FLOW S';

  @override
  String get objMega => 'ירו MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'עברו מעל $count יריות ב-LOOP אחד';
  }

  @override
  String get newSkill => 'מיומנות חדשה';

  @override
  String get campaignTeaches =>
      'הקמפיין מלמד עכשיו את הסמלים אחד אחד. מה שכבר הוטס נחשב כנלמד.';

  @override
  String get guideDrawShape => 'תורך. לצייר את הצורה הזאת בסטיק הימני.';

  @override
  String get guideDrawShapeKeys =>
      'תורך. להקיש את הנקודות במקלדת המספרים, מקצה לקצה.';

  @override
  String guideDrawHeld(String button) {
    return 'תורך. להחזיק $button ולצייר.';
  }

  @override
  String guideArmsJax(String button) {
    return 'מחזיקים $button, ומציירים Arms.';
  }

  @override
  String get guideArmsMira => 'אותה צורה, אותו רעיון. רק שעכשיו זה תוקף.';

  @override
  String guideWingJax(String button) {
    return 'מחזיקים $button בשביל שכבת Wing.';
  }

  @override
  String get guideWingMira => 'יש מי שילווה אותך שם בחוץ. Wing מזמן מלווים.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. ללחוץ $button תוך כדי ירי.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E מעלה הילוך, Q מוריד.';

  @override
  String get guideOverstreamMira => 'שני זרמים, ואז שלושה. הגנרטור משלם עליהם.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. להחזיק $button.';
  }

  @override
  String get guideFocusMira =>
      'מאטים ורואים את נקודת הפגיעה. כמעט-פגיעות נותנות טעינה.';

  @override
  String get guideFlowJax => 'Flow. אף פעם לא אותו סמל פעמיים.';

  @override
  String get guideFlowMira =>
      'כל סמל חדש מעלה את הציון: יותר ניקוד, יותר טעינה.';

  @override
  String guideBreakMira(String button) {
    return 'התחרטת? $button קוטע את הסמל.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. להחזיק $button ולחכות.';
  }

  @override
  String get guideMegaMira =>
      'המגן והגנרטור נכנסים לקרן אחת. משחררים, והיא יורה.';

  @override
  String get guideThroughJax => 'טריק: Loop ישר מעל קיר של יריות.';

  @override
  String get guideThroughMira =>
      'כל ירייה מתחתיך נותנת טעינה. חמש מחזירות חצי Loop.';

  @override
  String get guideFirstSJax => 'טריק אחרון: הדרך הזולה ביותר ל-S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'הנפה. $arms והנפה. $wing והנפה. שלושה סיבובים כאלה.';
  }

  @override
  String get guideFinaleJax => 'זה הכול. ספר הסמלים שלך הושלם.';

  @override
  String get guideFinaleMira =>
      'הזירה ומסלול המכשולים פתוחים. זה הזמן להשוויץ.';

  @override
  String get guideDuelJax => 'בוס! הפעם זה דו-קרב.';

  @override
  String get guideDuelMira => 'החרטום מסתובב עכשיו. מכוונים אותו בסטיק הימני.';

  @override
  String get guideDuelMiraKeys =>
      'החרטום מסתובב עכשיו. מכוונים אותו במקשי החצים.';

  @override
  String guideDuelDraw(String button) {
    return 'כדי לצייר סמל, מחזיקים $button. קדימה זה לאן שמכוונים.';
  }

  @override
  String get guideDuelDrawKeys =>
      'סמלים מקישים כמו קודם. קדימה זה לאן שמכוונים.';

  @override
  String get guideRulesNext => 'המשימה הבאה תדרוש ממך את אותו הדבר.';

  @override
  String get guideRulesStar => 'במשימה הבאה זה כוכב, לא חובה.';

  @override
  String guideGoLayer(String button) {
    return 'קדימה! שלושה כלשהם עם $button, ברצף.';
  }

  @override
  String guideGoPing(String button) {
    return 'לזמן מלווה. ואז $button והנפה, שלוש פעמים ברצף.';
  }

  @override
  String get guideGoGear => 'עד הסוף, שלוש פעמים. ולשחרר בין לבין.';

  @override
  String get guideGoGearKeys => 'עד הילוך שלישי, שלוש פעמים. ולהוריד בין לבין.';

  @override
  String get guideGoGraze => 'להחזיק, ולתת לשלוש יריות לחלוף ממש לידך.';

  @override
  String get guideGoChain => 'שלושה שונים, אחד אחרי השני!';

  @override
  String get guideGoMega => 'אחד מספיק. אש!';

  @override
  String get guideGoThrough => 'הנה הקיר מגיע. Loop!';

  @override
  String get guideGoFirstS => 'תורך, עד הסוף, עד S!';

  @override
  String get guideAlone => 'אין שם מי שישמע. קודם צריך לזמן מלווה.';

  @override
  String get guideBroken => 'השרשרת נקטעה. מתחילים שוב.';

  @override
  String get guideDoneSystem => 'זהו זה. עכשיו זה שלך.';

  @override
  String get guideStrikeJax => 'Strike, מאחור קדימה!';

  @override
  String get guideStrikeMira => 'הסתערות, שלוש יריות כבדות, וחזרה.';

  @override
  String get guideRetreatJax => 'Retreat, מקדימה אחורה.';

  @override
  String get guideRetreatMira => 'נסיגה, והנשקים ממשיכים לדבר.';

  @override
  String get guideDashJax => 'Dash, מפינה לפינה.';

  @override
  String get guideDashMira => 'ישר דרך האש שלהם. באמצע שום דבר לא פוגע.';

  @override
  String get guideRollJax => 'Roll, רבע סיבוב.';

  @override
  String get guideRollMira => 'גלגול חבית. היריות עוברות דרכך.';

  @override
  String get guideShadowJax => 'Shadow, חצי עיגול מלמעלה.';

  @override
  String get guideShadowMira => 'הוא נועל אותך מתחת לאויב הקרוב וממשיך לירות.';

  @override
  String get guideEchoJax => 'Echo, חצי עיגול מלמטה.';

  @override
  String get guideEchoMira =>
      'ספינת צל משחזרת את שתי השניות האחרונות שלך. אש כפולה.';

  @override
  String get guideLoopJax => 'Loop! עיגול אחד שלם.';

  @override
  String get guideLoopMira => 'למעלה ומעבר. היריות שלהם חולפות מתחתיך.';

  @override
  String get guideSlalomJax => 'Slalom: לצייר Z.';

  @override
  String get guideSlalomMira => 'עיקול S לרוחב השדה, עם מניפה של אש.';

  @override
  String get guideCorkscrewJax => 'ועכשיו Corkscrew, שני עיגולים שלמים!';

  @override
  String get guideCorkscrewMira =>
      'סחרור קדימה, אש לכל עבר, ושום דבר לא נוגע בך.';

  @override
  String get guideSnapshotMira => 'ירייה כבדה אחת, בדיוק לכיוון ההנפה.';

  @override
  String get guideBroadsideMira =>
      'שני האגפים פותחים באש. מושלם נגד נחילים מהצד.';

  @override
  String get guideVolleyJax => 'Volley, מאחור קדימה.';

  @override
  String get guideVolleyMira => 'חמש קרניים טעונות קדימה. זה מה שממיס בוסים.';

  @override
  String get guideCaltropMira => 'מוקש שבולע יריות, ואז מתפוצץ.';

  @override
  String get guideFrenzyJax => 'Frenzy, רבע סיבוב.';

  @override
  String get guideFrenzyMira =>
      'ירי מהיר יותר לשלוש שניות. שווה לשמור לגל חדש.';

  @override
  String get guideStasisJax => 'Stasis! חצי עיגול מלמעלה.';

  @override
  String get guideStasisMira => 'הכול מאט לחצי מהירות. לנשום, לכוון, להתחמק.';

  @override
  String get guideHaloJax => 'Halo, חצי עיגול מלמטה.';

  @override
  String get guideHaloMira => 'שום דבר לא חודר, והמגן נטען פי ארבעה מהר.';

  @override
  String get guideRadialJax => 'Radial: עיגול אחד שלם.';

  @override
  String get guideRadialMira =>
      'שש עשרה יריות בטבעת. הקיפו אותך? לא להרבה זמן.';

  @override
  String get guideStormJax => 'ועכשיו הגדול באמת. Storm, שני עיגולים שלמים!';

  @override
  String get guideStormMira => 'כל הנשקים במלוא העוצמה, בחינם. איזה יופי!';

  @override
  String get guideWingmanJax => 'Wingman! קו לרוחב.';

  @override
  String get guideWingmanMira => 'מלווה כנף מצטרף בצד שאליו ציירת.';

  @override
  String get guideHunterMira => 'הוא טס קדימה ומוריד מטרות במקומך.';

  @override
  String get guideWardenMira => 'שומר הראש שלך. הוא בולע יריות שנועדו לך.';

  @override
  String get guidePingJax => 'Ping, רק הנפה.';

  @override
  String get guidePingMira => 'כל המלווים מרכזים אש לאן שהצבעת.';

  @override
  String get guideFormationMira => 'רחב כדי לכסות את השדה, חץ כדי לפרוץ.';

  @override
  String get guideWhirlJax => 'Whirl, עיגול שלם.';

  @override
  String get guideWhirlMira => 'המלווים מקיפים אותך ובולעים את האש.';

  @override
  String get guideSacrificeJax => 'ועכשיו Sacrifice, חצי עיגול מלמטה.';

  @override
  String get guideSacrificeMira => 'הם צוללים ומתפוצצים, והטעינה חוזרת אליך.';

  @override
  String get bossFight => 'קרב בוסים';

  @override
  String get bossFightWon => 'כל הבוסים הובסו';

  @override
  String get bossFightBuild => 'במשחק המלא בונים ספינות כאלה לבד.';

  @override
  String get demoEndTitle => 'סוף הדמו';

  @override
  String get demoFullGame =>
      'במשחק המלא יש את כל 20 המשימות, כל הסקינים, הזירה ומשחק שיתופי. ההתקדמות שלך נשמרת.';

  @override
  String get demoGetFull => 'להשגת המשחק המלא';

  @override
  String get demoLocked => 'המשחק המלא';
}

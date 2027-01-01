// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get ok => 'ตกลง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get connect => 'เชื่อมต่อ';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'เชื่อมต่อกับ $hostName ไม่ได้';
  }

  @override
  String get nearbyJoinFailedBody =>
      'มองเห็นโฮสต์แล้ว แต่ไม่สามารถสร้างการเชื่อมต่อได้\n\nการเล่นแบบใกล้กันต้องใช้ Wi-Fi แบบเพียร์ทูเพียร์ ซึ่ง iOS จะปิดไว้ขณะเปิดฮอตสปอตส่วนบุคคล ให้ปิดฮอตสปอตบนทั้งสองเครื่องแล้วลองอีกครั้ง หรือเชื่อมต่อทั้งสองเครื่องกับ Wi-Fi เดียวกัน';

  @override
  String get gameOverCampaign =>
      'ภารกิจล้มเหลว — อุปกรณ์และเครดิตยังอยู่ ลองใหม่จากศูนย์บัญชาการ';

  @override
  String get gameOverEndless =>
      'กำลังสร้างใหม่ที่เซกเตอร์ 1 — อุปกรณ์และเครดิตยังอยู่';

  @override
  String get waitingForHost => 'กำลังรอโฮสต์...';

  @override
  String get waitingForHostHint => 'เกมจะเริ่มเมื่อโฮสต์พร้อม';

  @override
  String get vesselLost => 'ยานถูกทำลาย';

  @override
  String scoreValue(String score) {
    return 'คะแนน: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'เครดิต: $credits';
  }

  @override
  String get creditsPrefix => 'เครดิต: ';

  @override
  String get leaderboard => 'กระดานผู้นำ';

  @override
  String get achievements => 'ความสำเร็จ';

  @override
  String get redeploy => 'ออกรบอีกครั้ง';

  @override
  String get resume => 'เล่นต่อ';

  @override
  String get pause => 'หยุดชั่วคราว';

  @override
  String get paused => 'หยุดชั่วคราว';

  @override
  String get skins => 'สกิน';

  @override
  String get skin => 'สกิน';

  @override
  String get soundOn => 'เสียง: เปิด';

  @override
  String get soundOff => 'เสียง: ปิด';

  @override
  String get musicOn => 'เพลง: เปิด';

  @override
  String get musicOff => 'เพลง: ปิด';

  @override
  String get statsOn => 'สถิติ: เปิด';

  @override
  String get statsOff => 'สถิติ: ปิด';

  @override
  String get mainMenu => 'เมนูหลัก';

  @override
  String get quitToDesktop => 'ออกสู่เดสก์ท็อป';

  @override
  String get selectSkin => 'เลือกสกิน';

  @override
  String get difficulty => 'ความยาก';

  @override
  String get language => 'ภาษา';

  @override
  String get languageAuto => 'อัตโนมัติ';

  @override
  String get difficultyEasy => 'ง่าย';

  @override
  String get difficultyNormal => 'ปกติ';

  @override
  String get difficultyHard => 'ยาก';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'แคมเปญ';

  @override
  String get quit => 'ออก';

  @override
  String get restorePurchases => 'กู้คืนการซื้อ';

  @override
  String get locked => 'ล็อกอยู่';

  @override
  String get mainMenuTooltip => 'เมนูหลัก';

  @override
  String nodeLevel(int level) {
    return 'เลเวล $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'เลเวล $level · บอส $ordinal';
  }

  @override
  String get nodeLockedHint => 'ล็อกอยู่ ผ่านภารกิจก่อนหน้าให้ได้ก่อน';

  @override
  String get flyAgain => 'บินอีกครั้ง';

  @override
  String get launch => 'ออกบิน';

  @override
  String zoneLabel(int zone) {
    return 'โซน $zone';
  }

  @override
  String get objectiveStar => 'ดาว';

  @override
  String get continueButton => 'ไปต่อ';

  @override
  String get replayNode => 'เล่นภารกิจซ้ำ';

  @override
  String get retry => 'ลองใหม่';

  @override
  String get nodeCleared => 'ภารกิจสำเร็จ';

  @override
  String get nodeFailed => 'ภารกิจล้มเหลว';

  @override
  String get weaponTierUnlocked => 'ปลดล็อกอาวุธระดับใหม่';

  @override
  String get onSaleInComCenter => 'วางขายแล้วที่ศูนย์บัญชาการ';

  @override
  String weaponGift(String weapon) {
    return '$weapon: ของขวัญ รออยู่ในโรงเก็บ';
  }

  @override
  String get requiredTasksHint =>
      'ภารกิจบังคับเป็นตัวตัดสินผล บินอีกครั้งได้เลย — สิ่งที่ได้มาจะยังอยู่กับคุณ';

  @override
  String get objClear => 'เคลียร์เซกเตอร์';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ยิงศัตรูตก $count ลำ',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'ไม่ให้ตัวยานเสียหาย';

  @override
  String objHull(int percent) {
    return 'จบด้วยตัวยานเกิน $percent%';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำจัด $count ลำด้วย $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำจัด $count ลำด้วยปืนข้าง',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'ออกบินโดยติด $weapon ไว้ด้านหน้า';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'ออกบินโดยติด $weapon ไว้ด้านข้าง';
  }

  @override
  String get objBuySideGun => 'ซื้อปืนข้างที่ศูนย์บัญชาการ';

  @override
  String objUpgradeGenerator(int level) {
    return 'อัปเกรดเครื่องกำเนิดไฟฟ้าเป็นเลเวล $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'อัปเกรดปืนหน้าเป็นเลเวล $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'อัปเกรดปืนข้างเป็นเลเวล $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เก็บไอเทม $count ชิ้น',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทำลายฝูงบินทั้งฝูง $count ฝูง',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'ห้ามชนอุกกาบาต';

  @override
  String objUnderTime(int seconds) {
    return 'จบภายใน $seconds วินาที';
  }

  @override
  String get objStripBoss => 'ทำลายทุกชิ้นส่วนของบอสก่อนแกนกลาง';

  @override
  String get joinCoopTitle => 'เข้าร่วมโคออป';

  @override
  String get cannotSearchNetwork => 'ค้นหาในเครือข่ายนี้ไม่ได้';

  @override
  String get joinHintNearby =>
      'ใช้ Wi-Fi เดียวกันได้กับทุกอุปกรณ์ iPhone, iPad และ Mac ยังหากันเจอในระยะใกล้ได้โดยไม่ต้องใช้ Wi-Fi — เมื่อปิดฮอตสปอตส่วนบุคคลทั้งสองเครื่อง';

  @override
  String get joinHintWifi =>
      'ผู้เล่นทั้งสองต้องอยู่ใน Wi-Fi เดียวกัน — ใช้ฮอตสปอตส่วนบุคคลก็ได้';

  @override
  String noHostsYet(String hint) {
    return 'ยังไม่พบโฮสต์ $hint';
  }

  @override
  String get lookingForHosts =>
      'กำลังค้นหาโฮสต์ใน Wi-Fi นี้และบริเวณใกล้เคียง…';

  @override
  String get hostNearby => 'ใกล้เคียง · บลูทูธ / Wi-Fi เพียร์ทูเพียร์';

  @override
  String hostSameWifi(String address) {
    return '$address · Wi-Fi เดียวกัน';
  }

  @override
  String get enterIpManually => 'ป้อน IP เอง';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'โล่';

  @override
  String get hudPower => 'พลัง';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — มีโล่';
  }

  @override
  String get bossPartTurret => 'ป้อมปืน';

  @override
  String get bossPartShieldPod => 'โมดูลโล่';

  @override
  String get bossPartThruster => 'เครื่องขับดัน';

  @override
  String get bossPartCannon => 'ปืนใหญ่';

  @override
  String sectorUnknownSpace(int level) {
    return 'เซกเตอร์ $level — ห้วงอวกาศลึกลับ';
  }

  @override
  String get player2Joined => 'ผู้เล่น 2 เข้าร่วมแล้ว!';

  @override
  String get player2Disconnected => 'ผู้เล่น 2 ขาดการเชื่อมต่อ';

  @override
  String get hostDisconnected => 'โฮสต์ขาดการเชื่อมต่อ';

  @override
  String maxLevelSold(String amount) {
    return 'เลเวลสูงสุด! ขายได้ \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'ปลดล็อกอาวุธระดับ $tier';
  }

  @override
  String get cheatsEnabled => 'เปิดสูตรโกงแล้ว';

  @override
  String get cheatsDisabled => 'ปิดสูตรโกงแล้ว';

  @override
  String get cheatsMaxed => 'สูตรโกง: เครดิตเต็ม ปลดล็อกอาวุธทั้งหมด';

  @override
  String get cheats => 'สูตรโกง';

  @override
  String get maxCredits => 'เครดิตเต็ม';

  @override
  String get sectionStats => 'ค่าสถานะ';

  @override
  String get sectionLoadout => 'อาวุธที่ติดตั้ง';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'สูงสุด';

  @override
  String get upgradeShort => 'อัป';

  @override
  String get sell => 'ขาย';

  @override
  String get buy => 'ซื้อ';

  @override
  String get commandCenter => 'ศูนย์บัญชาการ';

  @override
  String get pilot => 'นักบิน';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'คะแนน';

  @override
  String get nextWeapon => 'อาวุธถัดไป';

  @override
  String pointsValue(String points) {
    return '$points แต้ม';
  }

  @override
  String get slotFront => 'หน้า';

  @override
  String get slotLeft => 'ซ้าย';

  @override
  String get slotRight => 'ขวา';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'โล่';

  @override
  String get power => 'พลัง';

  @override
  String get launchMission => 'เริ่มภารกิจ';

  @override
  String get startMission => 'เริ่มภารกิจ';

  @override
  String get continueMission => 'ทำภารกิจต่อ';

  @override
  String get padControlsHint =>
      '[↑↓] แถว   [←→] เลือก   [A] ซื้อ/อัปเกรด/สลับ   [X/Y] ขาย   [OPTIONS] ไปต่อ';

  @override
  String get host => 'เป็นโฮสต์';

  @override
  String hostingAs(String name) {
    return 'โฮสต์ในชื่อ $name';
  }

  @override
  String get join => 'เข้าร่วม';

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
  String get overload => 'โอเวอร์โหลด';

  @override
  String weaponOff(String weapon) {
    return '$weapon ปิด — เครื่องกำเนิดไฟฟ้าอ่อนเกินไป';
  }

  @override
  String unlocksAt(String points) {
    return 'ปลดล็อกที่ $points คะแนน';
  }

  @override
  String joinConnecting(String target) {
    return 'กำลังเชื่อมต่อกับ $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'โฮสต์ไม่ตอบกลับ: $reason\n\nผู้เล่นทั้งสองต้องอยู่ใน Wi-Fi เดียวกัน (ฮอตสปอตส่วนบุคคลก็ใช้ได้) และโฮสต์ต้องกด HOST แล้ว ตรวจสอบที่อยู่แล้วลองอีกครั้ง';
  }

  @override
  String get lanJoinNoAnswer => 'ไม่มีการตอบกลับ';

  @override
  String objBossUnder(int seconds) {
    return 'ทำลายแกนบอสภายใน $seconds วินาทีหลังมันมาถึง';
  }

  @override
  String get sectionHangar => 'โรงเก็บ';

  @override
  String get sectionVault => 'คลัง';

  @override
  String get rackSide => 'ข้าง';

  @override
  String get rackHull => 'ตัวเรือ';

  @override
  String get rarityCommon => 'ธรรมดา';

  @override
  String get rarityRare => 'หายาก';

  @override
  String get rarityMythic => 'ตำนาน';

  @override
  String get curse => 'คำสาป';

  @override
  String get modFit => 'ติดตั้ง';

  @override
  String get modUnfit => 'ถอด';

  @override
  String get modForge => 'โรงตีเหล็ก';

  @override
  String get forgeHint => 'เลือก 3 ชิ้นระดับเดียวกันเพื่อตี 1 ชิ้นระดับถัดไป';

  @override
  String get vaultEmpty =>
      'ยังไม่มีมอด เคลียร์โหนดให้ได้ดาวครบ ปราบบอสให้เร็ว หรือยิงบอสในโหมดไม่รู้จบ';

  @override
  String modNeeds(String families) {
    return 'ใช้กับ $families';
  }

  @override
  String get modRackFull => 'แร็คเต็ม';

  @override
  String get modAlreadyFitted => 'ติดตั้งแล้ว';

  @override
  String get modWrongRack => 'ใส่แร็คนี้ไม่ได้';

  @override
  String modsSpilled(int n) {
    return '$n มอดกลับเข้าคลัง';
  }

  @override
  String get hullLocked => 'ล็อกอยู่';

  @override
  String hullUnlockBoss(int n) {
    return 'ปราบบอสแคมเปญ $n';
  }

  @override
  String get hullUnlockFinish => 'จบแคมเปญหรือถึงเซกเตอร์ 30';

  @override
  String get statAgility => 'คล่อง';

  @override
  String get statHitbox => 'เป้า';

  @override
  String get perkNone => 'เรือมาตรฐาน';

  @override
  String get perkAfterimage => 'อยู่นิ่ง: กระสุน ×1.5';

  @override
  String get perkBulwark => 'ความเสียหายที่ทะลุโล่ลดครึ่ง';

  @override
  String get perkOverclock => 'ยิงอาวุธได้ถึง 130 % ของความจุ แต่ช้าลง';

  @override
  String get perkBattery => 'มีโดรนฟรีบินตาม';

  @override
  String get rewardTitle => 'รางวัล';

  @override
  String newHull(String name) {
    return 'ตัวเรือใหม่: $name';
  }

  @override
  String get socketEmpty => 'ว่าง';

  @override
  String fxStreams(int n) {
    return '$n สายขนาน';
  }

  @override
  String fxFan(int n) {
    return 'พัด $n นัด';
  }

  @override
  String fxSalvo(int n) {
    return 'ชุด $n นัด';
  }

  @override
  String fxFireRate(String x) {
    return 'อัตรายิง ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'ความเสียหาย ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'ความเร็วกระสุน ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'ขนาดกระสุน ×$x';
  }

  @override
  String fxPower(String x) {
    return 'ใช้พลังงาน ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'นำวิถี +$n';
  }

  @override
  String fxPierce(int n) {
    return 'ทะลุ $n เป้า';
  }

  @override
  String get fxPierceAll => 'ทะลุทุกอย่าง';

  @override
  String fxCrit(int pct, String x) {
    return 'โอกาส $pct % ทำความเสียหาย ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'คริติคอล ×$x ใส่บอส';
  }

  @override
  String fxFork(int n) {
    return 'การฆ่ากระจาย $n นัด';
  }

  @override
  String get fxChain => 'นัดที่กระจายกระจายต่อ';

  @override
  String get fxSplit => 'แยกเป็นสองเมื่อโดน';

  @override
  String get fxFrost => 'โดนแล้วศัตรูช้าลง';

  @override
  String get fxCrossfire => 'ปืนข้างเล็งเข้ากลาง';

  @override
  String get fxRearguard => 'ปืนข้างยิงไปด้านหลังด้วย';

  @override
  String get fxOrbit => 'กระสุนส่ายไปมา';

  @override
  String fxBounce(int n) {
    return 'เด้งกำแพง $n ครั้ง';
  }

  @override
  String get fxBounceTop => '…และขอบบน';

  @override
  String get fxOverdrive => 'ยิงได้แม้พลังงานติดลบ';

  @override
  String get fxReactor => 'อาวุธเกินความจุยังยิงได้ช้าๆ';

  @override
  String fxGenPower(String x) {
    return 'ชาร์จเครื่องกำเนิด ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'ความจุเครื่องกำเนิด ×$x';
  }

  @override
  String get fxSurge => 'เครื่องกำเนิดเต็ม: กระสุน ×2';

  @override
  String fxSiphon(int pct) {
    return 'การฆ่าเติมพลังงาน $pct %';
  }

  @override
  String fxHp(String x) {
    return 'ตัวเรือ ×$x';
  }

  @override
  String fxShield(String x) {
    return 'โล่ ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'ฟื้นโล่ ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'การฆ่าฟื้น $n HP';
  }

  @override
  String get fxMagnet => 'ดูดไอเทม';

  @override
  String get fxMagnetAll => 'ดูดไอเทมทั้งหมด';

  @override
  String fxReflect(int pct) {
    return '$pct % ของกระสุนเด้งกลับจากโล่';
  }

  @override
  String get fxReflectGuided => 'กระสุนสะท้อนนำวิถี';

  @override
  String fxGhost(String sec) {
    return 'อมตะ $sec วินาทีหลังตัวเรือโดน';
  }

  @override
  String get fxNova => 'โล่แตก: ระเบิดทั้งจอ';

  @override
  String fxAgility(String x) {
    return 'ความคล่อง ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'พื้นที่โดน ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'เครดิต ×$x';
  }

  @override
  String fxScore(String x) {
    return 'คะแนน ×$x';
  }

  @override
  String get fxSatellite => 'มีโดรนรบบินตาม';

  @override
  String get fxTimewarp => 'ตัวเรือโดนแล้วเวลาช้าลง';

  @override
  String get fxGambler => 'ทุกนัดเป็นอาวุธสุ่ม';

  @override
  String get vaultAll => 'ทั้งหมด';

  @override
  String get sigilMissUnknown => 'รูปทรงที่ไม่รู้จัก';

  @override
  String get sigilMissTooSlow => 'ช้าเกินไป';

  @override
  String get sigilMissSkippedDot => 'ข้ามจุด';

  @override
  String get sigilMissLeftRimEarly => 'ปล่อยเร็วเกินไป';

  @override
  String get sigilMissWrongDirection => 'วาดกลับด้าน';

  @override
  String get sigilMissWrongLayer => 'ปุ่มไหล่ผิด';

  @override
  String get sigilDry => 'พลังงานไม่พอ';

  @override
  String get sigilBusy => 'ท่าก่อนหน้ายังทำงานอยู่';

  @override
  String get arena => 'สนามฝึก';

  @override
  String get arenaBossParts => 'ชิ้นส่วนบอส';

  @override
  String get arenaBareCore => 'แกนเปล่า';

  @override
  String get arenaCompanions => 'เพื่อนร่วมบิน';

  @override
  String get arenaCharge => 'พลังงาน';

  @override
  String get arenaChargeNormal => 'ปกติ';

  @override
  String get arenaSpeed => 'ความเร็วโลก';

  @override
  String get arenaDrill => 'ฝึกท่า';

  @override
  String get arenaFreePlay => 'เล่นอิสระ';

  @override
  String get arenaFight => 'สู้';

  @override
  String get arenaNewBoss => 'บอสใหม่';

  @override
  String get arenaLeave => 'ออกจากสนามฝึก';

  @override
  String get arenaHint => 'บอสจะกลับมาทันทีที่ล้ม ที่นี่ไม่มีการบันทึกใด ๆ';

  @override
  String get arenaColCast => 'สำเร็จ';

  @override
  String get arenaColMiss => 'พลาด';

  @override
  String get arenaColAvg => 'เฉลี่ย';

  @override
  String get arenaColBest => 'ดีสุด';

  @override
  String get arenaColTime => 'เร็วสุด';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'บอส $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'จอย: ซิกิล';

  @override
  String get padSchemeClassic => 'จอย: คลาสสิก';

  @override
  String get padSouthpawOn => 'ถนัดซ้าย: เปิด';

  @override
  String get padSouthpawOff => 'ถนัดซ้าย: ปิด';

  @override
  String get sigilDescHop => 'กระโดดเร็วไปทางที่สะบัดสติ๊ก';

  @override
  String get sigilDescSidestep => 'ก้าวข้างไกลข้ามสนาม';

  @override
  String get sigilDescStrike => 'พุ่งไปหน้าพร้อมกระสุนหนักสามนัด แล้วถอยกลับ';

  @override
  String get sigilDescRetreat => 'ถอยหลังขณะยิงคุ้มกันไปข้างหน้า';

  @override
  String get sigilDescDash => 'พุ่งเฉียงฝ่าห่ากระสุน อมตะช่วงกลาง';

  @override
  String get sigilDescRoll => 'บาร์เรลโรลไปด้านข้าง อมตะ';

  @override
  String get sigilDescShadow => 'เกาะใต้ศัตรูที่ใกล้ที่สุดแล้วยิงต่อ';

  @override
  String get sigilDescEcho =>
      'เงาเล่นซ้ำสองวินาทีล่าสุดของคุณด้วยความเสียหายครึ่งเดียว';

  @override
  String get sigilDescLoop => 'ตีลังกาข้ามด้านบน: กระสุนผ่านใต้ตัวคุณ';

  @override
  String get sigilDescSlalom => 'โค้งรูปตัว S ข้ามสนามพร้อมยิงเป็นพัด';

  @override
  String get sigilDescCorkscrew => 'หมุนเกลียวไปข้างหน้า ยิงรอบทิศ อมตะ';

  @override
  String get sigilDescSnapshot => 'กระสุนหนักหนึ่งนัดไปทางที่สะบัดสติ๊ก';

  @override
  String get sigilDescBroadside => 'ยิงชุดจากทั้งสองข้าง';

  @override
  String get sigilDescVolley => 'ลำแสงชาร์จห้าลำไปข้างหน้า';

  @override
  String get sigilDescCaltrop => 'วางทุ่นระเบิดที่ดูดกระสุนแล้วระเบิด';

  @override
  String get sigilDescFrenzy => 'ปืนยิงเร็วขึ้นสองสามวินาที';

  @override
  String get sigilDescStasis => 'ศัตรูและกระสุนของมันช้าลงครึ่งหนึ่ง';

  @override
  String get sigilDescHalo => 'ฟื้นโล่เร็วขึ้นสี่เท่าและไม่มีอะไรทะลุผ่าน';

  @override
  String get sigilDescRadial => 'วงแหวนกระสุนสิบหกนัด';

  @override
  String get sigilDescStorm => 'ทุกปืนยิงเต็มกำลังฟรี';

  @override
  String get sigilDescPing => 'เพื่อนร่วมบินระดมยิงไปทางที่สะบัดสติ๊ก';

  @override
  String get sigilDescWingman => 'เรียกวิงแมนไปยังด้านที่คุณวาด';

  @override
  String get sigilDescHunter => 'เรียกนักล่าที่บินนำหน้าและเลือกเป้า';

  @override
  String get sigilDescWarden => 'เรียกผู้พิทักษ์ที่รับกระสุนแทนคุณ';

  @override
  String get sigilDescFormation => 'เพื่อนร่วมบินสลับระหว่างแถวกว้างและรูปลิ่ม';

  @override
  String get sigilDescWhirl => 'เพื่อนร่วมบินบินวนรอบตัวคุณและบังกระสุน';

  @override
  String get sigilDescSacrifice => 'เพื่อนร่วมบินพุ่งชนแล้วระเบิด คืนพลังงาน';

  @override
  String get grimoire => 'ตำราเวท';

  @override
  String get grimoireHint =>
      'วาดด้วยสติ๊กขวา กด LB ค้างไว้สำหรับ ARMS, RB สำหรับ WING, กดทั้งคู่สำหรับ MEGA BLAST';

  @override
  String sigilCost(int cost) {
    return 'ราคา $cost';
  }

  @override
  String get sigilUntouchable => 'อมตะ';

  @override
  String get lessonWatch => 'ดู';

  @override
  String get lessonTrace => 'ลากตาม';

  @override
  String get lessonSlow => 'ช้า ๆ';

  @override
  String get lessonLive => 'ความเร็วจริง';

  @override
  String get lessonStreak => 'ห้าครั้งติด';

  @override
  String get lessonLearned => 'เรียนรู้แล้ว';

  @override
  String lessonTempo(int pct) {
    return 'จังหวะ $pct %';
  }

  @override
  String get hintHop => 'ปัดสติกขวา';

  @override
  String get hintLoop => 'วาดวงกลม: บินข้ามกระสุน';

  @override
  String get hintStream => 'กด LT: ยิงสองหรือสามสาย';

  @override
  String get arenaKata => 'คาตะ';

  @override
  String get arenaKataOff => 'ไม่มี';

  @override
  String kataNext(String sigil, String secs) {
    return 'ถัดไป $sigil ใน $secs วิ';
  }

  @override
  String get arenaGauntlet => 'ด่านต่อเนื่อง';

  @override
  String get arenaOn => 'เปิด';

  @override
  String get arenaOff => 'ปิด';

  @override
  String gauntletRating(int rating, int best) {
    return 'คะแนน $rating · ดีสุด $best';
  }

  @override
  String get duelWarning => 'คำเตือน';

  @override
  String get duelHintPad1 => 'อนาล็อกขวาเล็งและยิง';

  @override
  String get duelHintPad2Rt => 'กด RT, LB หรือ RB ค้างไว้: อนาล็อกขวาวาดซิจิล';

  @override
  String get duelHintPad2Lt => 'กด LT, LB หรือ RB ค้างไว้: อนาล็อกขวาวาดซิจิล';

  @override
  String get duelHintClassic => 'อนาล็อกซ้ายบิน · B, RB หรือ RT ยิงไปทางหัวยาน';

  @override
  String get duelHintKeys1 => 'ลูกศรเล็งและยิง · WASD บิน';

  @override
  String get duelHintKeys2 => 'Space ยิงไปทางหัวยาน · แป้นตัวเลขวาดซิจิล';

  @override
  String get arenaDuelBinding => 'ท่าดวล';

  @override
  String get duelBindingRt => 'RT + อนาล็อก';

  @override
  String get duelBindingLt => 'LT + อนาล็อก';

  @override
  String get arenaDuelFrame => 'ด้านหน้าบนจอย';

  @override
  String get duelFrameNose => 'หัวยาน';

  @override
  String get duelFrameUp => 'ด้านบน';

  @override
  String get arenaDuelAimFires => 'เล็งแล้วยิง';

  @override
  String get duelCutInFirst => 'โคลสอัพบอส: ครั้งแรก';

  @override
  String get duelCutInAlways => 'โคลสอัพบอส: ทุกครั้ง';

  @override
  String get duelCutInNever => 'โคลสอัพบอส: ไม่แสดง';

  @override
  String get arenaDuelDrill => 'ฝึกดวล';

  @override
  String get duelDrillOff => 'ไม่มี';

  @override
  String get duelDrillAim => 'เล็งและยิง';

  @override
  String get duelDrillAimHow => 'หันอนาล็อกขวาไปที่บอสแล้วยิงให้โดน';

  @override
  String get duelDrillHold => 'ล็อกหัวยาน';

  @override
  String get duelDrillHoldHow => 'กดปุ่มท่าค้างไว้แล้วบิน: หัวยานจะไม่หมุน';

  @override
  String get duelDrillDraw => 'วาดไปข้างหน้า';

  @override
  String get duelDrillDrawHow => 'ในท่าดวล ให้วาดซิจิลไปทางบอส';

  @override
  String get duelDrillTurn => 'หันกลับ';

  @override
  String get duelDrillTurnHow => 'บอสอยู่ใต้คุณ: หมุนหัวยานแล้วยิงให้โดน';

  @override
  String get duelDrillDone => 'สำเร็จ';

  @override
  String get swapHint => 'แตะค้างสองนิ้วเพื่อยิงด้วยอาวุธชุดที่สอง';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: ยิงแรงขึ้น';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: ซ่อมตัวยานแล้ว';
  }

  @override
  String pickupShield(int amount) {
    return 'โล่ +$amount ชาร์จเร็วขึ้น';
  }

  @override
  String get pickupGenerator => 'เครื่องปั่นไฟแรงขึ้น: อาวุธได้พลังงานมากขึ้น';

  @override
  String pickupCredits(String amount) {
    return '+$amount เครดิตไว้ใช้ใน ComCenter';
  }

  @override
  String get tutPickupWeapon => 'ไอเทมอาวุธเพิ่มเลเวลปืน: แรงขึ้น ยิงเร็วขึ้น';

  @override
  String get tutPickupHealth =>
      'ไอเทมซ่อมฟื้นตัวยาน ถ้าเลือดเต็มจะเพิ่ม HP สูงสุด';

  @override
  String get tutPickupShield => 'โล่รับกระสุนก่อนตัวยานและฟื้นฟูเอง';

  @override
  String get tutPickupGenerator =>
      'เครื่องปั่นไฟจ่ายพลังให้ปืน: พลังมากขึ้น ยิงได้หลายกระบอกขึ้น';

  @override
  String get tutPickupCredits =>
      'ใช้เครดิตซื้อปืนและอัปเกรดที่ ComCenter ระหว่างรอบ';

  @override
  String get tutBoss => 'บอส! แถบด้านบนคือพลังชีวิตของมัน ขยับและยิงต่อไป';

  @override
  String get tutLowHp => 'ตัวยานใกล้พัง! ซ่อมด้วยไอเทมหรือที่ ComCenter';

  @override
  String get tutGenStarved =>
      'ปืนต้องการพลังมากกว่าที่เครื่องปั่นไฟให้: อัปเกรดเลย';

  @override
  String get tutCanAfford => 'เงินพออัปเกรดแล้ว: ไป ComCenter หลังจบรอบนี้';

  @override
  String get tutFly => 'ลากนิ้วเพื่อบิน ปืนยิงตลอดที่นิ้วแตะจอ';

  @override
  String get introCollect => 'เก็บไอคอนที่ศัตรูทิ้งไว้';

  @override
  String get introShop => 'ระหว่างรอบ ใช้เครดิตที่ ComCenter';

  @override
  String get objBoss => 'เป้าหมาย: รอดจากคลื่นศัตรูและชนะบอส';

  @override
  String get objSurvive => 'เป้าหมาย: รอดจากคลื่นศัตรู';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits เครดิต · ยิงตก $kills';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'อาวุธยอดเยี่ยม: $weapon';
  }

  @override
  String get deathBoss => 'กระสุนบอสแรงมาก: โล่ที่แข็งขึ้นช่วยซื้อเวลา';

  @override
  String get deathShield => 'อัปเกรดโล่ที่ ComCenter: รับกระสุนก่อนตัวยาน';

  @override
  String get deathGuns => 'ปืนที่แรงขึ้นกวาดคลื่นศัตรูก่อนมันจะทำร้ายคุณ';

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
      '[↑↓] แถว   [←→] เลือก   [ENTER] ซื้อ/อัปเกรด/สลับ   [DEL] ขาย   [ESC] ไปต่อ';

  @override
  String get swapHintMouse =>
      'กดปุ่มเมาส์ขวาหรือ Shift ค้างไว้เพื่อยิงด้วยอาวุธชุดที่สอง';

  @override
  String get tutFlyMouse => 'ขยับเมาส์เพื่อบิน กดปุ่มซ้ายค้างไว้เพื่อยิง';

  @override
  String get grimoireHintKeys =>
      'พิมพ์รูปบนแป้นตัวเลขหรือบน U I O / J K L / M , . กด Shift ค้างสำหรับ ARMS, Ctrl สำหรับ WING, ทั้งสองสำหรับ MEGA BLAST';

  @override
  String get hintHopKeys => 'แตะแป้นตัวเลขหนึ่งปุ่ม: กระโดดไปทางนั้น';

  @override
  String get hintLoopKeys => 'พิมพ์วงกลมบนแป้นตัวเลข: บินข้ามกระสุน';

  @override
  String get hintStreamKeys => 'กด E: สองหรือสามสาย Q ลดลง';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'เล่นอีกครั้ง';

  @override
  String get hintWeapon => 'อาวุธ';

  @override
  String get hintAction => 'การกระทำ';

  @override
  String get hintConfirm => 'ยืนยัน';

  @override
  String get hintHold => 'กดค้าง';

  @override
  String get hintArea => 'ส่วน';

  @override
  String get hintScroll => 'เลื่อน';

  @override
  String missingCredits(String amount) {
    return 'ขาดอีก $amount เครดิต';
  }

  @override
  String get newBadge => 'ใหม่';

  @override
  String get skinOwned => 'เป็นเจ้าของแล้ว';

  @override
  String get skinActive => 'ใช้งานอยู่';

  @override
  String get modeEndless => 'ไม่สิ้นสุด';

  @override
  String get changeSkin => 'เปลี่ยนสกิน';

  @override
  String get hintApplyResume => 'ใช้แล้วบินต่อ';

  @override
  String get hintBack => 'กลับ';

  @override
  String get hintMode => 'โหมด';

  @override
  String objSigilRow(String name, int count) {
    return 'ใช้ $name ติดกัน $count ครั้ง';
  }

  @override
  String get newSigil => 'ซิจิลใหม่';

  @override
  String lessonStart(String name) {
    return 'ฝึก: $name';
  }

  @override
  String get lessonAgain => 'ฝึกอีกครั้ง';

  @override
  String get lessonNext => 'ต่อไป';

  @override
  String sigilLocked(int mission) {
    return 'ยังไม่ได้เรียน: หลังภารกิจ $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · ฟรี';
  }

  @override
  String practiceDone(String name) {
    return '$name: สำเร็จ!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'สติกซ้ายใช้บิน กด $trigger ค้างไว้เพื่อยิงต่อเนื่อง';
  }

  @override
  String get guideHopJax => 'Hop! ปัดทีเดียว แค่นั้น';

  @override
  String get guideHopMira => 'ท่าหลบที่ถูกที่สุดแล้ว';

  @override
  String get guideCharge =>
      'ซิจิลใช้พลังงาน ไฟส่วนเกินจากเครื่องปั่นไฟจะเติมคืนให้';

  @override
  String get guideSidestepJax => 'Sidestep ลากเส้นขวาง';

  @override
  String get guideSidestepMira => 'ข้ามครึ่งจอในครึ่งวินาที';

  @override
  String get guideDrawHop => 'ตาคุณแล้ว ปัดสติกขวา ทางไหนก็ได้';

  @override
  String get guideDrawHopKeys => 'ตาคุณแล้ว แตะแป้นตัวเลขหนึ่งปุ่ม ทิศไหนก็ได้';

  @override
  String get guideDrawAgain => 'ยังไม่ใช่ ลากตามเส้นแล้วลองอีกที';

  @override
  String get guideRulesRow => 'คราวนี้ของจริง: สามครั้งติดกัน';

  @override
  String get guideRulesReset => 'ถ้าพลาด หรือวาดซิจิลอื่นคั่น ต้องเริ่มนับใหม่';

  @override
  String get guideRulesMission =>
      'ภารกิจหน้าก็ต้องสามครั้งติดเหมือนกัน ไม่ครบก็ไม่ได้ไปต่อ';

  @override
  String get guideRulesFree => 'กติกามีเท่านี้ จนกว่าจะทำได้ ไม่เสียพลังงานเลย';

  @override
  String get guideRulesAgain => 'กติกาเดิม: ทำที่นี่ แล้วทำอีกทีในภารกิจหน้า';

  @override
  String get guideGo => 'ลุย!';

  @override
  String guideHit(int count) {
    return 'ครั้งที่ $count!';
  }

  @override
  String get guideSlip => 'พลาดแล้ว กลับไปเริ่มจากศูนย์';

  @override
  String get guideOther => 'มีซิจิลอื่นมาคั่น กลับไปเริ่มจากศูนย์';

  @override
  String get guideDoneJax => 'สามครั้งติด! ท่านี้เป็นของคุณแล้ว';

  @override
  String get guideDoneMira => 'ภารกิจหน้าก็ทำแบบเดิม แล้วเจอกันในสนามรบ';

  @override
  String get newCampaign => 'แคมเปญใหม่';

  @override
  String get newCampaignConfirm =>
      'ความคืบหน้าทั้งหมดจะหายไป กดอีกครั้งเพื่อยืนยัน';

  @override
  String objLayerRow(String name, int count) {
    return 'ใช้ซิจิล $name ใดก็ได้ติดกัน $count ครั้ง';
  }

  @override
  String objPing(int count) {
    return 'เรียกเพื่อนร่วมบิน แล้วใช้ PING ติดกัน $count ครั้ง';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: เข้าเกียร์สาม $count ครั้ง';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: ให้กระสุนเฉียดคุณ $count นัด';
  }

  @override
  String objChain(int count) {
    return 'FLOW: ต่อซิจิลที่ต่างกัน $count แบบ';
  }

  @override
  String get objFlowS => 'ไปให้ถึง FLOW S';

  @override
  String get objMega => 'ยิง MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'LOOP ข้ามกระสุน $count นัดในครั้งเดียว';
  }

  @override
  String get newSkill => 'ทักษะใหม่';

  @override
  String get campaignTeaches =>
      'ตอนนี้แคมเปญจะสอนซิจิลทีละแบบ ส่วนที่คุณบินผ่านมาแล้วถือว่าเรียนรู้แล้ว';

  @override
  String get guideDrawShape => 'ตาคุณแล้ว วาดรูปนี้ด้วยสติกขวา';

  @override
  String get guideDrawShapeKeys =>
      'ตาคุณแล้ว แตะจุดบนแป้นตัวเลข ไล่จากปลายหนึ่งไปอีกปลาย';

  @override
  String guideDrawHeld(String button) {
    return 'ตาคุณแล้ว กด $button ค้างไว้แล้ววาดเลย';
  }

  @override
  String guideArmsJax(String button) {
    return 'กด $button ค้างไว้ แล้วคุณจะวาด Arms';
  }

  @override
  String get guideArmsMira => 'รูปเดิม แนวคิดเดิม แต่คราวนี้ใช้โจมตี';

  @override
  String guideWingJax(String button) {
    return 'กด $button ค้างไว้เพื่อเข้าชั้น Wing';
  }

  @override
  String get guideWingMira => 'คุณไม่ได้สู้ลำพัง Wing เรียกเพื่อนร่วมบินมาช่วย';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream บีบ $button ไปด้วยตอนยิง';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream กด E ขึ้นเกียร์ กด Q ลงเกียร์';

  @override
  String get guideOverstreamMira =>
      'กระสุนสองสาย แล้วก็สามสาย เครื่องปั่นไฟเป็นตัวจ่ายพลัง';

  @override
  String guideFocusJax(String button) {
    return 'Focus กด $button ค้างไว้';
  }

  @override
  String get guideFocusMira =>
      'คุณจะช้าลงและเห็นฮิตบ็อกซ์ กระสุนที่เฉียดไปจะเติมพลังงาน';

  @override
  String get guideFlowJax => 'Flow ห้ามใช้ซิจิลซ้ำ';

  @override
  String get guideFlowMira =>
      'ซิจิลใหม่ทุกอันช่วยดันเกรด: คะแนนเพิ่ม พลังงานเพิ่ม';

  @override
  String guideBreakMira(String button) {
    return 'เปลี่ยนใจเหรอ? กด $button เพื่อตัดซิจิลกลางคัน';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast กด $button ค้างแล้วรอ';
  }

  @override
  String get guideMegaMira =>
      'โล่กับเครื่องปั่นไฟรวมเป็นลำแสงเดียว ปล่อยปุ่มเพื่อยิง';

  @override
  String get guideThroughJax => 'มีเคล็ดลับ: ใช้ Loop ข้ามกำแพงกระสุนไปเลย';

  @override
  String get guideThroughMira =>
      'กระสุนที่ลอดใต้คุณคืนพลังงานทุกนัด ห้านัดได้คืนครึ่ง Loop';

  @override
  String get guideFirstSJax => 'เคล็ดลับสุดท้าย: ทางไป S ที่ประหยัดที่สุด';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'ปัด กด $arms แล้วปัด กด $wing แล้วปัด วนสามรอบ';
  }

  @override
  String get guideFinaleJax => 'ครบหมดแล้ว ตำราเวทของคุณสมบูรณ์';

  @override
  String get guideFinaleMira =>
      'สนามฝึกกับด่านต่อเนื่องเปิดแล้ว ไปโชว์ฝีมือกัน';

  @override
  String get guideDuelJax => 'บอสมาแล้ว! งานนี้ดวลตัวต่อตัว';

  @override
  String get guideDuelMira => 'ตอนนี้หัวยานหมุนได้แล้ว เล็งด้วยสติกขวา';

  @override
  String get guideDuelMiraKeys => 'ตอนนี้หัวยานหมุนได้แล้ว เล็งด้วยปุ่มลูกศร';

  @override
  String guideDuelDraw(String button) {
    return 'จะวาดซิจิลให้กด $button ค้าง ข้างหน้าคือทิศที่คุณเล็ง';
  }

  @override
  String get guideDuelDrawKeys =>
      'พิมพ์ซิจิลเหมือนเดิม ข้างหน้าคือทิศที่คุณเล็ง';

  @override
  String get guideRulesNext => 'ภารกิจหน้าก็ต้องทำแบบเดียวกันนี้';

  @override
  String get guideRulesStar => 'ในภารกิจหน้า อันนี้ได้ดาว ไม่ได้บังคับ';

  @override
  String guideGoLayer(String button) {
    return 'ลุย! กด $button แล้ววาดอะไรก็ได้ สามครั้งติด';
  }

  @override
  String guideGoPing(String button) {
    return 'เรียกเพื่อนมาก่อน แล้วกด $button พร้อมปัด สามครั้งติด';
  }

  @override
  String get guideGoGear => 'บีบให้สุด สามครั้ง ปล่อยก่อนทุกครั้ง';

  @override
  String get guideGoGearKeys => 'ขึ้นเกียร์สาม สามครั้ง ลงเกียร์ก่อนทุกครั้ง';

  @override
  String get guideGoGraze => 'กดค้างไว้ แล้วปล่อยให้กระสุนเฉียดไปสามนัด';

  @override
  String get guideGoChain => 'สามแบบไม่ซ้ำ ต่อกันรัวๆ!';

  @override
  String get guideGoMega => 'นัดเดียวพอ ปล่อยเลย!';

  @override
  String get guideGoThrough => 'กำแพงมาแล้ว Loop!';

  @override
  String get guideGoFirstS => 'ตาคุณแล้ว ไปให้ถึง S!';

  @override
  String get guideAlone => 'ยังไม่มีใครรับคำสั่ง เรียกเพื่อนร่วมบินมาก่อน';

  @override
  String get guideBroken => 'คอมโบขาดแล้ว เริ่มต่อใหม่';

  @override
  String get guideDoneSystem => 'นั่นแหละ เป็นของคุณแล้ว';

  @override
  String get guideStrikeJax => 'Strike จากหลังไปหน้า!';

  @override
  String get guideStrikeMira => 'พุ่งเข้าไป ยิงหนักสามนัด แล้วถอยกลับ';

  @override
  String get guideRetreatJax => 'Retreat จากหน้าไปหลัง';

  @override
  String get guideRetreatMira => 'ถอยหลังไป ปืนก็ยังยิงไม่หยุด';

  @override
  String get guideDashJax => 'Dash จากมุมไปมุม';

  @override
  String get guideDashMira => 'ฝ่าห่ากระสุนไปตรงๆ ช่วงกลางทางเป็นอมตะ';

  @override
  String get guideRollJax => 'Roll หนึ่งส่วนสี่วง';

  @override
  String get guideRollMira => 'บาร์เรลโรล กระสุนทะลุผ่านไปเฉยๆ';

  @override
  String get guideShadowJax => 'Shadow ครึ่งวงโค้งขึ้นบน';

  @override
  String get guideShadowMira =>
      'ล็อกคุณไว้ใต้ศัตรูที่ใกล้ที่สุด แล้วยิงต่อไม่หยุด';

  @override
  String get guideEchoJax => 'Echo ครึ่งวงโค้งลงล่าง';

  @override
  String get guideEchoMira =>
      'ยานเงาเล่นซ้ำสองวินาทีล่าสุดของคุณ ปืนเพิ่มเป็นสองเท่า';

  @override
  String get guideLoopJax => 'Loop! วงกลมเต็มหนึ่งวง';

  @override
  String get guideLoopMira => 'ตีลังกาข้ามไป กระสุนจะลอดใต้ตัวคุณ';

  @override
  String get guideSlalomJax => 'Slalom: วาดตัว Z';

  @override
  String get guideSlalomMira => 'โค้งรูปตัว S ข้ามสนาม พร้อมสาดกระสุนเป็นพัด';

  @override
  String get guideCorkscrewJax => 'แล้วก็ Corkscrew วงกลมเต็มสองวง!';

  @override
  String get guideCorkscrewMira =>
      'หมุนควงไปข้างหน้า ยิงรอบทิศ ไม่มีอะไรแตะคุณได้';

  @override
  String get guideSnapshotMira => 'กระสุนหนักหนึ่งนัด ตรงไปทางที่คุณปัด';

  @override
  String get guideBroadsideMira =>
      'ยิงพร้อมกันสองข้าง ไว้จัดการฝูงที่มาจากด้านข้าง';

  @override
  String get guideVolleyJax => 'Volley จากหลังไปหน้า';

  @override
  String get guideVolleyMira => 'ลำแสงชาร์จห้าลำไปข้างหน้า บอสละลายแน่';

  @override
  String get guideCaltropMira => 'ทุ่นระเบิดที่กลืนกระสุน แล้วระเบิดตูม';

  @override
  String get guideFrenzyJax => 'Frenzy หนึ่งส่วนสี่วง';

  @override
  String get guideFrenzyMira =>
      'ปืนยิงเร็วขึ้นสามวินาที เก็บไว้ใช้ตอนศัตรูระลอกใหม่มา';

  @override
  String get guideStasisJax => 'Stasis! ครึ่งวงโค้งขึ้นบน';

  @override
  String get guideStasisMira => 'ทุกอย่างช้าลงครึ่งหนึ่ง หายใจ เล็ง แล้วหลบ';

  @override
  String get guideHaloJax => 'Halo ครึ่งวงโค้งลงล่าง';

  @override
  String get guideHaloMira =>
      'ไม่มีอะไรทะลุเข้ามาได้ แถมโล่ฟื้นเร็วขึ้นสี่เท่า';

  @override
  String get guideRadialJax => 'Radial: วงกลมเต็มหนึ่งวง';

  @override
  String get guideRadialMira => 'กระสุนสิบหกนัดรอบตัว โดนล้อมเหรอ? ไม่นานหรอก';

  @override
  String get guideStormJax => 'แล้วก็ท่าใหญ่ Storm วงกลมเต็มสองวง!';

  @override
  String get guideStormMira => 'ปืนทุกกระบอกยิงเต็มที่ แถมฟรี ดูนั่นสิ!';

  @override
  String get guideWingmanJax => 'Wingman! ลากเส้นขวาง';

  @override
  String get guideWingmanMira => 'วิงแมนจะมาประกบด้านที่คุณลากไป';

  @override
  String get guideHunterMira => 'มันบินนำหน้าและคอยเก็บเป้าให้คุณ';

  @override
  String get guideWardenMira => 'บอดี้การ์ดของคุณ คอยรับกระสุนที่เล็งมาหาคุณ';

  @override
  String get guidePingJax => 'Ping แค่ปัดทีเดียว';

  @override
  String get guidePingMira => 'เพื่อนร่วมบินทุกลำระดมยิงไปทางที่คุณชี้';

  @override
  String get guideFormationMira => 'แถวกว้างไว้คุมสนาม รูปลิ่มไว้เจาะทะลวง';

  @override
  String get guideWhirlJax => 'Whirl วงกลมเต็มหนึ่งวง';

  @override
  String get guideWhirlMira =>
      'เพื่อนร่วมบินวนรอบตัวคุณ คอยกลืนกระสุนที่พุ่งเข้ามา';

  @override
  String get guideSacrificeJax => 'แล้วก็ Sacrifice ครึ่งวงโค้งลงล่าง';

  @override
  String get guideSacrificeMira =>
      'พวกมันพุ่งเข้าไประเบิด แล้วคุณได้พลังงานคืน';

  @override
  String get bossFight => 'สู้กับบอส';

  @override
  String get bossFightWon => 'ล้มบอสครบทุกตัว';

  @override
  String get bossFightBuild => 'ในเกมเต็ม คุณสร้างยานแบบนี้ได้เอง';

  @override
  String get demoEndTitle => 'จบเดโมแล้ว';

  @override
  String get demoFullGame =>
      'เกมเต็มมีครบทั้ง 20 ภารกิจ ทุกสกิน สนามฝึก และโหมดโคออป ความคืบหน้าของคุณจะยังอยู่';

  @override
  String get demoGetFull => 'รับเกมเต็ม';

  @override
  String get demoLocked => 'เกมเต็ม';
}

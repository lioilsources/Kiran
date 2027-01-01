// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get ok => 'சரி';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get connect => 'இணை';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return '$hostName உடன் இணைக்க முடியவில்லை';
  }

  @override
  String get nearbyJoinFailedBody =>
      'ஹோஸ்ட் தெரிந்தது, ஆனால் இணைப்பு உருவாகவில்லை.\n\nஅருகிலுள்ள விளையாட்டுக்கு பியர்-டு-பியர் வைஃபை தேவை; தனிப்பட்ட ஹாட்ஸ்பாட் இயக்கத்தில் இருக்கும்போது iOS அதை அணைத்துவிடும். இரு சாதனங்களிலும் ஹாட்ஸ்பாட்டை அணைத்து மீண்டும் முயலுங்கள், அல்லது இரண்டையும் ஒரே வைஃபையில் இணையுங்கள்.';

  @override
  String get gameOverCampaign =>
      'பணி தோல்வி — ஆயுதத் தொகுப்பும் கிரெடிட்டும் தக்கவைக்கப்பட்டன. காம் சென்டரில் இருந்து மீண்டும் முயலுங்கள்.';

  @override
  String get gameOverEndless =>
      'செக்டர் 1 இல் மீண்டும் கட்டமைக்கிறது — ஆயுதத் தொகுப்பும் கிரெடிட்டும் தக்கவைக்கப்பட்டன';

  @override
  String get waitingForHost => 'ஹோஸ்ட்டுக்காகக் காத்திருக்கிறது...';

  @override
  String get waitingForHostHint => 'ஹோஸ்ட் தயாரானதும் ஆட்டம் தொடங்கும்';

  @override
  String get vesselLost => 'விண்கலம் இழப்பு';

  @override
  String scoreValue(String score) {
    return 'மதிப்பெண்: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'கிரெடிட்: $credits';
  }

  @override
  String get creditsPrefix => 'கிரெடிட்:';

  @override
  String get leaderboard => 'முன்னணிப் பலகை';

  @override
  String get achievements => 'சாதனைகள்';

  @override
  String get redeploy => 'மீண்டும் நிறுத்து';

  @override
  String get resume => 'தொடர்';

  @override
  String get pause => 'இடைநிறுத்து';

  @override
  String get paused => 'இடைநிறுத்தப்பட்டது';

  @override
  String get skins => 'ஸ்கின்கள்';

  @override
  String get skin => 'ஸ்கின்';

  @override
  String get soundOn => 'ஒலி: இயக்கம்';

  @override
  String get soundOff => 'ஒலி: நிறுத்தம்';

  @override
  String get musicOn => 'இசை: இயக்கம்';

  @override
  String get musicOff => 'இசை: நிறுத்தம்';

  @override
  String get statsOn => 'புள்ளிவிவரம்: இயக்கம்';

  @override
  String get statsOff => 'புள்ளிவிவரம்: நிறுத்தம்';

  @override
  String get mainMenu => 'முதன்மை மெனு';

  @override
  String get quitToDesktop => 'டெஸ்க்டாப்புக்கு வெளியேறு';

  @override
  String get selectSkin => 'ஸ்கின்னைத் தேர்ந்தெடு';

  @override
  String get difficulty => 'கடினம்';

  @override
  String get language => 'மொழி';

  @override
  String get languageAuto => 'தானியங்கு';

  @override
  String get difficultyEasy => 'எளிது';

  @override
  String get difficultyNormal => 'சாதாரணம்';

  @override
  String get difficultyHard => 'கடினம்';

  @override
  String get difficultyLord => 'லார்டு';

  @override
  String get campaign => 'கேம்பெயின்';

  @override
  String get quit => 'வெளியேறு';

  @override
  String get restorePurchases => 'வாங்கியவற்றை மீட்டமை';

  @override
  String get locked => 'பூட்டப்பட்டது';

  @override
  String get mainMenuTooltip => 'முதன்மை மெனு';

  @override
  String nodeLevel(int level) {
    return 'நிலை $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'நிலை $level · தலைவன் $ordinal';
  }

  @override
  String get nodeLockedHint =>
      'பூட்டப்பட்டது. அதற்கு முந்தைய நோடை முடியுங்கள்.';

  @override
  String get flyAgain => 'மீண்டும் பற';

  @override
  String get launch => 'ஏவு';

  @override
  String zoneLabel(int zone) {
    return 'மண்டலம் $zone';
  }

  @override
  String get objectiveStar => 'நட்சத்திரம்';

  @override
  String get continueButton => 'தொடர்';

  @override
  String get replayNode => 'நோடை மீண்டும் விளையாடு';

  @override
  String get retry => 'மீண்டும் முயல்';

  @override
  String get nodeCleared => 'நோட் முடிந்தது';

  @override
  String get nodeFailed => 'நோட் தோல்வி';

  @override
  String get weaponTierUnlocked => 'ஆயுத நிலை திறக்கப்பட்டது';

  @override
  String get onSaleInComCenter => 'காம் சென்டரில் விற்பனைக்கு உள்ளது.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: பரிசு, ஹேங்கரில் காத்திருக்கிறது.';
  }

  @override
  String get requiredTasksHint =>
      'தேவையான பணிகளே நோடின் முடிவைத் தீர்மானிக்கும். மீண்டும் பறக்கவும் — நீங்கள் பெற்றது உங்களிடமே இருக்கும்.';

  @override
  String get objClear => 'செக்டரைத் துடைத்தெடு';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count எதிரிகளைச் சுட்டு வீழ்த்து',
      one: '$count எதிரியைச் சுட்டு வீழ்த்து',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'கலத்தில் சேதம் ஏற்படாமல் இரு';

  @override
  String objHull(int percent) {
    return '$percent% க்கு மேல் கலத்துடன் முடி';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$weapon மூலம் $count எதிரிகளைக் கொல்',
      one: '$weapon மூலம் $count எதிரியைக் கொல்',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'பக்கத் துப்பாக்கிகளால் $count எதிரிகளைக் கொல்',
      one: 'பக்கத் துப்பாக்கிகளால் $count எதிரியைக் கொல்',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return '$weapon ஐ முன்புறத்தில் பொருத்தி ஏவு';
  }

  @override
  String objFlyWithSide(String weapon) {
    return '$weapon ஐ பக்க ஏற்றியில் பொருத்தி ஏவு';
  }

  @override
  String get objBuySideGun => 'காம் சென்டரில் ஒரு பக்கத் துப்பாக்கியை வாங்கு';

  @override
  String objUpgradeGenerator(int level) {
    return 'ஜெனரேட்டரை நிலை $level க்கு மேம்படுத்து';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'முன் துப்பாக்கியை நிலை $level க்கு மேம்படுத்து';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'ஒரு பக்கத் துப்பாக்கியை நிலை $level க்கு மேம்படுத்து';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பிக்கப்புகளைப் பிடி',
      one: '$count பிக்கப்பைப் பிடி',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count முழு அணிகளையும் அழி',
      one: '$count முழு அணியையும் அழி',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'எந்தச் சிறுகோளையும் மோதாதே';

  @override
  String objUnderTime(int seconds) {
    return '${seconds}s க்குள் முடி';
  }

  @override
  String get objStripBoss =>
      'கோருக்கு முன் தலைவனின் அனைத்துப் பாகங்களையும் அழி';

  @override
  String get joinCoopTitle => 'கூட்டாட்டத்தில் சேர்';

  @override
  String get cannotSearchNetwork => 'இந்த நெட்வொர்க்கில் தேட முடியாது';

  @override
  String get joinHintNearby =>
      'ஒரே வைஃபை எல்லா சாதனங்களிலும் வேலை செய்யும். iPhone, iPad, Mac ஆகியவை வைஃபை இல்லாமலும் அருகில் ஒன்றையொன்று கண்டறியும் — இரண்டிலும் தனிப்பட்ட ஹாட்ஸ்பாட் அணைந்திருக்க வேண்டும்.';

  @override
  String get joinHintWifi =>
      'இரு ஆட்டக்காரர்களும் ஒரே வைஃபையில் இருக்க வேண்டும் — தனிப்பட்ட ஹாட்ஸ்பாட்டும் போதும்.';

  @override
  String noHostsYet(String hint) {
    return 'இன்னும் ஹோஸ்ட்கள் இல்லை. $hint';
  }

  @override
  String get lookingForHosts =>
      'இந்த வைஃபையிலும் அருகிலும் ஹோஸ்ட்களைத் தேடுகிறது…';

  @override
  String get hostNearby => 'அருகில் · புளூடூத் / பியர்-டு-பியர் வைஃபை';

  @override
  String hostSameWifi(String address) {
    return '$address · அதே வைஃபை';
  }

  @override
  String get enterIpManually => 'IP ஐக் கைமுறையாக உள்ளிடு';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'SH';

  @override
  String get hudPower => 'PWR';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — கேடயத்துடன்';
  }

  @override
  String get bossPartTurret => 'துப்பாக்கிக் கோபுரம்';

  @override
  String get bossPartShieldPod => 'கேடயப் பெட்டி';

  @override
  String get bossPartThruster => 'உந்துவிசை';

  @override
  String get bossPartCannon => 'பீரங்கி';

  @override
  String sectorUnknownSpace(int level) {
    return 'செக்டர் $level — அறியப்படாத விண்வெளி';
  }

  @override
  String get player2Joined => 'ஆட்டக்காரர் 2 சேர்ந்தார்!';

  @override
  String get player2Disconnected => 'ஆட்டக்காரர் 2 துண்டிக்கப்பட்டார்';

  @override
  String get hostDisconnected => 'ஹோஸ்ட் துண்டிக்கப்பட்டார்';

  @override
  String maxLevelSold(String amount) {
    return 'அதிகபட்ச நிலை! \$$amount க்கு விற்கப்பட்டது';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'ஆயுத நிலை $tier திறக்கப்பட்டது';
  }

  @override
  String get cheatsEnabled => 'ஏமாற்றுகள் இயக்கப்பட்டன';

  @override
  String get cheatsDisabled => 'ஏமாற்றுகள் முடக்கப்பட்டன';

  @override
  String get cheatsMaxed =>
      'ஏமாற்று: கிரெடிட் அதிகபட்சம், அனைத்து ஆயுதங்களும் திறக்கப்பட்டன';

  @override
  String get cheats => 'ஏமாற்றுகள்';

  @override
  String get maxCredits => 'அதிகபட்ச கிரெடிட்';

  @override
  String get sectionStats => 'புள்ளிவிவரம்';

  @override
  String get sectionLoadout => 'ஆயுதத் தொகுப்பு';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'மேம்படுத்து';

  @override
  String get sell => 'விற்கவும்';

  @override
  String get buy => 'வாங்கவும்';

  @override
  String get commandCenter => 'கமாண்ட் சென்டர்';

  @override
  String get pilot => 'விமானி';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'மதிப்பெண்';

  @override
  String get nextWeapon => 'அடுத்த ஆயுதம்';

  @override
  String pointsValue(String points) {
    return '$points புள்ளிகள்';
  }

  @override
  String get slotFront => 'முன்';

  @override
  String get slotLeft => 'இடது';

  @override
  String get slotRight => 'வலது';

  @override
  String get slotGen => 'ஜெனரேட்டர்';

  @override
  String get slotShield => 'கேடயம்';

  @override
  String get power => 'PWR';

  @override
  String get launchMission => 'பணியை ஏவு';

  @override
  String get startMission => 'பணியைத் தொடங்கு';

  @override
  String get continueMission => 'பணியைத் தொடர்';

  @override
  String get padControlsHint =>
      '[↑↓] வரிசை   [←→] தேர்வு   [A] வாங்கு/மேம்படுத்து/மாற்று   [X/Y] விற்கவும்   [OPTIONS] பணியைத் தொடர்';

  @override
  String get host => 'ஹோஸ்ட்';

  @override
  String hostingAs(String name) {
    return '$name ஆக ஹோஸ்ட் செய்கிறது';
  }

  @override
  String get join => 'சேர்';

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
  String get overload => 'அதிக சுமை';

  @override
  String weaponOff(String weapon) {
    return '$weapon நிறுத்தம் — ஜெனரேட்டர் பலவீனம்';
  }

  @override
  String unlocksAt(String points) {
    return '$points புள்ளிகளில் திறக்கும்';
  }

  @override
  String joinConnecting(String target) {
    return '$target உடன் இணைக்கிறது…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'ஹோஸ்ட் பதிலளிக்கவில்லை: $reason.\n\nஇரு ஆட்டக்காரர்களும் ஒரே வைஃபையில் இருக்க வேண்டும் (தனிப்பட்ட ஹாட்ஸ்பாட்டும் போதும்), ஹோஸ்ட் HOST ஐ அழுத்தியிருக்க வேண்டும். முகவரியைச் சரிபார்த்து மீண்டும் முயலுங்கள்.';
  }

  @override
  String get lanJoinNoAnswer => 'பதில் இல்லை';

  @override
  String objBossUnder(int seconds) {
    return 'தலைவன் வந்த ${seconds}s க்குள் அதன் கோரை அழி';
  }

  @override
  String get sectionHangar => 'ஹேங்கர்';

  @override
  String get sectionVault => 'பெட்டகம்';

  @override
  String get rackSide => 'பக்கம்';

  @override
  String get rackHull => 'கலம்';

  @override
  String get rarityCommon => 'சாதாரணம்';

  @override
  String get rarityRare => 'அரிது';

  @override
  String get rarityMythic => 'புராணம்';

  @override
  String get curse => 'சாபம்';

  @override
  String get modFit => 'பொருந்தும்';

  @override
  String get modUnfit => 'பொருந்தாது';

  @override
  String get modForge => 'உருவாக்கு';

  @override
  String get forgeHint =>
      'ஒரே அரிதான தன்மையில் 3 ஐத் தேர்ந்து அடுத்த நிலையின் 1 ஐ உருவாக்குங்கள்';

  @override
  String get vaultEmpty =>
      'இன்னும் மோட்கள் இல்லை. முழு நட்சத்திரங்களுடன் நோடை முடியுங்கள், தலைவனை விரைவாக வெல்லுங்கள், அல்லது முடிவற்ற தலைவனை வீழ்த்துங்கள்.';

  @override
  String modNeeds(String families) {
    return '$families உடன் வேலை செய்யும்';
  }

  @override
  String get modRackFull => 'தட்டு நிரம்பியது';

  @override
  String get modAlreadyFitted => 'ஏற்கனவே பொருத்தப்பட்டது';

  @override
  String get modWrongRack => 'இந்தத் தட்டுக்குப் பொருந்தாது';

  @override
  String modsSpilled(int n) {
    return '$n மோட்கள் பெட்டகத்துக்குத் திரும்பின';
  }

  @override
  String get hullLocked => 'பூட்டப்பட்டது';

  @override
  String hullUnlockBoss(int n) {
    return 'கேம்பெயின் தலைவன் $n ஐ வெல்லுங்கள்';
  }

  @override
  String get hullUnlockFinish =>
      'கேம்பெயினை முடியுங்கள் அல்லது செக்டர் 30 ஐ அடையுங்கள்';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'HIT';

  @override
  String get perkNone => 'சாதாரண விண்கலம்';

  @override
  String get perkAfterimage => 'அசையாமல் இரு: குண்டுகள் ×1.5';

  @override
  String get perkBulwark => 'கேடயத்தைத் தாண்டும் சேதம் பாதியாகும்';

  @override
  String get perkOverclock =>
      'கொள்ளளவின் 130 % வரை துப்பாக்கிகளைச் சுடும், மெதுவாக';

  @override
  String get perkBattery => 'ஒரு இலவச துப்பாக்கி ட்ரோன் உடன் வரும்';

  @override
  String get rewardTitle => 'பரிசு';

  @override
  String newHull(String name) {
    return 'புதிய கலம்: $name';
  }

  @override
  String get socketEmpty => 'காலி';

  @override
  String fxStreams(int n) {
    return '$n இணை ஓடைகள்';
  }

  @override
  String fxFan(int n) {
    return '$n குண்டுகளின் விசிறி';
  }

  @override
  String fxSalvo(int n) {
    return '$n-குண்டு சால்வோ';
  }

  @override
  String fxFireRate(String x) {
    return 'சுடும் வேகம் ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'சேதம் ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'குண்டு வேகம் ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'குண்டு அளவு ×$x';
  }

  @override
  String fxPower(String x) {
    return 'மின் பயன்பாடு ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'இலக்கு நாடல் +$n';
  }

  @override
  String fxPierce(int n) {
    return '$n இலக்குகளை ஊடுருவிச் செல்லும்';
  }

  @override
  String get fxPierceAll => 'அனைத்தையும் ஊடுருவிச் செல்லும்';

  @override
  String fxCrit(int pct, String x) {
    return '×$x சேதத்துக்கு $pct % வாய்ப்பு';
  }

  @override
  String fxBossCrit(String x) {
    return 'தலைவர்கள் மீது ×$x கிரிட்கள்';
  }

  @override
  String fxFork(int n) {
    return 'கொலைகள் $n குண்டுகளைச் சிதறடிக்கும்';
  }

  @override
  String get fxChain => 'சிதறிய குண்டுகள் மீண்டும் சிதறும்';

  @override
  String get fxSplit => 'தாக்கினால் இரண்டாகப் பிளக்கும்';

  @override
  String get fxFrost => 'தாக்குதல்கள் எதிரிகளை மெதுவாக்கும்';

  @override
  String get fxCrossfire => 'பக்கத் துப்பாக்கிகள் உள்நோக்கிச் சாயும்';

  @override
  String get fxRearguard => 'பக்கத் துப்பாக்கிகள் பின்னாலும் சுடும்';

  @override
  String get fxOrbit => 'குண்டுகள் பின்னிச் செல்லும்';

  @override
  String fxBounce(int n) {
    return 'சுவர்களில் $n× எதிரொலிக்கும்';
  }

  @override
  String get fxBounceTop => '…மேற்புறத்திலும் எதிரொலிக்கும்';

  @override
  String get fxOverdrive => 'மின் கடனில் சுடும்';

  @override
  String get fxReactor => 'கொள்ளளவு மீறிய துப்பாக்கிகளும் மெதுவாகச் சுடும்';

  @override
  String fxGenPower(String x) {
    return 'ஜெனரேட்டர் மறுஊட்டம் ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'ஜெனரேட்டர் கொள்ளளவு ×$x';
  }

  @override
  String get fxSurge => 'ஜெனரேட்டர் நிரம்பினால்: குண்டுகள் ×2';

  @override
  String fxSiphon(int pct) {
    return 'கொலைகள் $pct % மின்சாரத்தை நிரப்பும்';
  }

  @override
  String fxHp(String x) {
    return 'கலம் ×$x';
  }

  @override
  String fxShield(String x) {
    return 'கேடயம் ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'கேடய மீட்பு ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'கொலைகள் $n HP ஐ குணப்படுத்தும்';
  }

  @override
  String get fxMagnet => 'பிக்கப்புகளை இழுக்கும்';

  @override
  String get fxMagnetAll => 'எல்லா பிக்கப்புகளையும் இழுக்கும்';

  @override
  String fxReflect(int pct) {
    return 'கேடயத்தில் பட்ட குண்டுகளில் $pct % திரும்பப் பறக்கும்';
  }

  @override
  String get fxReflectGuided => 'திரும்பிய குண்டுகள் இலக்கை நாடும்';

  @override
  String fxGhost(String sec) {
    return 'கலத்தில் தாக்கப்பட்ட பின் $sec s எதுவும் தாக்காது';
  }

  @override
  String get fxNova => 'கேடயம் உடைந்தால்: முழுத் திரைக்கும் வெடிப்பு';

  @override
  String fxAgility(String x) {
    return 'சுறுசுறுப்பு ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'ஹிட்பாக்ஸ் ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'கிரெடிட் ×$x';
  }

  @override
  String fxScore(String x) {
    return 'மதிப்பெண் ×$x';
  }

  @override
  String get fxSatellite => 'ஒரு துப்பாக்கி ட்ரோன் உடன் வரும்';

  @override
  String get fxTimewarp => 'கலத்தில் தாக்குதல் நேரத்தை மெதுவாக்கும்';

  @override
  String get fxGambler => 'ஒவ்வொரு குண்டும் சீரற்ற துப்பாக்கி';

  @override
  String get vaultAll => 'அனைத்தும்';

  @override
  String get sigilMissUnknown => 'தெரியாத வடிவம்';

  @override
  String get sigilMissTooSlow => 'மிக மெதுவாக';

  @override
  String get sigilMissSkippedDot => 'ஒரு புள்ளி தவறியது';

  @override
  String get sigilMissLeftRimEarly => 'முன்கூட்டியே விட்டீர்கள்';

  @override
  String get sigilMissWrongDirection => 'தலைகீழாக வரைந்தது';

  @override
  String get sigilMissWrongLayer => 'தவறான தோள் பொத்தான்';

  @override
  String get sigilDry => 'போதுமான சார்ஜ் இல்லை';

  @override
  String get sigilBusy => 'முந்தையது இன்னும் இயங்குகிறது';

  @override
  String get arena => 'அரங்கம்';

  @override
  String get arenaBossParts => 'தலைவன் பாகங்கள்';

  @override
  String get arenaBareCore => 'வெற்றுக் கோர்';

  @override
  String get arenaCompanions => 'துணைகள்';

  @override
  String get arenaCharge => 'சார்ஜ்';

  @override
  String get arenaChargeNormal => 'சாதாரணம்';

  @override
  String get arenaSpeed => 'உலக வேகம்';

  @override
  String get arenaDrill => 'பயிற்சி';

  @override
  String get arenaFreePlay => 'இலவச ஆட்டம்';

  @override
  String get arenaFight => 'சண்டை';

  @override
  String get arenaNewBoss => 'புதிய தலைவன்';

  @override
  String get arenaLeave => 'அரங்கை விடு';

  @override
  String get arenaHint =>
      'தலைவன் இறந்தவுடன் மீண்டும் வருவான். இங்கு எதுவும் சேமிக்கப்படாது.';

  @override
  String get arenaColCast => 'பயன்';

  @override
  String get arenaColMiss => 'தவறு';

  @override
  String get arenaColAvg => 'சராசரி';

  @override
  String get arenaColBest => 'சிறந்தது';

  @override
  String get arenaColTime => 'வேகமானது';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'தலைவர்கள் $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'பேட்: சின்னங்கள்';

  @override
  String get padSchemeClassic => 'பேட்: கிளாசிக்';

  @override
  String get padSouthpawOn => 'இடக்கை: ஆன்';

  @override
  String get padSouthpawOff => 'இடக்கை: ஆஃப்';

  @override
  String get sigilDescHop => 'சுண்டும் திசையில் விரைவுத் தாவல்';

  @override
  String get sigilDescSidestep => 'களம் முழுதும் நீண்ட பக்கவாட்டு நகர்வு';

  @override
  String get sigilDescStrike => 'மூன்று கனமான சுடுதலுடன் முன்பாய்ந்து திரும்பு';

  @override
  String get sigilDescRetreat => 'மறைப்புச் சுடுதல் முன் செல்ல பின்வாங்கு';

  @override
  String get sigilDescDash =>
      'நெருப்பினூடே குறுக்குப் பாய்ச்சல், நடுவில் தொடமுடியாது';

  @override
  String get sigilDescRoll => 'பக்கவாட்டு பேரல் ரோல், தொடமுடியாது';

  @override
  String get sigilDescShadow => 'அருகிலுள்ள எதிரியின் கீழ் நிலைத்து சுடு';

  @override
  String get sigilDescEcho =>
      'ஒரு நிழல் உங்கள் கடைசி இரு வினாடிகளை பாதி சேதத்துடன் மீண்டும் செய்யும்';

  @override
  String get sigilDescLoop => 'மேலே லூப்: சுடுதல்கள் கீழே கடக்கும்';

  @override
  String get sigilDescSlalom => 'விசிறிச் சுடுதலுடன் களத்தில் S-வளைவு';

  @override
  String get sigilDescCorkscrew =>
      'சுற்றிலும் சுட்டபடி திருகு முன்னேற்றம், தொடமுடியாது';

  @override
  String get sigilDescSnapshot => 'சுண்டும் திசையில் ஒரு கனமான சுடுதல்';

  @override
  String get sigilDescBroadside => 'இரு பக்கங்களிலிருந்தும் ஒரு வெடிப்பு';

  @override
  String get sigilDescVolley => 'முன்னோக்கி ஐந்து சார்ஜ் கதிர்கள்';

  @override
  String get sigilDescCaltrop =>
      'சுடுதல்களை விழுங்கி வெடிக்கும் கண்ணிவெடியை இடு';

  @override
  String get sigilDescFrenzy => 'சில வினாடிகள் துப்பாக்கிகள் வேகமாகச் சுடும்';

  @override
  String get sigilDescStasis =>
      'எதிரிகளும் அவர்களின் சுடுதல்களும் பாதி வேகத்தில்';

  @override
  String get sigilDescHalo =>
      'கேடயம் நான்கு மடங்கு வேகமாக நிரம்பும், எதுவும் ஊடுருவாது';

  @override
  String get sigilDescRadial => 'பதினாறு சுடுதல்களின் வளையம்';

  @override
  String get sigilDescStorm =>
      'எல்லாத் துப்பாக்கிகளும் முழு வேகத்தில், இலவசமாக';

  @override
  String get sigilDescPing => 'சுண்டும் இடத்தில் துணைகள் சுடுதலைக் குவிக்கும்';

  @override
  String get sigilDescWingman => 'வரைந்த பக்கத்திற்கு ஒரு விங்மேனை அழை';

  @override
  String get sigilDescHunter =>
      'முன்னே பறந்து இலக்குகளைத் தேர்வுசெய்யும் வேட்டைக்காரனை அழை';

  @override
  String get sigilDescWarden => 'உங்களுக்கான சுடுதல்களை ஏற்கும் காவலனை அழை';

  @override
  String get sigilDescFormation =>
      'துணைகள் அகலம் மற்றும் ஆப்பு வடிவத்திற்கிடையே மாறும்';

  @override
  String get sigilDescWhirl =>
      'துணைகள் உங்களைச் சுற்றி வந்து சுடுதல்களை உண்ணும்';

  @override
  String get sigilDescSacrifice =>
      'துணைகள் பாய்ந்து வெடித்து சார்ஜைத் திருப்பித் தரும்';

  @override
  String get grimoire => 'மந்திர நூல்';

  @override
  String get grimoireHint =>
      'வலது ஸ்டிக்கால் வரையவும். ஆயுதங்களுக்கு LB, சிறகுக்கு RB, மெகா வெடிப்புக்கு இரண்டும்.';

  @override
  String sigilCost(int cost) {
    return 'விலை $cost';
  }

  @override
  String get sigilUntouchable => 'தொடமுடியாது';

  @override
  String get lessonWatch => 'பார்';

  @override
  String get lessonTrace => 'வரைந்து பார்';

  @override
  String get lessonSlow => 'மெதுவாக';

  @override
  String get lessonLive => 'முழு வேகம்';

  @override
  String get lessonStreak => 'தொடர்ந்து ஐந்து';

  @override
  String get lessonLearned => 'கற்றது';

  @override
  String lessonTempo(int pct) {
    return 'வேகம் $pct %';
  }

  @override
  String get hintHop => 'வலது ஸ்டிக்கைச் சுண்டவும்';

  @override
  String get hintLoop => 'ஒரு வட்டம் வரையவும்: சுடுதல்களுக்கு மேல் பறப்பீர்கள்';

  @override
  String get hintStream => 'LT-ஐ அழுத்தவும்: இரண்டு அல்லது மூன்று கற்றைகள்';

  @override
  String get arenaKata => 'கட்டா';

  @override
  String get arenaKataOff => 'இல்லை';

  @override
  String kataNext(String sigil, String secs) {
    return 'அடுத்த $sigil $secs வினாடியில்';
  }

  @override
  String get arenaGauntlet => 'சவால் ஓட்டம்';

  @override
  String get arenaOn => 'ஆன்';

  @override
  String get arenaOff => 'ஆஃப்';

  @override
  String gauntletRating(int rating, int best) {
    return 'மதிப்பீடு $rating · சிறந்தது $best';
  }

  @override
  String get duelWarning => 'எச்சரிக்கை';

  @override
  String get duelHintPad1 => 'வலது ஸ்டிக் குறிவைத்துச் சுடும்';

  @override
  String get duelHintPad2Rt =>
      'RT, LB அல்லது RB-ஐப் பிடிக்கவும்: வலது ஸ்டிக் சின்னங்களை வரையும்';

  @override
  String get duelHintPad2Lt =>
      'LT, LB அல்லது RB-ஐப் பிடிக்கவும்: வலது ஸ்டிக் சின்னங்களை வரையும்';

  @override
  String get duelHintClassic =>
      'இடது ஸ்டிக் பறக்கும் · B, RB அல்லது RT மூக்கு காட்டும் திசையில் சுடும்';

  @override
  String get duelHintKeys1 => 'அம்புகள் குறிவைத்துச் சுடும் · WASD பறக்கும்';

  @override
  String get duelHintKeys2 =>
      'Space மூக்கு காட்டும் திசையில் சுடும் · நம்பேட் சின்னங்களை வரையும்';

  @override
  String get arenaDuelBinding => 'மோதல் நிலை';

  @override
  String get duelBindingRt => 'RT + ஸ்டிக்';

  @override
  String get duelBindingLt => 'LT + ஸ்டிக்';

  @override
  String get arenaDuelFrame => 'பேட் முன்னோக்கு';

  @override
  String get duelFrameNose => 'மூக்கு';

  @override
  String get duelFrameUp => 'மேலே';

  @override
  String get arenaDuelAimFires => 'குறிவைத்தால் சுடும்';

  @override
  String get duelCutInFirst => 'தலைவன் நெருக்கக் காட்சி: முதல் முறை';

  @override
  String get duelCutInAlways => 'தலைவன் நெருக்கக் காட்சி: எப்போதும்';

  @override
  String get duelCutInNever => 'தலைவன் நெருக்கக் காட்சி: ஒருபோதும் இல்லை';

  @override
  String get arenaDuelDrill => 'மோதல் பயிற்சி';

  @override
  String get duelDrillOff => 'இல்லை';

  @override
  String get duelDrillAim => 'குறிவைத்துச் சுடு';

  @override
  String get duelDrillAimHow =>
      'வலது ஸ்டிக்கைத் தலைவனை நோக்கி வைத்து அடியுங்கள்';

  @override
  String get duelDrillHold => 'மூக்கைப் பிடி';

  @override
  String get duelDrillHoldHow =>
      'நிலைப் பொத்தானைப் பிடித்துப் பறக்கவும்: மூக்கு அசையாது';

  @override
  String get duelDrillDraw => 'முன்னோக்கி வரை';

  @override
  String get duelDrillDrawHow => 'நிலையில், தலைவனை நோக்கி ஒரு சின்னம் வரையவும்';

  @override
  String get duelDrillTurn => 'திரும்பு';

  @override
  String get duelDrillTurnHow =>
      'தலைவன் உங்களுக்குக் கீழே: மூக்கைத் திருப்பி அடியுங்கள்';

  @override
  String get duelDrillDone => 'முடிந்தது';

  @override
  String get swapHint =>
      'இரண்டு விரல்களை வைத்தால் இரண்டாவது ஆயுதத் தொகுப்பால் சுடலாம்';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: வலுவான சுடுதல்';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: கப்பல் சரிசெய்யப்பட்டது';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount கவசம், வேகமாக மீண்டும் நிரம்பும்';
  }

  @override
  String get pickupGenerator => 'ஜெனரேட்டர் மேம்பாடு: ஆயுதங்களுக்கு அதிக சக்தி';

  @override
  String pickupCredits(String amount) {
    return '+$amount கிரெடிட் ComCenter-க்கு';
  }

  @override
  String get tutPickupWeapon =>
      'ஆயுதப் பொருட்கள் நிலையை உயர்த்தும்: அதிக சேதம், வேகமான சுடுதல்';

  @override
  String get tutPickupHealth =>
      'பழுதுபார்ப்பு உடலைச் சரிசெய்யும்; நலமாக இருந்தால் அதிகபட்ச HP உயரும்';

  @override
  String get tutPickupShield =>
      'கவசம் உடலுக்கு முன் அடிகளைத் தாங்கி, தானே நிரம்பும்';

  @override
  String get tutPickupGenerator =>
      'ஜெனரேட்டர் ஆயுதங்களுக்கு சக்தி தரும்: அதிக சக்தி, அதிக ஆயுதங்கள்';

  @override
  String get tutPickupCredits =>
      'சுற்றுகளுக்கு இடையே ComCenter-இல் கிரெடிட்களால் ஆயுதங்கள் வாங்கு';

  @override
  String get tutBoss => 'BOSS! மேலே உள்ள பட்டை அதன் உயிர். நகர்ந்துகொண்டே சுடு';

  @override
  String get tutLowHp =>
      'உடல் பலவீனம்! பழுதுபார்ப்பு அல்லது ComCenter சரிசெய்யும்';

  @override
  String get tutGenStarved =>
      'ஜெனரேட்டர் தருவதைவிட ஆயுதங்களுக்கு அதிக சக்தி தேவை: மேம்படுத்து';

  @override
  String get tutCanAfford =>
      'மேம்படுத்த பணம் உள்ளது: இந்தச் சுற்றுக்குப் பின் ComCenter செல்';

  @override
  String get tutFly => 'பறக்க இழு. விரல் வைத்திருக்கும்வரை ஆயுதங்கள் சுடும்';

  @override
  String get introCollect => 'எதிரிகள் விடும் ஐகான்களைப் பிடி';

  @override
  String get introShop =>
      'சுற்றுகளுக்கு இடையே ComCenter-இல் கிரெடிட்களைச் செலவிடு';

  @override
  String get objBoss => 'இலக்கு: அலைகளைத் தாண்டி பாஸை வெல்';

  @override
  String get objSurvive => 'இலக்கு: அலைகளைத் தாண்டு';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits கிரெடிட் · $kills வீழ்த்தல்';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'சிறந்த ஆயுதம்: $weapon';
  }

  @override
  String get deathBoss => 'பாஸின் குண்டுகள் கடுமை: வலிய கவசம் நேரம் தரும்';

  @override
  String get deathShield =>
      'ComCenter-இல் கவசத்தை மேம்படுத்து: உடலுக்கு முன் அடி தாங்கும்';

  @override
  String get deathGuns => 'வலிய ஆயுதங்கள் அலைகளை முன்பே அழிக்கும்';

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
      '[↑↓] வரிசை   [←→] தேர்வு   [ENTER] வாங்கு/மேம்படுத்து/மாற்று   [DEL] விற்பனை   [ESC] தொடரவும்';

  @override
  String get swapHintMouse =>
      'இரண்டாம் ஆயுதங்களால் சுட மவுஸின் வலது பொத்தானை அல்லது Shift-ஐ அழுத்திப் பிடிக்கவும்';

  @override
  String get tutFlyMouse =>
      'பறக்க மவுஸை நகர்த்தவும். சுட இடது பொத்தானை அழுத்திப் பிடிக்கவும்';

  @override
  String get grimoireHintKeys =>
      'வடிவங்களை எண் விசைப்பலகையில் அல்லது U I O / J K L / M , . இல் தட்டச்சு செய்யவும். ARMS-க்கு Shift, WING-க்கு Ctrl, MEGA BLAST-க்கு இரண்டையும் பிடிக்கவும்.';

  @override
  String get hintHopKeys =>
      'எண் விசைப்பலகையின் ஒரு விசையைத் தட்டவும்: அந்தத் திசையில் தாவுவீர்கள்';

  @override
  String get hintLoopKeys =>
      'எண் விசைப்பலகையில் ஒரு வட்டத்தைத் தட்டச்சு செய்யவும்: குண்டுகளின் மேல் பறப்பீர்கள்';

  @override
  String get hintStreamKeys =>
      'E-ஐ அழுத்தவும்: இரண்டு அல்லது மூன்று ஓட்டங்கள். Q குறைக்கும்';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'மீண்டும் விளையாடு';

  @override
  String get hintWeapon => 'ஆயுதம்';

  @override
  String get hintAction => 'செயல்';

  @override
  String get hintConfirm => 'உறுதிசெய்';

  @override
  String get hintHold => 'அழுத்திப் பிடி';

  @override
  String get hintArea => 'பகுதி';

  @override
  String get hintScroll => 'உருட்டு';

  @override
  String missingCredits(String amount) {
    return '$amount கிரெடிட்கள் குறைவு';
  }

  @override
  String get newBadge => 'புதிது';

  @override
  String get skinOwned => 'உங்களுடையது';

  @override
  String get skinActive => 'செயலில்';

  @override
  String get modeEndless => 'முடிவற்றது';

  @override
  String get changeSkin => 'ஸ்கின் மாற்று';

  @override
  String get hintApplyResume => 'பயன்படுத்தி தொடர்';

  @override
  String get hintBack => 'பின்';

  @override
  String get hintMode => 'பயன்முறை';

  @override
  String objSigilRow(String name, int count) {
    return '$name-ஐத் தொடர்ந்து $count முறை பயன்படுத்து';
  }

  @override
  String get newSigil => 'புதிய சின்னம்';

  @override
  String lessonStart(String name) {
    return 'பயிற்சி: $name';
  }

  @override
  String get lessonAgain => 'மீண்டும் பாடம்';

  @override
  String get lessonNext => 'அடுத்து';

  @override
  String sigilLocked(int mission) {
    return 'இன்னும் கற்கவில்லை: பணி $mission-க்குப் பிறகு';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · இலவசம்';
  }

  @override
  String practiceDone(String name) {
    return '$name: முடிந்தது!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'இடது ஸ்டிக்கால் பறக்கவும். தொடர்ந்து சுட $trigger-ஐப் பிடிக்கவும்';
  }

  @override
  String get guideHopJax => 'Hop! ஒரு சுண்டு, அவ்வளவுதான்.';

  @override
  String get guideHopMira => 'இதைவிட மலிவாகத் தப்பிக்க முடியாது.';

  @override
  String get guideCharge =>
      'சின்னங்களுக்கு சார்ஜ் செலவாகும். ஜெனரேட்டரின் உபரி சக்தி அதை நிரப்பும்.';

  @override
  String get guideSidestepJax => 'Sidestep, குறுக்கே ஒரு கோடு.';

  @override
  String get guideSidestepMira => 'அரை வினாடியில் பாதித் திரை.';

  @override
  String get guideDrawHop =>
      'இப்போது நீங்கள். வலது ஸ்டிக்கைச் சுண்டுங்கள், எந்தப் பக்கமும் சரி.';

  @override
  String get guideDrawHopKeys =>
      'இப்போது நீங்கள். எண் விசைப்பலகையில் ஒரு விசை, எந்தத் திசையும் சரி.';

  @override
  String get guideDrawAgain =>
      'சரியாக வரவில்லை. கோட்டைப் பின்பற்றி மீண்டும் முயலுங்கள்.';

  @override
  String get guideRulesRow => 'இனி நிஜ ஆட்டம்: தொடர்ந்து மூன்று முறை.';

  @override
  String get guideRulesReset =>
      'தவறினாலோ, நடுவில் வேறு சின்னம் வரைந்தாலோ, முதலிலிருந்து தொடக்கம்.';

  @override
  String get guideRulesMission =>
      'அடுத்த பணியிலும் தொடர்ந்து மூன்று வேண்டும். இல்லையேல் வழி இல்லை.';

  @override
  String get guideRulesFree =>
      'இவைதான் விதிகள். சாதிக்கும் வரை சார்ஜ் செலவாகாது.';

  @override
  String get guideRulesAgain => 'அதே விதிகள்: இங்கும், அடுத்த பணியிலும்.';

  @override
  String get guideGo => 'தொடங்குங்கள்!';

  @override
  String guideHit(int count) {
    return '$count ஆச்சு!';
  }

  @override
  String get guideSlip => 'தவறிவிட்டது. மீண்டும் பூஜ்ஜியம்.';

  @override
  String get guideOther => 'நடுவில் வேறு சின்னம். மீண்டும் பூஜ்ஜியம்.';

  @override
  String get guideDoneJax => 'தொடர்ந்து மூன்று. இனி இது உங்களுடையது.';

  @override
  String get guideDoneMira => 'அடுத்த பணியிலும் இதேதான். களத்தில் சந்திப்போம்.';

  @override
  String get newCampaign => 'புதிய கேம்பெயின்';

  @override
  String get newCampaignConfirm =>
      'முன்னேற்றம் எல்லாம் அழியும். மீண்டும் அழுத்தவும்';

  @override
  String objLayerRow(String name, int count) {
    return 'ஏதேனும் $name சின்னத்தைத் தொடர்ந்து $count முறை பயன்படுத்து';
  }

  @override
  String objPing(int count) {
    return 'ஒரு துணையை அழை, பிறகு தொடர்ந்து $count முறை PING செய்';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: $count முறை மூன்றாம் கியருக்கு மாற்று';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: $count சுடுதல்கள் உரசிச் செல்ல விடு';
  }

  @override
  String objChain(int count) {
    return 'FLOW: $count வெவ்வேறு சின்னங்களைத் தொடராக்கு';
  }

  @override
  String get objFlowS => 'FLOW S-ஐ எட்டு';

  @override
  String get objMega => 'MEGA BLAST-ஐச் சுடு';

  @override
  String objThrough(int count) {
    return 'ஒரே LOOP-இல் $count சுடுதல்களுக்கு மேல் பற';
  }

  @override
  String get newSkill => 'புதிய திறன்';

  @override
  String get campaignTeaches =>
      'கேம்பெயின் இனி சின்னங்களை ஒவ்வொன்றாகக் கற்பிக்கும். ஏற்கனவே பறந்தவை கற்றதாகவே கருதப்படும்.';

  @override
  String get guideDrawShape =>
      'இப்போது நீங்கள். வலது ஸ்டிக்கால் இந்த வடிவத்தை வரையுங்கள்.';

  @override
  String get guideDrawShapeKeys =>
      'இப்போது நீங்கள். எண் விசைப்பலகையில் புள்ளிகளை வரிசையாகத் தட்டுங்கள்.';

  @override
  String guideDrawHeld(String button) {
    return 'இப்போது நீங்கள். $button-ஐப் பிடித்தபடி வரையுங்கள்.';
  }

  @override
  String guideArmsJax(String button) {
    return '$button-ஐப் பிடித்தால், வரைவது Arms.';
  }

  @override
  String get guideArmsMira => 'அதே வடிவம், அதே யோசனை. இப்போது அது தாக்கும்.';

  @override
  String guideWingJax(String button) {
    return 'Wing அடுக்குக்கு $button-ஐப் பிடியுங்கள்.';
  }

  @override
  String get guideWingMira =>
      'அங்கே நீங்கள் தனியாக இல்லை. Wing துணைகளை அழைக்கும்.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. சுடும்போதே $button-ஐ அழுத்துங்கள்.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E கியரை ஏற்றும், Q இறக்கும்.';

  @override
  String get guideOverstreamMira =>
      'இரண்டு ஓட்டங்கள், பிறகு மூன்று. செலவு ஜெனரேட்டருக்கு.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. $button-ஐப் பிடியுங்கள்.';
  }

  @override
  String get guideFocusMira =>
      'வேகம் குறையும், ஹிட்பாக்ஸ் தெரியும். உரசும் சுடுதல் சார்ஜ் தரும்.';

  @override
  String get guideFlowJax => 'Flow. ஒரே சின்னம் இருமுறை கூடாது.';

  @override
  String get guideFlowMira =>
      'ஒவ்வொரு புதியதும் தரத்தை உயர்த்தும்: அதிக ஸ்கோர், அதிக சார்ஜ்.';

  @override
  String guideBreakMira(String button) {
    return 'மனம் மாறியதா? $button சின்னத்தைப் பாதியில் நிறுத்தும்.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. $button-ஐப் பிடித்துக் காத்திருங்கள்.';
  }

  @override
  String get guideMegaMira =>
      'கேடயமும் ஜெனரேட்டரும் ஒரே கதிராகும். விட்டால் பாயும்.';

  @override
  String get guideThroughJax => 'ஒரு தந்திரம்: சுடுதல் சுவருக்கு மேலேயே Loop.';

  @override
  String get guideThroughMira =>
      'கீழே செல்லும் ஒவ்வொன்றும் சார்ஜ் தரும். ஐந்து வந்தால் பாதி Loop திரும்பும்.';

  @override
  String get guideFirstSJax => 'கடைசித் தந்திரம்: S-க்கு மிக மலிவான வழி.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'சுண்டு. $arms பிடித்துச் சுண்டு. $wing பிடித்துச் சுண்டு. மூன்று சுற்று.';
  }

  @override
  String get guideFinaleJax => 'அவ்வளவுதான். உங்கள் மந்திர நூல் முழுமை.';

  @override
  String get guideFinaleMira =>
      'அரங்கமும் சவால் ஓட்டமும் திறந்தாச்சு. போய் அசத்துங்கள்.';

  @override
  String get guideDuelJax => 'தலைவன்! இது நேருக்கு நேர் மோதல்.';

  @override
  String get guideDuelMira =>
      'கப்பலின் மூக்கு இப்போது திரும்பும். வலது ஸ்டிக்கால் குறிவையுங்கள்.';

  @override
  String get guideDuelMiraKeys =>
      'கப்பலின் மூக்கு இப்போது திரும்பும். அம்பு விசைகளால் குறிவையுங்கள்.';

  @override
  String guideDuelDraw(String button) {
    return 'சின்னம் வரைய $button-ஐப் பிடியுங்கள். குறிவைக்கும் பக்கமே முன்பக்கம்.';
  }

  @override
  String get guideDuelDrawKeys =>
      'சின்னங்கள் முன்பு போலவே. குறிவைக்கும் பக்கமே முன்பக்கம்.';

  @override
  String get guideRulesNext => 'அடுத்த பணியிலும் இதையே செய்ய வேண்டும்.';

  @override
  String get guideRulesStar =>
      'அடுத்த பணியில் இது நட்சத்திரத்துக்கு, கட்டாயம் இல்லை.';

  @override
  String guideGoLayer(String button) {
    return 'தொடங்குங்கள்! $button பிடித்து ஏதேனும் மூன்று, தொடர்ந்து.';
  }

  @override
  String guideGoPing(String button) {
    return 'ஒரு துணையை அழையுங்கள். $button பிடித்துச் சுண்டு, தொடர்ந்து மூன்று முறை.';
  }

  @override
  String get guideGoGear =>
      'முழுவதும் அழுத்துங்கள், மூன்று முறை. இடையில் விடுங்கள்.';

  @override
  String get guideGoGearKeys =>
      'மூன்றாம் கியருக்கு, மூன்று முறை. இடையில் இறக்குங்கள்.';

  @override
  String get guideGoGraze =>
      'பிடித்தபடி, மூன்று சுடுதல்கள் உரசிச் செல்ல விடுங்கள்.';

  @override
  String get guideGoChain => 'மூன்று வெவ்வேறு சின்னங்கள், அடுத்தடுத்து!';

  @override
  String get guideGoMega => 'ஒன்று போதும். விடுங்கள்!';

  @override
  String get guideGoThrough => 'இதோ சுவர் வருகிறது. Loop!';

  @override
  String get guideGoFirstS => 'இப்போது நீங்கள், S வரைக்கும்!';

  @override
  String get guideAlone => 'கேட்க யாரும் இல்லை. முதலில் ஒரு துணையை அழையுங்கள்.';

  @override
  String get guideBroken => 'தொடர் அறுந்தது. மீண்டும் தொடங்குங்கள்.';

  @override
  String get guideDoneSystem => 'அதேதான்! இனி இது உங்களுடையது.';

  @override
  String get guideStrikeJax => 'Strike, பின்னிருந்து முன்னே!';

  @override
  String get guideStrikeMira =>
      'முன்னே பாய்ச்சல், மூன்று கனமான சுடுதல், பிறகு திரும்பல்.';

  @override
  String get guideRetreatJax => 'Retreat, முன்னிருந்து பின்னே.';

  @override
  String get guideRetreatMira => 'பின்வாங்குங்கள், துப்பாக்கிகள் ஓயாது.';

  @override
  String get guideDashJax => 'Dash, மூலையிலிருந்து மூலைக்கு.';

  @override
  String get guideDashMira =>
      'எதிரிச் சுடுதலின் ஊடே நேராக. பாதி வழியில் எதுவும் தொடாது.';

  @override
  String get guideRollJax => 'Roll, கால் வட்டம்.';

  @override
  String get guideRollMira => 'பேரல் ரோல். தோட்டாக்கள் ஊடுருவிப் போய்விடும்.';

  @override
  String get guideShadowJax => 'Shadow, மேல்வழியே அரை வட்டம்.';

  @override
  String get guideShadowMira =>
      'அருகிலுள்ள எதிரியின் கீழ் நிலைநிறுத்தி, சுட்டுக்கொண்டே இருக்கும்.';

  @override
  String get guideEchoJax => 'Echo, கீழ்வழியே அரை வட்டம்.';

  @override
  String get guideEchoMira =>
      'நிழல் கப்பல் உங்கள் கடைசி இரு வினாடிகளை மீண்டும் செய்யும். இரட்டிப்பு சுடுதல்.';

  @override
  String get guideLoopJax => 'Loop! ஒரு முழு வட்டம்.';

  @override
  String get guideLoopMira =>
      'மேலெழுந்து தாண்டுங்கள். சுடுதல்கள் கீழே கடக்கும்.';

  @override
  String get guideSlalomJax => 'Slalom: ஒரு Z வரையுங்கள்.';

  @override
  String get guideSlalomMira =>
      'களம் முழுதும் S-வளைவு, கூடவே விசிறிச் சுடுதல்.';

  @override
  String get guideCorkscrewJax => 'அடுத்து Corkscrew, இரண்டு முழு வட்டங்கள்!';

  @override
  String get guideCorkscrewMira =>
      'சுழன்று முன்னேறி எங்கும் சுடும், எதுவும் உங்களைத் தொடாது.';

  @override
  String get guideSnapshotMira =>
      'ஒரு கனமான சுடுதல், சுண்டிய திசையில் துல்லியமாக.';

  @override
  String get guideBroadsideMira =>
      'இரு பக்கமும் சுடும். பக்கவாட்டுக் கூட்டங்களுக்கே செய்தது.';

  @override
  String get guideVolleyJax => 'Volley, பின்னிருந்து முன்னே.';

  @override
  String get guideVolleyMira =>
      'முன்னோக்கி ஐந்து சார்ஜ் கதிர்கள். தலைவனையே உருக்கும்.';

  @override
  String get guideCaltropMira =>
      'சுடுதல்களை விழுங்கி, பிறகு வெடிக்கும் கண்ணிவெடி.';

  @override
  String get guideFrenzyJax => 'Frenzy, கால் வட்டம்.';

  @override
  String get guideFrenzyMira =>
      'மூன்று வினாடி அதிவேகச் சுடுதல். புதிய அலை வரும்போது பயன்படுத்துங்கள்.';

  @override
  String get guideStasisJax => 'Stasis! மேல்வழியே அரை வட்டம்.';

  @override
  String get guideStasisMira =>
      'எல்லாம் பாதி வேகத்தில். மூச்சு விடுங்கள், குறிவையுங்கள், விலகுங்கள்.';

  @override
  String get guideHaloJax => 'Halo, கீழ்வழியே அரை வட்டம்.';

  @override
  String get guideHaloMira =>
      'எதுவும் ஊடுருவாது, கேடயம் நான்கு மடங்கு வேகமாக நிரம்பும்.';

  @override
  String get guideRadialJax => 'Radial: ஒரு முழு வட்டம்.';

  @override
  String get guideRadialMira =>
      'வளையமாகப் பதினாறு சுடுதல்கள். சுற்றி வளைத்தார்களா? நீடிக்காது.';

  @override
  String get guideStormJax => 'இதோ பெரியது. Storm, இரண்டு முழு வட்டங்கள்!';

  @override
  String get guideStormMira =>
      'எல்லாத் துப்பாக்கியும் முழு வேகத்தில், இலவசமாக. பாருங்களேன்!';

  @override
  String get guideWingmanJax => 'Wingman! குறுக்கே ஒரு கோடு.';

  @override
  String get guideWingmanMira =>
      'எந்தப் பக்கம் வரைந்தீர்களோ, அங்கே ஒரு விங்மேன் சேரும்.';

  @override
  String get guideHunterMira =>
      'முன்னே பறந்து உங்களுக்காக இலக்குகளை வீழ்த்தும்.';

  @override
  String get guideWardenMira =>
      'உங்கள் மெய்க்காப்பாளர். உங்களுக்கு வரும் சுடுதலை விழுங்கும்.';

  @override
  String get guidePingJax => 'Ping, ஒரு சுண்டு மட்டும்.';

  @override
  String get guidePingMira =>
      'நீங்கள் காட்டும் இடத்தில் எல்லாத் துணைகளும் சுடும்.';

  @override
  String get guideFormationMira =>
      'அகலம் களத்தை மூடும், ஆப்பு துளைத்துச் செல்லும்.';

  @override
  String get guideWhirlJax => 'Whirl, ஒரு முழு வட்டம்.';

  @override
  String get guideWhirlMira =>
      'துணைகள் உங்களைச் சுற்றி வந்து, வரும் சுடுதலை விழுங்கும்.';

  @override
  String get guideSacrificeJax => 'அடுத்து Sacrifice, கீழ்வழியே அரை வட்டம்.';

  @override
  String get guideSacrificeMira =>
      'அவை பாய்ந்து வெடிக்கும், உங்கள் சார்ஜ் திரும்பக் கிடைக்கும்.';

  @override
  String get bossFight => 'தலைவன் சண்டை';

  @override
  String get bossFightWon => 'எல்லாத் தலைவர்களும் வீழ்ந்தனர்';

  @override
  String get bossFightBuild =>
      'முழு விளையாட்டில் இத்தகைய கப்பல்களை நீங்களே உருவாக்குவீர்கள்.';

  @override
  String get demoEndTitle => 'டெமோ முடிந்தது';

  @override
  String get demoFullGame =>
      'முழு விளையாட்டில் 20 பணிகளும், எல்லா ஸ்கின்களும், அரங்கமும், கூட்டு ஆட்டமும் உள்ளன. உங்கள் முன்னேற்றம் அப்படியே இருக்கும்.';

  @override
  String get demoGetFull => 'முழு விளையாட்டைப் பெறு';

  @override
  String get demoLocked => 'முழு விளையாட்டு';
}

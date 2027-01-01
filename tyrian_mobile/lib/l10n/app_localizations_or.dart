// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oriya (`or`).
class AppLocalizationsOr extends AppLocalizations {
  AppLocalizationsOr([String locale = 'or']) : super(locale);

  @override
  String get ok => 'ଠିକ ଅଛି';

  @override
  String get cancel => 'ବାତିଲ';

  @override
  String get connect => 'ସଂଯୋଗ କରନ୍ତୁ';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return '$hostName ସହ ସଂଯୋଗ ହୋଇପାରିଲା ନାହିଁ';
  }

  @override
  String get nearbyJoinFailedBody =>
      'ହୋଷ୍ଟ ଦେଖାଯାଉଥିଲା, କିନ୍ତୁ ସଂଯୋଗ ହେଲା ନାହିଁ।\n\nନିକଟରେ ଖେଳିବା ପାଇଁ ପିଅର-ଟୁ-ପିଅର Wi-Fi ଦରକାର, ଯାହାକୁ ପର୍ସନାଲ ହଟସ୍ପଟ ଚାଲୁ ଥିବାବେଳେ iOS ବନ୍ଦ କରିଦିଏ — ଦୁଇଟି ଡିଭାଇସରେ ହଟସ୍ପଟ ବନ୍ଦ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ, କିମ୍ବା ଦୁଇଟି ଡିଭାଇସକୁ ସମାନ Wi-Fi ସହ ଯୋଡନ୍ତୁ।';

  @override
  String get gameOverCampaign =>
      'ମିଶନ ବିଫଳ — ଲୋଡଆଉଟ ଓ କ୍ରେଡିଟ ରହିଲା। କମାଣ୍ଡ ସେଣ୍ଟରରୁ ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get gameOverEndless =>
      'ସେକ୍ଟର 1ରେ ପୁନର୍ନିର୍ମାଣ — ଲୋଡଆଉଟ ଓ କ୍ରେଡିଟ ରହିଲା';

  @override
  String get waitingForHost => 'ହୋଷ୍ଟଙ୍କ ପାଇଁ ଅପେକ୍ଷା...';

  @override
  String get waitingForHostHint => 'ହୋଷ୍ଟ ପ୍ରସ୍ତୁତ ହେଲେ ଖେଳ ଆରମ୍ଭ ହେବ';

  @override
  String get vesselLost => 'ଯାନ ନଷ୍ଟ';

  @override
  String scoreValue(String score) {
    return 'ସ୍କୋର: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'କ୍ରେଡିଟ: $credits';
  }

  @override
  String get creditsPrefix => 'କ୍ରେଡିଟ: ';

  @override
  String get leaderboard => 'ଲିଡରବୋର୍ଡ';

  @override
  String get achievements => 'ସଫଳତା';

  @override
  String get redeploy => 'ପୁଣି ଯୁଦ୍ଧକୁ';

  @override
  String get resume => 'ଜାରି ରଖନ୍ତୁ';

  @override
  String get pause => 'ବିରତି';

  @override
  String get paused => 'ବିରତିରେ';

  @override
  String get skins => 'ସ୍କିନ';

  @override
  String get skin => 'ସ୍କିନ';

  @override
  String get soundOn => 'ଶବ୍ଦ: ଚାଲୁ';

  @override
  String get soundOff => 'ଶବ୍ଦ: ବନ୍ଦ';

  @override
  String get musicOn => 'ସଙ୍ଗୀତ: ଚାଲୁ';

  @override
  String get musicOff => 'ସଙ୍ଗୀତ: ବନ୍ଦ';

  @override
  String get statsOn => 'ପରିସଂଖ୍ୟାନ: ଚାଲୁ';

  @override
  String get statsOff => 'ପରିସଂଖ୍ୟାନ: ବନ୍ଦ';

  @override
  String get mainMenu => 'ମୁଖ୍ୟ ମେନୁ';

  @override
  String get quitToDesktop => 'ଡେସ୍କଟପକୁ ଫେରନ୍ତୁ';

  @override
  String get selectSkin => 'ସ୍କିନ ବାଛନ୍ତୁ';

  @override
  String get difficulty => 'କାଠିନ୍ୟ';

  @override
  String get language => 'ଭାଷା';

  @override
  String get languageAuto => 'ସ୍ୱୟଂଚାଳିତ';

  @override
  String get difficultyEasy => 'ସହଜ';

  @override
  String get difficultyNormal => 'ସାଧାରଣ';

  @override
  String get difficultyHard => 'କଠିନ';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'ଅଭିଯାନ';

  @override
  String get quit => 'ବାହାରନ୍ତୁ';

  @override
  String get restorePurchases => 'କ୍ରୟ ପୁନରୁଦ୍ଧାର';

  @override
  String get locked => 'ଲକ';

  @override
  String get mainMenuTooltip => 'ମୁଖ୍ୟ ମେନୁ';

  @override
  String nodeLevel(int level) {
    return 'ଲେଭେଲ $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'ଲେଭେଲ $level · ବସ $ordinal';
  }

  @override
  String get nodeLockedHint => 'ଲକ ଅଛି। ପ୍ରଥମେ ପୂର୍ବ ନୋଡ ସମ୍ପୂର୍ଣ୍ଣ କରନ୍ତୁ।';

  @override
  String get flyAgain => 'ପୁଣି ଉଡନ୍ତୁ';

  @override
  String get launch => 'ଉଡାଣ';

  @override
  String zoneLabel(int zone) {
    return 'ଜୋନ $zone';
  }

  @override
  String get objectiveStar => 'ତାରା';

  @override
  String get continueButton => 'ଆଗକୁ';

  @override
  String get replayNode => 'ନୋଡ ପୁଣି ଖେଳନ୍ତୁ';

  @override
  String get retry => 'ପୁଣି ଚେଷ୍ଟା';

  @override
  String get nodeCleared => 'ନୋଡ ସମ୍ପୂର୍ଣ୍ଣ';

  @override
  String get nodeFailed => 'ନୋଡ ବିଫଳ';

  @override
  String get weaponTierUnlocked => 'ଅସ୍ତ୍ରର ନୂଆ ସ୍ତର ଅନଲକ';

  @override
  String get onSaleInComCenter => 'କମାଣ୍ଡ ସେଣ୍ଟରରେ ବିକ୍ରି ହେଉଛି।';

  @override
  String weaponGift(String weapon) {
    return '$weapon: ଉପହାର, ହ୍ୟାଙ୍ଗରରେ ଅପେକ୍ଷା କରୁଛି।';
  }

  @override
  String get requiredTasksHint =>
      'ଆବଶ୍ୟକ କାମ ହିଁ ନୋଡର ଫଳ ସ୍ଥିର କରେ। ପୁଣି ଉଡନ୍ତୁ — ଯାହା ରୋଜଗାର କଲେ ତାହା ଆପଣଙ୍କ ପାଖରେ ରହିବ।';

  @override
  String get objClear => 'ସେକ୍ଟର ସଫା କରନ୍ତୁ';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ଶତ୍ରୁ ଖସାନ୍ତୁ',
      one: '$countଟି ଶତ୍ରୁ ଖସାନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'ଖୋଳରେ କୌଣସି କ୍ଷତି ନ ହେଉ';

  @override
  String objHull(int percent) {
    return '$percent% ରୁ ଅଧିକ ଖୋଳ ସହ ସମାପ୍ତ କରନ୍ତୁ';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$weapon ଦ୍ୱାରା $countଟି ନଷ୍ଟ କରନ୍ତୁ',
      one: '$weapon ଦ୍ୱାରା $countଟି ନଷ୍ଟ କରନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ପାର୍ଶ୍ୱ ତୋପ ଦ୍ୱାରା $countଟି ନଷ୍ଟ କରନ୍ତୁ',
      one: 'ପାର୍ଶ୍ୱ ତୋପ ଦ୍ୱାରା $countଟି ନଷ୍ଟ କରନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'ଆଗରେ $weapon ଲଗାଇ ଉଡାଣ ଭରନ୍ତୁ';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'ପାର୍ଶ୍ୱ ମାଉଣ୍ଟରେ $weapon ଲଗାଇ ଉଡାଣ ଭରନ୍ତୁ';
  }

  @override
  String get objBuySideGun => 'କମାଣ୍ଡ ସେଣ୍ଟରରୁ ପାର୍ଶ୍ୱ ତୋପ କିଣନ୍ତୁ';

  @override
  String objUpgradeGenerator(int level) {
    return 'ଜେନେରେଟରକୁ ଲେଭେଲ $level ପର୍ଯ୍ୟନ୍ତ ଅପଗ୍ରେଡ କରନ୍ତୁ';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'ଆଗ ତୋପକୁ ଲେଭେଲ $level ପର୍ଯ୍ୟନ୍ତ ଅପଗ୍ରେଡ କରନ୍ତୁ';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'ଗୋଟିଏ ପାର୍ଶ୍ୱ ତୋପକୁ ଲେଭେଲ $level ପର୍ଯ୍ୟନ୍ତ ଅପଗ୍ରେଡ କରନ୍ତୁ';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ବୋନସ ଧରନ୍ତୁ',
      one: '$countଟି ବୋନସ ଧରନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countଟି ପୂରା ଫର୍ମେସନ ସଫା କରନ୍ତୁ',
      one: '$countଟି ପୂରା ଫର୍ମେସନ ସଫା କରନ୍ତୁ',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'କୌଣସି ଗ୍ରହାଣୁ ସହ ଧକ୍କା ଦିଅନ୍ତୁ ନାହିଁ';

  @override
  String objUnderTime(int seconds) {
    return '$seconds ସେକେଣ୍ଡରେ ସମାପ୍ତ କରନ୍ତୁ';
  }

  @override
  String get objStripBoss => 'କୋର ପୂର୍ବରୁ ବସର ପ୍ରତ୍ୟେକ ଅଂଶ ନଷ୍ଟ କରନ୍ତୁ';

  @override
  String get joinCoopTitle => 'କୋ-ଅପରେ ଯୋଗ ଦିଅନ୍ତୁ';

  @override
  String get cannotSearchNetwork => 'ଏହି ନେଟୱର୍କରେ ଖୋଜିହେବ ନାହିଁ';

  @override
  String get joinHintNearby =>
      'ସମାନ Wi-Fi ପ୍ରତ୍ୟେକ ଡିଭାଇସରେ କାମ କରେ। iPhone, iPad ଓ Mac ଏହା ବିନା ମଧ୍ୟ ନିକଟରେ ପରସ୍ପରକୁ ଖୋଜିନିଅନ୍ତି — ଦୁଇଟିରେ ପର୍ସନାଲ ହଟସ୍ପଟ ବନ୍ଦ ଥିଲେ।';

  @override
  String get joinHintWifi =>
      'ଉଭୟ ଖେଳାଳି ସମାନ Wi-Fiରେ ଥିବା ଆବଶ୍ୟକ — ପର୍ସନାଲ ହଟସ୍ପଟ ମଧ୍ୟ ଚାଲିବ।';

  @override
  String noHostsYet(String hint) {
    return 'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ହୋଷ୍ଟ ନାହିଁ। $hint';
  }

  @override
  String get lookingForHosts => 'ଏହି Wi-Fiରେ ଓ ନିକଟରେ ହୋଷ୍ଟ ଖୋଜାଯାଉଛି…';

  @override
  String get hostNearby => 'ନିକଟରେ · Bluetooth / ପିଅର-ଟୁ-ପିଅର Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · ସମାନ Wi-Fi';
  }

  @override
  String get enterIpManually => 'IP ନିଜେ ଲେଖନ୍ତୁ';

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
    return '$name — ଢାଲ ଦ୍ୱାରା ସୁରକ୍ଷିତ';
  }

  @override
  String get bossPartTurret => 'ଟରେଟ';

  @override
  String get bossPartShieldPod => 'ଢାଲ ପଡ';

  @override
  String get bossPartThruster => 'ଥ୍ରଷ୍ଟର';

  @override
  String get bossPartCannon => 'ତୋପ';

  @override
  String sectorUnknownSpace(int level) {
    return 'ସେକ୍ଟର $level — ଅଜଣା ମହାକାଶ';
  }

  @override
  String get player2Joined => 'ଖେଳାଳି 2 ଯୋଗ ଦେଲେ!';

  @override
  String get player2Disconnected => 'ଖେଳାଳି 2ଙ୍କ ସଂଯୋଗ ବିଚ୍ଛିନ୍ନ';

  @override
  String get hostDisconnected => 'ହୋଷ୍ଟଙ୍କ ସଂଯୋଗ ବିଚ୍ଛିନ୍ନ';

  @override
  String maxLevelSold(String amount) {
    return 'ସର୍ବାଧିକ ଲେଭେଲ! \$$amountରେ ବିକ୍ରି';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'ଅସ୍ତ୍ର ସ୍ତର $tier ଅନଲକ';
  }

  @override
  String get cheatsEnabled => 'ଚିଟ ଚାଲୁ';

  @override
  String get cheatsDisabled => 'ଚିଟ ବନ୍ଦ';

  @override
  String get cheatsMaxed => 'ଚିଟ: କ୍ରେଡିଟ ସର୍ବାଧିକ, ସମସ୍ତ ଅସ୍ତ୍ର ଅନଲକ';

  @override
  String get cheats => 'ଚିଟ';

  @override
  String get maxCredits => 'ସର୍ବାଧିକ କ୍ରେଡିଟ';

  @override
  String get sectionStats => 'ପରିସଂଖ୍ୟାନ';

  @override
  String get sectionLoadout => 'ଲୋଡଆଉଟ';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'ଅପଗ୍ରେଡ';

  @override
  String get sell => 'ବିକ୍ରି';

  @override
  String get buy => 'କିଣନ୍ତୁ';

  @override
  String get commandCenter => 'କମାଣ୍ଡ ସେଣ୍ଟର';

  @override
  String get pilot => 'ପାଇଲଟ';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'ସ୍କୋର';

  @override
  String get nextWeapon => 'ପରବର୍ତ୍ତୀ ଅସ୍ତ୍ର';

  @override
  String pointsValue(String points) {
    return '$points ପଏଣ୍ଟ';
  }

  @override
  String get slotFront => 'ଆଗ';

  @override
  String get slotLeft => 'ବାମ';

  @override
  String get slotRight => 'ଡାହାଣ';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'ଢାଲ';

  @override
  String get power => 'PWR';

  @override
  String get launchMission => 'ମିଶନ ଲଞ୍ଚ କରନ୍ତୁ';

  @override
  String get startMission => 'ମିଶନ ଆରମ୍ଭ';

  @override
  String get continueMission => 'ମିଶନ ଜାରି ରଖନ୍ତୁ';

  @override
  String get padControlsHint =>
      '[↑↓] ଧାଡି   [←→] ବାଛନ୍ତୁ   [A] କିଣନ୍ତୁ/ଅପଗ୍ରେଡ/ବଦଳାନ୍ତୁ   [X/Y] ବିକ୍ରି   [OPTIONS] ମିଶନ ଜାରି ରଖନ୍ତୁ';

  @override
  String get host => 'ହୋଷ୍ଟ କରନ୍ତୁ';

  @override
  String hostingAs(String name) {
    return '$name ଭାବେ ହୋଷ୍ଟିଂ';
  }

  @override
  String get join => 'ଯୋଗ ଦିଅନ୍ତୁ';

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
  String get overload => 'ଓଭରଲୋଡ';

  @override
  String weaponOff(String weapon) {
    return '$weapon ବନ୍ଦ — ଜେନେରେଟର ବହୁତ ଦୁର୍ବଳ';
  }

  @override
  String unlocksAt(String points) {
    return '$points ପଏଣ୍ଟରେ ଅନଲକ';
  }

  @override
  String joinConnecting(String target) {
    return '$target ସହ ସଂଯୋଗ ହେଉଛି…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'ହୋଷ୍ଟ ଉତ୍ତର ଦେଲେ ନାହିଁ: $reason।\n\nଉଭୟ ଖେଳାଳି ସମାନ Wi-Fiରେ ଥିବା ଆବଶ୍ୟକ (ପର୍ସନାଲ ହଟସ୍ପଟ ମଧ୍ୟ ଚାଲିବ) ଏବଂ ହୋଷ୍ଟ ହୋଷ୍ଟ କରନ୍ତୁ ଦବାଇଥିବା ଆବଶ୍ୟକ। ଠିକଣା ଯାଞ୍ଚ କରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';
  }

  @override
  String get lanJoinNoAnswer => 'କୌଣସି ଉତ୍ତର ନାହିଁ';

  @override
  String objBossUnder(int seconds) {
    return 'ବସ ଆସିବାର $seconds ସେକେଣ୍ଡ ମଧ୍ୟରେ ତାହାର କୋର ନଷ୍ଟ କରନ୍ତୁ';
  }

  @override
  String get sectionHangar => 'ହ୍ୟାଙ୍ଗର';

  @override
  String get sectionVault => 'ସିନ୍ଦୁକ';

  @override
  String get rackSide => 'ପାର୍ଶ୍ୱ';

  @override
  String get rackHull => 'ଖୋଳ';

  @override
  String get rarityCommon => 'ସାଧାରଣ';

  @override
  String get rarityRare => 'ବିରଳ';

  @override
  String get rarityMythic => 'ପୌରାଣିକ';

  @override
  String get curse => 'ଅଭିଶାପ';

  @override
  String get modFit => 'ଲଗାନ୍ତୁ';

  @override
  String get modUnfit => 'କାଢନ୍ତୁ';

  @override
  String get modForge => 'ଭାଟି';

  @override
  String get forgeHint => 'ସମାନ ବିରଳତାର 3ଟି ବାଛି ପରବର୍ତ୍ତୀ ବିରଳତାର 1ଟି ଗଢନ୍ତୁ';

  @override
  String get vaultEmpty =>
      'ଏପର୍ଯ୍ୟନ୍ତ କୌଣସି ମଡ ନାହିଁ। ସମସ୍ତ ତାରା ସହ ଗୋଟିଏ ନୋଡ ସମ୍ପୂର୍ଣ୍ଣ କରନ୍ତୁ, ଶୀଘ୍ର ଗୋଟିଏ ବସକୁ ହରାନ୍ତୁ କିମ୍ବା ଅସୀମ ମୋଡରେ ଗୋଟିଏ ବସକୁ ଖସାନ୍ତୁ।';

  @override
  String modNeeds(String families) {
    return '$families ସହ କାମ କରେ';
  }

  @override
  String get modRackFull => 'ର୍ୟାକ ଭର୍ତ୍ତି';

  @override
  String get modAlreadyFitted => 'ପୂର୍ବରୁ ଲାଗିଛି';

  @override
  String get modWrongRack => 'ଏହି ର୍ୟାକରେ ଖାପ ଖାଏ ନାହିଁ';

  @override
  String modsSpilled(int n) {
    return '$nଟି ମଡ ସିନ୍ଦୁକକୁ ଫେରିଲା';
  }

  @override
  String get hullLocked => 'ଲକ';

  @override
  String hullUnlockBoss(int n) {
    return 'ଅଭିଯାନର ବସ $nକୁ ହରାନ୍ତୁ';
  }

  @override
  String get hullUnlockFinish =>
      'ଅଭିଯାନ ସମ୍ପୂର୍ଣ୍ଣ କରନ୍ତୁ କିମ୍ବା ସେକ୍ଟର 30ରେ ପହଞ୍ଚନ୍ତୁ';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'HIT';

  @override
  String get perkNone => 'ମାନକ ଯାନ';

  @override
  String get perkAfterimage => 'ସ୍ଥିର ରୁହନ୍ତୁ: ଶଟ ×1.5';

  @override
  String get perkBulwark => 'ଢାଲ ପାର ହେଉଥିବା କ୍ଷତି ଅଧା';

  @override
  String get perkOverclock => 'କ୍ଷମତାର 130 % ପର୍ଯ୍ୟନ୍ତ ଫାୟାର, ଧୀରେ';

  @override
  String get perkBattery => 'ଗୋଟିଏ ମାଗଣା ଗନ ଡ୍ରୋନ ସାଥିରେ ଉଡେ';

  @override
  String get rewardTitle => 'ପୁରସ୍କାର';

  @override
  String newHull(String name) {
    return 'ନୂଆ ଖୋଳ: $name';
  }

  @override
  String get socketEmpty => 'ଖାଲି';

  @override
  String fxStreams(int n) {
    return '$nଟି ସମାନ୍ତରାଳ ଧାରା';
  }

  @override
  String fxFan(int n) {
    return '$n ଶଟର ପଙ୍ଖା';
  }

  @override
  String fxSalvo(int n) {
    return '$n ଶଟର ଝଡ';
  }

  @override
  String fxFireRate(String x) {
    return 'ଫାୟାର ହାର ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'କ୍ଷତି ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'ଶଟ ଗତି ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'ଶଟ ଆକାର ×$x';
  }

  @override
  String fxPower(String x) {
    return 'ଶକ୍ତି ବ୍ୟୟ ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'ଲକ୍ଷ୍ୟସନ୍ଧାନୀ +$n';
  }

  @override
  String fxPierce(int n) {
    return '$nଟି ଲକ୍ଷ୍ୟ ଭେଦ କରେ';
  }

  @override
  String get fxPierceAll => 'ସବୁକିଛି ଭେଦ କରେ';

  @override
  String fxCrit(int pct, String x) {
    return '×$x କ୍ଷତିର $pct % ସମ୍ଭାବନା';
  }

  @override
  String fxBossCrit(String x) {
    return 'ବସ ଉପରେ ×$x କ୍ରିଟ';
  }

  @override
  String fxFork(int n) {
    return 'ଖସାଇଲେ $n ଶଟ ବିଛେଇ ହୁଏ';
  }

  @override
  String get fxChain => 'ବିଛା ଶଟ ପୁଣି ବିଛେଇ ହୁଏ';

  @override
  String get fxSplit => 'ବାଜିଲେ ଦୁଇ ଭାଗ ହୁଏ';

  @override
  String get fxFrost => 'ଆଘାତ ଶତ୍ରୁଙ୍କୁ ଧୀର କରେ';

  @override
  String get fxCrossfire => 'ପାର୍ଶ୍ୱ ତୋପ ଭିତର ଆଡକୁ ଢଳେ';

  @override
  String get fxRearguard => 'ପାର୍ଶ୍ୱ ତୋପ ପଛକୁ ମଧ୍ୟ ଫାୟାର କରେ';

  @override
  String get fxOrbit => 'ଶଟ ବଙ୍କା ହୋଇ ଯାଏ';

  @override
  String fxBounce(int n) {
    return 'କାନ୍ଥରୁ $n× ଡେଇଁ ଫେରେ';
  }

  @override
  String get fxBounceTop => '…ଏବଂ ଉପରୁ ମଧ୍ୟ';

  @override
  String get fxOverdrive => 'ଶକ୍ତି ଋଣରେ ଫାୟାର';

  @override
  String get fxReactor => 'କ୍ଷମତାଠୁ ଅଧିକ ତୋପ ମଧ୍ୟ ଫାୟାର କରେ, ଧୀରେ';

  @override
  String fxGenPower(String x) {
    return 'ଜେନେରେଟର ରିଚାର୍ଜ ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'ଜେନେରେଟର କ୍ଷମତା ×$x';
  }

  @override
  String get fxSurge => 'ପୂର୍ଣ୍ଣ ଜେନେରେଟର: ଶଟ ×2';

  @override
  String fxSiphon(int pct) {
    return 'ଖସାଇଲେ $pct % ଶକ୍ତି ଫେରେ';
  }

  @override
  String fxHp(String x) {
    return 'ଖୋଳ ×$x';
  }

  @override
  String fxShield(String x) {
    return 'ଢାଲ ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'ଢାଲ ପୁନରୁଦ୍ଧାର ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'ଖସାଇଲେ $n HP ସୁସ୍ଥ';
  }

  @override
  String get fxMagnet => 'ବୋନସ ଟାଣେ';

  @override
  String get fxMagnetAll => 'ପ୍ରତ୍ୟେକ ବୋନସ ଟାଣେ';

  @override
  String fxReflect(int pct) {
    return 'ଢାଲରୁ $pct % ଶଟ ଫେରିଯାଏ';
  }

  @override
  String get fxReflectGuided => 'ଫେରିଥିବା ଶଟ ନିଜେ ଲକ୍ଷ୍ୟ ଖୋଜେ';

  @override
  String fxGhost(String sec) {
    return 'ଖୋଳରେ ଆଘାତ ପରେ $sec ସେକେଣ୍ଡ କିଛି ବାଜେ ନାହିଁ';
  }

  @override
  String get fxNova => 'ଢାଲ ଭାଙ୍ଗିଲେ ପୂରା ସ୍କ୍ରିନରେ ବିସ୍ଫୋରଣ';

  @override
  String fxAgility(String x) {
    return 'ଚଞ୍ଚଳତା ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'ହିଟବକ୍ସ ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'କ୍ରେଡିଟ ×$x';
  }

  @override
  String fxScore(String x) {
    return 'ସ୍କୋର ×$x';
  }

  @override
  String get fxSatellite => 'ଗୋଟିଏ ଗନ ଡ୍ରୋନ ସାଥିରେ ଉଡେ';

  @override
  String get fxTimewarp => 'ଖୋଳରେ ଆଘାତ ସମୟକୁ ଧୀର କରେ';

  @override
  String get fxGambler => 'ପ୍ରତ୍ୟେକ ଶଟ ଏକ ଅନିୟମିତ ଅସ୍ତ୍ର';

  @override
  String get vaultAll => 'ସମସ୍ତ';

  @override
  String get sigilMissUnknown => 'ଅଜଣା ଆକାର';

  @override
  String get sigilMissTooSlow => 'ବହୁତ ଧୀର';

  @override
  String get sigilMissSkippedDot => 'ଗୋଟିଏ ବିନ୍ଦୁ ଛାଡିଗଲା';

  @override
  String get sigilMissLeftRimEarly => 'ବହୁତ ଶୀଘ୍ର ଛାଡିଲେ';

  @override
  String get sigilMissWrongDirection => 'ଓଲଟା ଆଙ୍କିଲେ';

  @override
  String get sigilMissWrongLayer => 'ଭୁଲ ସୋଲ୍ଡର ବଟନ';

  @override
  String get sigilDry => 'ଯଥେଷ୍ଟ ଚାର୍ଜ ନାହିଁ';

  @override
  String get sigilBusy => 'ପୂର୍ବଟି ଏବେ ବି ଚାଲିଛି';

  @override
  String get arena => 'ଆରିନା';

  @override
  String get arenaBossParts => 'ବସର ଅଂଶ';

  @override
  String get arenaBareCore => 'ଖୋଲା କୋର';

  @override
  String get arenaCompanions => 'ସାଥୀ';

  @override
  String get arenaCharge => 'ଚାର୍ଜ';

  @override
  String get arenaChargeNormal => 'ସାଧାରଣ';

  @override
  String get arenaSpeed => 'ଦୁନିଆର ବେଗ';

  @override
  String get arenaDrill => 'ଅଭ୍ୟାସ';

  @override
  String get arenaFreePlay => 'ମୁକ୍ତ ଖେଳ';

  @override
  String get arenaFight => 'ଲଢନ୍ତୁ';

  @override
  String get arenaNewBoss => 'ନୂଆ ବସ';

  @override
  String get arenaLeave => 'ଆରିନା ଛାଡନ୍ତୁ';

  @override
  String get arenaHint => 'ବସ ମରିବା କ୍ଷଣି ଫେରିଆସେ। ଏଠାରେ କିଛି ସେଭ ହୁଏ ନାହିଁ।';

  @override
  String get arenaColCast => 'ବ୍ୟବହାର';

  @override
  String get arenaColMiss => 'ଭୁଲ';

  @override
  String get arenaColAvg => 'ହାରାହାରି';

  @override
  String get arenaColBest => 'ସର୍ବୋତ୍ତମ';

  @override
  String get arenaColTime => 'ଦ୍ରୁତତମ';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'ବସ $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'ପ୍ୟାଡ: ସିଜିଲ';

  @override
  String get padSchemeClassic => 'ପ୍ୟାଡ: କ୍ଲାସିକ';

  @override
  String get padSouthpawOn => 'ବାମହାତି: ଅନ';

  @override
  String get padSouthpawOff => 'ବାମହାତି: ଅଫ';

  @override
  String get sigilDescHop => 'ଫ୍ଲିକ ଦିଗରେ ଶୀଘ୍ର ଡେଇଁ';

  @override
  String get sigilDescSidestep => 'ପଡିଆ ପାର ହୋଇ ଲମ୍ବା ପାର୍ଶ୍ୱ ପାଦ';

  @override
  String get sigilDescStrike => 'ତିନୋଟି ଭାରି ଗୁଳି ସହ ଆଗକୁ ଝାମ୍ପ, ପରେ ଫେରନ୍ତୁ';

  @override
  String get sigilDescRetreat => 'ସୁରକ୍ଷା ଗୁଳି ଆଗକୁ ଯିବାବେଳେ ପଛକୁ ହଟନ୍ତୁ';

  @override
  String get sigilDescDash => 'ନିଆଁ ଦେଇ ତେର୍ଛା ଦୌଡ, ମଝିରେ କିଛି ବାଜେ ନାହିଁ';

  @override
  String get sigilDescRoll => 'ପାର୍ଶ୍ୱକୁ ବ୍ୟାରେଲ ରୋଲ, କିଛି ବାଜେ ନାହିଁ';

  @override
  String get sigilDescShadow => 'ନିକଟତମ ଶତ୍ରୁ ତଳେ ଲାଗି ଗୁଳି ଚଳାନ୍ତୁ';

  @override
  String get sigilDescEcho => 'ଛାଇ ଆପଣଙ୍କ ଶେଷ ଦୁଇ ସେକେଣ୍ଡ ଅଧା କ୍ଷତିରେ ଦୋହରାଏ';

  @override
  String get sigilDescLoop => 'ଉପରେ ଲୁପ: ଗୁଳି ଆପଣଙ୍କ ତଳେ ଯାଏ';

  @override
  String get sigilDescSlalom => 'ପଙ୍ଖା ଗୁଳି ସହ ପଡିଆ ପାର S-ମୋଡ';

  @override
  String get sigilDescCorkscrew =>
      'ଚାରିପଟେ ଗୁଳି କରି ଆଗକୁ ଘୂର୍ଣ୍ଣି, କିଛି ବାଜେ ନାହିଁ';

  @override
  String get sigilDescSnapshot => 'ଫ୍ଲିକ ଦିଗରେ ଗୋଟିଏ ଭାରି ଗୁଳି';

  @override
  String get sigilDescBroadside => 'ଦୁଇ ପାର୍ଶ୍ୱରୁ ସାଲଭୋ';

  @override
  String get sigilDescVolley => 'ଆଗକୁ ପାଞ୍ଚଟି ଚାର୍ଜ କିରଣ';

  @override
  String get sigilDescCaltrop => 'ଗୁଳି ଗିଳି ଫାଟୁଥିବା ମାଇନ ପକାନ୍ତୁ';

  @override
  String get sigilDescFrenzy => 'କିଛି ସେକେଣ୍ଡ ବନ୍ଧୁକ ଶୀଘ୍ର ଚାଲେ';

  @override
  String get sigilDescStasis => 'ଶତ୍ରୁ ଓ ସେମାନଙ୍କ ଗୁଳି ଅଧା ବେଗରେ';

  @override
  String get sigilDescHalo => 'ଢାଲ ଚାରିଗୁଣ ଶୀଘ୍ର ଭରେ ଓ କିଛି ପଶେ ନାହିଁ';

  @override
  String get sigilDescRadial => 'ଷୋହଳ ଗୁଳିର ବଳୟ';

  @override
  String get sigilDescStorm => 'ପ୍ରତି ବନ୍ଧୁକ ପୂର୍ଣ୍ଣ ଶକ୍ତିରେ, ମାଗଣା';

  @override
  String get sigilDescPing => 'ସାଥୀମାନେ ଫ୍ଲିକ ସ୍ଥାନରେ ଗୁଳି କେନ୍ଦ୍ରିତ କରନ୍ତି';

  @override
  String get sigilDescWingman => 'ଆଙ୍କିଥିବା ପାର୍ଶ୍ୱକୁ ୱିଙ୍ଗମ୍ୟାନ ଡାକନ୍ତୁ';

  @override
  String get sigilDescHunter => 'ଆଗରେ ଉଡି ଲକ୍ଷ୍ୟ ବାଛୁଥିବା ଶିକାରୀ ଡାକନ୍ତୁ';

  @override
  String get sigilDescWarden => 'ଆପଣଙ୍କ ଗୁଳି ସହୁଥିବା ରକ୍ଷକ ଡାକନ୍ତୁ';

  @override
  String get sigilDescFormation => 'ସାଥୀମାନେ ଚଉଡା ଓ ଖୁଣ୍ଟି ଗଠନ ବଦଳାନ୍ତି';

  @override
  String get sigilDescWhirl => 'ସାଥୀମାନେ ଆପଣଙ୍କ ଚାରିପଟେ ଘୂରି ଗୁଳି ଗିଳନ୍ତି';

  @override
  String get sigilDescSacrifice => 'ସାଥୀମାନେ ଡାଇଭ କରି ଫାଟନ୍ତି, ଚାର୍ଜ ଫେରାନ୍ତି';

  @override
  String get grimoire => 'ଗ୍ରିମୋଆର';

  @override
  String get grimoireHint =>
      'ଡାହାଣ ଷ୍ଟିକରେ ଆଙ୍କନ୍ତୁ। ARMS ପାଇଁ LB, WING ପାଇଁ RB, MEGA BLAST ପାଇଁ ଦୁଇଟି ଧରନ୍ତୁ।';

  @override
  String sigilCost(int cost) {
    return 'ମୂଲ୍ୟ $cost';
  }

  @override
  String get sigilUntouchable => 'କିଛି ବାଜେ ନାହିଁ';

  @override
  String get lessonWatch => 'ଦେଖନ୍ତୁ';

  @override
  String get lessonTrace => 'ଅନୁସରଣ କରି ଆଙ୍କନ୍ତୁ';

  @override
  String get lessonSlow => 'ଧୀର';

  @override
  String get lessonLive => 'ପୂର୍ଣ୍ଣ ବେଗ';

  @override
  String get lessonStreak => 'ଲଗାତାର ପାଞ୍ଚ';

  @override
  String get lessonLearned => 'ଶିଖିଲେ';

  @override
  String lessonTempo(int pct) {
    return 'ଟେମ୍ପୋ $pct %';
  }

  @override
  String get hintHop => 'ଡାହାଣ ଷ୍ଟିକ ଫ୍ଲିକ କରନ୍ତୁ';

  @override
  String get hintLoop => 'ବୃତ୍ତ ଆଙ୍କନ୍ତୁ: ଆପଣ ଗୁଳି ଉପରେ ଉଡନ୍ତି';

  @override
  String get hintStream => 'LT ଚାପନ୍ତୁ: ଦୁଇ ବା ତିନି ଧାର';

  @override
  String get arenaKata => 'କାଟା';

  @override
  String get arenaKataOff => 'କିଛି ନାହିଁ';

  @override
  String kataNext(String sigil, String secs) {
    return 'ପରବର୍ତ୍ତୀ $sigil $secs s ରେ';
  }

  @override
  String get arenaGauntlet => 'ଗଣ୍ଟଲେଟ';

  @override
  String get arenaOn => 'ଅନ';

  @override
  String get arenaOff => 'ଅଫ';

  @override
  String gauntletRating(int rating, int best) {
    return 'ରେଟିଂ $rating · ସର୍ବୋତ୍ତମ $best';
  }

  @override
  String get duelWarning => 'ସତର୍କ';

  @override
  String get duelHintPad1 => 'ଡାହାଣ ଷ୍ଟିକ ଲକ୍ଷ୍ୟ କରି ଗୁଳି କରେ';

  @override
  String get duelHintPad2Rt => 'RT, LB ବା RB ଧରନ୍ତୁ: ଡାହାଣ ଷ୍ଟିକ ସିଜିଲ ଆଙ୍କେ';

  @override
  String get duelHintPad2Lt => 'LT, LB ବା RB ଧରନ୍ତୁ: ଡାହାଣ ଷ୍ଟିକ ସିଜିଲ ଆଙ୍କେ';

  @override
  String get duelHintClassic => 'ବାମ ଷ୍ଟିକ ଉଡାଏ · B, RB ବା RT ନାକ ଦିଗରେ ଗୁଳି';

  @override
  String get duelHintKeys1 => 'ତୀର ଲକ୍ଷ୍ୟ ଓ ଗୁଳି · WASD ଉଡାଏ';

  @override
  String get duelHintKeys2 => 'ସ୍ପେସ ନାକ ଦିଗରେ ଗୁଳି · ନମପ୍ୟାଡ ସିଜିଲ ଆଙ୍କେ';

  @override
  String get arenaDuelBinding => 'ଦ୍ୱନ୍ଦ୍ୱ ମୁଦ୍ରା';

  @override
  String get duelBindingRt => 'RT + ଷ୍ଟିକ';

  @override
  String get duelBindingLt => 'LT + ଷ୍ଟିକ';

  @override
  String get arenaDuelFrame => 'ପ୍ୟାଡ ଆଗକୁ';

  @override
  String get duelFrameNose => 'ନାକ';

  @override
  String get duelFrameUp => 'ଉପର';

  @override
  String get arenaDuelAimFires => 'ଲକ୍ଷ୍ୟ କଲେ ଗୁଳି';

  @override
  String get duelCutInFirst => 'ବସ କ୍ଲୋଜ-ଅପ: ପ୍ରଥମ ଥର';

  @override
  String get duelCutInAlways => 'ବସ କ୍ଲୋଜ-ଅପ: ସର୍ବଦା';

  @override
  String get duelCutInNever => 'ବସ କ୍ଲୋଜ-ଅପ: କେବେ ନୁହେଁ';

  @override
  String get arenaDuelDrill => 'ଦ୍ୱନ୍ଦ୍ୱ ଅଭ୍ୟାସ';

  @override
  String get duelDrillOff => 'କିଛି ନାହିଁ';

  @override
  String get duelDrillAim => 'ଲକ୍ଷ୍ୟ କରି ଗୁଳି';

  @override
  String get duelDrillAimHow => 'ଡାହାଣ ଷ୍ଟିକ ବସ ଆଡକୁ କରି ମାରନ୍ତୁ';

  @override
  String get duelDrillHold => 'ନାକ ସ୍ଥିର ରଖନ୍ତୁ';

  @override
  String get duelDrillHoldHow => 'ମୁଦ୍ରା ବଟନ ଧରି ଉଡନ୍ତୁ: ନାକ ସ୍ଥିର ରହେ';

  @override
  String get duelDrillDraw => 'ଆଗକୁ ଆଙ୍କନ୍ତୁ';

  @override
  String get duelDrillDrawHow => 'ମୁଦ୍ରାରେ ବସ ଆଡକୁ ସିଜିଲ ଆଙ୍କନ୍ତୁ';

  @override
  String get duelDrillTurn => 'ପଛକୁ ବୁଲନ୍ତୁ';

  @override
  String get duelDrillTurnHow => 'ବସ ଆପଣଙ୍କ ତଳେ: ନାକ ବୁଲାଇ ମାରନ୍ତୁ';

  @override
  String get duelDrillDone => 'ସମାପ୍ତ';

  @override
  String get swapHint => 'ଦୁଇ ଆଙ୍ଗୁଠି ରଖିଲେ ଦ୍ୱିତୀୟ ସେଟ୍ ଅସ୍ତ୍ରରେ ଗୁଳି ଚାଲେ';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: ଅଧିକ ଶକ୍ତିଶାଳୀ ଗୁଳି';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: ଜାହାଜ ମରାମତି ହେଲା';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount ଢାଲ, ଶୀଘ୍ର ରିଚାର୍ଜ ହୁଏ';
  }

  @override
  String get pickupGenerator => 'ଜେନେରେଟର ଉନ୍ନତ: ଅସ୍ତ୍ର ପାଇଁ ଅଧିକ ଶକ୍ତି';

  @override
  String pickupCredits(String amount) {
    return '+$amount କ୍ରେଡିଟ୍ ComCenter ପାଇଁ';
  }

  @override
  String get tutPickupWeapon =>
      'ଅସ୍ତ୍ର ପିକଅପ୍ ସ୍ତର ବଢ଼ାଏ: ଅଧିକ କ୍ଷତି, ଦ୍ରୁତ ଗୁଳି';

  @override
  String get tutPickupHealth =>
      'ମରାମତି ପିକଅପ୍ ହଲ୍ ଠିକ୍ କରେ; ପୂର୍ଣ୍ଣ ଥିଲେ ସର୍ବାଧିକ HP ବଢ଼ାଏ';

  @override
  String get tutPickupShield => 'ଢାଲ ହଲ୍ ପୂର୍ବରୁ ଆଘାତ ସହେ ଓ ନିଜେ ଭରିଯାଏ';

  @override
  String get tutPickupGenerator =>
      'ଜେନେରେଟର ଅସ୍ତ୍ରକୁ ଶକ୍ତି ଦିଏ: ଅଧିକ ଶକ୍ତି, ଅଧିକ ଅସ୍ତ୍ର ଚାଲେ';

  @override
  String get tutPickupCredits =>
      'ରାଉଣ୍ଡ ମଧ୍ୟରେ ComCenter ରେ କ୍ରେଡିଟ୍‌ରେ ଅସ୍ତ୍ର ଓ ଅପଗ୍ରେଡ୍ କିଣ';

  @override
  String get tutBoss => 'ବସ୍! ଉପର ବାର୍ ତାର ସ୍ୱାସ୍ଥ୍ୟ। ଘୁଞ୍ଚୁଥାଅ, ଗୁଳି କରୁଥାଅ';

  @override
  String get tutLowHp => 'ହଲ୍ କମ୍! ମରାମତି ପିକଅପ୍ କିମ୍ବା ComCenter ଠିକ୍ କରିବ';

  @override
  String get tutGenStarved =>
      'ଅସ୍ତ୍ରଗୁଡ଼ିକୁ ଜେନେରେଟରଠାରୁ ଅଧିକ ଶକ୍ତି ଦରକାର: ଏହାକୁ ଅପଗ୍ରେଡ୍ କର';

  @override
  String get tutCanAfford =>
      'ଅପଗ୍ରେଡ୍ ପାଇଁ କ୍ରେଡିଟ୍ ଅଛି: ଏହି ରାଉଣ୍ଡ ପରେ ComCenter ଦେଖ';

  @override
  String get tutFly => 'ଉଡ଼ିବାକୁ ଟାଣ। ଆଙ୍ଗୁଠି ଲାଗିଥିବା ଯାଏ ଅସ୍ତ୍ର ଗୁଳି ଚଳାଏ';

  @override
  String get introCollect => 'ଶତ୍ରୁ ପକାଉଥିବା ଆଇକନ୍ ଧର';

  @override
  String get introShop => 'ରାଉଣ୍ଡ ମଧ୍ୟରେ ComCenter ରେ କ୍ରେଡିଟ୍ ଖର୍ଚ୍ଚ କର';

  @override
  String get objBoss => 'ଲକ୍ଷ୍ୟ: ଢେଉରୁ ବଞ୍ଚ ଓ ବସ୍‌କୁ ହରାଅ';

  @override
  String get objSurvive => 'ଲକ୍ଷ୍ୟ: ଢେଉରୁ ବଞ୍ଚ';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits କ୍ରେଡିଟ୍ · $kills ଧ୍ୱଂସ';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'ସର୍ବୋତ୍ତମ ଅସ୍ତ୍ର: $weapon';
  }

  @override
  String get deathBoss => 'ବସ୍‌ର ଗୁଳି ଜୋରଦାର: ଶକ୍ତିଶାଳୀ ଢାଲ ସମୟ ଦିଏ';

  @override
  String get deathShield =>
      'ComCenter ରେ ଢାଲ ଅପଗ୍ରେଡ୍ କର: ଏହା ହଲ୍ ପୂର୍ବରୁ ଆଘାତ ସହେ';

  @override
  String get deathGuns => 'ଶକ୍ତିଶାଳୀ ଅସ୍ତ୍ର ଢେଉକୁ କ୍ଷତି କରିବା ପୂର୍ବରୁ ସଫା କରେ';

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
      '[↑↓] ଧାଡ଼ି   [←→] ବାଛନ୍ତୁ   [ENTER] କିଣନ୍ତୁ/ଉନ୍ନତ/ବଦଳାନ୍ତୁ   [DEL] ବିକ୍ରି   [ESC] ଜାରି ରଖନ୍ତୁ';

  @override
  String get swapHintMouse =>
      'ଦ୍ୱିତୀୟ ଅସ୍ତ୍ରରେ ଗୁଳି ଚଳାଇବାକୁ ମାଉସର ଡାହାଣ ବଟନ୍ କିମ୍ବା Shift ଚାପି ରଖନ୍ତୁ';

  @override
  String get tutFlyMouse =>
      'ଉଡ଼ିବାକୁ ମାଉସ ହଲାନ୍ତୁ। ଗୁଳି ଚଳାଇବାକୁ ବାମ ବଟନ୍ ଚାପି ରଖନ୍ତୁ';

  @override
  String get grimoireHintKeys =>
      'ଆକାରଗୁଡ଼ିକ ନମ୍ପ୍ୟାଡରେ କିମ୍ବା U I O / J K L / M , . ରେ ଟାଇପ୍ କରନ୍ତୁ। ARMS ପାଇଁ Shift, WING ପାଇଁ Ctrl, MEGA BLAST ପାଇଁ ଦୁଇଟି ଚାପନ୍ତୁ।';

  @override
  String get hintHopKeys => 'ନମ୍ପ୍ୟାଡର ଗୋଟିଏ କି ଦବାନ୍ତୁ: ଆପଣ ସେହି ଦିଗକୁ ଡେଇଁବେ';

  @override
  String get hintLoopKeys =>
      'ନମ୍ପ୍ୟାଡରେ ଏକ ବୃତ୍ତ ଟାଇପ୍ କରନ୍ତୁ: ଆପଣ ଗୁଳି ଉପରେ ଉଡ଼ିବେ';

  @override
  String get hintStreamKeys => 'E ଦବାନ୍ତୁ: ଦୁଇ ବା ତିନି ଧାରା। Q କମାଏ';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'ପୁଣି ଖେଳନ୍ତୁ';

  @override
  String get hintWeapon => 'ଅସ୍ତ୍ର';

  @override
  String get hintAction => 'କାର୍ଯ୍ୟ';

  @override
  String get hintConfirm => 'ନିଶ୍ଚିତ';

  @override
  String get hintHold => 'ଦବାଇ ରଖନ୍ତୁ';

  @override
  String get hintArea => 'ବିଭାଗ';

  @override
  String get hintScroll => 'ସ୍କ୍ରୋଲ';

  @override
  String missingCredits(String amount) {
    return '$amount କ୍ରେଡିଟ୍ କମ୍ ଅଛି';
  }

  @override
  String get newBadge => 'ନୂଆ';

  @override
  String get skinOwned => 'ଆପଣଙ୍କର';

  @override
  String get skinActive => 'ସକ୍ରିୟ';

  @override
  String get modeEndless => 'ଅନନ୍ତ';

  @override
  String get changeSkin => 'ସ୍କିନ୍ ବଦଳାନ୍ତୁ';

  @override
  String get hintApplyResume => 'ବ୍ୟବହାର କରି ଆଗକୁ ବଢ଼ନ୍ତୁ';

  @override
  String get hintBack => 'ପଛକୁ';

  @override
  String get hintMode => 'ମୋଡ୍';

  @override
  String objSigilRow(String name, int count) {
    return 'ଲଗାତାର $count ଥର $name ବ୍ୟବହାର କରନ୍ତୁ';
  }

  @override
  String get newSigil => 'ନୂଆ ସିଜିଲ';

  @override
  String lessonStart(String name) {
    return 'ତାଲିମ: $name';
  }

  @override
  String get lessonAgain => 'ପୁଣି ପାଠ';

  @override
  String get lessonNext => 'ପରବର୍ତ୍ତୀ';

  @override
  String sigilLocked(int mission) {
    return 'ଏପର୍ଯ୍ୟନ୍ତ ଶିଖିନାହାନ୍ତି: ମିଶନ $mission ପରେ';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · ମାଗଣା';
  }

  @override
  String practiceDone(String name) {
    return '$name: ହୋଇଗଲା!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'ବାମ ଷ୍ଟିକରେ ଉଡ଼ନ୍ତୁ। ଲଗାତାର ଗୁଳି ପାଇଁ $trigger ଧରି ରଖନ୍ତୁ';
  }

  @override
  String get guideHopJax => 'Hop! ଖାଲି ଗୋଟେ ଫ୍ଲିକ, ବାସ୍।';

  @override
  String get guideHopMira => 'ଏହାଠାରୁ ଶସ୍ତାରେ ଗୁଳି ଏଡ଼ାଇ ହେବ ନାହିଁ।';

  @override
  String get guideCharge =>
      'ସିଜିଲରେ ଚାର୍ଜ ଖର୍ଚ୍ଚ ହୁଏ। ଜେନେରେଟରର ବଳକା ଶକ୍ତି ତାକୁ ଭରେ।';

  @override
  String get guideSidestepJax => 'Sidestep, ଆଡ଼ାଆଡ଼ି ଗୋଟିଏ ଗାର।';

  @override
  String get guideSidestepMira => 'ଅଧ ସେକେଣ୍ଡରେ ଅଧା ସ୍କ୍ରିନ ପାର।';

  @override
  String get guideDrawHop =>
      'ଏବେ ଆପଣଙ୍କ ପାଳି। ଡାହାଣ ଷ୍ଟିକ ଫ୍ଲିକ କରନ୍ତୁ, ଯେଉଁଆଡ଼େ ଇଚ୍ଛା।';

  @override
  String get guideDrawHopKeys =>
      'ଏବେ ଆପଣଙ୍କ ପାଳି। ନମ୍ପ୍ୟାଡର ଗୋଟିଏ କି ଦବାନ୍ତୁ, ଯେକୌଣସି ଦିଗ।';

  @override
  String get guideDrawAgain => 'ଠିକ୍ ହେଲା ନାହିଁ। ଗାର ଧରି ପୁଣି ଚେଷ୍ଟା କରନ୍ତୁ।';

  @override
  String get guideRulesRow => 'ଏବେ ଅସଲ ଖେଳ: ଲଗାତାର ତିନି ଥର।';

  @override
  String get guideRulesReset =>
      'ଭୁଲ ହେଲେ କିମ୍ବା ମଝିରେ ଅନ୍ୟ ସିଜିଲ ଆଙ୍କିଲେ ପୁଣି ଆରମ୍ଭରୁ।';

  @override
  String get guideRulesMission =>
      'ଆସନ୍ତା ମିଶନ ବି ଲଗାତାର ତିନି ଥର ଚାହେଁ। ନହେଲେ ଆଗକୁ ବାଟ ନାହିଁ।';

  @override
  String get guideRulesFree => 'ଏହା ହିଁ ନିୟମ। ସଫଳ ନହେବା ଯାଏ ଚାର୍ଜ ଲାଗିବ ନାହିଁ।';

  @override
  String get guideRulesAgain => 'ନିୟମ ସେଇ: ଏଠି, ଆଉ ଆସନ୍ତା ମିଶନରେ ବି।';

  @override
  String get guideGo => 'ଚାଲନ୍ତୁ!';

  @override
  String guideHit(int count) {
    return '$count ହେଲା!';
  }

  @override
  String get guideSlip => 'ଖସିଗଲା। ପୁଣି ଶୂନ୍ୟରୁ।';

  @override
  String get guideOther => 'ମଝିରେ ଅନ୍ୟ ସିଜିଲ ଆସିଲା। ପୁଣି ଶୂନ୍ୟରୁ।';

  @override
  String get guideDoneJax => 'ଲଗାତାର ତିନି ଥର। ଏହା ଏବେ ଆପଣଙ୍କର।';

  @override
  String get guideDoneMira => 'ଆସନ୍ତା ମିଶନରେ ବି ଏମିତି। ରଣକ୍ଷେତ୍ରରେ ଦେଖାହେବ।';

  @override
  String get newCampaign => 'ନୂଆ ଅଭିଯାନ';

  @override
  String get newCampaignConfirm => 'ସବୁ ପ୍ରଗତି ଲିଭିଯିବ। ପୁଣି ଦବାନ୍ତୁ';

  @override
  String objLayerRow(String name, int count) {
    return 'ଯେକୌଣସି $name ସିଜିଲ ଲଗାତାର $count ଥର ବ୍ୟବହାର କରନ୍ତୁ';
  }

  @override
  String objPing(int count) {
    return 'ଜଣେ ସାଥୀ ଡାକନ୍ତୁ, ତାପରେ ଲଗାତାର $count ଥର PING କରନ୍ତୁ';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: $count ଥର ତୃତୀୟ ଗିଅରକୁ ଯାଆନ୍ତୁ';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: $countଟି ଗୁଳିକୁ ଦେହ ଘେଁଷି ଯିବାକୁ ଦିଅନ୍ତୁ';
  }

  @override
  String objChain(int count) {
    return 'FLOW: $countଟି ଅଲଗା ସିଜିଲ ଯୋଡ଼ନ୍ତୁ';
  }

  @override
  String get objFlowS => 'FLOW S ରେ ପହଞ୍ଚନ୍ତୁ';

  @override
  String get objMega => 'MEGA BLAST ଛାଡ଼ନ୍ତୁ';

  @override
  String objThrough(int count) {
    return 'ଗୋଟିଏ LOOP ରେ $countଟି ଗୁଳି ଉପରେ ଉଡ଼ନ୍ତୁ';
  }

  @override
  String get newSkill => 'ନୂଆ ଦକ୍ଷତା';

  @override
  String get campaignTeaches =>
      'ଅଭିଯାନ ଏବେ ଗୋଟି ଗୋଟି କରି ସିଜିଲ ଶିଖାଏ। ଯେତେ ଉଡ଼ିସାରିଛନ୍ତି, ତାହା ଶିଖିଥିବା ବୋଲି ଧରାଯିବ।';

  @override
  String get guideDrawShape =>
      'ଏବେ ଆପଣଙ୍କ ପାଳି। ଡାହାଣ ଷ୍ଟିକରେ ଏହି ଆକାର ଆଙ୍କନ୍ତୁ।';

  @override
  String get guideDrawShapeKeys =>
      'ଏବେ ଆପଣଙ୍କ ପାଳି। ନମ୍ପ୍ୟାଡରେ ଏହାର ବିନ୍ଦୁ ଦବାନ୍ତୁ, ମୁଣ୍ଡରୁ ମୁଣ୍ଡ।';

  @override
  String guideDrawHeld(String button) {
    return 'ଏବେ ଆପଣଙ୍କ ପାଳି। $button ଧରି ଆଙ୍କନ୍ତୁ।';
  }

  @override
  String guideArmsJax(String button) {
    return '$button ଧରି ରଖନ୍ତୁ, Arms ଅଙ୍କା ହେବ।';
  }

  @override
  String get guideArmsMira => 'ସେଇ ଆକାର, ସେଇ ଭାବନା। କିନ୍ତୁ ଏବେ ଆକ୍ରମଣ।';

  @override
  String guideWingJax(String button) {
    return 'Wing ସ୍ତର ପାଇଁ $button ଧରି ରଖନ୍ତୁ।';
  }

  @override
  String get guideWingMira => 'ସେଠି ଆପଣ ଏକା ନୁହନ୍ତି। Wing ସାଥୀମାନଙ୍କୁ ଡାକେ।';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream। ଗୁଳି ଚଳାଇବା ବେଳେ $button ଚାପନ୍ତୁ।';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream। E ଗିଅର ବଢ଼ାଏ, Q କମାଏ।';

  @override
  String get guideOverstreamMira =>
      'ଦୁଇ ଧାରା, ତାପରେ ତିନି। ଖର୍ଚ୍ଚ ଦିଏ ଆପଣଙ୍କ ଜେନେରେଟର।';

  @override
  String guideFocusJax(String button) {
    return 'Focus। $button ଧରି ରଖନ୍ତୁ।';
  }

  @override
  String get guideFocusMira =>
      'ବେଗ କମିବ, ହିଟବକ୍ସ ଦେଖାଯିବ। ଦେହ ଘେଁଷା ଗୁଳି ଚାର୍ଜ ଦିଏ।';

  @override
  String get guideFlowJax => 'Flow। ସମାନ ସିଜିଲ କେବେ ଦୁଇ ଥର ନୁହେଁ।';

  @override
  String get guideFlowMira =>
      'ପ୍ରତି ନୂଆ ସିଜିଲରେ ଗ୍ରେଡ୍ ବଢ଼େ: ଅଧିକ ସ୍କୋର, ଅଧିକ ଚାର୍ଜ।';

  @override
  String guideBreakMira(String button) {
    return 'ମନ ବଦଳିଲା? $button ସିଜିଲକୁ ମଝିରେ ବନ୍ଦ କରେ।';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast। $button ଧରି ଅପେକ୍ଷା କରନ୍ତୁ।';
  }

  @override
  String get guideMegaMira => 'ଢାଲ ଓ ଜେନେରେଟର ମିଶି ଗୋଟିଏ କିରଣ। ଛାଡ଼ିଲେ ଫୁଟିବ।';

  @override
  String get guideThroughJax => 'ଗୋଟେ କୌଶଳ: ଗୁଳିର କାନ୍ଥ ଉପର ଦେଇ ସିଧା Loop।';

  @override
  String get guideThroughMira =>
      'ତଳେ ଯାଉଥିବା ପ୍ରତି ଗୁଳି ଚାର୍ଜ ଦିଏ। ପାଞ୍ଚଟିରେ Loop ର ଅଧା ଫେରେ।';

  @override
  String get guideFirstSJax => 'ଶେଷ କୌଶଳ: S ଯାଏ ସବୁଠୁ ଶସ୍ତା ବାଟ।';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'ଫ୍ଲିକ। $arms ଧରି ଫ୍ଲିକ। $wing ଧରି ଫ୍ଲିକ। ଏମିତି ତିନି ଥର।';
  }

  @override
  String get guideFinaleJax => 'ଏତିକି ସବୁ। ଆପଣଙ୍କ ଗ୍ରିମୋଆର ସମ୍ପୂର୍ଣ୍ଣ।';

  @override
  String get guideFinaleMira => 'ଆରିନା ଓ ଗଣ୍ଟଲେଟ ଖୋଲା। ଯାଆନ୍ତୁ, ଦେଖାଇ ଦିଅନ୍ତୁ।';

  @override
  String get guideDuelJax => 'ବସ! ଏଥର ଦ୍ୱନ୍ଦ୍ୱଯୁଦ୍ଧ।';

  @override
  String get guideDuelMira =>
      'ଜାହାଜର ମୁହଁ ଏବେ ଘୂରେ। ଡାହାଣ ଷ୍ଟିକରେ ଲକ୍ଷ୍ୟ କରନ୍ତୁ।';

  @override
  String get guideDuelMiraKeys =>
      'ଜାହାଜର ମୁହଁ ଏବେ ଘୂରେ। ତୀର କି ରେ ଲକ୍ଷ୍ୟ କରନ୍ତୁ।';

  @override
  String guideDuelDraw(String button) {
    return 'ସିଜିଲ ଆଙ୍କିବାକୁ $button ଧରନ୍ତୁ। ଯେଉଁଆଡ଼େ ଲକ୍ଷ୍ୟ, ସେଇଟା ଆଗ।';
  }

  @override
  String get guideDuelDrawKeys =>
      'ସିଜିଲ ଆଗପରି ଟାଇପ୍ କରନ୍ତୁ। ଯେଉଁଆଡ଼େ ଲକ୍ଷ୍ୟ, ସେଇଟା ଆଗ।';

  @override
  String get guideRulesNext => 'ଆସନ୍ତା ମିଶନରେ ବି ଆପଣଙ୍କୁ ଏହା କରିବାକୁ ହେବ।';

  @override
  String get guideRulesStar =>
      'ଆସନ୍ତା ମିଶନରେ ଏହା ତାରା ପାଇଁ, ବାଧ୍ୟତାମୂଳକ ନୁହେଁ।';

  @override
  String guideGoLayer(String button) {
    return 'ଚାଲନ୍ତୁ! $button ଧରି ଯେକୌଣସି ତିନୋଟି, ଲଗାତାର।';
  }

  @override
  String guideGoPing(String button) {
    return 'ଜଣକୁ ଡାକନ୍ତୁ। ତାପରେ $button ଧରି ଫ୍ଲିକ, ଲଗାତାର ତିନି ଥର।';
  }

  @override
  String get guideGoGear => 'ପୂରା ଚାପନ୍ତୁ, ତିନି ଥର। ମଝିରେ ଛାଡ଼ନ୍ତୁ।';

  @override
  String get guideGoGearKeys => 'ତୃତୀୟ ଗିଅରକୁ, ତିନି ଥର। ମଝିରେ ଗିଅର କମାନ୍ତୁ।';

  @override
  String get guideGoGraze =>
      'ଧରି ରଖନ୍ତୁ, ତିନୋଟି ଗୁଳିକୁ ଦେହ ଘେଁଷି ଯିବାକୁ ଦିଅନ୍ତୁ।';

  @override
  String get guideGoChain => 'ତିନୋଟି ଅଲଗା ସିଜିଲ, ଗୋଟିକ ପରେ ଗୋଟିଏ!';

  @override
  String get guideGoMega => 'ଗୋଟିଏ ଯଥେଷ୍ଟ। ଛାଡ଼ନ୍ତୁ!';

  @override
  String get guideGoThrough => 'କାନ୍ଥ ଆସୁଛି। Loop!';

  @override
  String get guideGoFirstS => 'ଏବେ ଆପଣଙ୍କ ପାଳି, ସିଧା S ଯାଏ!';

  @override
  String get guideAlone => 'ଶୁଣିବାକୁ କେହି ନାହିଁ। ଆଗ ଜଣେ ସାଥୀ ଡାକନ୍ତୁ।';

  @override
  String get guideBroken => 'ଶୃଙ୍ଖଳ ଛିଡ଼ିଗଲା। ପୁଣି ଆରମ୍ଭ କରନ୍ତୁ।';

  @override
  String get guideDoneSystem => 'ଏଇଆ ତ! ଏହା ଏବେ ଆପଣଙ୍କର।';

  @override
  String get guideStrikeJax => 'Strike, ପଛରୁ ଆଗକୁ!';

  @override
  String get guideStrikeMira => 'ଆଗକୁ ଝାମ୍ପ, ତିନୋଟି ଭାରି ଗୁଳି, ତାପରେ ଫେରିବା।';

  @override
  String get guideRetreatJax => 'Retreat, ଆଗରୁ ପଛକୁ।';

  @override
  String get guideRetreatMira => 'ପଛକୁ ହଟନ୍ତୁ, ଗୁଳି କିନ୍ତୁ ଚାଲିଥାଏ।';

  @override
  String get guideDashJax => 'Dash, କୋଣରୁ କୋଣକୁ।';

  @override
  String get guideDashMira => 'ସିଧା ଗୁଳି ଭିତର ଦେଇ। ମଝି ବାଟରେ କିଛି ବାଜେ ନାହିଁ।';

  @override
  String get guideRollJax => 'Roll, ଚଉଠେ ପାକ।';

  @override
  String get guideRollMira => 'ବ୍ୟାରେଲ ରୋଲ। ଗୁଳି ସିଧା ପାର ହୋଇଯାଏ।';

  @override
  String get guideShadowJax => 'Shadow, ଉପର ଦେଇ ଅଧା ବୃତ୍ତ।';

  @override
  String get guideShadowMira => 'ନିକଟତମ ଶତ୍ରୁ ତଳେ ଲାଗି ରହେ, ଗୁଳି ବି ଚାଲିଥାଏ।';

  @override
  String get guideEchoJax => 'Echo, ତଳ ଦେଇ ଅଧା ବୃତ୍ତ।';

  @override
  String get guideEchoMira =>
      'ଛାଇ ଜାହାଜ ଆପଣଙ୍କ ଶେଷ ଦୁଇ ସେକେଣ୍ଡ ଦୋହରାଏ। ଗୁଳି ଦୁଇଗୁଣ।';

  @override
  String get guideLoopJax => 'Loop! ଗୋଟିଏ ପୂରା ବୃତ୍ତ।';

  @override
  String get guideLoopMira => 'ଉପର ଦେଇ ସେପାରି। ଗୁଳି ଆପଣଙ୍କ ତଳେ ଯାଏ।';

  @override
  String get guideSlalomJax => 'Slalom: ଗୋଟିଏ Z ଆଙ୍କନ୍ତୁ।';

  @override
  String get guideSlalomMira => 'ପଡ଼ିଆ ପାର S-ମୋଡ଼, ସାଙ୍ଗରେ ପଙ୍ଖା ପରି ଗୁଳି।';

  @override
  String get guideCorkscrewJax => 'ଆଉ Corkscrew, ଦୁଇଟି ପୂରା ବୃତ୍ତ!';

  @override
  String get guideCorkscrewMira =>
      'ଘୂରି ଘୂରି ଆଗକୁ, ଚାରିଆଡ଼େ ଗୁଳି, ଆଉ କିଛି ଛୁଏଁ ନାହିଁ।';

  @override
  String get guideSnapshotMira =>
      'ଗୋଟିଏ ଭାରି ଗୁଳି, ଠିକ୍ ଯେଉଁଆଡ଼େ ଫ୍ଲିକ କରନ୍ତି।';

  @override
  String get guideBroadsideMira =>
      'ଦୁଇ ପାର୍ଶ୍ୱରୁ ଗୁଳି। କଡ଼ରୁ ଆସୁଥିବା ଦଳ ପାଇଁ ତିଆରି।';

  @override
  String get guideVolleyJax => 'Volley, ପଛରୁ ଆଗକୁ।';

  @override
  String get guideVolleyMira => 'ଆଗକୁ ପାଞ୍ଚଟି ଚାର୍ଜ କିରଣ। ବସ୍‌କୁ ତରଳାଇ ଦିଏ।';

  @override
  String get guideCaltropMira => 'ଗୋଟିଏ ମାଇନ, ଗୁଳି ଗିଳେ, ତାପରେ ଫାଟେ।';

  @override
  String get guideFrenzyJax => 'Frenzy, ଚଉଠେ ପାକ।';

  @override
  String get guideFrenzyMira =>
      'ତିନି ସେକେଣ୍ଡ ଦ୍ରୁତ ଗୁଳି। ନୂଆ ଲହରୀ ଆସିଲେ ଲଗାନ୍ତୁ।';

  @override
  String get guideStasisJax => 'Stasis! ଉପର ଦେଇ ଅଧା ବୃତ୍ତ।';

  @override
  String get guideStasisMira =>
      'ସବୁ ଅଧା ବେଗରେ। ନିଶ୍ୱାସ ନିଅନ୍ତୁ, ଲକ୍ଷ୍ୟ କରନ୍ତୁ, ଏଡ଼ାନ୍ତୁ।';

  @override
  String get guideHaloJax => 'Halo, ତଳ ଦେଇ ଅଧା ବୃତ୍ତ।';

  @override
  String get guideHaloMira => 'କିଛି ପଶେ ନାହିଁ, ଆଉ ଢାଲ ଚାରିଗୁଣ ଶୀଘ୍ର ଭରେ।';

  @override
  String get guideRadialJax => 'Radial: ଗୋଟିଏ ପୂରା ବୃତ୍ତ।';

  @override
  String get guideRadialMira => 'ବଳୟରେ ଷୋହଳ ଗୁଳି। ଘେରିଗଲେ? ବେଶୀ ସମୟ ନୁହେଁ।';

  @override
  String get guideStormJax => 'ଏବେ ବଡ଼ଟା। Storm, ଦୁଇଟି ପୂରା ବୃତ୍ତ!';

  @override
  String get guideStormMira =>
      'ସବୁ ବନ୍ଧୁକ ପୂରା ଦମରେ, ତାହା ବି ମାଗଣା। ଦେଖନ୍ତୁ ତ!';

  @override
  String get guideWingmanJax => 'Wingman! ଆଡ଼ାଆଡ଼ି ଗୋଟିଏ ଗାର।';

  @override
  String get guideWingmanMira =>
      'ଯେଉଁଆଡ଼କୁ ଆଙ୍କିଲେ, ସେଇ ପାଖରେ ୱିଙ୍ଗମ୍ୟାନ ଯୋଗ ଦିଏ।';

  @override
  String get guideHunterMira => 'ଆଗେ ଆଗେ ଉଡ଼ି ଆପଣଙ୍କ ପାଇଁ ଲକ୍ଷ୍ୟ ଶେଷ କରେ।';

  @override
  String get guideWardenMira =>
      'ଆପଣଙ୍କ ଅଙ୍ଗରକ୍ଷକ। ଆପଣଙ୍କ ଆଡ଼କୁ ଆସୁଥିବା ଗୁଳି ଗିଳେ।';

  @override
  String get guidePingJax => 'Ping, ଖାଲି ଗୋଟେ ଫ୍ଲିକ।';

  @override
  String get guidePingMira => 'ଯେଉଁଠି ଦେଖାନ୍ତି, ସବୁ ସାଥୀ ସେଠି ଗୁଳି ଚଳାନ୍ତି।';

  @override
  String get guideFormationMira =>
      'ଚଉଡ଼ା ହେଲେ ପଡ଼ିଆ ଢାଙ୍କେ, ଖୁଣ୍ଟି ହେଲେ ଭେଦି ପଶେ।';

  @override
  String get guideWhirlJax => 'Whirl, ଗୋଟିଏ ପୂରା ବୃତ୍ତ।';

  @override
  String get guideWhirlMira =>
      'ସାଥୀମାନେ ଆପଣଙ୍କ ଚାରିପଟେ ଘୂରି ଆସୁଥିବା ଗୁଳି ଗିଳନ୍ତି।';

  @override
  String get guideSacrificeJax => 'ଆଉ Sacrifice, ତଳ ଦେଇ ଅଧା ବୃତ୍ତ।';

  @override
  String get guideSacrificeMira =>
      'ସେମାନେ ଝାମ୍ପି ଫାଟନ୍ତି, ଆଉ ଆପଣ ଚାର୍ଜ ଫେରି ପାଆନ୍ତି।';

  @override
  String get bossFight => 'ବସ ଲଢ଼େଇ';

  @override
  String get bossFightWon => 'ସବୁ ବସ ପରାସ୍ତ';

  @override
  String get bossFightBuild =>
      'ସମ୍ପୂର୍ଣ୍ଣ ଗେମରେ ଏଭଳି ଜାହାଜ ଆପଣ ନିଜେ ତିଆରି କରିବେ।';

  @override
  String get demoEndTitle => 'ଡେମୋ ଶେଷ';

  @override
  String get demoFullGame =>
      'ସମ୍ପୂର୍ଣ୍ଣ ଗେମରେ ସମସ୍ତ 20ଟି ମିଶନ, ସବୁ ସ୍କିନ, ଆରିନା ଓ କୋ-ଅପ ଅଛି। ଆପଣଙ୍କ ଅଗ୍ରଗତି ରହିବ।';

  @override
  String get demoGetFull => 'ସମ୍ପୂର୍ଣ୍ଣ ଗେମ ନିଅନ୍ତୁ';

  @override
  String get demoLocked => 'ସମ୍ପୂର୍ଣ୍ଣ ଗେମ';
}

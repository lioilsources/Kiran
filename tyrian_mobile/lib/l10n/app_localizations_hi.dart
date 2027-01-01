// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get ok => 'ठीक है';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get connect => 'कनेक्ट करें';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return '$hostName से कनेक्ट नहीं हो सका';
  }

  @override
  String get nearbyJoinFailedBody =>
      'होस्ट दिख रहा था, लेकिन कनेक्शन नहीं बना।\n\nपास में खेलने के लिए पीयर-टू-पीयर Wi-Fi चाहिए, जिसे iOS पर्सनल हॉटस्पॉट चालू रहने पर बंद कर देता है — दोनों डिवाइस पर हॉटस्पॉट बंद करें और फिर कोशिश करें, या दोनों डिवाइस को एक ही Wi-Fi से जोड़ें।';

  @override
  String get gameOverCampaign =>
      'मिशन विफल — लोडआउट और क्रेडिट बचे रहे। कमांड सेंटर से फिर कोशिश करें।';

  @override
  String get gameOverEndless =>
      'सेक्टर 1 में फिर से निर्माण — लोडआउट और क्रेडिट बचे रहे';

  @override
  String get waitingForHost => 'होस्ट का इंतज़ार...';

  @override
  String get waitingForHostHint => 'होस्ट तैयार होते ही खेल शुरू होगा';

  @override
  String get vesselLost => 'यान नष्ट';

  @override
  String scoreValue(String score) {
    return 'स्कोर: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'क्रेडिट: $credits';
  }

  @override
  String get creditsPrefix => 'क्रेडिट: ';

  @override
  String get leaderboard => 'लीडरबोर्ड';

  @override
  String get achievements => 'उपलब्धियाँ';

  @override
  String get redeploy => 'फिर से मैदान में';

  @override
  String get resume => 'जारी रखें';

  @override
  String get pause => 'रोकें';

  @override
  String get paused => 'रुका हुआ';

  @override
  String get skins => 'स्किन';

  @override
  String get skin => 'स्किन';

  @override
  String get soundOn => 'आवाज़: चालू';

  @override
  String get soundOff => 'आवाज़: बंद';

  @override
  String get musicOn => 'संगीत: चालू';

  @override
  String get musicOff => 'संगीत: बंद';

  @override
  String get statsOn => 'आँकड़े: चालू';

  @override
  String get statsOff => 'आँकड़े: बंद';

  @override
  String get mainMenu => 'मुख्य मेन्यू';

  @override
  String get quitToDesktop => 'डेस्कटॉप पर लौटें';

  @override
  String get selectSkin => 'स्किन चुनें';

  @override
  String get difficulty => 'कठिनाई';

  @override
  String get language => 'भाषा';

  @override
  String get languageAuto => 'स्वचालित';

  @override
  String get difficultyEasy => 'आसान';

  @override
  String get difficultyNormal => 'सामान्य';

  @override
  String get difficultyHard => 'कठिन';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'अभियान';

  @override
  String get quit => 'बाहर निकलें';

  @override
  String get restorePurchases => 'खरीदारी बहाल करें';

  @override
  String get locked => 'लॉक';

  @override
  String get mainMenuTooltip => 'मुख्य मेन्यू';

  @override
  String nodeLevel(int level) {
    return 'लेवल $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'लेवल $level · बॉस $ordinal';
  }

  @override
  String get nodeLockedHint => 'लॉक है। पहले पिछला नोड पूरा करें।';

  @override
  String get flyAgain => 'फिर उड़ें';

  @override
  String get launch => 'लॉन्च';

  @override
  String zoneLabel(int zone) {
    return 'ज़ोन $zone';
  }

  @override
  String get objectiveStar => 'सितारा';

  @override
  String get continueButton => 'आगे बढ़ें';

  @override
  String get replayNode => 'नोड फिर खेलें';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get nodeCleared => 'नोड पूरा';

  @override
  String get nodeFailed => 'नोड विफल';

  @override
  String get weaponTierUnlocked => 'हथियार का नया स्तर अनलॉक';

  @override
  String get onSaleInComCenter => 'कमांड सेंटर में बिक्री पर।';

  @override
  String weaponGift(String weapon) {
    return '$weapon: उपहार, हैंगर में इंतज़ार कर रहा है।';
  }

  @override
  String get requiredTasksHint =>
      'ज़रूरी काम ही नोड का फ़ैसला करते हैं। फिर उड़ें — जो कमाया, वह आपके पास रहेगा।';

  @override
  String get objClear => 'सेक्टर साफ़ करें';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दुश्मनों को मार गिराएँ',
      one: '$count दुश्मन को मार गिराएँ',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'ढाँचे को कोई नुकसान न हो';

  @override
  String objHull(int percent) {
    return '$percent% से ज़्यादा ढाँचे के साथ पूरा करें';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$weapon से $count को नष्ट करें',
      one: '$weapon से $count को नष्ट करें',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'साइड गन से $count को नष्ट करें',
      one: 'साइड गन से $count को नष्ट करें',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return '$weapon को आगे लगाकर लॉन्च करें';
  }

  @override
  String objFlyWithSide(String weapon) {
    return '$weapon को साइड माउंट पर लगाकर लॉन्च करें';
  }

  @override
  String get objBuySideGun => 'कमांड सेंटर से साइड गन खरीदें';

  @override
  String objUpgradeGenerator(int level) {
    return 'जनरेटर को लेवल $level तक अपग्रेड करें';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'आगे वाली गन को लेवल $level तक अपग्रेड करें';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'किसी साइड गन को लेवल $level तक अपग्रेड करें';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बोनस पकड़ें',
      one: '$count बोनस पकड़ें',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरी फ़ॉर्मेशन का सफ़ाया करें',
      one: '$count पूरी फ़ॉर्मेशन का सफ़ाया करें',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'किसी क्षुद्रग्रह से न टकराएँ';

  @override
  String objUnderTime(int seconds) {
    return '$seconds सेकंड में पूरा करें';
  }

  @override
  String get objStripBoss => 'कोर से पहले बॉस का हर हिस्सा नष्ट करें';

  @override
  String get joinCoopTitle => 'को-ऑप में शामिल हों';

  @override
  String get cannotSearchNetwork => 'इस नेटवर्क पर खोज नहीं हो सकती';

  @override
  String get joinHintNearby =>
      'एक ही Wi-Fi हर डिवाइस पर काम करता है। iPhone, iPad और Mac इसके बिना भी पास में एक-दूसरे को ढूँढ लेते हैं — दोनों पर पर्सनल हॉटस्पॉट बंद होना चाहिए।';

  @override
  String get joinHintWifi =>
      'दोनों खिलाड़ी एक ही Wi-Fi पर हों — पर्सनल हॉटस्पॉट भी चलेगा।';

  @override
  String noHostsYet(String hint) {
    return 'अभी कोई होस्ट नहीं। $hint';
  }

  @override
  String get lookingForHosts => 'इस Wi-Fi पर और पास में होस्ट खोजे जा रहे हैं…';

  @override
  String get hostNearby => 'पास में · Bluetooth / पीयर-टू-पीयर Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · वही Wi-Fi';
  }

  @override
  String get enterIpManually => 'IP खुद डालें';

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
    return '$name — कवच से सुरक्षित';
  }

  @override
  String get bossPartTurret => 'टरेट';

  @override
  String get bossPartShieldPod => 'कवच पॉड';

  @override
  String get bossPartThruster => 'थ्रस्टर';

  @override
  String get bossPartCannon => 'तोप';

  @override
  String sectorUnknownSpace(int level) {
    return 'सेक्टर $level — अज्ञात अंतरिक्ष';
  }

  @override
  String get player2Joined => 'खिलाड़ी 2 जुड़ गया!';

  @override
  String get player2Disconnected => 'खिलाड़ी 2 का कनेक्शन टूटा';

  @override
  String get hostDisconnected => 'होस्ट का कनेक्शन टूटा';

  @override
  String maxLevelSold(String amount) {
    return 'अधिकतम लेवल! \$$amount में बिका';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'हथियार स्तर $tier अनलॉक';
  }

  @override
  String get cheatsEnabled => 'चीट्स चालू';

  @override
  String get cheatsDisabled => 'चीट्स बंद';

  @override
  String get cheatsMaxed => 'चीट: क्रेडिट अधिकतम, सभी हथियार अनलॉक';

  @override
  String get cheats => 'चीट्स';

  @override
  String get maxCredits => 'अधिकतम क्रेडिट';

  @override
  String get sectionStats => 'आँकड़े';

  @override
  String get sectionLoadout => 'लोडआउट';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'अपग्रेड';

  @override
  String get sell => 'बेचें';

  @override
  String get buy => 'खरीदें';

  @override
  String get commandCenter => 'कमांड सेंटर';

  @override
  String get pilot => 'पायलट';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'स्कोर';

  @override
  String get nextWeapon => 'अगला हथियार';

  @override
  String pointsValue(String points) {
    return '$points अंक';
  }

  @override
  String get slotFront => 'आगे';

  @override
  String get slotLeft => 'बाएँ';

  @override
  String get slotRight => 'दाएँ';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'कवच';

  @override
  String get power => 'PWR';

  @override
  String get launchMission => 'मिशन लॉन्च करें';

  @override
  String get startMission => 'मिशन शुरू करें';

  @override
  String get continueMission => 'मिशन जारी रखें';

  @override
  String get padControlsHint =>
      '[↑↓] पंक्ति   [←→] चुनें   [A] खरीदें/अपग्रेड/बदलें   [X/Y] बेचें   [OPTIONS] मिशन जारी रखें';

  @override
  String get host => 'होस्ट करें';

  @override
  String hostingAs(String name) {
    return '$name के रूप में होस्टिंग';
  }

  @override
  String get join => 'शामिल हों';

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
  String get overload => 'ओवरलोड';

  @override
  String weaponOff(String weapon) {
    return '$weapon बंद — जनरेटर बहुत कमज़ोर';
  }

  @override
  String unlocksAt(String points) {
    return '$points अंक पर अनलॉक';
  }

  @override
  String joinConnecting(String target) {
    return '$target से कनेक्ट हो रहा है…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'होस्ट ने जवाब नहीं दिया: $reason।\n\nदोनों खिलाड़ी एक ही Wi-Fi पर हों (पर्सनल हॉटस्पॉट भी चलेगा) और होस्ट ने होस्ट करें दबाया हो। पता जाँचें और फिर कोशिश करें।';
  }

  @override
  String get lanJoinNoAnswer => 'कोई जवाब नहीं';

  @override
  String objBossUnder(int seconds) {
    return 'बॉस के आने के $seconds सेकंड के भीतर उसका कोर नष्ट करें';
  }

  @override
  String get sectionHangar => 'हैंगर';

  @override
  String get sectionVault => 'तिजोरी';

  @override
  String get rackSide => 'साइड';

  @override
  String get rackHull => 'ढाँचा';

  @override
  String get rarityCommon => 'सामान्य';

  @override
  String get rarityRare => 'दुर्लभ';

  @override
  String get rarityMythic => 'पौराणिक';

  @override
  String get curse => 'श्राप';

  @override
  String get modFit => 'लगाएँ';

  @override
  String get modUnfit => 'हटाएँ';

  @override
  String get modForge => 'भट्ठी';

  @override
  String get forgeHint =>
      'एक ही दुर्लभता के 3 चुनें और अगली दुर्लभता का 1 गढ़ें';

  @override
  String get vaultEmpty =>
      'अभी कोई मॉड नहीं। सभी सितारों के साथ नोड पूरा करें, बॉस को जल्दी हराएँ या अंतहीन मोड में बॉस को गिराएँ।';

  @override
  String modNeeds(String families) {
    return '$families के साथ काम करता है';
  }

  @override
  String get modRackFull => 'रैक भरा है';

  @override
  String get modAlreadyFitted => 'पहले से लगा है';

  @override
  String get modWrongRack => 'इस रैक में फ़िट नहीं होता';

  @override
  String modsSpilled(int n) {
    return '$n मॉड तिजोरी में वापस';
  }

  @override
  String get hullLocked => 'लॉक';

  @override
  String hullUnlockBoss(int n) {
    return 'अभियान बॉस $n को हराएँ';
  }

  @override
  String get hullUnlockFinish => 'अभियान पूरा करें या सेक्टर 30 तक पहुँचें';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'HIT';

  @override
  String get perkNone => 'मानक यान';

  @override
  String get perkAfterimage => 'स्थिर रहें: शॉट ×1.5';

  @override
  String get perkBulwark => 'कवच के पार का नुकसान आधा';

  @override
  String get perkOverclock => 'क्षमता के 130 % तक फ़ायर, धीमे';

  @override
  String get perkBattery => 'एक मुफ़्त गन ड्रोन साथ उड़ता है';

  @override
  String get rewardTitle => 'इनाम';

  @override
  String newHull(String name) {
    return 'नया ढाँचा: $name';
  }

  @override
  String get socketEmpty => 'खाली';

  @override
  String fxStreams(int n) {
    return '$n समानांतर धाराएँ';
  }

  @override
  String fxFan(int n) {
    return '$n शॉट का पंखा';
  }

  @override
  String fxSalvo(int n) {
    return '$n शॉट की बौछार';
  }

  @override
  String fxFireRate(String x) {
    return 'फ़ायर दर ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'नुकसान ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'शॉट की गति ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'शॉट का आकार ×$x';
  }

  @override
  String fxPower(String x) {
    return 'ऊर्जा खपत ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'होमिंग +$n';
  }

  @override
  String fxPierce(int n) {
    return '$n लक्ष्यों के आर-पार';
  }

  @override
  String get fxPierceAll => 'हर चीज़ के आर-पार';

  @override
  String fxCrit(int pct, String x) {
    return '×$x नुकसान की $pct % संभावना';
  }

  @override
  String fxBossCrit(String x) {
    return 'बॉस पर ×$x क्रिट';
  }

  @override
  String fxFork(int n) {
    return 'मार गिराने पर $n शॉट बिखरते हैं';
  }

  @override
  String get fxChain => 'बिखरे शॉट फिर बिखरते हैं';

  @override
  String get fxSplit => 'लगने पर दो में बँटता है';

  @override
  String get fxFrost => 'वार दुश्मनों को धीमा करते हैं';

  @override
  String get fxCrossfire => 'साइड गन अंदर की ओर झुकती हैं';

  @override
  String get fxRearguard => 'साइड गन पीछे भी फ़ायर करती हैं';

  @override
  String get fxOrbit => 'शॉट लहराते हैं';

  @override
  String fxBounce(int n) {
    return 'दीवारों से $n× उछलता है';
  }

  @override
  String get fxBounceTop => '…और ऊपर से भी';

  @override
  String get fxOverdrive => 'ऊर्जा के कर्ज़ पर फ़ायर';

  @override
  String get fxReactor => 'क्षमता से ऊपर की गन भी फ़ायर करती हैं, धीरे';

  @override
  String fxGenPower(String x) {
    return 'जनरेटर रीचार्ज ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'जनरेटर क्षमता ×$x';
  }

  @override
  String get fxSurge => 'भरा जनरेटर: शॉट ×2';

  @override
  String fxSiphon(int pct) {
    return 'मार गिराने से $pct % ऊर्जा वापस';
  }

  @override
  String fxHp(String x) {
    return 'ढाँचा ×$x';
  }

  @override
  String fxShield(String x) {
    return 'कवच ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'कवच पुनर्जनन ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'मार गिराने से $n HP ठीक';
  }

  @override
  String get fxMagnet => 'बोनस खींचता है';

  @override
  String get fxMagnetAll => 'हर बोनस खींचता है';

  @override
  String fxReflect(int pct) {
    return 'कवच से $pct % शॉट वापस लौटते हैं';
  }

  @override
  String get fxReflectGuided => 'लौटे शॉट खुद निशाना ढूँढते हैं';

  @override
  String fxGhost(String sec) {
    return 'ढाँचे पर वार के बाद $sec सेकंड तक अछूता';
  }

  @override
  String get fxNova => 'कवच टूटे तो पूरी स्क्रीन पर धमाका';

  @override
  String fxAgility(String x) {
    return 'फुर्ती ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'हिटबॉक्स ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'क्रेडिट ×$x';
  }

  @override
  String fxScore(String x) {
    return 'स्कोर ×$x';
  }

  @override
  String get fxSatellite => 'एक गन ड्रोन साथ उड़ता है';

  @override
  String get fxTimewarp => 'ढाँचे पर वार समय को धीमा करता है';

  @override
  String get fxGambler => 'हर शॉट एक बेतरतीब हथियार';

  @override
  String get vaultAll => 'सभी';

  @override
  String get sigilMissUnknown => 'अज्ञात आकार';

  @override
  String get sigilMissTooSlow => 'बहुत धीमा';

  @override
  String get sigilMissSkippedDot => 'एक बिंदु छूट गया';

  @override
  String get sigilMissLeftRimEarly => 'बहुत जल्दी छोड़ा';

  @override
  String get sigilMissWrongDirection => 'उल्टा बनाया';

  @override
  String get sigilMissWrongLayer => 'गलत शोल्डर बटन';

  @override
  String get sigilDry => 'पर्याप्त चार्ज नहीं';

  @override
  String get sigilBusy => 'पिछला अभी चल रहा है';

  @override
  String get arena => 'अखाड़ा';

  @override
  String get arenaBossParts => 'बॉस के हिस्से';

  @override
  String get arenaBareCore => 'खुला कोर';

  @override
  String get arenaCompanions => 'साथी';

  @override
  String get arenaCharge => 'चार्ज';

  @override
  String get arenaChargeNormal => 'सामान्य';

  @override
  String get arenaSpeed => 'दुनिया की गति';

  @override
  String get arenaDrill => 'अभ्यास';

  @override
  String get arenaFreePlay => 'फ्री प्ले';

  @override
  String get arenaFight => 'लड़ो';

  @override
  String get arenaNewBoss => 'नया बॉस';

  @override
  String get arenaLeave => 'अखाड़ा छोड़ें';

  @override
  String get arenaHint =>
      'बॉस मरते ही वापस आ जाता है। यहाँ कुछ भी सेव नहीं होता।';

  @override
  String get arenaColCast => 'प्रयोग';

  @override
  String get arenaColMiss => 'चूक';

  @override
  String get arenaColAvg => 'औसत';

  @override
  String get arenaColBest => 'सर्वश्रेष्ठ';

  @override
  String get arenaColTime => 'सबसे तेज़';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'बॉस $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'पैड: सिजिल';

  @override
  String get padSchemeClassic => 'पैड: क्लासिक';

  @override
  String get padSouthpawOn => 'बाएँ हाथ वाला: चालू';

  @override
  String get padSouthpawOff => 'बाएँ हाथ वाला: बंद';

  @override
  String get sigilDescHop => 'फ्लिक की दिशा में तेज़ छलांग';

  @override
  String get sigilDescSidestep => 'मैदान के पार लंबा साइड-स्टेप';

  @override
  String get sigilDescStrike => 'तीन भारी शॉट के साथ आगे झपट्टा, फिर वापस';

  @override
  String get sigilDescRetreat => 'पीछे हटो जबकि कवरिंग फ़ायर आगे जाता है';

  @override
  String get sigilDescDash => 'आग के बीच तिरछा डैश, बीच में अछूता';

  @override
  String get sigilDescRoll => 'बगल में बैरल रोल, अछूता';

  @override
  String get sigilDescShadow => 'निकटतम दुश्मन के नीचे लॉक होकर फ़ायर करते रहो';

  @override
  String get sigilDescEcho =>
      'एक छाया आपके पिछले दो सेकंड आधे नुकसान पर दोहराती है';

  @override
  String get sigilDescLoop => 'ऊपर से लूप: शॉट आपके नीचे से गुज़रते हैं';

  @override
  String get sigilDescSlalom => 'पंखे जैसे फ़ायर के साथ मैदान में S-मोड़';

  @override
  String get sigilDescCorkscrew =>
      'चारों ओर फ़ायर करते हुए आगे कॉर्कस्क्रू, अछूता';

  @override
  String get sigilDescSnapshot => 'फ्लिक की दिशा में एक भारी शॉट';

  @override
  String get sigilDescBroadside => 'दोनों किनारों से बौछार';

  @override
  String get sigilDescVolley => 'आगे पाँच चार्ज्ड किरणें';

  @override
  String get sigilDescCaltrop => 'एक माइन गिराओ जो शॉट निगलकर फटती है';

  @override
  String get sigilDescFrenzy => 'कुछ सेकंड हथियार तेज़ी से चलते हैं';

  @override
  String get sigilDescStasis => 'दुश्मन और उनके शॉट आधी गति पर';

  @override
  String get sigilDescHalo =>
      'कवच चार गुना तेज़ चार्ज होता है और कुछ पार नहीं होता';

  @override
  String get sigilDescRadial => 'सोलह शॉट का घेरा';

  @override
  String get sigilDescStorm => 'हर हथियार पूरी ताकत से, मुफ़्त';

  @override
  String get sigilDescPing => 'साथी फ्लिक की दिशा में फ़ायर केंद्रित करते हैं';

  @override
  String get sigilDescWingman => 'जिस ओर बनाया उस किनारे पर विंगमैन बुलाओ';

  @override
  String get sigilDescHunter => 'एक शिकारी बुलाओ जो आगे उड़कर निशाने चुनता है';

  @override
  String get sigilDescWarden => 'एक रक्षक बुलाओ जो आपके शॉट झेलता है';

  @override
  String get sigilDescFormation => 'साथी चौड़े और वेज फ़ॉर्मेशन में बदलते हैं';

  @override
  String get sigilDescWhirl => 'साथी आपके चारों ओर घूमकर शॉट निगलते हैं';

  @override
  String get sigilDescSacrifice =>
      'साथी गोता लगाकर फटते हैं और चार्ज लौटाते हैं';

  @override
  String get grimoire => 'ग्रिमोयर';

  @override
  String get grimoireHint =>
      'दायाँ स्टिक से बनाएँ। ARMS के लिए LB, WING के लिए RB, दोनों MEGA BLAST के लिए।';

  @override
  String sigilCost(int cost) {
    return 'कीमत $cost';
  }

  @override
  String get sigilUntouchable => 'अछूता';

  @override
  String get lessonWatch => 'देखो';

  @override
  String get lessonTrace => 'ट्रेस करो';

  @override
  String get lessonSlow => 'धीमा';

  @override
  String get lessonLive => 'पूरी गति';

  @override
  String get lessonStreak => 'लगातार पाँच';

  @override
  String get lessonLearned => 'सीख लिया';

  @override
  String lessonTempo(int pct) {
    return 'टेम्पो $pct %';
  }

  @override
  String get hintHop => 'दायाँ स्टिक फ्लिक करें';

  @override
  String get hintLoop => 'एक घेरा बनाओ: आप शॉट के ऊपर उड़ते हो';

  @override
  String get hintStream => 'LT दबाओ: दो या तीन धाराएँ';

  @override
  String get arenaKata => 'काता';

  @override
  String get arenaKataOff => 'कोई नहीं';

  @override
  String kataNext(String sigil, String secs) {
    return 'अगला $sigil $secs s में';
  }

  @override
  String get arenaGauntlet => 'चुनौती';

  @override
  String get arenaOn => 'चालू';

  @override
  String get arenaOff => 'बंद';

  @override
  String gauntletRating(int rating, int best) {
    return 'रेटिंग $rating · सर्वश्रेष्ठ $best';
  }

  @override
  String get duelWarning => 'चेतावनी';

  @override
  String get duelHintPad1 => 'दायाँ स्टिक निशाना लगाकर फ़ायर करता है';

  @override
  String get duelHintPad2Rt =>
      'RT, LB या RB दबाए रखें: दायाँ स्टिक सिजिल बनाता है';

  @override
  String get duelHintPad2Lt =>
      'LT, LB या RB दबाए रखें: दायाँ स्टिक सिजिल बनाता है';

  @override
  String get duelHintClassic =>
      'बायाँ स्टिक उड़ाता है · B, RB या RT नाक की दिशा में फ़ायर';

  @override
  String get duelHintKeys1 => 'तीर निशाना और फ़ायर · WASD उड़ाता है';

  @override
  String get duelHintKeys2 =>
      'स्पेस नाक की दिशा में फ़ायर · न्यूमपैड सिजिल बनाता है';

  @override
  String get arenaDuelBinding => 'द्वंद्व मुद्रा';

  @override
  String get duelBindingRt => 'RT + स्टिक';

  @override
  String get duelBindingLt => 'LT + स्टिक';

  @override
  String get arenaDuelFrame => 'पैड का आगे';

  @override
  String get duelFrameNose => 'नाक';

  @override
  String get duelFrameUp => 'ऊपर';

  @override
  String get arenaDuelAimFires => 'निशाना = फ़ायर';

  @override
  String get duelCutInFirst => 'बॉस क्लोज़-अप: पहली बार';

  @override
  String get duelCutInAlways => 'बॉस क्लोज़-अप: हमेशा';

  @override
  String get duelCutInNever => 'बॉस क्लोज़-अप: कभी नहीं';

  @override
  String get arenaDuelDrill => 'द्वंद्व अभ्यास';

  @override
  String get duelDrillOff => 'कोई नहीं';

  @override
  String get duelDrillAim => 'निशाना और फ़ायर';

  @override
  String get duelDrillAimHow => 'दायाँ स्टिक बॉस की ओर करें और मारें';

  @override
  String get duelDrillHold => 'नाक थामो';

  @override
  String get duelDrillHoldHow => 'मुद्रा बटन दबाकर उड़ो: नाक अपनी जगह रहती है';

  @override
  String get duelDrillDraw => 'आगे बनाओ';

  @override
  String get duelDrillDrawHow => 'मुद्रा में, बॉस की ओर सिजिल बनाओ';

  @override
  String get duelDrillTurn => 'मुड़ो';

  @override
  String get duelDrillTurnHow => 'बॉस नीचे है: नाक घुमाओ और मारो';

  @override
  String get duelDrillDone => 'हो गया';

  @override
  String get swapHint => 'दो उँगलियाँ रखो तो दूसरे सेट के हथियार चलेंगे';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: ज़्यादा ताक़तवर गोलियाँ';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: ढाँचा ठीक हुआ';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount कवच, जल्दी रिचार्ज होता है';
  }

  @override
  String get pickupGenerator => 'बेहतर जनरेटर: हथियारों को ज़्यादा ऊर्जा';

  @override
  String pickupCredits(String amount) {
    return '+$amount क्रेडिट, ComCenter में ख़र्च करो';
  }

  @override
  String get tutPickupWeapon =>
      'हथियार पिकअप लेवल बढ़ाते हैं: ज़्यादा नुकसान, तेज़ फ़ायर';

  @override
  String get tutPickupHealth =>
      'मरम्मत पिकअप हल ठीक करते हैं; स्वस्थ होने पर अधिकतम HP बढ़ाते हैं';

  @override
  String get tutPickupShield =>
      'शील्ड हल से पहले वार झेलती है और खुद रिचार्ज होती है';

  @override
  String get tutPickupGenerator =>
      'जनरेटर हथियार चलाता है: ज़्यादा पावर, ज़्यादा हथियार चालू';

  @override
  String get tutPickupCredits =>
      'राउंड के बीच ComCenter में क्रेडिट से हथियार और अपग्रेड खरीदें';

  @override
  String get tutBoss =>
      'BOSS! इसकी सेहत ऊपर की पट्टी है। चलते रहें, फ़ायर करते रहें';

  @override
  String get tutLowHp => 'हल कमज़ोर! मरम्मत पिकअप या ComCenter इसे ठीक करेगा';

  @override
  String get tutGenStarved =>
      'हथियारों को जनरेटर से ज़्यादा पावर चाहिए: इसे अपग्रेड करें';

  @override
  String get tutCanAfford =>
      'आप अपग्रेड खरीद सकते हैं: इस राउंड के बाद ComCenter देखें';

  @override
  String get tutFly =>
      'उड़ने के लिए खींचें। उंगली रखने तक हथियार फ़ायर करते हैं';

  @override
  String get introCollect => 'दुश्मनों के गिराए आइकन पकड़ें';

  @override
  String get introShop => 'राउंड के बीच ComCenter में क्रेडिट खर्च करें';

  @override
  String get objBoss => 'लक्ष्य: लहरों से बचें और बॉस को हराएँ';

  @override
  String get objSurvive => 'लक्ष्य: लहरों से बचें';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits क्रेडिट · $kills किल';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'सबसे अच्छा हथियार: $weapon';
  }

  @override
  String get deathBoss => 'बॉस के वार भारी हैं: मज़बूत शील्ड समय देती है';

  @override
  String get deathShield =>
      'ComCenter में शील्ड अपग्रेड करें: यह हल से पहले वार झेलती है';

  @override
  String get deathGuns => 'मज़बूत हथियार नुकसान से पहले लहरें साफ़ करते हैं';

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
      '[↑↓] पंक्ति   [←→] चुनें   [ENTER] खरीदें/अपग्रेड/बदलें   [DEL] बेचें   [ESC] जारी रखें';

  @override
  String get swapHintMouse =>
      'दूसरे हथियारों से फ़ायर करने के लिए माउस का दायाँ बटन या Shift दबाए रखें';

  @override
  String get tutFlyMouse =>
      'उड़ने के लिए माउस हिलाएँ। फ़ायर करने के लिए बायाँ बटन दबाए रखें';

  @override
  String get grimoireHintKeys =>
      'आकृतियाँ न्यूमपैड पर या U I O / J K L / M , . पर टाइप करें। ARMS के लिए Shift, WING के लिए Ctrl, MEGA BLAST के लिए दोनों दबाएँ।';

  @override
  String get hintHopKeys =>
      'न्यूमपैड की एक कुंजी दबाएँ: आप उसी ओर छलाँग लगाते हैं';

  @override
  String get hintLoopKeys =>
      'न्यूमपैड पर एक गोला टाइप करें: आप गोलियों के ऊपर से उड़ते हैं';

  @override
  String get hintStreamKeys => 'E दबाएँ: दो या तीन धाराएँ। Q घटाता है';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'फिर से खेलें';

  @override
  String get hintWeapon => 'हथियार';

  @override
  String get hintAction => 'क्रिया';

  @override
  String get hintConfirm => 'पुष्टि';

  @override
  String get hintHold => 'दबाए रखें';

  @override
  String get hintArea => 'अनुभाग';

  @override
  String get hintScroll => 'स्क्रॉल';

  @override
  String missingCredits(String amount) {
    return '$amount क्रेडिट कम हैं';
  }

  @override
  String get newBadge => 'नया';

  @override
  String get skinOwned => 'आपका है';

  @override
  String get skinActive => 'सक्रिय';

  @override
  String get modeEndless => 'अंतहीन';

  @override
  String get changeSkin => 'स्किन बदलें';

  @override
  String get hintApplyResume => 'लगाएँ और जारी रखें';

  @override
  String get hintBack => 'वापस';

  @override
  String get hintMode => 'मोड';

  @override
  String objSigilRow(String name, int count) {
    return '$name लगातार $count बार इस्तेमाल करें';
  }

  @override
  String get newSigil => 'नया सिजिल';

  @override
  String lessonStart(String name) {
    return 'प्रशिक्षण: $name';
  }

  @override
  String get lessonAgain => 'पाठ दोबारा';

  @override
  String get lessonNext => 'आगे';

  @override
  String sigilLocked(int mission) {
    return 'अभी नहीं सीखा: मिशन $mission के बाद';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · मुफ़्त';
  }

  @override
  String practiceDone(String name) {
    return '$name: हो गया!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'बायाँ स्टिक उड़ाता है। लगातार फ़ायर के लिए $trigger दबाए रखें';
  }

  @override
  String get guideHopJax => 'Hop! बस एक फ्लिक, और कुछ नहीं।';

  @override
  String get guideHopMira => 'इससे सस्ता बचाव कोई नहीं।';

  @override
  String get guideCharge =>
      'सिजिल चार्ज खर्च करते हैं। जनरेटर की बची पावर उसे भरती है।';

  @override
  String get guideSidestepJax => 'Sidestep, एक आड़ी रेखा।';

  @override
  String get guideSidestepMira => 'आधे सेकंड में आधी स्क्रीन पार।';

  @override
  String get guideDrawHop => 'आपकी बारी। दायाँ स्टिक फ्लिक करें, जिधर मन हो।';

  @override
  String get guideDrawHopKeys =>
      'आपकी बारी। न्यूमपैड की कोई एक कुंजी दबाएँ, दिशा आपकी।';

  @override
  String get guideDrawAgain => 'अभी नहीं। रेखा पर चलें और फिर कोशिश करें।';

  @override
  String get guideRulesRow => 'अब असली खेल: लगातार तीन बार।';

  @override
  String get guideRulesReset =>
      'चूक हुई या बीच में दूसरा सिजिल बना, तो फिर शून्य से।';

  @override
  String get guideRulesMission =>
      'अगला मिशन भी लगातार तीन माँगेगा। तीन नहीं, तो आगे नहीं।';

  @override
  String get guideRulesFree =>
      'नियम यही हैं। जब तक न हो जाए, चार्ज खर्च नहीं होगा।';

  @override
  String get guideRulesAgain => 'नियम वही: यहाँ भी, और अगले मिशन में भी।';

  @override
  String get guideGo => 'चलिए!';

  @override
  String guideHit(int count) {
    return 'ये हुए $count!';
  }

  @override
  String get guideSlip => 'चूक हो गई। वापस शून्य पर।';

  @override
  String get guideOther => 'बीच में दूसरा सिजिल। वापस शून्य पर।';

  @override
  String get guideDoneJax => 'लगातार तीन। अब यह आपका है।';

  @override
  String get guideDoneMira => 'अगले मिशन में फिर यही। मैदान में मिलते हैं।';

  @override
  String get newCampaign => 'नया अभियान';

  @override
  String get newCampaignConfirm => 'सारी प्रगति मिट जाएगी। फिर दबाएँ';

  @override
  String objLayerRow(String name, int count) {
    return 'कोई भी $name सिजिल लगातार $count बार इस्तेमाल करें';
  }

  @override
  String objPing(int count) {
    return 'साथी बुलाएँ, फिर लगातार $count बार PING करें';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: $count बार तीसरा गियर लगाएँ';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: $count शॉट बिल्कुल पास से गुज़रने दें';
  }

  @override
  String objChain(int count) {
    return 'FLOW: $count अलग-अलग सिजिल जोड़ें';
  }

  @override
  String get objFlowS => 'FLOW S तक पहुँचें';

  @override
  String get objMega => 'MEGA BLAST दागें';

  @override
  String objThrough(int count) {
    return 'एक ही LOOP में $count शॉट के ऊपर से उड़ें';
  }

  @override
  String get newSkill => 'नया कौशल';

  @override
  String get campaignTeaches =>
      'अभियान अब सिजिल एक-एक करके सिखाता है। पूरे हो चुके मिशनों के सिजिल सीखे हुए माने जाएँगे।';

  @override
  String get guideDrawShape => 'आपकी बारी। दाएँ स्टिक से यह आकार बनाएँ।';

  @override
  String get guideDrawShapeKeys =>
      'आपकी बारी। न्यूमपैड पर इसके बिंदु दबाएँ, एक सिरे से दूसरे तक।';

  @override
  String guideDrawHeld(String button) {
    return 'आपकी बारी। $button दबाए रखें और बनाएँ।';
  }

  @override
  String guideArmsJax(String button) {
    return '$button दबाए रखें, और बनेगा Arms का सिजिल।';
  }

  @override
  String get guideArmsMira => 'वही आकार, वही सोच। पर अब यह हमला करता है।';

  @override
  String guideWingJax(String button) {
    return 'Wing की परत के लिए $button दबाए रखें।';
  }

  @override
  String get guideWingMira => 'वहाँ आप अकेले नहीं। Wing साथियों को बुलाता है।';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream। फ़ायर करते हुए $button दबाएँ।';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream। E गियर बढ़ाता है, Q घटाता है।';

  @override
  String get guideOverstreamMira =>
      'दो धाराएँ, फिर तीन। कीमत आपका जनरेटर चुकाता है।';

  @override
  String guideFocusJax(String button) {
    return 'Focus। $button दबाए रखें।';
  }

  @override
  String get guideFocusMira =>
      'गति घटती है, हिटबॉक्स दिखता है। बाल-बाल बचने पर चार्ज मिलता है।';

  @override
  String get guideFlowJax => 'Flow। एक ही सिजिल दो बार कभी नहीं।';

  @override
  String get guideFlowMira =>
      'हर नया सिजिल ग्रेड बढ़ाता है: ज़्यादा स्कोर, ज़्यादा चार्ज।';

  @override
  String guideBreakMira(String button) {
    return 'इरादा बदल गया? $button सिजिल को रोक देता है।';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast। $button दबाए रखें और इंतज़ार करें।';
  }

  @override
  String get guideMegaMira => 'कवच और जनरेटर, सब एक किरण में। छोड़ें और फ़ायर।';

  @override
  String get guideThroughJax => 'एक तरकीब: शॉट की दीवार के ठीक ऊपर से Loop।';

  @override
  String get guideThroughMira =>
      'नीचे से गुज़रता हर शॉट चार्ज देता है। पाँच में आधा Loop वसूल।';

  @override
  String get guideFirstSJax => 'आखिरी तरकीब: S तक सबसे सस्ता रास्ता।';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'फ्लिक। $arms और फ्लिक। $wing और फ्लिक। यही चक्कर तीन बार।';
  }

  @override
  String get guideFinaleJax => 'बस, यही सब था। आपका ग्रिमोयर पूरा हुआ।';

  @override
  String get guideFinaleMira =>
      'अखाड़ा और चुनौती खुल गए हैं। जाइए, जलवा दिखाइए।';

  @override
  String get guideDuelJax => 'बॉस! यह आमने-सामने की टक्कर है।';

  @override
  String get guideDuelMira =>
      'यान की नाक अब घूमती है। निशाना दाएँ स्टिक से साधें।';

  @override
  String get guideDuelMiraKeys =>
      'यान की नाक अब घूमती है। निशाना तीर वाली कुंजियों से साधें।';

  @override
  String guideDuelDraw(String button) {
    return 'सिजिल बनाने के लिए $button दबाए रखें। जिधर निशाना, उधर आगे।';
  }

  @override
  String get guideDuelDrawKeys =>
      'सिजिल पहले की तरह टाइप करें। जिधर निशाना, उधर आगे।';

  @override
  String get guideRulesNext => 'अगला मिशन भी आपसे यही माँगेगा।';

  @override
  String get guideRulesStar => 'अगले मिशन में यह सितारा है, ज़रूरी नहीं।';

  @override
  String guideGoLayer(String button) {
    return 'चलिए! $button के साथ कोई भी तीन, लगातार।';
  }

  @override
  String guideGoPing(String button) {
    return 'एक साथी बुलाएँ। फिर $button और फ्लिक, लगातार तीन बार।';
  }

  @override
  String get guideGoGear => 'पूरा अंत तक दबाएँ, तीन बार। बीच में छोड़ते जाएँ।';

  @override
  String get guideGoGearKeys => 'तीसरे गियर तक, तीन बार। बीच में गियर घटाएँ।';

  @override
  String get guideGoGraze => 'दबाए रखें, और तीन शॉट छूकर निकलने दें।';

  @override
  String get guideGoChain => 'तीन अलग-अलग, एक के तुरंत बाद एक!';

  @override
  String get guideGoMega => 'एक ही काफ़ी है। छोड़ दीजिए!';

  @override
  String get guideGoThrough => 'दीवार आ रही है। Loop!';

  @override
  String get guideGoFirstS => 'आपकी बारी, सीधे S तक!';

  @override
  String get guideAlone => 'सुनने वाला कोई नहीं। पहले एक साथी बुलाएँ।';

  @override
  String get guideBroken => 'कड़ी टूट गई। फिर से शुरू करें।';

  @override
  String get guideDoneSystem => 'यही तो। अब यह आपका है।';

  @override
  String get guideStrikeJax => 'Strike, पीछे से आगे!';

  @override
  String get guideStrikeMira => 'आगे झपट्टा, तीन भारी शॉट, और वापस।';

  @override
  String get guideRetreatJax => 'Retreat, आगे से पीछे।';

  @override
  String get guideRetreatMira => 'पीछे हटें, पर हथियार बोलते रहें।';

  @override
  String get guideDashJax => 'Dash, कोने से कोने तक।';

  @override
  String get guideDashMira =>
      'सीधे उनकी आग के बीच से। आधे रास्ते में कुछ नहीं लगता।';

  @override
  String get guideRollJax => 'Roll, चौथाई घेरा।';

  @override
  String get guideRollMira => 'बैरल रोल। गोलियाँ आर-पार निकल जाती हैं।';

  @override
  String get guideShadowJax => 'Shadow, ऊपर से आधा घेरा।';

  @override
  String get guideShadowMira =>
      'यह आपको निकटतम दुश्मन के नीचे लॉक कर फ़ायर चालू रखता है।';

  @override
  String get guideEchoJax => 'Echo, नीचे से आधा घेरा।';

  @override
  String get guideEchoMira =>
      'छाया यान आपके पिछले दो सेकंड दोहराता है। दोगुनी फ़ायरिंग।';

  @override
  String get guideLoopJax => 'Loop! एक पूरा घेरा।';

  @override
  String get guideLoopMira =>
      'ऊपर उठें और पार। उनके शॉट नीचे से निकल जाते हैं।';

  @override
  String get guideSlalomJax => 'Slalom: Z बनाएँ।';

  @override
  String get guideSlalomMira =>
      'मैदान के पार S-मोड़, और पंखे जैसा फैलता फ़ायर।';

  @override
  String get guideCorkscrewJax => 'और अब Corkscrew, दो पूरे घेरे!';

  @override
  String get guideCorkscrewMira =>
      'घूमते हुए आगे, हर तरफ़ फ़ायर, और आपको कुछ छू नहीं सकता।';

  @override
  String get guideSnapshotMira => 'एक भारी शॉट, ठीक उधर जिधर आप फ्लिक करें।';

  @override
  String get guideBroadsideMira =>
      'दोनों बाज़ुओं से फ़ायर। बगल से आते झुंडों का इलाज।';

  @override
  String get guideVolleyJax => 'Volley, पीछे से आगे।';

  @override
  String get guideVolleyMira =>
      'आगे पाँच चार्ज्ड किरणें। बॉस को यही पिघलाती हैं।';

  @override
  String get guideCaltropMira => 'एक माइन जो शॉट निगलती है, फिर फट जाती है।';

  @override
  String get guideFrenzyJax => 'Frenzy, चौथाई घेरा।';

  @override
  String get guideFrenzyMira =>
      'तीन सेकंड तेज़ फ़ायर। नई लहर पर इस्तेमाल करें।';

  @override
  String get guideStasisJax => 'Stasis! ऊपर से आधा घेरा।';

  @override
  String get guideStasisMira =>
      'सब कुछ आधी गति पर। साँस लें, निशाना साधें, बच निकलें।';

  @override
  String get guideHaloJax => 'Halo, नीचे से आधा घेरा।';

  @override
  String get guideHaloMira =>
      'कुछ पार नहीं होता, और कवच चार गुना तेज़ भरता है।';

  @override
  String get guideRadialJax => 'Radial: एक पूरा घेरा।';

  @override
  String get guideRadialMira =>
      'सोलह शॉट का घेरा। दुश्मनों से घिरे हैं? ज़्यादा देर नहीं।';

  @override
  String get guideStormJax => 'और अब सबसे बड़ा। Storm, दो पूरे घेरे!';

  @override
  String get guideStormMira =>
      'हर हथियार पूरी ताकत से, वह भी मुफ़्त। देखिए तो ज़रा!';

  @override
  String get guideWingmanJax => 'Wingman! एक आड़ी रेखा।';

  @override
  String get guideWingmanMira =>
      'जिस ओर रेखा खींचें, विंगमैन उसी तरफ़ आ जुड़ता है।';

  @override
  String get guideHunterMira =>
      'यह आगे उड़ता है और आपके लिए निशाने मार गिराता है।';

  @override
  String get guideWardenMira => 'आपका बॉडीगार्ड। आप पर आते शॉट यह खा जाता है।';

  @override
  String get guidePingJax => 'Ping, बस एक फ्लिक।';

  @override
  String get guidePingMira =>
      'सारे साथी वहीं फ़ायर करते हैं जिधर आप इशारा करें।';

  @override
  String get guideFormationMira => 'मैदान ढकने को चौड़ा, चीरकर निकलने को वेज।';

  @override
  String get guideWhirlJax => 'Whirl, एक पूरा घेरा।';

  @override
  String get guideWhirlMira =>
      'साथी आपके चारों ओर घूमकर आते शॉट निगल जाते हैं।';

  @override
  String get guideSacrificeJax => 'और अब Sacrifice, नीचे से आधा घेरा।';

  @override
  String get guideSacrificeMira =>
      'वे गोता लगाकर फटते हैं, और आपका चार्ज लौट आता है।';

  @override
  String get bossFight => 'बॉस से लड़ाई';

  @override
  String get bossFightWon => 'सभी बॉस हारे';

  @override
  String get bossFightBuild => 'पूरे गेम में ऐसे जहाज़ आप खुद बनाते हैं।';

  @override
  String get demoEndTitle => 'डेमो समाप्त';

  @override
  String get demoFullGame =>
      'पूरे गेम में सभी 20 मिशन, सभी स्किन, अखाड़ा और को-ऑप हैं। आपकी प्रगति बनी रहेगी।';

  @override
  String get demoGetFull => 'पूरा गेम पाएँ';

  @override
  String get demoLocked => 'पूरा गेम';
}

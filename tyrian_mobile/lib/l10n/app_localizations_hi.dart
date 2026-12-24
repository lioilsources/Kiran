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
  String get webDemoReplay => 'PLAY AGAIN';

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
    return 'Use $name $count times in a row';
  }

  @override
  String get newSigil => 'NEW SIGIL';

  @override
  String lessonStart(String name) {
    return 'TRAINING: $name';
  }

  @override
  String get lessonAgain => 'LESSON AGAIN';

  @override
  String get lessonNext => 'NEXT';

  @override
  String sigilLocked(int mission) {
    return 'not learned yet: after mission $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · free';
  }

  @override
  String practiceDone(String name) {
    return '$name: done!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Left stick flies. Hold $trigger to keep firing';
  }

  @override
  String get guideHopJax => 'Hop! A flick, nothing more.';

  @override
  String get guideHopMira => 'The cheapest dodge there is.';

  @override
  String get guideCharge =>
      'Sigils cost charge. Spare generator power refills it.';

  @override
  String get guideSidestepJax => 'Sidestep, a line across.';

  @override
  String get guideSidestepMira => 'Half the screen in half a second.';

  @override
  String get guideDrawHop =>
      'Your turn. Flick the right stick, any way you like.';

  @override
  String get guideDrawHopKeys =>
      'Your turn. Tap one numpad key, any direction.';

  @override
  String get guideDrawSidestep =>
      'Your turn. Draw this line with the right stick.';

  @override
  String get guideDrawSidestepKeys =>
      'Your turn. Tap the three dots on the numpad, end to end.';

  @override
  String get guideDrawAgain => 'Not quite. Follow the line and try again.';

  @override
  String get guideRulesRow => 'Now for real: three in a row.';

  @override
  String get guideRulesReset =>
      'Slip, or draw another sigil in between, and you start over.';

  @override
  String get guideRulesMission =>
      'The next mission wants three in a row too. No three, no way on.';

  @override
  String get guideRulesFree =>
      'Those are the rules. Until you make it, they cost no charge.';

  @override
  String get guideRulesAgain =>
      'Same rules: here, and again in the next mission.';

  @override
  String get guideGo => 'Go!';

  @override
  String guideHit(int count) {
    return 'That\'s $count!';
  }

  @override
  String get guideSlip => 'A slip. Back to zero.';

  @override
  String get guideOther => 'Another sigil in between. Back to zero.';

  @override
  String get guideDoneJax => 'Three in a row. It\'s yours now.';

  @override
  String get guideDoneMira =>
      'Same again in the next mission. See you in the field.';

  @override
  String get newCampaign => 'NEW CAMPAIGN';

  @override
  String get newCampaignConfirm => 'ALL PROGRESS WILL BE LOST. PRESS AGAIN';
}

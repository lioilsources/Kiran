// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get ok => 'TAMAM';

  @override
  String get cancel => 'İPTAL';

  @override
  String get connect => 'BAĞLAN';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return '$hostName ile bağlantı kurulamadı';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Sunucu görünüyordu ama bağlantı kurulamadı.\n\nYakındaki oyun eşler arası Wi-Fi gerektirir; iOS, Kişisel Erişim Noktası açıkken bunu kapatır. İki cihazda da erişim noktasını kapatıp tekrar deneyin ya da iki cihazı aynı Wi-Fi ağına bağlayın.';

  @override
  String get gameOverCampaign =>
      'Görev başarısız — donanım ve krediler korundu. Komuta Merkezi\'nden tekrar dene.';

  @override
  String get gameOverEndless =>
      'Sektör 1\'de yeniden kuruluyor — donanım ve krediler korundu';

  @override
  String get waitingForHost => 'Sunucu bekleniyor...';

  @override
  String get waitingForHostHint => 'Sunucu hazır olunca oyun başlayacak';

  @override
  String get vesselLost => 'GEMİ KAYBEDİLDİ';

  @override
  String scoreValue(String score) {
    return 'Puan: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Kredi: $credits';
  }

  @override
  String get creditsPrefix => 'Kredi: ';

  @override
  String get leaderboard => 'SKOR TABLOSU';

  @override
  String get achievements => 'BAŞARIMLAR';

  @override
  String get redeploy => 'YENİDEN SAVAŞA';

  @override
  String get resume => 'DEVAM ET';

  @override
  String get pause => 'DURAKLAT';

  @override
  String get paused => 'DURAKLATILDI';

  @override
  String get skins => 'GÖRÜNÜMLER';

  @override
  String get skin => 'GÖRÜNÜM';

  @override
  String get soundOn => 'SES: AÇIK';

  @override
  String get soundOff => 'SES: KAPALI';

  @override
  String get musicOn => 'MÜZİK: AÇIK';

  @override
  String get musicOff => 'MÜZİK: KAPALI';

  @override
  String get statsOn => 'İSTATİSTİK: AÇIK';

  @override
  String get statsOff => 'İSTATİSTİK: KAPALI';

  @override
  String get mainMenu => 'ANA MENÜ';

  @override
  String get quitToDesktop => 'MASAÜSTÜNE ÇIK';

  @override
  String get selectSkin => 'GÖRÜNÜM SEÇ';

  @override
  String get difficulty => 'ZORLUK';

  @override
  String get language => 'DİL';

  @override
  String get languageAuto => 'OTOMATİK';

  @override
  String get difficultyEasy => 'KOLAY';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'ZOR';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'SEFER';

  @override
  String get quit => 'ÇIK';

  @override
  String get restorePurchases => 'SATIN ALIMLARI GERİ YÜKLE';

  @override
  String get locked => 'KİLİTLİ';

  @override
  String get mainMenuTooltip => 'Ana menü';

  @override
  String nodeLevel(int level) {
    return 'SEVİYE $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'SEVİYE $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint => 'Kilitli. Önce bir önceki görevi tamamla.';

  @override
  String get flyAgain => 'TEKRAR UÇ';

  @override
  String get launch => 'KALKIŞ';

  @override
  String zoneLabel(int zone) {
    return 'BÖLGE $zone';
  }

  @override
  String get objectiveStar => 'YILDIZ';

  @override
  String get continueButton => 'DEVAM';

  @override
  String get replayNode => 'GÖREVİ TEKRARLA';

  @override
  String get retry => 'TEKRAR DENE';

  @override
  String get nodeCleared => 'GÖREV TAMAM';

  @override
  String get nodeFailed => 'GÖREV BAŞARISIZ';

  @override
  String get weaponTierUnlocked => 'YENİ SİLAH SEVİYESİ';

  @override
  String get onSaleInComCenter => 'Komuta Merkezi\'nde satışta.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: hediye, hangarda bekliyor.';
  }

  @override
  String get requiredTasksHint =>
      'Görevin sonucunu zorunlu hedefler belirler. Tekrar uç — kazandıkların sende kalır.';

  @override
  String get objClear => 'Sektörü temizle';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count düşman düşür',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Gövde hasarı alma';

  @override
  String objHull(int percent) {
    return 'Gövde %$percent üzerindeyken bitir';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$weapon ile $count düşman yok et',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yan silahlarla $count düşman yok et',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return '$weapon önde takılıyken kalk';
  }

  @override
  String objFlyWithSide(String weapon) {
    return '$weapon yan yuvadayken kalk';
  }

  @override
  String get objBuySideGun => 'Komuta Merkezi\'nden bir yan silah al';

  @override
  String objUpgradeGenerator(int level) {
    return 'Jeneratörü $level. seviyeye yükselt';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Ön silahı $level. seviyeye yükselt';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Bir yan silahı $level. seviyeye yükselt';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bonus topla',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formasyonu tamamen yok et',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Hiçbir asteroide çarpma';

  @override
  String objUnderTime(int seconds) {
    return '$seconds sn içinde bitir';
  }

  @override
  String get objStripBoss => 'Çekirdekten önce boss\'un tüm parçalarını yok et';

  @override
  String get joinCoopTitle => 'Co-op\'a katıl';

  @override
  String get cannotSearchNetwork => 'Bu ağda arama yapılamıyor';

  @override
  String get joinHintNearby =>
      'Aynı Wi-Fi her cihazda çalışır. iPhone, iPad ve Mac ayrıca Wi-Fi olmadan da yakındaki cihazları bulur — ikisinde de Kişisel Erişim Noktası kapalıyken.';

  @override
  String get joinHintWifi =>
      'İki oyuncu da aynı Wi-Fi ağında olmalı — Kişisel Erişim Noktası da olur.';

  @override
  String noHostsYet(String hint) {
    return 'Henüz sunucu yok. $hint';
  }

  @override
  String get lookingForHosts => 'Bu Wi-Fi\'da ve yakında sunucu aranıyor…';

  @override
  String get hostNearby => 'Yakında · Bluetooth / eşler arası Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · aynı Wi-Fi';
  }

  @override
  String get enterIpManually => 'IP\'yi elle gir';

  @override
  String get hudHp => 'CAN';

  @override
  String get hudShield => 'KLK';

  @override
  String get hudPower => 'GÜÇ';

  @override
  String get hudGen => 'JEN';

  @override
  String bossShielded(String name) {
    return '$name — KALKANLI';
  }

  @override
  String get bossPartTurret => 'Taret';

  @override
  String get bossPartShieldPod => 'Kalkan Modülü';

  @override
  String get bossPartThruster => 'İtici';

  @override
  String get bossPartCannon => 'Top';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sektör $level — Bilinmeyen Uzay';
  }

  @override
  String get player2Joined => 'Oyuncu 2 katıldı!';

  @override
  String get player2Disconnected => 'Oyuncu 2\'nin bağlantısı koptu';

  @override
  String get hostDisconnected => 'Sunucunun bağlantısı koptu';

  @override
  String maxLevelSold(String amount) {
    return 'Maks. seviye! \$$amount karşılığında satıldı';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Silah seviyesi $tier açıldı';
  }

  @override
  String get cheatsEnabled => 'Hileler açık';

  @override
  String get cheatsDisabled => 'Hileler kapalı';

  @override
  String get cheatsMaxed => 'HİLE: krediler son sınırda, tüm silahlar açık';

  @override
  String get cheats => 'HİLELER';

  @override
  String get maxCredits => 'MAKS. KREDİ';

  @override
  String get sectionStats => 'İSTATİSTİK';

  @override
  String get sectionLoadout => 'TEÇHİZAT';

  @override
  String levelShort(int level) {
    return 'Sv.$level';
  }

  @override
  String get max => 'MAKS';

  @override
  String get upgradeShort => 'YÜKS';

  @override
  String get sell => 'SAT';

  @override
  String get buy => 'SATIN AL';

  @override
  String get commandCenter => 'KOMUTA MERKEZİ';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'PUAN';

  @override
  String get nextWeapon => 'SONRAKİ SİLAH';

  @override
  String pointsValue(String points) {
    return '$points puan';
  }

  @override
  String get slotFront => 'Ön';

  @override
  String get slotLeft => 'Sol';

  @override
  String get slotRight => 'Sağ';

  @override
  String get slotGen => 'Jen';

  @override
  String get slotShield => 'Kalkan';

  @override
  String get power => 'GÜÇ';

  @override
  String get launchMission => 'GÖREVE BAŞLA';

  @override
  String get startMission => 'GÖREVİ BAŞLAT';

  @override
  String get continueMission => 'GÖREVE DEVAM';

  @override
  String get padControlsHint =>
      '[↑↓] Satır   [←→] Seç   [A] Al/Yükselt/Değiştir   [X/Y] Sat   [OPTIONS] Devam';

  @override
  String get host => 'SUNUCU OL';

  @override
  String hostingAs(String name) {
    return 'SUNUCU: $name';
  }

  @override
  String get join => 'KATIL';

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
  String get overload => 'AŞIRI YÜK';

  @override
  String weaponOff(String weapon) {
    return '$weapon KAPALI — jeneratör çok zayıf';
  }

  @override
  String unlocksAt(String points) {
    return '$points puanda açılır';
  }

  @override
  String joinConnecting(String target) {
    return '$target adresine bağlanılıyor…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Ana makine yanıt vermedi: $reason.\n\nİki oyuncu da aynı Wi-Fi ağında olmalı (Kişisel Erişim Noktası da olur) ve ana makine HOST\'a basmış olmalı. Adresi kontrol edip tekrar deneyin.';
  }

  @override
  String get lanJoinNoAnswer => 'yanıt yok';

  @override
  String objBossUnder(int seconds) {
    return 'Boss çekirdeğini geldikten sonraki $seconds sn içinde yok et';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'KASA';

  @override
  String get rackSide => 'Yan';

  @override
  String get rackHull => 'Gövde';

  @override
  String get rarityCommon => 'SIRADAN';

  @override
  String get rarityRare => 'NADİR';

  @override
  String get rarityMythic => 'EFSANEVİ';

  @override
  String get curse => 'LANET';

  @override
  String get modFit => 'TAK';

  @override
  String get modUnfit => 'ÇIKAR';

  @override
  String get modForge => 'DEMİRHANE';

  @override
  String get forgeHint =>
      'Bir sonrakinden 1 dövmek için aynı nadirlikten 3 seç';

  @override
  String get vaultEmpty =>
      'Henüz mod yok. Bir düğümü tüm yıldızlarla bitir, bir bossu hızlı yen ya da sonsuz modda bir boss düşür.';

  @override
  String modNeeds(String families) {
    return '$families ile çalışır';
  }

  @override
  String get modRackFull => 'Raf dolu';

  @override
  String get modAlreadyFitted => 'Zaten takılı';

  @override
  String get modWrongRack => 'Bu rafa uymuyor';

  @override
  String modsSpilled(int n) {
    return '$n mod kasaya döndü';
  }

  @override
  String get hullLocked => 'Kilitli';

  @override
  String hullUnlockBoss(int n) {
    return 'Kampanya bossu $n\'i yen';
  }

  @override
  String get hullUnlockFinish => 'Kampanyayı bitir ya da 30. sektöre ulaş';

  @override
  String get statAgility => 'ÇEV';

  @override
  String get statHitbox => 'İSB';

  @override
  String get perkNone => 'Standart gemi';

  @override
  String get perkAfterimage => 'Dur: atışlar ×1,5';

  @override
  String get perkBulwark => 'Kalkanı aşan hasar yarıya iner';

  @override
  String get perkOverclock =>
      '%130 kapasiteye kadar silahları ateşler, daha yavaş';

  @override
  String get perkBattery => 'Yanında bedava bir drone uçar';

  @override
  String get rewardTitle => 'ÖDÜL';

  @override
  String newHull(String name) {
    return 'Yeni gövde: $name';
  }

  @override
  String get socketEmpty => 'boş';

  @override
  String fxStreams(int n) {
    return '$n paralel akış';
  }

  @override
  String fxFan(int n) {
    return '$n atışlık yelpaze';
  }

  @override
  String fxSalvo(int n) {
    return '$n atışlık salvo';
  }

  @override
  String fxFireRate(String x) {
    return 'Atış hızı ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Hasar ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Mermi hızı ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Mermi boyutu ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Enerji tüketimi ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Güdüm +$n';
  }

  @override
  String fxPierce(int n) {
    return '$n hedefi deler';
  }

  @override
  String get fxPierceAll => 'Her şeyi deler';

  @override
  String fxCrit(int pct, String x) {
    return '%$pct ihtimalle ×$x hasar';
  }

  @override
  String fxBossCrit(String x) {
    return 'Bosslara ×$x kritik';
  }

  @override
  String fxFork(int n) {
    return 'Öldürmeler $n mermi saçar';
  }

  @override
  String get fxChain => 'Saçılan mermiler yeniden saçılır';

  @override
  String get fxSplit => 'İsabette ikiye bölünür';

  @override
  String get fxFrost => 'İsabetler düşmanı yavaşlatır';

  @override
  String get fxCrossfire => 'Yan silahlar ortaya nişan alır';

  @override
  String get fxRearguard => 'Yan silahlar geriye de ateş eder';

  @override
  String get fxOrbit => 'Mermiler kıvrılır';

  @override
  String fxBounce(int n) {
    return 'Duvarlardan $n× seker';
  }

  @override
  String get fxBounceTop => '…ve üst kenardan';

  @override
  String get fxOverdrive => 'Enerji borcuyla da ateş eder';

  @override
  String get fxReactor => 'Kapasite üstü silahlar yavaşça ateş eder';

  @override
  String fxGenPower(String x) {
    return 'Jeneratör şarjı ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Jeneratör kapasitesi ×$x';
  }

  @override
  String get fxSurge => 'Dolu jeneratör: atışlar ×2';

  @override
  String fxSiphon(int pct) {
    return 'Öldürmeler %$pct enerji doldurur';
  }

  @override
  String fxHp(String x) {
    return 'Gövde ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Kalkan ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Kalkan yenilenmesi ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Öldürmeler $n CP iyileştirir';
  }

  @override
  String get fxMagnet => 'Bonusları çeker';

  @override
  String get fxMagnetAll => 'Tüm bonusları çeker';

  @override
  String fxReflect(int pct) {
    return 'Kalkana gelen atışların %$pct\'i geri seker';
  }

  @override
  String get fxReflectGuided => 'Yansıyan atışlar güdümlüdür';

  @override
  String fxGhost(String sec) {
    return 'Gövde darbesinden sonra $sec sn dokunulmaz';
  }

  @override
  String get fxNova => 'Kalkan kırılınca tüm ekranda patlama';

  @override
  String fxAgility(String x) {
    return 'Çeviklik ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'İsabet alanı ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Kredi ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Puan ×$x';
  }

  @override
  String get fxSatellite => 'Yanında savaş dronu uçar';

  @override
  String get fxTimewarp => 'Gövde darbesi zamanı yavaşlatır';

  @override
  String get fxGambler => 'Her atış rastgele bir silah';

  @override
  String get vaultAll => 'TÜMÜ';

  @override
  String get sigilMissUnknown => 'bilinmeyen şekil';

  @override
  String get sigilMissTooSlow => 'çok yavaş';

  @override
  String get sigilMissSkippedDot => 'bir nokta atlandı';

  @override
  String get sigilMissLeftRimEarly => 'çok erken bırakıldı';

  @override
  String get sigilMissWrongDirection => 'ters çizildi';

  @override
  String get sigilMissWrongLayer => 'yanlış omuz tuşu';

  @override
  String get sigilDry => 'yetersiz şarj';

  @override
  String get sigilBusy => 'önceki hâlâ sürüyor';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'BOSS PARÇALARI';

  @override
  String get arenaBareCore => 'çıplak çekirdek';

  @override
  String get arenaCompanions => 'YOLDAŞLAR';

  @override
  String get arenaCharge => 'ŞARJ';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'DÜNYA HIZI';

  @override
  String get arenaDrill => 'ALIŞTIRMA';

  @override
  String get arenaFreePlay => 'SERBEST';

  @override
  String get arenaFight => 'SAVAŞ';

  @override
  String get arenaNewBoss => 'YENİ BOSS';

  @override
  String get arenaLeave => 'ARENADAN ÇIK';

  @override
  String get arenaHint =>
      'Boss düştüğü an geri gelir. Burada hiçbir şey kaydedilmez.';

  @override
  String get arenaColCast => 'BAŞARILI';

  @override
  String get arenaColMiss => 'ISKA';

  @override
  String get arenaColAvg => 'ORT.';

  @override
  String get arenaColBest => 'EN İYİ';

  @override
  String get arenaColTime => 'EN HIZLI';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Boss $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'KUMANDA: SİGİLLER';

  @override
  String get padSchemeClassic => 'KUMANDA: KLASİK';

  @override
  String get padSouthpawOn => 'SOLAK: AÇIK';

  @override
  String get padSouthpawOff => 'SOLAK: KAPALI';

  @override
  String get sigilDescHop => 'Analogu ittiğin yöne hızlı bir sıçrama';

  @override
  String get sigilDescSidestep => 'Alan boyunca uzun bir yan adım';

  @override
  String get sigilDescStrike => 'Üç ağır atışla ileri atıl, sonra geri dön';

  @override
  String get sigilDescRetreat => 'Örtme ateşi ileri giderken geri çekil';

  @override
  String get sigilDescDash =>
      'Ateşin içinden çapraz atılış, yarı yolda dokunulmaz';

  @override
  String get sigilDescRoll => 'Yana fıçı dönüşü, dokunulmaz';

  @override
  String get sigilDescShadow =>
      'En yakın düşmanın altına kilitlen ve ateşe devam et';

  @override
  String get sigilDescEcho =>
      'Bir gölge son iki saniyeni yarı hasarla tekrarlar';

  @override
  String get sigilDescLoop => 'Üstten takla: atışlar altından geçer';

  @override
  String get sigilDescSlalom => 'Yelpaze ateşle alan boyunca S kıvrımı';

  @override
  String get sigilDescCorkscrew =>
      'Her yöne ateş ederek ileri burgu, dokunulmaz';

  @override
  String get sigilDescSnapshot => 'Analogu ittiğin yöne tek ağır atış';

  @override
  String get sigilDescBroadside => 'İki kanattan birden salvo';

  @override
  String get sigilDescVolley => 'İleriye beş yüklü ışın';

  @override
  String get sigilDescCaltrop => 'Atışları yutup patlayan bir mayın bırak';

  @override
  String get sigilDescFrenzy => 'Silahlar birkaç saniye daha hızlı ateş eder';

  @override
  String get sigilDescStasis => 'Düşmanlar ve atışları yarı hıza düşer';

  @override
  String get sigilDescHalo =>
      'Kalkan dört kat hızlı dolar ve hiçbir şey geçemez';

  @override
  String get sigilDescRadial => 'On altı atışlık bir halka';

  @override
  String get sigilDescStorm => 'Tüm silahlar bedavaya tam güç ateş eder';

  @override
  String get sigilDescPing =>
      'Yoldaşlar ateşi analogu ittiğin yöne yoğunlaştırır';

  @override
  String get sigilDescWingman => 'Çizdiğin kanada bir kol uçağı çağır';

  @override
  String get sigilDescHunter => 'Önden uçup hedef seçen bir avcı çağır';

  @override
  String get sigilDescWarden =>
      'Sana gelen atışları üstlenen bir muhafız çağır';

  @override
  String get sigilDescFormation =>
      'Yoldaşlar geniş ve kama düzeni arasında geçiş yapar';

  @override
  String get sigilDescWhirl => 'Yoldaşlar etrafında döner ve atışları yutar';

  @override
  String get sigilDescSacrifice => 'Yoldaşlar dalıp patlar, şarjı geri öder';

  @override
  String get grimoire => 'BÜYÜ KİTABI';

  @override
  String get grimoireHint =>
      'Sağ analogla çiz. ARMS için LB, WING için RB, MEGA BLAST için ikisini birden basılı tut.';

  @override
  String sigilCost(int cost) {
    return 'maliyet $cost';
  }

  @override
  String get sigilUntouchable => 'dokunulmaz';

  @override
  String get lessonWatch => 'İZLE';

  @override
  String get lessonTrace => 'ÜZERİNDEN ÇİZ';

  @override
  String get lessonSlow => 'YAVAŞ';

  @override
  String get lessonLive => 'TAM HIZ';

  @override
  String get lessonStreak => 'ÜST ÜSTE BEŞ';

  @override
  String get lessonLearned => 'ÖĞRENİLDİ';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Sağ çubuğu hızla it';

  @override
  String get hintLoop => 'Bir daire çiz: atışların üstünden uçarsın';

  @override
  String get hintStream => 'LT\'ye bas: iki ya da üç akış';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'YOK';

  @override
  String kataNext(String sigil, String secs) {
    return 'sıradaki $sigil, $secs sn sonra';
  }

  @override
  String get arenaGauntlet => 'MEYDAN OKUMA';

  @override
  String get arenaOn => 'AÇIK';

  @override
  String get arenaOff => 'KAPALI';

  @override
  String gauntletRating(int rating, int best) {
    return 'Puan $rating · en iyi $best';
  }

  @override
  String get duelWarning => 'UYARI';

  @override
  String get duelHintPad1 => 'Sağ çubuk nişan alır ve ateş eder';

  @override
  String get duelHintPad2Rt =>
      'RT, LB veya RB\'yi basılı tut: sağ çubuk sigil çizer';

  @override
  String get duelHintPad2Lt =>
      'LT, LB veya RB\'yi basılı tut: sağ çubuk sigil çizer';

  @override
  String get duelHintClassic =>
      'Sol çubuk uçar · B, RB veya RT burnun baktığı yöne ateş eder';

  @override
  String get duelHintKeys1 => 'Ok tuşları nişan alır ve ateş eder · WASD uçar';

  @override
  String get duelHintKeys2 =>
      'Boşluk burnun baktığı yöne ateş eder · sayısal tuş takımı sigil çizer';

  @override
  String get arenaDuelBinding => 'DÜELLO DURUŞU';

  @override
  String get duelBindingRt => 'RT + ÇUBUK';

  @override
  String get duelBindingLt => 'LT + ÇUBUK';

  @override
  String get arenaDuelFrame => 'KUMANDADA İLERİ';

  @override
  String get duelFrameNose => 'BURUN';

  @override
  String get duelFrameUp => 'YUKARI';

  @override
  String get arenaDuelAimFires => 'NİŞAN ATEŞ EDER';

  @override
  String get duelCutInFirst => 'BOSS YAKIN ÇEKİM: İLK KEZ';

  @override
  String get duelCutInAlways => 'BOSS YAKIN ÇEKİM: HER ZAMAN';

  @override
  String get duelCutInNever => 'BOSS YAKIN ÇEKİM: ASLA';

  @override
  String get arenaDuelDrill => 'DÜELLO ALIŞTIRMASI';

  @override
  String get duelDrillOff => 'YOK';

  @override
  String get duelDrillAim => 'NİŞAN AL VE ATEŞ ET';

  @override
  String get duelDrillAimHow => 'Sağ çubuğu boss\'a çevir ve vur';

  @override
  String get duelDrillHold => 'BURNU SABİT TUT';

  @override
  String get duelDrillHoldHow =>
      'Bir duruş tuşunu basılı tut ve uç: burun yerinde kalır';

  @override
  String get duelDrillDraw => 'İLERİ ÇİZ';

  @override
  String get duelDrillDrawHow => 'Duruştayken boss\'a doğru bir sigil çiz';

  @override
  String get duelDrillTurn => 'ARKANI DÖN';

  @override
  String get duelDrillTurnHow => 'Boss altında: burnu çevir ve vur';

  @override
  String get duelDrillDone => 'TAMAM';

  @override
  String get swapHint => 'İki parmakla ikinci silah setinle ateş edersin';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: daha güçlü atışlar';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: gövde onarıldı';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount kalkan, daha hızlı dolar';
  }

  @override
  String get pickupGenerator => 'Jeneratör güçlendi: silahlara daha çok enerji';

  @override
  String pickupCredits(String amount) {
    return '+$amount kredi, ComCenter\'da harca';
  }

  @override
  String get tutPickupWeapon =>
      'Silah bonusları seviyeyi artırır: daha çok hasar, daha hızlı ateş';

  @override
  String get tutPickupHealth =>
      'Onarımlar gövdeyi tamir eder; canın tamsa maks. HP artar';

  @override
  String get tutPickupShield =>
      'Kalkan darbeleri gövdeden önce alır ve kendiliğinden dolar';

  @override
  String get tutPickupGenerator =>
      'Jeneratör silahları besler: daha çok güç, daha çok silah ateşler';

  @override
  String get tutPickupCredits =>
      'Krediyle turlar arasında ComCenter\'dan silah ve geliştirme al';

  @override
  String get tutBoss =>
      'BOSS! Canı üstteki çubuk. Hareket et, ateş etmeye devam et';

  @override
  String get tutLowHp => 'Gövde zayıf! Onarım ya da ComCenter düzeltir';

  @override
  String get tutGenStarved =>
      'Silahlar jeneratörün verdiğinden fazla güç istiyor: geliştir';

  @override
  String get tutCanAfford =>
      'Geliştirmeye paran yetiyor: bu turdan sonra ComCenter\'a uğra';

  @override
  String get tutFly =>
      'Uçmak için sürükle. Parmağın ekrandayken silahlar ateşler';

  @override
  String get introCollect => 'Düşmanların düşürdüğü simgeleri yakala';

  @override
  String get introShop => 'Turlar arasında kredilerini ComCenter\'da harca';

  @override
  String get objBoss => 'Hedef: dalgalardan sağ çık ve boss\'u yen';

  @override
  String get objSurvive => 'Hedef: dalgalardan sağ çık';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits kredi · $kills düşürülen';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'En iyi silah: $weapon';
  }

  @override
  String get deathBoss =>
      'Boss sert vurur: daha güçlü kalkan sana zaman kazandırır';

  @override
  String get deathShield =>
      'ComCenter\'da kalkanı geliştir: darbeleri gövdeden önce alır';

  @override
  String get deathGuns =>
      'Güçlü silahlar dalgaları sana zarar vermeden temizler';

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
      '[↑↓] Satır   [←→] Seç   [ENTER] Satın al/Geliştir/Değiştir   [DEL] Sat   [ESC] Devam';

  @override
  String get swapHintMouse =>
      'İkinci silahlarınla ateş etmek için sağ fare tuşunu veya Shift\'i basılı tut';

  @override
  String get tutFlyMouse =>
      'Uçmak için fareyi oynat. Ateş etmek için sol tuşu basılı tut';

  @override
  String get grimoireHintKeys =>
      'Şekilleri sayısal tuş takımında ya da U I O / J K L / M , . tuşlarında yaz. ARMS için Shift, WING için Ctrl, MEGA BLAST için ikisini birden tut.';

  @override
  String get hintHopKeys => 'Sayısal tuşlardan birine dokun: o yöne zıplarsın';

  @override
  String get hintLoopKeys =>
      'Sayısal tuşlarda bir daire yaz: mermilerin üstünden uçarsın';

  @override
  String get hintStreamKeys => 'E\'ye bas: iki ya da üç akış. Q geri alır';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'TEKRAR OYNA';

  @override
  String get hintWeapon => 'Silah';

  @override
  String get hintAction => 'Eylem';

  @override
  String get hintConfirm => 'Onayla';

  @override
  String get hintHold => 'basılı tut';

  @override
  String get hintArea => 'Bölüm';

  @override
  String get hintScroll => 'Kaydır';

  @override
  String missingCredits(String amount) {
    return '$amount kredi eksik';
  }

  @override
  String get newBadge => 'YENİ';

  @override
  String get skinOwned => 'Sahipsin';

  @override
  String get skinActive => 'Etkin';

  @override
  String get modeEndless => 'SONSUZ';

  @override
  String get changeSkin => 'SKİN DEĞİŞTİR';

  @override
  String get hintApplyResume => 'Kullan ve devam et';

  @override
  String get hintBack => 'Geri';

  @override
  String get hintMode => 'Mod';

  @override
  String objSigilRow(String name, int count) {
    return 'Üst üste $count kez $name kullan';
  }

  @override
  String get newSigil => 'YENİ SİGİL';

  @override
  String lessonStart(String name) {
    return 'EĞİTİM: $name';
  }

  @override
  String get lessonAgain => 'DERSİ TEKRARLA';

  @override
  String get lessonNext => 'İLERİ';

  @override
  String sigilLocked(int mission) {
    return 'henüz öğrenilmedi: görev $mission sonrası';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · bedava';
  }

  @override
  String practiceDone(String name) {
    return '$name: tamam!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Sol çubukla uçarsın. Sürekli ateş için $trigger basılı tut';
  }

  @override
  String get guideHopJax => 'Hop! Hızlı bir itiş, hepsi bu.';

  @override
  String get guideHopMira => 'Bundan ucuz kaçış yok.';

  @override
  String get guideCharge =>
      'Sigiller şarj harcar. Jeneratörün fazla gücü onu doldurur.';

  @override
  String get guideSidestepJax => 'Sidestep, yana bir çizgi.';

  @override
  String get guideSidestepMira => 'Yarım saniyede yarım ekran.';

  @override
  String get guideDrawHop => 'Sıra sende. Sağ çubuğu istediğin yöne hızla it.';

  @override
  String get guideDrawHopKeys =>
      'Sıra sende. Bir sayısal tuşa dokun, yön sana kalmış.';

  @override
  String get guideDrawAgain => 'Tam olmadı. Çizgiyi takip et, bir daha dene.';

  @override
  String get guideRulesRow => 'Şimdi ciddi ciddi: üst üste üç kez.';

  @override
  String get guideRulesReset =>
      'Hata yaparsan ya da araya başka sigil girerse baştan başlarsın.';

  @override
  String get guideRulesMission =>
      'Sonraki görev de üst üste üç istiyor. Yapmadan geçiş yok.';

  @override
  String get guideRulesFree =>
      'Kurallar böyle. Başarana kadar şarj harcamazsın.';

  @override
  String get guideRulesAgain =>
      'Kurallar aynı: burada ve sonraki görevde yine.';

  @override
  String get guideGo => 'Haydi!';

  @override
  String guideHit(int count) {
    return '$count oldu!';
  }

  @override
  String get guideSlip => 'Kaçırdın. Yine sıfırdan.';

  @override
  String get guideOther => 'Araya başka sigil girdi. Yine sıfırdan.';

  @override
  String get guideDoneJax => 'Üst üste üç. Artık senin.';

  @override
  String get guideDoneMira => 'Sonraki görevde aynısı. Savaşta görüşürüz.';

  @override
  String get newCampaign => 'YENİ SEFER';

  @override
  String get newCampaignConfirm => 'TÜM İLERLEME SİLİNECEK. TEKRAR BAS';

  @override
  String objLayerRow(String name, int count) {
    return 'Üst üste $count kez herhangi bir $name sigili kullan';
  }

  @override
  String objPing(int count) {
    return 'Bir yoldaş çağır, sonra üst üste $count kez PING kullan';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: $count kez üçüncü vitese geç';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: $count atış seni sıyırıp geçsin';
  }

  @override
  String objChain(int count) {
    return 'FLOW: $count farklı sigili art arda bağla';
  }

  @override
  String get objFlowS => 'FLOW S notuna ulaş';

  @override
  String get objMega => 'Bir MEGA BLAST ateşle';

  @override
  String objThrough(int count) {
    return 'Tek LOOP ile $count atışın üstünden geç';
  }

  @override
  String get newSkill => 'YENİ BECERİ';

  @override
  String get campaignTeaches =>
      'Sefer artık sigilleri tek tek öğretiyor. Uçtuğun görevlerdekiler öğrenilmiş sayılır.';

  @override
  String get guideDrawShape => 'Sıra sende. Bu şekli sağ çubukla çiz.';

  @override
  String get guideDrawShapeKeys =>
      'Sıra sende. Noktalarına sayısal tuşlarda bas, uçtan uca.';

  @override
  String guideDrawHeld(String button) {
    return 'Sıra sende. $button basılıyken çiz.';
  }

  @override
  String guideArmsJax(String button) {
    return '$button basılı tut, işte Arms çiziyorsun.';
  }

  @override
  String get guideArmsMira => 'Aynı şekil, aynı fikir. Ama bu kez saldırıyor.';

  @override
  String guideWingJax(String button) {
    return 'Wing katmanı için $button basılı tut.';
  }

  @override
  String get guideWingMira => 'Orada yalnız değilsin. Wing yoldaşları çağırır.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Ateş ederken $button tuşunu sık.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E vites yükseltir, Q düşürür.';

  @override
  String get guideOverstreamMira =>
      'Önce iki akış, sonra üç. Bedelini jeneratörün öder.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. $button basılı tut.';
  }

  @override
  String get guideFocusMira =>
      'Yavaşlar, hitbox alanını görürsün. Sıyıran atışlar şarj verir.';

  @override
  String get guideFlowJax => 'Flow. Aynı sigili asla iki kez çizme.';

  @override
  String get guideFlowMira =>
      'Her yenisi notu yükseltir: daha çok puan, daha çok şarj.';

  @override
  String guideBreakMira(String button) {
    return 'Fikrin mi değişti? $button sigili yarıda keser.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. $button basılı tut ve bekle.';
  }

  @override
  String get guideMegaMira =>
      'Kalkan ve jeneratör tek ışında birleşir. Ateşlemek için bırak.';

  @override
  String get guideThroughJax => 'Bir numara: atış duvarının tam üstünden Loop.';

  @override
  String get guideThroughMira =>
      'Altından geçen her atış şarj verir. Beşi yarım Loop eder.';

  @override
  String get guideFirstSJax => 'Son numara: S notuna giden en ucuz yol.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'İt. $arms ve it. $wing ve it. Üç tur.';
  }

  @override
  String get guideFinaleJax => 'Hepsi bu kadar. Büyü kitabın tamam.';

  @override
  String get guideFinaleMira =>
      'Arena ve Meydan Okuma açık. Git, göster kendini.';

  @override
  String get guideDuelJax => 'Boss! Bu seferki düello.';

  @override
  String get guideDuelMira =>
      'Geminin burnu artık dönüyor. Sağ çubukla nişan al.';

  @override
  String get guideDuelMiraKeys =>
      'Geminin burnu artık dönüyor. Ok tuşlarıyla nişan al.';

  @override
  String guideDuelDraw(String button) {
    return 'Sigil çizmek için $button basılı tut. İleri, nişan aldığın yöndür.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigiller eskisi gibi yazılır. İleri, nişan aldığın yöndür.';

  @override
  String get guideRulesNext => 'Sonraki görev de senden aynısını istiyor.';

  @override
  String get guideRulesStar => 'Sonraki görevde bu bir yıldız, şart değil.';

  @override
  String guideGoLayer(String button) {
    return 'Haydi! $button ile herhangi üç tane, üst üste.';
  }

  @override
  String guideGoPing(String button) {
    return 'Birini çağır. Sonra $button ve it, üst üste üç kez.';
  }

  @override
  String get guideGoGear => 'Sonuna kadar bas, üç kez. Arada bırak.';

  @override
  String get guideGoGearKeys => 'Üçüncü vitese çık, üç kez. Arada vites düşür.';

  @override
  String get guideGoGraze => 'Basılı tut, üç atış seni sıyırıp geçsin.';

  @override
  String get guideGoChain => 'Üç farklı sigil, peş peşe!';

  @override
  String get guideGoMega => 'Bir tane yeter. Bırak gitsin!';

  @override
  String get guideGoThrough => 'Duvar geliyor. Loop!';

  @override
  String get guideGoFirstS => 'Sıra sende, S notuna kadar!';

  @override
  String get guideAlone => 'Seni duyacak kimse yok. Önce bir yoldaş çağır.';

  @override
  String get guideBroken => 'Zincir koptu. Baştan başla.';

  @override
  String get guideDoneSystem => 'İşte bu. Artık senin.';

  @override
  String get guideStrikeJax => 'Strike, arkadan öne!';

  @override
  String get guideStrikeMira => 'İleri atıl, üç ağır atış, sonra geri.';

  @override
  String get guideRetreatJax => 'Retreat, önden arkaya.';

  @override
  String get guideRetreatMira => 'Geri çekilirsin, silahlar susmaz.';

  @override
  String get guideDashJax => 'Dash, köşeden köşeye.';

  @override
  String get guideDashMira =>
      'Ateşin tam içinden. Yarı yolda sana dokunamazlar.';

  @override
  String get guideRollJax => 'Roll, çeyrek daire.';

  @override
  String get guideRollMira => 'Fıçı dönüşü. Atışlar içinden geçip gider.';

  @override
  String get guideShadowJax => 'Shadow, üstten yarım daire.';

  @override
  String get guideShadowMira =>
      'Seni en yakın düşmanın altına kilitler, ateşin hiç kesilmez.';

  @override
  String get guideEchoJax => 'Echo, alttan yarım daire.';

  @override
  String get guideEchoMira =>
      'Bir gölge son iki saniyeni tekrarlar. Ateş gücü ikiye katlanır.';

  @override
  String get guideLoopJax => 'Loop! Tam bir daire.';

  @override
  String get guideLoopMira => 'Yukarı ve öteye. Atışları altından geçer.';

  @override
  String get guideSlalomJax => 'Slalom: bir Z çiz.';

  @override
  String get guideSlalomMira =>
      'Alan boyunca S kıvrımı, yanında yelpaze gibi ateş.';

  @override
  String get guideCorkscrewJax => 'Ve Corkscrew, iki tam daire!';

  @override
  String get guideCorkscrewMira =>
      'Döne döne ileri, her yöne ateş, üstelik sana dokunamazlar.';

  @override
  String get guideSnapshotMira => 'Tek ağır atış, tam ittiğin yöne.';

  @override
  String get guideBroadsideMira =>
      'İki kanat birden ateş açar. Yandan gelen sürülere birebir.';

  @override
  String get guideVolleyJax => 'Volley, arkadan öne.';

  @override
  String get guideVolleyMira =>
      'İleriye beş yüklü ışın. Boss eritmek için birebir.';

  @override
  String get guideCaltropMira => 'Atışları yiyen, sonra da patlayan bir mayın.';

  @override
  String get guideFrenzyJax => 'Frenzy, çeyrek daire.';

  @override
  String get guideFrenzyMira =>
      'Üç saniye daha hızlı ateş. Taze bir dalgaya sakla.';

  @override
  String get guideStasisJax => 'Stasis! Üstten yarım daire.';

  @override
  String get guideStasisMira =>
      'Her şey yarı hıza düşer. Nefes al, nişan al, kaç.';

  @override
  String get guideHaloJax => 'Halo, alttan yarım daire.';

  @override
  String get guideHaloMira =>
      'Hiçbir şey geçemez, kalkan da dört kat hızlı dolar.';

  @override
  String get guideRadialJax => 'Radial: tam bir daire.';

  @override
  String get guideRadialMira =>
      'Halka hâlinde on altı atış. Kuşatıldın mı? Uzun sürmez.';

  @override
  String get guideStormJax => 'Ve büyük olan. Storm, iki tam daire!';

  @override
  String get guideStormMira =>
      'Bütün silahlar tam güç, hem de bedava. Şuna bak!';

  @override
  String get guideWingmanJax => 'Wingman! Yana bir çizgi.';

  @override
  String get guideWingmanMira =>
      'Hangi yana çizersen o kanada bir kol uçağı katılır.';

  @override
  String get guideHunterMira => 'Önden uçar, hedefleri senin yerine avlar.';

  @override
  String get guideWardenMira => 'Koruman. Sana gelen atışları yutar.';

  @override
  String get guidePingJax => 'Ping, sadece bir itiş.';

  @override
  String get guidePingMira => 'Bütün yoldaşlar gösterdiğin yere ateş eder.';

  @override
  String get guideFormationMira =>
      'Alanı kaplamak için geniş, yarıp geçmek için kama.';

  @override
  String get guideWhirlJax => 'Whirl, tam bir daire.';

  @override
  String get guideWhirlMira => 'Yoldaşlar etrafında döner, gelen ateşi yutar.';

  @override
  String get guideSacrificeJax => 'Ve Sacrifice, alttan yarım daire.';

  @override
  String get guideSacrificeMira =>
      'Dalıp patlarlar, şarjın da sana geri döner.';

  @override
  String get bossFight => 'BOSS SAVAŞI';

  @override
  String get bossFightWon => 'TÜM BOSSLAR YENİLDİ';

  @override
  String get bossFightBuild => 'Tam oyunda böyle gemileri kendin kurarsın.';

  @override
  String get demoEndTitle => 'DEMONUN SONU';

  @override
  String get demoFullGame =>
      'Tam oyunda 20 görevin tümü, bütün görünümler, arena ve co-op var. İlerlemen korunur.';

  @override
  String get demoGetFull => 'TAM OYUNU AL';

  @override
  String get demoLocked => 'TAM OYUN';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'BATAL';

  @override
  String get connect => 'SAMBUNG';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Tidak dapat bersambung ke $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Hos kelihatan tetapi sambungan tidak terbentuk.\n\nPermainan berdekatan memerlukan Wi-Fi rakan ke rakan, yang dimatikan oleh iOS semasa Hotspot Peribadi aktif — matikan hotspot pada kedua-dua peranti dan cuba lagi, atau sambungkan kedua-dua peranti ke Wi-Fi yang sama.';

  @override
  String get gameOverCampaign =>
      'Misi gagal — kelengkapan dan kredit dikekalkan. Cuba lagi dari Pusat Kawalan.';

  @override
  String get gameOverEndless =>
      'Membina semula di Sektor 1 — kelengkapan dan kredit dikekalkan';

  @override
  String get waitingForHost => 'Menunggu hos...';

  @override
  String get waitingForHostHint => 'Permainan bermula apabila hos sedia';

  @override
  String get vesselLost => 'KAPAL HILANG';

  @override
  String scoreValue(String score) {
    return 'Skor: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Kredit: $credits';
  }

  @override
  String get creditsPrefix => 'Kredit: ';

  @override
  String get leaderboard => 'PAPAN MATA';

  @override
  String get achievements => 'PENCAPAIAN';

  @override
  String get redeploy => 'KEMBALI BERTEMPUR';

  @override
  String get resume => 'SAMBUNG SEMULA';

  @override
  String get pause => 'JEDA';

  @override
  String get paused => 'DIJEDA';

  @override
  String get skins => 'KULIT';

  @override
  String get skin => 'KULIT';

  @override
  String get soundOn => 'BUNYI: HIDUP';

  @override
  String get soundOff => 'BUNYI: MATI';

  @override
  String get musicOn => 'MUZIK: HIDUP';

  @override
  String get musicOff => 'MUZIK: MATI';

  @override
  String get statsOn => 'STATISTIK: HIDUP';

  @override
  String get statsOff => 'STATISTIK: MATI';

  @override
  String get mainMenu => 'MENU UTAMA';

  @override
  String get quitToDesktop => 'KELUAR KE DESKTOP';

  @override
  String get selectSkin => 'PILIH KULIT';

  @override
  String get difficulty => 'KESUKARAN';

  @override
  String get language => 'BAHASA';

  @override
  String get languageAuto => 'AUTOMATIK';

  @override
  String get difficultyEasy => 'MUDAH';

  @override
  String get difficultyNormal => 'BIASA';

  @override
  String get difficultyHard => 'SUKAR';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'KEMPEN';

  @override
  String get quit => 'KELUAR';

  @override
  String get restorePurchases => 'PULIHKAN PEMBELIAN';

  @override
  String get locked => 'DIKUNCI';

  @override
  String get mainMenuTooltip => 'Menu utama';

  @override
  String nodeLevel(int level) {
    return 'TAHAP $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'TAHAP $level · BOS $ordinal';
  }

  @override
  String get nodeLockedHint => 'Dikunci. Selesaikan nod sebelumnya dahulu.';

  @override
  String get flyAgain => 'TERBANG LAGI';

  @override
  String get launch => 'LANCAR';

  @override
  String zoneLabel(int zone) {
    return 'ZON $zone';
  }

  @override
  String get objectiveStar => 'BINTANG';

  @override
  String get continueButton => 'TERUSKAN';

  @override
  String get replayNode => 'MAIN SEMULA NOD';

  @override
  String get retry => 'CUBA LAGI';

  @override
  String get nodeCleared => 'NOD SELESAI';

  @override
  String get nodeFailed => 'NOD GAGAL';

  @override
  String get weaponTierUnlocked => 'TAHAP SENJATA DIBUKA';

  @override
  String get onSaleInComCenter => 'Dijual di Pusat Kawalan.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: hadiah, menunggu di hangar.';
  }

  @override
  String get requiredTasksHint =>
      'Tugasan wajib menentukan nod. Terbangkannya lagi — apa yang anda peroleh kekal milik anda.';

  @override
  String get objClear => 'Bersihkan sektor';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tembak jatuh $count musuh',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Jangan alami kerosakan badan kapal';

  @override
  String objHull(int percent) {
    return 'Tamat dengan badan kapal melebihi $percent%';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Musnahkan $count dengan $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Musnahkan $count dengan senapang sisi',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Berlepas dengan $weapon di hadapan';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Berlepas dengan $weapon pada lekapan sisi';
  }

  @override
  String get objBuySideGun => 'Beli senapang sisi di Pusat Kawalan';

  @override
  String objUpgradeGenerator(int level) {
    return 'Naik taraf penjana ke tahap $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Naik taraf senapang hadapan ke tahap $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Naik taraf senapang sisi ke tahap $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kutip $count bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapuskan $count formasi sepenuhnya',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Jangan rempuh sebarang asteroid';

  @override
  String objUnderTime(int seconds) {
    return 'Selesaikan dalam $seconds s';
  }

  @override
  String get objStripBoss => 'Musnahkan setiap bahagian bos sebelum terasnya';

  @override
  String get joinCoopTitle => 'Sertai co-op';

  @override
  String get cannotSearchNetwork => 'Tidak dapat mencari dalam rangkaian ini';

  @override
  String get joinHintNearby =>
      'Wi-Fi yang sama berfungsi pada setiap peranti. iPhone, iPad dan Mac juga saling menemui secara berdekatan tanpanya — dengan Hotspot Peribadi dimatikan pada kedua-duanya.';

  @override
  String get joinHintWifi =>
      'Kedua-dua pemain mesti berada pada Wi-Fi yang sama — Hotspot Peribadi juga boleh.';

  @override
  String noHostsYet(String hint) {
    return 'Belum ada hos. $hint';
  }

  @override
  String get lookingForHosts => 'Mencari hos pada Wi-Fi ini dan berdekatan…';

  @override
  String get hostNearby => 'Berdekatan · Bluetooth / Wi-Fi rakan ke rakan';

  @override
  String hostSameWifi(String address) {
    return '$address · Wi-Fi sama';
  }

  @override
  String get enterIpManually => 'Masukkan IP secara manual';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'PRS';

  @override
  String get hudPower => 'KSA';

  @override
  String get hudGen => 'JANA';

  @override
  String bossShielded(String name) {
    return '$name — BERPERISAI';
  }

  @override
  String get bossPartTurret => 'Menara meriam';

  @override
  String get bossPartShieldPod => 'Modul perisai';

  @override
  String get bossPartThruster => 'Pendorong';

  @override
  String get bossPartCannon => 'Meriam';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sektor $level — Angkasa Tidak Diketahui';
  }

  @override
  String get player2Joined => 'Pemain 2 telah menyertai!';

  @override
  String get player2Disconnected => 'Pemain 2 terputus';

  @override
  String get hostDisconnected => 'Hos terputus';

  @override
  String maxLevelSold(String amount) {
    return 'Tahap maks! Dijual pada \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Tahap senjata $tier dibuka';
  }

  @override
  String get cheatsEnabled => 'Tipu helah dihidupkan';

  @override
  String get cheatsDisabled => 'Tipu helah dimatikan';

  @override
  String get cheatsMaxed => 'TIPU: kredit dimaksimumkan, semua senjata dibuka';

  @override
  String get cheats => 'TIPU HELAH';

  @override
  String get maxCredits => 'KREDIT MAKS';

  @override
  String get sectionStats => 'STATISTIK';

  @override
  String get sectionLoadout => 'KELENGKAPAN';

  @override
  String levelShort(int level) {
    return 'Tp.$level';
  }

  @override
  String get max => 'MAKS';

  @override
  String get upgradeShort => 'NAIK';

  @override
  String get sell => 'JUAL';

  @override
  String get buy => 'BELI';

  @override
  String get commandCenter => 'PUSAT KAWALAN';

  @override
  String get pilot => 'Juruterbang';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'SKOR';

  @override
  String get nextWeapon => 'SENJATA SETERUSNYA';

  @override
  String pointsValue(String points) {
    return '$points mata';
  }

  @override
  String get slotFront => 'Depan';

  @override
  String get slotLeft => 'Kiri';

  @override
  String get slotRight => 'Kanan';

  @override
  String get slotGen => 'Jana';

  @override
  String get slotShield => 'Perisai';

  @override
  String get power => 'KSA';

  @override
  String get launchMission => 'LANCAR MISI';

  @override
  String get startMission => 'MULA MISI';

  @override
  String get continueMission => 'TERUSKAN MISI';

  @override
  String get padControlsHint =>
      '[↑↓] Baris   [←→] Pilih   [A] Beli/Naik taraf/Tukar   [X/Y] Jual   [OPTIONS] Teruskan misi';

  @override
  String get host => 'HOS';

  @override
  String hostingAs(String name) {
    return 'MENJADI HOS sebagai $name';
  }

  @override
  String get join => 'SERTAI';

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
  String get overload => 'LEBIHAN BEBAN';

  @override
  String weaponOff(String weapon) {
    return '$weapon MATI — penjana terlalu lemah';
  }

  @override
  String unlocksAt(String points) {
    return 'Dibuka pada $points mata';
  }

  @override
  String joinConnecting(String target) {
    return 'Menyambung ke $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Hos tidak menjawab: $reason.\n\nKedua-dua pemain mesti berada pada Wi-Fi yang sama (Hotspot Peribadi juga boleh) dan hos mesti telah menekan HOS. Semak alamat dan cuba lagi.';
  }

  @override
  String get lanJoinNoAnswer => 'tiada jawapan';

  @override
  String objBossUnder(int seconds) {
    return 'Musnahkan teras bos dalam $seconds s selepas ia tiba';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'BILIK KEBAL';

  @override
  String get rackSide => 'Sisi';

  @override
  String get rackHull => 'Badan';

  @override
  String get rarityCommon => 'BIASA';

  @override
  String get rarityRare => 'JARANG';

  @override
  String get rarityMythic => 'MITOS';

  @override
  String get curse => 'SUMPAHAN';

  @override
  String get modFit => 'PASANG';

  @override
  String get modUnfit => 'TANGGAL';

  @override
  String get modForge => 'TEMPA';

  @override
  String get forgeHint =>
      'Pilih 3 daripada satu kelangkaan untuk menempa 1 kelangkaan seterusnya';

  @override
  String get vaultEmpty =>
      'Belum ada mod. Selesaikan nod dengan semua bintang, tewaskan bos dengan pantas atau tembak jatuh bos dalam mod tanpa henti.';

  @override
  String modNeeds(String families) {
    return 'Berfungsi dengan $families';
  }

  @override
  String get modRackFull => 'Rak penuh';

  @override
  String get modAlreadyFitted => 'Sudah dipasang';

  @override
  String get modWrongRack => 'Tidak sesuai dengan rak ini';

  @override
  String modsSpilled(int n) {
    return '$n mod kembali ke bilik kebal';
  }

  @override
  String get hullLocked => 'Dikunci';

  @override
  String hullUnlockBoss(int n) {
    return 'Tewaskan bos kempen $n';
  }

  @override
  String get hullUnlockFinish => 'Tamatkan kempen atau capai sektor 30';

  @override
  String get statAgility => 'TGS';

  @override
  String get statHitbox => 'KENA';

  @override
  String get perkNone => 'Kapal standard';

  @override
  String get perkAfterimage => 'Kekal pegun: tembakan ×1.5';

  @override
  String get perkBulwark => 'Kerosakan melepasi perisai dikurangkan separuh';

  @override
  String get perkOverclock => 'Menembak hingga 130 % kapasiti, lebih perlahan';

  @override
  String get perkBattery => 'Dron senapang percuma terbang bersama';

  @override
  String get rewardTitle => 'GANJARAN';

  @override
  String newHull(String name) {
    return 'Badan kapal baharu: $name';
  }

  @override
  String get socketEmpty => 'kosong';

  @override
  String fxStreams(int n) {
    return '$n aliran selari';
  }

  @override
  String fxFan(int n) {
    return 'Kipas $n tembakan';
  }

  @override
  String fxSalvo(int n) {
    return 'Salvo $n tembakan';
  }

  @override
  String fxFireRate(String x) {
    return 'Kadar tembakan ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Kerosakan ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Kelajuan tembakan ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Saiz tembakan ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Penggunaan kuasa ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Pengesan sasaran +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Menembusi $n sasaran';
  }

  @override
  String get fxPierceAll => 'Menembusi segalanya';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % peluang kerosakan ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Kritikal ×$x terhadap bos';
  }

  @override
  String fxFork(int n) {
    return 'Bunuhan menyembur $n tembakan';
  }

  @override
  String get fxChain => 'Tembakan semburan menyembur lagi';

  @override
  String get fxSplit => 'Terbelah dua apabila kena';

  @override
  String get fxFrost => 'Tembakan memperlahankan musuh';

  @override
  String get fxCrossfire => 'Senapang sisi condong ke dalam';

  @override
  String get fxRearguard => 'Senapang sisi juga menembak ke belakang';

  @override
  String get fxOrbit => 'Tembakan meliuk';

  @override
  String fxBounce(int n) {
    return 'Melantun dari dinding $n×';
  }

  @override
  String get fxBounceTop => '…dan dari atas';

  @override
  String get fxOverdrive => 'Menembak atas hutang kuasa';

  @override
  String get fxReactor => 'Senapang melebihi kapasiti masih menembak, perlahan';

  @override
  String fxGenPower(String x) {
    return 'Cas semula penjana ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Kapasiti penjana ×$x';
  }

  @override
  String get fxSurge => 'Penjana penuh: tembakan ×2';

  @override
  String fxSiphon(int pct) {
    return 'Bunuhan mengisi semula $pct % kuasa';
  }

  @override
  String fxHp(String x) {
    return 'Badan kapal ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Perisai ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Pemulihan perisai ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Bunuhan memulihkan $n HP';
  }

  @override
  String get fxMagnet => 'Menarik bonus';

  @override
  String get fxMagnetAll => 'Menarik setiap bonus';

  @override
  String fxReflect(int pct) {
    return '$pct % tembakan pada perisai terpantul semula';
  }

  @override
  String get fxReflectGuided => 'Tembakan terpantul mengesan sasaran';

  @override
  String fxGhost(String sec) {
    return 'Kebal $sec s selepas badan kapal terkena';
  }

  @override
  String get fxNova => 'Perisai pecah: seluruh skrin terkena letupan';

  @override
  String fxAgility(String x) {
    return 'Ketangkasan ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Kawasan kena ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Kredit ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Skor ×$x';
  }

  @override
  String get fxSatellite => 'Dron senapang terbang bersama';

  @override
  String get fxTimewarp => 'Badan kapal terkena memperlahankan masa';

  @override
  String get fxGambler => 'Setiap tembakan senjata rawak';

  @override
  String get vaultAll => 'SEMUA';

  @override
  String get sigilMissUnknown => 'bentuk tidak dikenali';

  @override
  String get sigilMissTooSlow => 'terlalu perlahan';

  @override
  String get sigilMissSkippedDot => 'terlepas satu titik';

  @override
  String get sigilMissLeftRimEarly => 'dilepas terlalu awal';

  @override
  String get sigilMissWrongDirection => 'dilukis terbalik';

  @override
  String get sigilMissWrongLayer => 'butang bahu salah';

  @override
  String get sigilDry => 'cas tidak cukup';

  @override
  String get sigilBusy => 'yang sebelum masih berjalan';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'BAHAGIAN BOS';

  @override
  String get arenaBareCore => 'teras terdedah';

  @override
  String get arenaCompanions => 'PENEMAN';

  @override
  String get arenaCharge => 'CAS';

  @override
  String get arenaChargeNormal => 'BIASA';

  @override
  String get arenaSpeed => 'KELAJUAN DUNIA';

  @override
  String get arenaDrill => 'LATIHAN';

  @override
  String get arenaFreePlay => 'MAIN BEBAS';

  @override
  String get arenaFight => 'LAWAN';

  @override
  String get arenaNewBoss => 'BOS BARU';

  @override
  String get arenaLeave => 'TINGGALKAN ARENA';

  @override
  String get arenaHint =>
      'Bos kembali sebaik sahaja ia mati. Tiada apa disimpan di sini.';

  @override
  String get arenaColCast => 'GUNA';

  @override
  String get arenaColMiss => 'TERLEPAS';

  @override
  String get arenaColAvg => 'PURATA';

  @override
  String get arenaColBest => 'TERBAIK';

  @override
  String get arenaColTime => 'TERPANTAS';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bos $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGIL';

  @override
  String get padSchemeClassic => 'PAD: KLASIK';

  @override
  String get padSouthpawOn => 'KIDAL: HIDUP';

  @override
  String get padSouthpawOff => 'KIDAL: MATI';

  @override
  String get sigilDescHop => 'Lompatan pantas ke arah jentikan';

  @override
  String get sigilDescSidestep => 'Langkah sisi panjang merentas medan';

  @override
  String get sigilDescStrike =>
      'Menerpa ke depan dengan tiga tembakan berat, lalu undur';

  @override
  String get sigilDescRetreat =>
      'Berundur sambil tembakan perlindungan ke depan';

  @override
  String get sigilDescDash =>
      'Pecutan pepenjuru menembusi tembakan, kebal di tengah';

  @override
  String get sigilDescRoll => 'Gulingan tong ke sisi, kebal';

  @override
  String get sigilDescShadow =>
      'Kunci di bawah musuh terdekat dan terus menembak';

  @override
  String get sigilDescEcho =>
      'Bayang mengulang dua saat terakhir anda pada separuh kerosakan';

  @override
  String get sigilDescLoop => 'Gelung ke atas: tembakan lalu di bawah anda';

  @override
  String get sigilDescSlalom =>
      'Lengkung S merentas medan dengan tembakan kipas';

  @override
  String get sigilDescCorkscrew =>
      'Pusaran ke depan menembak sekeliling, kebal';

  @override
  String get sigilDescSnapshot => 'Satu tembakan berat ke arah jentikan';

  @override
  String get sigilDescBroadside => 'Salvo dari kedua-dua rusuk';

  @override
  String get sigilDescVolley => 'Lima sinar bercas ke depan';

  @override
  String get sigilDescCaltrop =>
      'Jatuhkan periuk api yang menelan tembakan dan meletup';

  @override
  String get sigilDescFrenzy => 'Senjata menembak lebih laju beberapa saat';

  @override
  String get sigilDescStasis => 'Musuh dan tembakannya perlahan separuh';

  @override
  String get sigilDescHalo =>
      'Perisai dicas empat kali lebih laju dan tiada yang tembus';

  @override
  String get sigilDescRadial => 'Gelang enam belas tembakan';

  @override
  String get sigilDescStorm => 'Semua senjata menembak penuh, percuma';

  @override
  String get sigilDescPing => 'Peneman menumpukan tembakan ke arah jentikan';

  @override
  String get sigilDescWingman => 'Panggil wingman ke rusuk yang dilukis';

  @override
  String get sigilDescHunter =>
      'Panggil pemburu yang terbang ke depan dan pilih sasaran';

  @override
  String get sigilDescWarden =>
      'Panggil penjaga yang menahan tembakan untuk anda';

  @override
  String get sigilDescFormation => 'Peneman bertukar antara lebar dan baji';

  @override
  String get sigilDescWhirl => 'Peneman mengelilingi anda dan menelan tembakan';

  @override
  String get sigilDescSacrifice =>
      'Peneman menjunam dan meletup, memulangkan cas';

  @override
  String get grimoire => 'GRIMOIRE';

  @override
  String get grimoireHint =>
      'Lukis dengan batang kanan. Tahan LB untuk ARMS, RB untuk WING, kedua-duanya untuk MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'kos $cost';
  }

  @override
  String get sigilUntouchable => 'kebal';

  @override
  String get lessonWatch => 'LIHAT';

  @override
  String get lessonTrace => 'SURIH';

  @override
  String get lessonSlow => 'PERLAHAN';

  @override
  String get lessonLive => 'KELAJUAN PENUH';

  @override
  String get lessonStreak => 'LIMA BERTURUT';

  @override
  String get lessonLearned => 'DIPELAJARI';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Jentik batang kanan';

  @override
  String get hintLoop => 'Lukis bulatan: anda terbang atas tembakan';

  @override
  String get hintStream => 'Picit LT: dua atau tiga aliran';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'TIADA';

  @override
  String kataNext(String sigil, String secs) {
    return '$sigil seterusnya dalam $secs s';
  }

  @override
  String get arenaGauntlet => 'CABARAN';

  @override
  String get arenaOn => 'HIDUP';

  @override
  String get arenaOff => 'MATI';

  @override
  String gauntletRating(int rating, int best) {
    return 'Penarafan $rating · terbaik $best';
  }

  @override
  String get duelWarning => 'AMARAN';

  @override
  String get duelHintPad1 => 'Batang kanan membidik dan menembak';

  @override
  String get duelHintPad2Rt =>
      'Tahan RT, LB atau RB: batang kanan melukis sigil';

  @override
  String get duelHintPad2Lt =>
      'Tahan LT, LB atau RB: batang kanan melukis sigil';

  @override
  String get duelHintClassic =>
      'Batang kiri terbang · B, RB atau RT tembak ke arah muncung';

  @override
  String get duelHintKeys1 => 'Anak panah bidik dan tembak · WASD terbang';

  @override
  String get duelHintKeys2 =>
      'Space tembak ke arah muncung · numpad melukis sigil';

  @override
  String get arenaDuelBinding => 'SIKAP DUEL';

  @override
  String get duelBindingRt => 'RT + BATANG';

  @override
  String get duelBindingLt => 'LT + BATANG';

  @override
  String get arenaDuelFrame => 'PAD KE DEPAN';

  @override
  String get duelFrameNose => 'MUNCUNG';

  @override
  String get duelFrameUp => 'ATAS';

  @override
  String get arenaDuelAimFires => 'BIDIK MENEMBAK';

  @override
  String get duelCutInFirst => 'DEKAT BOS: KALI PERTAMA';

  @override
  String get duelCutInAlways => 'DEKAT BOS: SENTIASA';

  @override
  String get duelCutInNever => 'DEKAT BOS: TIDAK PERNAH';

  @override
  String get arenaDuelDrill => 'LATIHAN DUEL';

  @override
  String get duelDrillOff => 'TIADA';

  @override
  String get duelDrillAim => 'BIDIK DAN TEMBAK';

  @override
  String get duelDrillAimHow => 'Halakan batang kanan ke bos dan kenakan';

  @override
  String get duelDrillHold => 'TAHAN MUNCUNG';

  @override
  String get duelDrillHoldHow =>
      'Tahan butang sikap dan terbang: muncung kekal';

  @override
  String get duelDrillDraw => 'LUKIS KE DEPAN';

  @override
  String get duelDrillDrawHow => 'Dalam sikap, lukis sigil ke arah bos';

  @override
  String get duelDrillTurn => 'PUSING';

  @override
  String get duelDrillTurnHow =>
      'Bos di bawah anda: pusing muncung dan kenakan';

  @override
  String get duelDrillDone => 'SELESAI';

  @override
  String get swapHint =>
      'Dengan dua jari, anda menembak dengan set senjata kedua';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: tembakan lebih kuat';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: badan kapal dibaiki';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount perisai, cas semula lebih cepat';
  }

  @override
  String get pickupGenerator =>
      'Penjana dinaik taraf: lebih kuasa untuk senjata';

  @override
  String pickupCredits(String amount) {
    return '+$amount kredit untuk ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Pickup senjata menaikkan tahap: lebih kerosakan, tembakan lebih laju';

  @override
  String get tutPickupHealth =>
      'Pickup baiki memulihkan badan kapal; jika penuh, ia naikkan HP maksimum';

  @override
  String get tutPickupShield =>
      'Perisai menahan tembakan sebelum badan kapal dan mengecas sendiri';

  @override
  String get tutPickupGenerator =>
      'Penjana memberi kuasa senjata: lebih kuasa, lebih banyak senjata menembak';

  @override
  String get tutPickupCredits =>
      'Kredit membeli senjata dan naik taraf di ComCenter antara pusingan';

  @override
  String get tutBoss =>
      'BOS! Nyawanya ialah bar di atas. Terus bergerak, terus menembak';

  @override
  String get tutLowHp =>
      'Badan kapal lemah! Pickup baiki atau ComCenter boleh pulihkan';

  @override
  String get tutGenStarved =>
      'Senjata perlukan kuasa lebih daripada penjana: naik tarafnya';

  @override
  String get tutCanAfford =>
      'Kredit cukup untuk naik taraf: lihat ComCenter selepas pusingan ini';

  @override
  String get tutFly =>
      'Seret untuk terbang. Senjata menembak selagi jari anda di skrin';

  @override
  String get introCollect => 'Tangkap ikon yang dijatuhkan musuh';

  @override
  String get introShop => 'Antara pusingan, belanjakan kredit di ComCenter';

  @override
  String get objBoss => 'Matlamat: bertahan gelombang dan kalahkan bos';

  @override
  String get objSurvive => 'Matlamat: bertahan gelombang';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits kredit · $kills musnah';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Senjata terbaik: $weapon';
  }

  @override
  String get deathBoss =>
      'Tembakan bos sangat kuat: perisai lebih kuat memberi anda masa';

  @override
  String get deathShield =>
      'Naik taraf perisai di ComCenter: ia menahan tembakan sebelum badan kapal';

  @override
  String get deathGuns =>
      'Senjata lebih kuat menghapus gelombang sebelum ia mencederakan anda';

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
      '[↑↓] Baris   [←→] Pilih   [ENTER] Beli/Naik taraf/Tukar   [DEL] Jual   [ESC] Teruskan';

  @override
  String get swapHintMouse =>
      'Tahan butang kanan tetikus atau Shift untuk menembak dengan senjata kedua';

  @override
  String get tutFlyMouse =>
      'Gerakkan tetikus untuk terbang. Tahan butang kiri untuk menembak';

  @override
  String get grimoireHintKeys =>
      'Taip bentuk pada pad nombor atau pada U I O / J K L / M , . Tahan Shift untuk ARMS, Ctrl untuk WING, kedua-duanya untuk MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Ketik satu kekunci pad nombor: anda melompat ke arah itu';

  @override
  String get hintLoopKeys =>
      'Taip bulatan pada pad nombor: anda terbang melepasi tembakan';

  @override
  String get hintStreamKeys => 'Tekan E: dua atau tiga aliran. Q mengurangkan';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'MAIN SEMULA';

  @override
  String get hintWeapon => 'Senjata';

  @override
  String get hintAction => 'Tindakan';

  @override
  String get hintConfirm => 'Sahkan';

  @override
  String get hintHold => 'tahan';

  @override
  String get hintArea => 'Bahagian';

  @override
  String get hintScroll => 'Tatal';

  @override
  String missingCredits(String amount) {
    return 'Kurang $amount kredit';
  }

  @override
  String get newBadge => 'BARU';

  @override
  String get skinOwned => 'Dimiliki';

  @override
  String get skinActive => 'Aktif';

  @override
  String get modeEndless => 'TANPA HENTI';

  @override
  String get changeSkin => 'TUKAR SKIN';

  @override
  String get hintApplyResume => 'Guna dan teruskan';

  @override
  String get hintBack => 'Kembali';

  @override
  String get hintMode => 'Mod';

  @override
  String objSigilRow(String name, int count) {
    return 'Guna $name $count kali berturut-turut';
  }

  @override
  String get newSigil => 'SIGIL BAHARU';

  @override
  String lessonStart(String name) {
    return 'LATIHAN: $name';
  }

  @override
  String get lessonAgain => 'ULANG LATIHAN';

  @override
  String get lessonNext => 'TERUS';

  @override
  String sigilLocked(int mission) {
    return 'belum dipelajari: selepas misi $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · percuma';
  }

  @override
  String practiceDone(String name) {
    return '$name: berjaya!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Batang kiri untuk terbang. Tahan $trigger untuk terus menembak';
  }

  @override
  String get guideHopJax => 'Hop! Jentik sekali, itu saja.';

  @override
  String get guideHopMira => 'Tiada elakan yang lebih murah.';

  @override
  String get guideCharge =>
      'Sigil guna cas. Lebihan kuasa penjana akan mengisinya semula.';

  @override
  String get guideSidestepJax => 'Sidestep, satu garisan melintang.';

  @override
  String get guideSidestepMira => 'Separuh skrin dalam setengah saat.';

  @override
  String get guideDrawHop =>
      'Giliran anda. Jentik batang kanan, ke mana-mana saja.';

  @override
  String get guideDrawHopKeys =>
      'Giliran anda. Ketik satu kekunci pad nombor, ikut suka arahnya.';

  @override
  String get guideDrawAgain => 'Belum tepat. Ikut garisan dan cuba lagi.';

  @override
  String get guideRulesRow => 'Sekarang betul-betul: tiga kali berturut-turut.';

  @override
  String get guideRulesReset =>
      'Kalau tersasar, atau lukis sigil lain di tengah-tengah, mula semula.';

  @override
  String get guideRulesMission =>
      'Misi seterusnya pun mahu tiga kali terus. Tak cukup, tak lepas.';

  @override
  String get guideRulesFree =>
      'Itulah peraturannya. Selagi belum berjaya, cas anda tak terusik.';

  @override
  String get guideRulesAgain =>
      'Peraturan sama: di sini, dan sekali lagi dalam misi seterusnya.';

  @override
  String get guideGo => 'Ayuh!';

  @override
  String guideHit(int count) {
    return 'Dah $count!';
  }

  @override
  String get guideSlip => 'Tersasar. Kembali ke sifar.';

  @override
  String get guideOther => 'Ada sigil lain di tengah-tengah. Kembali ke sifar.';

  @override
  String get guideDoneJax => 'Tiga kali berturut-turut. Kini ia milik anda.';

  @override
  String get guideDoneMira =>
      'Buat lagi dalam misi seterusnya. Jumpa di medan.';

  @override
  String get newCampaign => 'KEMPEN BAHARU';

  @override
  String get newCampaignConfirm =>
      'SEMUA KEMAJUAN AKAN HILANG. TEKAN SEKALI LAGI';

  @override
  String objLayerRow(String name, int count) {
    return 'Guna mana-mana sigil $name $count kali berturut-turut';
  }

  @override
  String objPing(int count) {
    return 'Panggil peneman, kemudian PING $count kali berturut-turut';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: masuk gear tiga $count kali';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: biar $count tembakan nyaris mengena anda';
  }

  @override
  String objChain(int count) {
    return 'FLOW: rangkaikan $count sigil berlainan';
  }

  @override
  String get objFlowS => 'Capai FLOW S';

  @override
  String get objMega => 'Lepaskan MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'LOOP melepasi $count tembakan sekali gus';
  }

  @override
  String get newSkill => 'KEMAHIRAN BAHARU';

  @override
  String get campaignTeaches =>
      'Kempen kini mengajar sigil satu demi satu. Yang sudah anda lalui dikira sudah dipelajari.';

  @override
  String get guideDrawShape =>
      'Giliran anda. Lukis bentuk ini dengan batang kanan.';

  @override
  String get guideDrawShapeKeys =>
      'Giliran anda. Ketik titiknya pada pad nombor, hujung ke hujung.';

  @override
  String guideDrawHeld(String button) {
    return 'Giliran anda. Tahan $button dan lukis.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Tahan $button, dan anda melukis Arms.';
  }

  @override
  String get guideArmsMira => 'Bentuk sama, idea sama. Kali ini ia menyerang.';

  @override
  String guideWingJax(String button) {
    return 'Tahan $button untuk lapisan Wing.';
  }

  @override
  String get guideWingMira =>
      'Anda tak keseorangan di luar sana. Wing memanggil peneman.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Picit $button sambil menembak.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E naik gear, Q turun gear.';

  @override
  String get guideOverstreamMira =>
      'Dua aliran, kemudian tiga. Penjana anda yang tanggung kuasanya.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Tahan $button.';
  }

  @override
  String get guideFocusMira =>
      'Anda jadi perlahan dan nampak hitbox. Tembakan nyaris memberi cas.';

  @override
  String get guideFlowJax => 'Flow. Jangan sesekali ulang sigil yang sama.';

  @override
  String get guideFlowMira =>
      'Setiap sigil baharu menaikkan gred: lebih skor, lebih cas.';

  @override
  String guideBreakMira(String button) {
    return 'Berubah fikiran? $button menghentikan sigil serta-merta.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Tahan $button dan tunggu.';
  }

  @override
  String get guideMegaMira =>
      'Perisai dan penjana jadi satu sinar. Lepaskan untuk menembak.';

  @override
  String get guideThroughJax =>
      'Satu helah: Loop terus melepasi dinding tembakan.';

  @override
  String get guideThroughMira =>
      'Setiap tembakan di bawah anda memberi cas. Lima ganti separuh Loop.';

  @override
  String get guideFirstSJax => 'Helah terakhir: jalan paling murah ke S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Jentik. $arms dan jentik. $wing dan jentik. Tiga pusingan.';
  }

  @override
  String get guideFinaleJax =>
      'Itu saja semuanya. Grimoire anda sudah lengkap.';

  @override
  String get guideFinaleMira =>
      'Arena dan Cabaran sudah dibuka. Pergilah tunjuk kehebatan.';

  @override
  String get guideDuelJax => 'Bos! Yang ini duel satu lawan satu.';

  @override
  String get guideDuelMira =>
      'Muncung kapal anda kini berpusing. Bidik dengan batang kanan.';

  @override
  String get guideDuelMiraKeys =>
      'Muncung kapal anda kini berpusing. Bidik dengan kekunci anak panah.';

  @override
  String guideDuelDraw(String button) {
    return 'Untuk melukis sigil, tahan $button. Depan ialah arah bidikan anda.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigil ditaip macam biasa. Depan ialah arah bidikan anda.';

  @override
  String get guideRulesNext =>
      'Misi seterusnya mahu perkara yang sama daripada anda.';

  @override
  String get guideRulesStar =>
      'Dalam misi seterusnya, ini untuk bintang, bukan wajib.';

  @override
  String guideGoLayer(String button) {
    return 'Ayuh! Mana-mana sigil dengan $button, tiga kali berturut-turut.';
  }

  @override
  String guideGoPing(String button) {
    return 'Panggil satu peneman. Lepas itu $button dan jentik, tiga kali terus.';
  }

  @override
  String get guideGoGear =>
      'Picit sampai habis, tiga kali. Lepaskan dulu di antaranya.';

  @override
  String get guideGoGearKeys =>
      'Naik ke gear tiga, tiga kali. Turunkan dulu di antaranya.';

  @override
  String get guideGoGraze => 'Tahan, dan biar tiga tembakan lalu dekat-dekat.';

  @override
  String get guideGoChain => 'Tiga sigil berlainan, terus sambung!';

  @override
  String get guideGoMega => 'Satu pun cukup. Lepaskan!';

  @override
  String get guideGoThrough => 'Dinding dah sampai. Loop!';

  @override
  String get guideGoFirstS => 'Giliran anda, terus sampai S!';

  @override
  String get guideAlone => 'Tiada siapa yang dengar. Panggil peneman dahulu.';

  @override
  String get guideBroken => 'Rangkaian terputus. Mula semula.';

  @override
  String get guideDoneSystem => 'Itu dia. Kini ia milik anda.';

  @override
  String get guideStrikeJax => 'Strike, dari belakang ke depan!';

  @override
  String get guideStrikeMira =>
      'Terpa masuk, tiga tembakan berat, lalu undur semula.';

  @override
  String get guideRetreatJax => 'Retreat, dari depan ke belakang.';

  @override
  String get guideRetreatMira => 'Berundur, tapi senjata terus berbunyi.';

  @override
  String get guideDashJax => 'Dash, dari bucu ke bucu.';

  @override
  String get guideDashMira =>
      'Terus menembusi tembakan mereka. Kebal di tengah jalan.';

  @override
  String get guideRollJax => 'Roll, suku bulatan.';

  @override
  String get guideRollMira => 'Gulingan tong. Peluru tembus begitu saja.';

  @override
  String get guideShadowJax => 'Shadow, separuh bulatan ikut atas.';

  @override
  String get guideShadowMira =>
      'Anda dikunci di bawah musuh terdekat dan terus menembak.';

  @override
  String get guideEchoJax => 'Echo, separuh bulatan ikut bawah.';

  @override
  String get guideEchoMira =>
      'Kapal bayang mengulang dua saat terakhir anda. Senjata berganda.';

  @override
  String get guideLoopJax => 'Loop! Satu bulatan penuh.';

  @override
  String get guideLoopMira =>
      'Naik dan lepasi. Tembakan mereka lalu di bawah anda.';

  @override
  String get guideSlalomJax => 'Slalom: lukis huruf Z.';

  @override
  String get guideSlalomMira =>
      'Lengkung S merentas medan sambil menabur tembakan kipas.';

  @override
  String get guideCorkscrewJax => 'Dan Corkscrew, dua bulatan penuh!';

  @override
  String get guideCorkscrewMira =>
      'Berpusar ke depan, menembak sekeliling, dan tiada yang boleh kena.';

  @override
  String get guideSnapshotMira =>
      'Satu tembakan berat, tepat ke arah jentikan anda.';

  @override
  String get guideBroadsideMira =>
      'Kedua-dua rusuk menembak. Sesuai untuk kawanan dari sisi.';

  @override
  String get guideVolleyJax => 'Volley, dari belakang ke depan.';

  @override
  String get guideVolleyMira =>
      'Lima sinar bercas ke depan. Bos pun boleh cair.';

  @override
  String get guideCaltropMira =>
      'Periuk api yang menelan peluru, kemudian meletup.';

  @override
  String get guideFrenzyJax => 'Frenzy, suku bulatan.';

  @override
  String get guideFrenzyMira =>
      'Senjata lebih laju selama tiga saat. Simpan untuk gelombang baharu.';

  @override
  String get guideStasisJax => 'Stasis! Separuh bulatan ikut atas.';

  @override
  String get guideStasisMira =>
      'Semuanya perlahan separuh. Tarik nafas, bidik, elak.';

  @override
  String get guideHaloJax => 'Halo, separuh bulatan ikut bawah.';

  @override
  String get guideHaloMira =>
      'Tiada yang tembus, dan perisai dicas empat kali lebih laju.';

  @override
  String get guideRadialJax => 'Radial: satu bulatan penuh.';

  @override
  String get guideRadialMira =>
      'Enam belas tembakan sekeliling. Terkepung? Tak lama.';

  @override
  String get guideStormJax => 'Dan ini yang besar. Storm, dua bulatan penuh!';

  @override
  String get guideStormMira =>
      'Semua senjata menembak penuh, percuma. Tengok tu!';

  @override
  String get guideWingmanJax => 'Wingman! Satu garisan melintang.';

  @override
  String get guideWingmanMira =>
      'Wingman menyertai di sebelah mana anda melukis.';

  @override
  String get guideHunterMira =>
      'Ia terbang ke depan dan menumbangkan sasaran untuk anda.';

  @override
  String get guideWardenMira =>
      'Pengawal peribadi anda. Ia menelan tembakan yang menuju anda.';

  @override
  String get guidePingJax => 'Ping, jentik saja.';

  @override
  String get guidePingMira =>
      'Semua peneman menumpukan tembakan ke arah yang anda tunjuk.';

  @override
  String get guideFormationMira =>
      'Lebar untuk meliputi medan, baji untuk merempuh.';

  @override
  String get guideWhirlJax => 'Whirl, satu bulatan penuh.';

  @override
  String get guideWhirlMira =>
      'Peneman mengelilingi anda dan menelan tembakan yang datang.';

  @override
  String get guideSacrificeJax => 'Dan Sacrifice, separuh bulatan ikut bawah.';

  @override
  String get guideSacrificeMira =>
      'Mereka menjunam dan meletup, dan cas anda dipulangkan.';

  @override
  String get bossFight => 'LAWAN BOS';

  @override
  String get bossFightWon => 'SEMUA BOS DITEWASKAN';

  @override
  String get bossFightBuild =>
      'Dalam permainan penuh anda membina sendiri kapal seperti ini.';

  @override
  String get demoEndTitle => 'TAMAT DEMO';

  @override
  String get demoFullGame =>
      'Permainan penuh mempunyai semua 20 misi, semua kulit, arena dan co-op. Kemajuan anda dikekalkan.';

  @override
  String get demoGetFull => 'DAPATKAN PERMAINAN PENUH';

  @override
  String get demoLocked => 'PERMAINAN PENUH';
}

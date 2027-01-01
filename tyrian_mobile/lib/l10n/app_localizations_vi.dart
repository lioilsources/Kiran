// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'HỦY';

  @override
  String get connect => 'KẾT NỐI';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Không thể kết nối tới $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Đã thấy máy chủ nhưng không thiết lập được liên kết.\n\nChơi gần nhau cần Wi-Fi ngang hàng, mà iOS sẽ tắt khi Điểm truy cập cá nhân đang bật. Hãy tắt điểm truy cập trên cả hai thiết bị rồi thử lại, hoặc kết nối cả hai vào cùng một mạng Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Nhiệm vụ thất bại — giữ nguyên trang bị và tín dụng. Thử lại từ Trung tâm Chỉ huy.';

  @override
  String get gameOverEndless =>
      'Tái thiết tại Khu vực 1 — giữ nguyên trang bị và tín dụng';

  @override
  String get waitingForHost => 'Đang chờ máy chủ...';

  @override
  String get waitingForHostHint => 'Trận đấu sẽ bắt đầu khi máy chủ sẵn sàng';

  @override
  String get vesselLost => 'MẤT PHI THUYỀN';

  @override
  String scoreValue(String score) {
    return 'Điểm: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Tín dụng: $credits';
  }

  @override
  String get creditsPrefix => 'Tín dụng: ';

  @override
  String get leaderboard => 'BẢNG XẾP HẠNG';

  @override
  String get achievements => 'THÀNH TÍCH';

  @override
  String get redeploy => 'XUẤT KÍCH LẠI';

  @override
  String get resume => 'TIẾP TỤC';

  @override
  String get pause => 'TẠM DỪNG';

  @override
  String get paused => 'ĐANG TẠM DỪNG';

  @override
  String get skins => 'GIAO DIỆN';

  @override
  String get skin => 'GIAO DIỆN';

  @override
  String get soundOn => 'ÂM THANH: BẬT';

  @override
  String get soundOff => 'ÂM THANH: TẮT';

  @override
  String get musicOn => 'NHẠC: BẬT';

  @override
  String get musicOff => 'NHẠC: TẮT';

  @override
  String get statsOn => 'THỐNG KÊ: BẬT';

  @override
  String get statsOff => 'THỐNG KÊ: TẮT';

  @override
  String get mainMenu => 'MENU CHÍNH';

  @override
  String get quitToDesktop => 'THOÁT RA DESKTOP';

  @override
  String get selectSkin => 'CHỌN GIAO DIỆN';

  @override
  String get difficulty => 'ĐỘ KHÓ';

  @override
  String get language => 'NGÔN NGỮ';

  @override
  String get languageAuto => 'TỰ ĐỘNG';

  @override
  String get difficultyEasy => 'DỄ';

  @override
  String get difficultyNormal => 'THƯỜNG';

  @override
  String get difficultyHard => 'KHÓ';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'CHIẾN DỊCH';

  @override
  String get quit => 'THOÁT';

  @override
  String get restorePurchases => 'KHÔI PHỤC GIAO DỊCH';

  @override
  String get locked => 'ĐÃ KHÓA';

  @override
  String get mainMenuTooltip => 'Menu chính';

  @override
  String nodeLevel(int level) {
    return 'CẤP $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'CẤP $level · TRÙM $ordinal';
  }

  @override
  String get nodeLockedHint => 'Đã khóa. Hãy hoàn thành nhiệm vụ trước đó.';

  @override
  String get flyAgain => 'BAY LẠI';

  @override
  String get launch => 'CẤT CÁNH';

  @override
  String zoneLabel(int zone) {
    return 'VÙNG $zone';
  }

  @override
  String get objectiveStar => 'SAO';

  @override
  String get continueButton => 'TIẾP TỤC';

  @override
  String get replayNode => 'CHƠI LẠI';

  @override
  String get retry => 'THỬ LẠI';

  @override
  String get nodeCleared => 'HOÀN THÀNH';

  @override
  String get nodeFailed => 'THẤT BẠI';

  @override
  String get weaponTierUnlocked => 'MỞ KHÓA BẬC VŨ KHÍ';

  @override
  String get onSaleInComCenter => 'Đã có bán tại Trung tâm Chỉ huy.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: quà tặng, đang chờ trong xưởng.';
  }

  @override
  String get requiredTasksHint =>
      'Các nhiệm vụ bắt buộc quyết định kết quả. Hãy bay lại — những gì bạn kiếm được vẫn còn nguyên.';

  @override
  String get objClear => 'Dọn sạch khu vực';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bắn hạ $count kẻ địch',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Không để thân tàu bị hư hại';

  @override
  String objHull(int percent) {
    return 'Kết thúc với thân tàu trên $percent%';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hạ $count kẻ địch bằng $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hạ $count kẻ địch bằng súng bên',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Cất cánh với $weapon ở phía trước';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Cất cánh với $weapon ở bên hông';
  }

  @override
  String get objBuySideGun => 'Mua một khẩu súng bên tại Trung tâm Chỉ huy';

  @override
  String objUpgradeGenerator(int level) {
    return 'Nâng cấp máy phát lên cấp $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Nâng cấp súng trước lên cấp $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Nâng cấp một súng bên lên cấp $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nhặt $count vật phẩm',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiêu diệt trọn $count đội hình',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Không đâm vào thiên thạch';

  @override
  String objUnderTime(int seconds) {
    return 'Hoàn thành trong $seconds giây';
  }

  @override
  String get objStripBoss => 'Phá hủy mọi bộ phận của trùm trước lõi';

  @override
  String get joinCoopTitle => 'Tham gia co-op';

  @override
  String get cannotSearchNetwork => 'Không thể tìm kiếm trong mạng này';

  @override
  String get joinHintNearby =>
      'Cùng Wi-Fi hoạt động trên mọi thiết bị. iPhone, iPad và Mac còn tìm thấy nhau ở gần mà không cần Wi-Fi — khi cả hai đã tắt Điểm truy cập cá nhân.';

  @override
  String get joinHintWifi =>
      'Hai người chơi phải dùng cùng Wi-Fi — Điểm truy cập cá nhân cũng được.';

  @override
  String noHostsYet(String hint) {
    return 'Chưa có máy chủ. $hint';
  }

  @override
  String get lookingForHosts => 'Đang tìm máy chủ trên Wi-Fi này và ở gần…';

  @override
  String get hostNearby => 'Ở gần · Bluetooth / Wi-Fi ngang hàng';

  @override
  String hostSameWifi(String address) {
    return '$address · cùng Wi-Fi';
  }

  @override
  String get enterIpManually => 'Nhập IP thủ công';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'KHIÊN';

  @override
  String get hudPower => 'NL';

  @override
  String get hudGen => 'MP';

  @override
  String bossShielded(String name) {
    return '$name — CÓ KHIÊN';
  }

  @override
  String get bossPartTurret => 'Tháp pháo';

  @override
  String get bossPartShieldPod => 'Mô-đun khiên';

  @override
  String get bossPartThruster => 'Động cơ đẩy';

  @override
  String get bossPartCannon => 'Đại bác';

  @override
  String sectorUnknownSpace(int level) {
    return 'Khu vực $level — Vùng không gian lạ';
  }

  @override
  String get player2Joined => 'Người chơi 2 đã tham gia!';

  @override
  String get player2Disconnected => 'Người chơi 2 đã ngắt kết nối';

  @override
  String get hostDisconnected => 'Máy chủ đã ngắt kết nối';

  @override
  String maxLevelSold(String amount) {
    return 'Cấp tối đa! Đã bán với giá \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Đã mở khóa vũ khí cấp $tier';
  }

  @override
  String get cheatsEnabled => 'Đã bật cheat';

  @override
  String get cheatsDisabled => 'Đã tắt cheat';

  @override
  String get cheatsMaxed => 'CHEAT: tín dụng tối đa, mở khóa mọi vũ khí';

  @override
  String get cheats => 'CHEAT';

  @override
  String get maxCredits => 'TÍN DỤNG TỐI ĐA';

  @override
  String get sectionStats => 'CHỈ SỐ';

  @override
  String get sectionLoadout => 'VŨ KHÍ';

  @override
  String levelShort(int level) {
    return 'Cấp $level';
  }

  @override
  String get max => 'TỐI ĐA';

  @override
  String get upgradeShort => 'NC';

  @override
  String get sell => 'BÁN';

  @override
  String get buy => 'MUA';

  @override
  String get commandCenter => 'TRUNG TÂM CHỈ HUY';

  @override
  String get pilot => 'Phi công';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'ĐIỂM';

  @override
  String get nextWeapon => 'VŨ KHÍ TIẾP THEO';

  @override
  String pointsValue(String points) {
    return '$points điểm';
  }

  @override
  String get slotFront => 'Trước';

  @override
  String get slotLeft => 'Trái';

  @override
  String get slotRight => 'Phải';

  @override
  String get slotGen => 'MP';

  @override
  String get slotShield => 'Khiên';

  @override
  String get power => 'NL';

  @override
  String get launchMission => 'BẮT ĐẦU NHIỆM VỤ';

  @override
  String get startMission => 'BẮT ĐẦU NHIỆM VỤ';

  @override
  String get continueMission => 'TIẾP TỤC NHIỆM VỤ';

  @override
  String get padControlsHint =>
      '[↑↓] Hàng   [←→] Chọn   [A] Mua/Nâng cấp/Đổi   [X/Y] Bán   [OPTIONS] Tiếp tục';

  @override
  String get host => 'TẠO PHÒNG';

  @override
  String hostingAs(String name) {
    return 'ĐANG TẠO PHÒNG: $name';
  }

  @override
  String get join => 'THAM GIA';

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
  String get overload => 'QUÁ TẢI';

  @override
  String weaponOff(String weapon) {
    return '$weapon TẮT — máy phát quá yếu';
  }

  @override
  String unlocksAt(String points) {
    return 'Mở khóa ở $points điểm';
  }

  @override
  String joinConnecting(String target) {
    return 'Đang kết nối tới $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Máy chủ không phản hồi: $reason.\n\nCả hai người chơi phải cùng một mạng Wi-Fi (Điểm truy cập cá nhân cũng được) và máy chủ phải đã nhấn HOST. Hãy kiểm tra địa chỉ rồi thử lại.';
  }

  @override
  String get lanJoinNoAnswer => 'không có phản hồi';

  @override
  String objBossUnder(int seconds) {
    return 'Phá lõi trùm trong $seconds giây kể từ khi nó xuất hiện';
  }

  @override
  String get sectionHangar => 'XƯỞNG';

  @override
  String get sectionVault => 'KHO';

  @override
  String get rackSide => 'Bên';

  @override
  String get rackHull => 'Thân';

  @override
  String get rarityCommon => 'THƯỜNG';

  @override
  String get rarityRare => 'HIẾM';

  @override
  String get rarityMythic => 'THẦN THOẠI';

  @override
  String get curse => 'LỜI NGUYỀN';

  @override
  String get modFit => 'LẮP';

  @override
  String get modUnfit => 'THÁO';

  @override
  String get modForge => 'LÒ RÈN';

  @override
  String get forgeHint => 'Chọn 3 cùng độ hiếm để rèn 1 cấp cao hơn';

  @override
  String get vaultEmpty =>
      'Chưa có mod. Hoàn thành một nút đủ sao, hạ trùm thật nhanh hoặc bắn hạ trùm ở chế độ vô tận.';

  @override
  String modNeeds(String families) {
    return 'Dùng với $families';
  }

  @override
  String get modRackFull => 'Giá đã đầy';

  @override
  String get modAlreadyFitted => 'Đã lắp rồi';

  @override
  String get modWrongRack => 'Không hợp với giá này';

  @override
  String modsSpilled(int n) {
    return '$n mod về lại kho';
  }

  @override
  String get hullLocked => 'Đã khóa';

  @override
  String hullUnlockBoss(int n) {
    return 'Hạ trùm chiến dịch $n';
  }

  @override
  String get hullUnlockFinish => 'Hoàn thành chiến dịch hoặc tới khu vực 30';

  @override
  String get statAgility => 'LIN';

  @override
  String get statHitbox => 'VÙN';

  @override
  String get perkNone => 'Tàu tiêu chuẩn';

  @override
  String get perkAfterimage => 'Đứng yên: đạn ×1,5';

  @override
  String get perkBulwark => 'Sát thương xuyên khiên giảm một nửa';

  @override
  String get perkOverclock => 'Bắn vũ khí tới 130 % công suất, chậm hơn';

  @override
  String get perkBattery => 'Một drone miễn phí bay theo';

  @override
  String get rewardTitle => 'PHẦN THƯỞNG';

  @override
  String newHull(String name) {
    return 'Thân tàu mới: $name';
  }

  @override
  String get socketEmpty => 'trống';

  @override
  String fxStreams(int n) {
    return '$n luồng song song';
  }

  @override
  String fxFan(int n) {
    return 'Quạt $n viên';
  }

  @override
  String fxSalvo(int n) {
    return 'Loạt $n viên';
  }

  @override
  String fxFireRate(String x) {
    return 'Tốc độ bắn ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Sát thương ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Tốc độ đạn ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Kích thước đạn ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Tiêu hao năng lượng ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Dẫn đường +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Xuyên $n mục tiêu';
  }

  @override
  String get fxPierceAll => 'Xuyên mọi thứ';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % cơ hội sát thương ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Chí mạng ×$x với trùm';
  }

  @override
  String fxFork(int n) {
    return 'Hạ địch tỏa ra $n viên';
  }

  @override
  String get fxChain => 'Đạn tỏa lại tỏa tiếp';

  @override
  String get fxSplit => 'Tách đôi khi trúng';

  @override
  String get fxFrost => 'Trúng đạn làm địch chậm lại';

  @override
  String get fxCrossfire => 'Súng bên nhắm vào giữa';

  @override
  String get fxRearguard => 'Súng bên bắn cả phía sau';

  @override
  String get fxOrbit => 'Đạn uốn lượn';

  @override
  String fxBounce(int n) {
    return 'Nảy khỏi tường $n×';
  }

  @override
  String get fxBounceTop => '…và cả mép trên';

  @override
  String get fxOverdrive => 'Bắn cả khi nợ năng lượng';

  @override
  String get fxReactor => 'Vũ khí quá công suất vẫn bắn, chậm';

  @override
  String fxGenPower(String x) {
    return 'Nạp máy phát ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Dung lượng máy phát ×$x';
  }

  @override
  String get fxSurge => 'Máy phát đầy: đạn ×2';

  @override
  String fxSiphon(int pct) {
    return 'Hạ địch nạp $pct % năng lượng';
  }

  @override
  String fxHp(String x) {
    return 'Thân tàu ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Khiên ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Hồi khiên ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Hạ địch hồi $n HP';
  }

  @override
  String get fxMagnet => 'Hút vật phẩm';

  @override
  String get fxMagnetAll => 'Hút mọi vật phẩm';

  @override
  String fxReflect(int pct) {
    return '$pct % đạn bật lại từ khiên';
  }

  @override
  String get fxReflectGuided => 'Đạn phản xạ tự dẫn';

  @override
  String fxGhost(String sec) {
    return 'Bất tử $sec giây sau khi thân trúng đòn';
  }

  @override
  String get fxNova => 'Khiên vỡ: nổ khắp màn hình';

  @override
  String fxAgility(String x) {
    return 'Nhanh nhẹn ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Vùng trúng ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Tín dụng ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Điểm ×$x';
  }

  @override
  String get fxSatellite => 'Một drone chiến đấu bay theo';

  @override
  String get fxTimewarp => 'Thân trúng đòn làm chậm thời gian';

  @override
  String get fxGambler => 'Mỗi viên là một vũ khí ngẫu nhiên';

  @override
  String get vaultAll => 'TẤT CẢ';

  @override
  String get sigilMissUnknown => 'hình không xác định';

  @override
  String get sigilMissTooSlow => 'quá chậm';

  @override
  String get sigilMissSkippedDot => 'bỏ sót một điểm';

  @override
  String get sigilMissLeftRimEarly => 'thả ra quá sớm';

  @override
  String get sigilMissWrongDirection => 'vẽ ngược chiều';

  @override
  String get sigilMissWrongLayer => 'sai nút vai';

  @override
  String get sigilDry => 'không đủ năng lượng';

  @override
  String get sigilBusy => 'chiêu trước vẫn đang chạy';

  @override
  String get arena => 'ĐẤU TRƯỜNG';

  @override
  String get arenaBossParts => 'BỘ PHẬN TRÙM';

  @override
  String get arenaBareCore => 'chỉ có lõi';

  @override
  String get arenaCompanions => 'BẠN ĐỒNG HÀNH';

  @override
  String get arenaCharge => 'NĂNG LƯỢNG';

  @override
  String get arenaChargeNormal => 'BÌNH THƯỜNG';

  @override
  String get arenaSpeed => 'TỐC ĐỘ THẾ GIỚI';

  @override
  String get arenaDrill => 'LUYỆN TẬP';

  @override
  String get arenaFreePlay => 'TỰ DO';

  @override
  String get arenaFight => 'CHIẾN ĐẤU';

  @override
  String get arenaNewBoss => 'TRÙM MỚI';

  @override
  String get arenaLeave => 'RỜI ĐẤU TRƯỜNG';

  @override
  String get arenaHint =>
      'Trùm quay lại ngay khi gục ngã. Ở đây không lưu gì cả.';

  @override
  String get arenaColCast => 'THÀNH';

  @override
  String get arenaColMiss => 'TRƯỢT';

  @override
  String get arenaColAvg => 'TB';

  @override
  String get arenaColBest => 'TỐT NHẤT';

  @override
  String get arenaColTime => 'NHANH NHẤT';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Trùm $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'TAY CẦM: ẤN CHÚ';

  @override
  String get padSchemeClassic => 'TAY CẦM: CỔ ĐIỂN';

  @override
  String get padSouthpawOn => 'TAY TRÁI: BẬT';

  @override
  String get padSouthpawOff => 'TAY TRÁI: TẮT';

  @override
  String get sigilDescHop => 'Nhảy nhanh theo hướng gạt cần';

  @override
  String get sigilDescSidestep => 'Bước ngang dài băng qua chiến trường';

  @override
  String get sigilDescStrike => 'Lao lên với ba phát đạn nặng rồi lùi lại';

  @override
  String get sigilDescRetreat =>
      'Lùi lại trong khi hỏa lực yểm trợ bắn lên trước';

  @override
  String get sigilDescDash => 'Lướt chéo xuyên làn đạn, bất tử giữa chừng';

  @override
  String get sigilDescRoll => 'Cuộn thân sang bên, bất tử';

  @override
  String get sigilDescShadow => 'Bám dưới địch gần nhất và tiếp tục bắn';

  @override
  String get sigilDescEcho =>
      'Một bóng mờ lặp lại hai giây cuối của bạn với nửa sát thương';

  @override
  String get sigilDescLoop => 'Nhào lộn qua phía trên: đạn bay bên dưới bạn';

  @override
  String get sigilDescSlalom =>
      'Đường cong chữ S băng qua chiến trường với đạn hình quạt';

  @override
  String get sigilDescCorkscrew => 'Xoắn ốc lên trước, bắn tứ phía, bất tử';

  @override
  String get sigilDescSnapshot => 'Một phát đạn nặng theo hướng gạt cần';

  @override
  String get sigilDescBroadside => 'Một loạt đạn từ hai bên sườn';

  @override
  String get sigilDescVolley => 'Năm tia tích năng lượng bắn lên trước';

  @override
  String get sigilDescCaltrop => 'Thả mìn nuốt đạn rồi phát nổ';

  @override
  String get sigilDescFrenzy => 'Súng bắn nhanh hơn trong vài giây';

  @override
  String get sigilDescStasis => 'Địch và đạn của chúng chậm còn một nửa';

  @override
  String get sigilDescHalo => 'Khiên hồi nhanh gấp bốn và không gì xuyên qua';

  @override
  String get sigilDescRadial => 'Một vòng mười sáu viên đạn';

  @override
  String get sigilDescStorm => 'Mọi súng bắn hết cỡ, miễn phí';

  @override
  String get sigilDescPing => 'Bạn đồng hành dồn hỏa lực theo hướng gạt cần';

  @override
  String get sigilDescWingman => 'Gọi máy bay hộ tống tới bên sườn bạn đã vẽ';

  @override
  String get sigilDescHunter => 'Gọi thợ săn bay lên trước và chọn mục tiêu';

  @override
  String get sigilDescWarden => 'Gọi hộ vệ đỡ đạn thay bạn';

  @override
  String get sigilDescFormation =>
      'Bạn đồng hành đổi giữa đội hình rộng và hình nêm';

  @override
  String get sigilDescWhirl => 'Bạn đồng hành bay vòng quanh bạn và nuốt đạn';

  @override
  String get sigilDescSacrifice =>
      'Bạn đồng hành lao xuống và phát nổ, hoàn lại năng lượng';

  @override
  String get grimoire => 'SÁCH PHÉP';

  @override
  String get grimoireHint =>
      'Vẽ bằng cần phải. Giữ LB cho ARMS, RB cho WING, cả hai cho MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'giá $cost';
  }

  @override
  String get sigilUntouchable => 'bất tử';

  @override
  String get lessonWatch => 'XEM';

  @override
  String get lessonTrace => 'VẼ THEO';

  @override
  String get lessonSlow => 'CHẬM';

  @override
  String get lessonLive => 'TỐC ĐỘ THẬT';

  @override
  String get lessonStreak => 'NĂM LẦN LIÊN TIẾP';

  @override
  String get lessonLearned => 'ĐÃ THUỘC';

  @override
  String lessonTempo(int pct) {
    return 'NHỊP $pct %';
  }

  @override
  String get hintHop => 'Gạt nhanh cần phải';

  @override
  String get hintLoop => 'Vẽ một vòng tròn: bay qua làn đạn';

  @override
  String get hintStream => 'Bóp LT: hai hoặc ba luồng đạn';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'KHÔNG';

  @override
  String kataNext(String sigil, String secs) {
    return 'tiếp theo $sigil sau $secs giây';
  }

  @override
  String get arenaGauntlet => 'THỬ THÁCH';

  @override
  String get arenaOn => 'BẬT';

  @override
  String get arenaOff => 'TẮT';

  @override
  String gauntletRating(int rating, int best) {
    return 'Điểm $rating · cao nhất $best';
  }

  @override
  String get duelWarning => 'CẢNH BÁO';

  @override
  String get duelHintPad1 => 'Cần phải ngắm và bắn';

  @override
  String get duelHintPad2Rt => 'Giữ RT, LB hoặc RB: cần phải vẽ sigil';

  @override
  String get duelHintPad2Lt => 'Giữ LT, LB hoặc RB: cần phải vẽ sigil';

  @override
  String get duelHintClassic =>
      'Cần trái để bay · B, RB hoặc RT bắn theo hướng mũi tàu';

  @override
  String get duelHintKeys1 => 'Phím mũi tên ngắm và bắn · WASD để bay';

  @override
  String get duelHintKeys2 =>
      'Phím cách bắn theo hướng mũi tàu · bàn phím số vẽ sigil';

  @override
  String get arenaDuelBinding => 'THẾ ĐẤU';

  @override
  String get duelBindingRt => 'RT + CẦN';

  @override
  String get duelBindingLt => 'LT + CẦN';

  @override
  String get arenaDuelFrame => 'PHÍA TRƯỚC TRÊN TAY CẦM';

  @override
  String get duelFrameNose => 'MŨI TÀU';

  @override
  String get duelFrameUp => 'LÊN TRÊN';

  @override
  String get arenaDuelAimFires => 'NGẮM LÀ BẮN';

  @override
  String get duelCutInFirst => 'CẬN CẢNH TRÙM: LẦN ĐẦU';

  @override
  String get duelCutInAlways => 'CẬN CẢNH TRÙM: LUÔN LUÔN';

  @override
  String get duelCutInNever => 'CẬN CẢNH TRÙM: KHÔNG BAO GIỜ';

  @override
  String get arenaDuelDrill => 'LUYỆN ĐẤU';

  @override
  String get duelDrillOff => 'KHÔNG';

  @override
  String get duelDrillAim => 'NGẮM VÀ BẮN';

  @override
  String get duelDrillAimHow => 'Hướng cần phải về phía trùm và bắn trúng';

  @override
  String get duelDrillHold => 'GIỮ MŨI TÀU';

  @override
  String get duelDrillHoldHow => 'Giữ một nút thế đấu và bay: mũi tàu đứng yên';

  @override
  String get duelDrillDraw => 'VẼ VỀ PHÍA TRƯỚC';

  @override
  String get duelDrillDrawHow => 'Trong thế đấu, vẽ một sigil về phía trùm';

  @override
  String get duelDrillTurn => 'QUAY LẠI';

  @override
  String get duelDrillTurnHow => 'Trùm ở bên dưới: xoay mũi tàu và bắn trúng';

  @override
  String get duelDrillDone => 'XONG';

  @override
  String get swapHint => 'Giữ hai ngón tay để bắn bằng bộ vũ khí thứ hai';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: bắn mạnh hơn';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: thân tàu đã sửa';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount khiên, sạc nhanh hơn';
  }

  @override
  String get pickupGenerator => 'Máy phát mạnh hơn: thêm năng lượng cho vũ khí';

  @override
  String pickupCredits(String amount) {
    return '+$amount tín dụng để tiêu ở ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Vật phẩm vũ khí tăng cấp súng: sát thương cao hơn, bắn nhanh hơn';

  @override
  String get tutPickupHealth =>
      'Vật phẩm sửa chữa vá thân tàu; khi đầy máu sẽ tăng HP tối đa';

  @override
  String get tutPickupShield => 'Khiên đỡ đòn trước thân tàu và tự hồi lại';

  @override
  String get tutPickupGenerator =>
      'Máy phát cấp năng lượng cho súng: càng nhiều năng lượng, càng nhiều súng bắn';

  @override
  String get tutPickupCredits =>
      'Dùng tín dụng mua súng và nâng cấp ở ComCenter giữa các vòng';

  @override
  String get tutBoss =>
      'BOSS! Máu của nó là thanh trên cùng. Di chuyển và bắn liên tục';

  @override
  String get tutLowHp => 'Thân tàu yếu! Sửa bằng vật phẩm hoặc ở ComCenter';

  @override
  String get tutGenStarved =>
      'Súng cần nhiều năng lượng hơn máy phát cấp: nâng cấp nó';

  @override
  String get tutCanAfford => 'Bạn đủ tiền nâng cấp: ghé ComCenter sau vòng này';

  @override
  String get tutFly => 'Kéo để bay. Súng bắn khi ngón tay còn chạm màn hình';

  @override
  String get introCollect => 'Nhặt các biểu tượng kẻ địch rơi ra';

  @override
  String get introShop => 'Giữa các vòng, tiêu tín dụng ở ComCenter';

  @override
  String get objBoss => 'Mục tiêu: sống sót qua các đợt và hạ boss';

  @override
  String get objSurvive => 'Mục tiêu: sống sót qua các đợt';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits tín dụng · $kills hạ gục';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Vũ khí tốt nhất: $weapon';
  }

  @override
  String get deathBoss =>
      'Đạn boss rất mạnh: khiên tốt hơn cho bạn thêm thời gian';

  @override
  String get deathShield =>
      'Nâng cấp khiên ở ComCenter: nó đỡ đòn trước thân tàu';

  @override
  String get deathGuns =>
      'Súng mạnh hơn quét sạch các đợt trước khi chúng làm hại bạn';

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
      '[↑↓] Hàng   [←→] Chọn   [ENTER] Mua/Nâng cấp/Đổi   [DEL] Bán   [ESC] Tiếp tục';

  @override
  String get swapHintMouse =>
      'Giữ chuột phải hoặc Shift để bắn bằng bộ vũ khí thứ hai';

  @override
  String get tutFlyMouse => 'Di chuột để bay. Giữ chuột trái để bắn';

  @override
  String get grimoireHintKeys =>
      'Gõ các hình trên bàn phím số hoặc trên U I O / J K L / M , . Giữ Shift cho ARMS, Ctrl cho WING, cả hai cho MEGA BLAST.';

  @override
  String get hintHopKeys => 'Nhấn một phím số: bạn nhảy theo hướng đó';

  @override
  String get hintLoopKeys =>
      'Gõ một vòng tròn trên bàn phím số: bạn bay qua làn đạn';

  @override
  String get hintStreamKeys => 'Nhấn E: hai hoặc ba luồng. Q giảm lại';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'CHƠI LẠI';

  @override
  String get hintWeapon => 'Vũ khí';

  @override
  String get hintAction => 'Hành động';

  @override
  String get hintConfirm => 'Xác nhận';

  @override
  String get hintHold => 'giữ';

  @override
  String get hintArea => 'Khu vực';

  @override
  String get hintScroll => 'Cuộn';

  @override
  String missingCredits(String amount) {
    return 'Thiếu $amount tín dụng';
  }

  @override
  String get newBadge => 'MỚI';

  @override
  String get skinOwned => 'Đã sở hữu';

  @override
  String get skinActive => 'Đang dùng';

  @override
  String get modeEndless => 'VÔ TẬN';

  @override
  String get changeSkin => 'ĐỔI SKIN';

  @override
  String get hintApplyResume => 'Dùng và bay tiếp';

  @override
  String get hintBack => 'Quay lại';

  @override
  String get hintMode => 'Chế độ';

  @override
  String objSigilRow(String name, int count) {
    return 'Dùng $name $count lần liên tiếp';
  }

  @override
  String get newSigil => 'SIGIL MỚI';

  @override
  String lessonStart(String name) {
    return 'LUYỆN TẬP: $name';
  }

  @override
  String get lessonAgain => 'HỌC LẠI';

  @override
  String get lessonNext => 'TIẾP';

  @override
  String sigilLocked(int mission) {
    return 'chưa học: sau nhiệm vụ $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · miễn phí';
  }

  @override
  String practiceDone(String name) {
    return '$name: xong!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Cần trái để bay. Giữ $trigger để bắn liên tục';
  }

  @override
  String get guideHopJax => 'Hop! Gạt một cái, thế thôi.';

  @override
  String get guideHopMira => 'Không có cú né nào rẻ hơn.';

  @override
  String get guideCharge =>
      'Sigil tốn năng lượng. Điện dư từ máy phát sẽ nạp lại.';

  @override
  String get guideSidestepJax => 'Sidestep, một đường ngang.';

  @override
  String get guideSidestepMira => 'Nửa màn hình trong nửa giây.';

  @override
  String get guideDrawHop =>
      'Đến lượt bạn. Gạt nhanh cần phải, hướng nào cũng được.';

  @override
  String get guideDrawHopKeys =>
      'Đến lượt bạn. Nhấn một phím số, hướng nào cũng được.';

  @override
  String get guideDrawAgain =>
      'Chưa đúng rồi. Bám theo đường kẻ và thử lại nhé.';

  @override
  String get guideRulesRow => 'Giờ làm thật: ba lần liên tiếp.';

  @override
  String get guideRulesReset =>
      'Vẽ hỏng hoặc chen sigil khác vào giữa là phải làm lại từ đầu.';

  @override
  String get guideRulesMission =>
      'Nhiệm vụ tới cũng đòi ba lần liên tiếp. Không đủ thì khỏi đi tiếp.';

  @override
  String get guideRulesFree =>
      'Luật là vậy. Cho đến khi làm được, bạn không tốn năng lượng.';

  @override
  String get guideRulesAgain =>
      'Luật như cũ: ở đây, rồi lần nữa trong nhiệm vụ tới.';

  @override
  String get guideGo => 'Lên nào!';

  @override
  String guideHit(int count) {
    return 'Lần thứ $count!';
  }

  @override
  String get guideSlip => 'Hỏng rồi. Quay về số không.';

  @override
  String get guideOther => 'Có sigil khác chen vào. Quay về số không.';

  @override
  String get guideDoneJax => 'Ba lần liên tiếp. Chiêu này là của bạn.';

  @override
  String get guideDoneMira =>
      'Nhiệm vụ tới cũng làm y vậy. Hẹn gặp ngoài chiến trường.';

  @override
  String get newCampaign => 'CHIẾN DỊCH MỚI';

  @override
  String get newCampaignConfirm => 'TOÀN BỘ TIẾN TRÌNH SẼ MẤT. NHẤN LẦN NỮA';

  @override
  String objLayerRow(String name, int count) {
    return 'Dùng sigil $name bất kỳ $count lần liên tiếp';
  }

  @override
  String objPing(int count) {
    return 'Gọi bạn đồng hành, rồi dùng PING $count lần liên tiếp';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: lên số ba $count lần';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: để $count viên đạn sượt qua bạn';
  }

  @override
  String objChain(int count) {
    return 'FLOW: nối $count sigil khác nhau';
  }

  @override
  String get objFlowS => 'Đạt FLOW S';

  @override
  String get objMega => 'Bắn một phát MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'LOOP qua $count viên đạn trong một lần';
  }

  @override
  String get newSkill => 'KỸ NĂNG MỚI';

  @override
  String get campaignTeaches =>
      'Chiến dịch giờ dạy từng sigil một. Những gì bạn đã bay qua được tính là đã thuộc.';

  @override
  String get guideDrawShape => 'Đến lượt bạn. Vẽ hình này bằng cần phải.';

  @override
  String get guideDrawShapeKeys =>
      'Đến lượt bạn. Nhấn các điểm trên phím số, từ đầu đến cuối.';

  @override
  String guideDrawHeld(String button) {
    return 'Đến lượt bạn. Giữ $button rồi vẽ.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Giữ $button là bạn đang vẽ Arms.';
  }

  @override
  String get guideArmsMira =>
      'Vẫn hình đó, vẫn ý đó. Nhưng giờ là để tấn công.';

  @override
  String guideWingJax(String button) {
    return 'Giữ $button để vào lớp Wing.';
  }

  @override
  String get guideWingMira =>
      'Bạn không đơn độc đâu. Wing gọi bạn đồng hành đến.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Bóp $button trong lúc bắn.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E lên số, Q xuống số.';

  @override
  String get guideOverstreamMira =>
      'Hai luồng đạn, rồi ba. Máy phát lo phần năng lượng.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Giữ $button.';
  }

  @override
  String get guideFocusMira =>
      'Bạn bay chậm lại và thấy hitbox. Đạn sượt qua cho năng lượng.';

  @override
  String get guideFlowJax => 'Flow. Đừng bao giờ lặp lại một sigil.';

  @override
  String get guideFlowMira =>
      'Mỗi sigil mới nâng hạng thêm: nhiều điểm hơn, nhiều năng lượng hơn.';

  @override
  String guideBreakMira(String button) {
    return 'Đổi ý à? $button sẽ ngắt sigil giữa chừng.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Giữ $button và chờ.';
  }

  @override
  String get guideMegaMira =>
      'Khiên và máy phát dồn vào một tia. Thả ra là bắn.';

  @override
  String get guideThroughJax => 'Mẹo đây: Loop thẳng qua bức tường đạn.';

  @override
  String get guideThroughMira =>
      'Mỗi viên lướt dưới bạn trả năng lượng. Năm viên hoàn nửa Loop.';

  @override
  String get guideFirstSJax => 'Mẹo cuối: đường rẻ nhất để lên S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Gạt. $arms rồi gạt. $wing rồi gạt. Lặp lại ba vòng.';
  }

  @override
  String get guideFinaleJax => 'Hết rồi đó. Sách phép của bạn đã đầy đủ.';

  @override
  String get guideFinaleMira =>
      'Đấu trường và Thử thách đã mở. Đi trổ tài thôi.';

  @override
  String get guideDuelJax => 'Trùm kìa! Trận này là đấu tay đôi.';

  @override
  String get guideDuelMira => 'Giờ mũi tàu xoay được rồi. Ngắm bằng cần phải.';

  @override
  String get guideDuelMiraKeys =>
      'Giờ mũi tàu xoay được rồi. Ngắm bằng phím mũi tên.';

  @override
  String guideDuelDraw(String button) {
    return 'Muốn vẽ sigil, hãy giữ $button. Phía trước là hướng bạn ngắm.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigil vẫn gõ như cũ. Phía trước là hướng bạn ngắm.';

  @override
  String get guideRulesNext => 'Nhiệm vụ tới cũng đòi bạn làm y như vậy.';

  @override
  String get guideRulesStar =>
      'Trong nhiệm vụ tới, nó cho một ngôi sao, không bắt buộc.';

  @override
  String guideGoLayer(String button) {
    return 'Lên nào! Giữ $button, sigil nào cũng được, ba lần liên tiếp.';
  }

  @override
  String guideGoPing(String button) {
    return 'Gọi một bạn đồng hành. Rồi $button và gạt, ba lần liên tiếp.';
  }

  @override
  String get guideGoGear => 'Bóp hết cỡ, ba lần. Giữa các lần nhớ thả ra.';

  @override
  String get guideGoGearKeys => 'Lên số ba, ba lần. Giữa các lần nhớ xuống số.';

  @override
  String get guideGoGraze => 'Giữ nguyên, và để ba viên đạn sượt qua.';

  @override
  String get guideGoChain => 'Ba sigil khác nhau, nối liền nhau!';

  @override
  String get guideGoMega => 'Một phát là đủ. Thả đi!';

  @override
  String get guideGoThrough => 'Tường đạn tới kìa. Loop!';

  @override
  String get guideGoFirstS => 'Đến lượt bạn, lên thẳng S!';

  @override
  String get guideAlone =>
      'Chưa có ai nghe lệnh cả. Gọi bạn đồng hành trước đã.';

  @override
  String get guideBroken => 'Chuỗi đứt rồi. Nối lại từ đầu nhé.';

  @override
  String get guideDoneSystem => 'Đúng rồi đó. Giờ nó là của bạn.';

  @override
  String get guideStrikeJax => 'Strike, từ sau ra trước!';

  @override
  String get guideStrikeMira => 'Lao vào, ba phát đạn nặng, rồi rút ra.';

  @override
  String get guideRetreatJax => 'Retreat, từ trước ra sau.';

  @override
  String get guideRetreatMira => 'Lùi lại mà súng vẫn nổ đều.';

  @override
  String get guideDashJax => 'Dash, từ góc này sang góc kia.';

  @override
  String get guideDashMira => 'Xuyên thẳng qua làn đạn. Giữa chừng bạn bất tử.';

  @override
  String get guideRollJax => 'Roll, một phần tư vòng.';

  @override
  String get guideRollMira => 'Một cú cuộn thân. Đạn cứ thế xuyên qua.';

  @override
  String get guideShadowJax => 'Shadow, nửa vòng phía trên.';

  @override
  String get guideShadowMira =>
      'Nó giữ bạn ngay dưới địch gần nhất và bắn không ngừng.';

  @override
  String get guideEchoJax => 'Echo, nửa vòng phía dưới.';

  @override
  String get guideEchoMira =>
      'Một tàu bóng lặp lại hai giây cuối của bạn. Hỏa lực gấp đôi.';

  @override
  String get guideLoopJax => 'Loop! Một vòng tròn trọn vẹn.';

  @override
  String get guideLoopMira =>
      'Nhào lộn qua phía trên. Đạn địch bay bên dưới bạn.';

  @override
  String get guideSlalomJax => 'Slalom: vẽ chữ Z.';

  @override
  String get guideSlalomMira =>
      'Lượn chữ S băng qua chiến trường, rải đạn hình quạt.';

  @override
  String get guideCorkscrewJax => 'Và Corkscrew, hai vòng tròn trọn vẹn!';

  @override
  String get guideCorkscrewMira =>
      'Xoáy lên trước, bắn tứ phía, và không gì chạm được bạn.';

  @override
  String get guideSnapshotMira => 'Một phát đạn nặng, đúng hướng bạn gạt.';

  @override
  String get guideBroadsideMira =>
      'Hai bên sườn cùng nổ súng. Chuyên trị bầy địch đánh ngang.';

  @override
  String get guideVolleyJax => 'Volley, từ sau ra trước.';

  @override
  String get guideVolleyMira =>
      'Năm tia tích năng lượng bắn lên trước. Trùm cũng phải tan chảy.';

  @override
  String get guideCaltropMira => 'Quả mìn nuốt đạn, rồi nổ tung.';

  @override
  String get guideFrenzyJax => 'Frenzy, một phần tư vòng.';

  @override
  String get guideFrenzyMira =>
      'Súng bắn nhanh hơn trong ba giây. Để dành cho đợt địch mới.';

  @override
  String get guideStasisJax => 'Stasis! Nửa vòng phía trên.';

  @override
  String get guideStasisMira => 'Mọi thứ chậm còn một nửa. Hít thở, ngắm, né.';

  @override
  String get guideHaloJax => 'Halo, nửa vòng phía dưới.';

  @override
  String get guideHaloMira => 'Không gì lọt qua, và khiên hồi nhanh gấp bốn.';

  @override
  String get guideRadialJax => 'Radial: một vòng tròn trọn vẹn.';

  @override
  String get guideRadialMira =>
      'Mười sáu viên đạn tỏa tròn. Bị vây à? Không lâu đâu.';

  @override
  String get guideStormJax =>
      'Và chiêu lớn đây. Storm, hai vòng tròn trọn vẹn!';

  @override
  String get guideStormMira => 'Mọi khẩu súng bắn hết cỡ, miễn phí. Nhìn kìa!';

  @override
  String get guideWingmanJax => 'Wingman! Một đường ngang.';

  @override
  String get guideWingmanMira =>
      'Bạn vẽ về bên nào, máy bay hộ tống nhập đội ở bên đó.';

  @override
  String get guideHunterMira => 'Nó bay trước và hạ mục tiêu giúp bạn.';

  @override
  String get guideWardenMira =>
      'Vệ sĩ của bạn. Nó đỡ những viên đạn nhắm vào bạn.';

  @override
  String get guidePingJax => 'Ping, chỉ một cú gạt.';

  @override
  String get guidePingMira =>
      'Mọi bạn đồng hành dồn hỏa lực vào hướng bạn chỉ.';

  @override
  String get guideFormationMira =>
      'Dàn rộng để phủ chiến trường, hình nêm để chọc thủng.';

  @override
  String get guideWhirlJax => 'Whirl, một vòng tròn trọn vẹn.';

  @override
  String get guideWhirlMira =>
      'Bạn đồng hành bay vòng quanh bạn và nuốt đạn bay tới.';

  @override
  String get guideSacrificeJax => 'Và Sacrifice, nửa vòng phía dưới.';

  @override
  String get guideSacrificeMira =>
      'Họ lao vào và phát nổ, còn bạn nhận lại năng lượng.';

  @override
  String get bossFight => 'ĐẤU TRÙM';

  @override
  String get bossFightWon => 'ĐÃ HẠ MỌI TRÙM';

  @override
  String get bossFightBuild =>
      'Trong bản đầy đủ, bạn tự chế tạo những con tàu như thế này.';

  @override
  String get demoEndTitle => 'HẾT BẢN DEMO';

  @override
  String get demoFullGame =>
      'Bản đầy đủ có toàn bộ 20 nhiệm vụ, mọi giao diện, đấu trường và chơi co-op. Tiến trình của bạn được giữ nguyên.';

  @override
  String get demoGetFull => 'TẢI BẢN ĐẦY ĐỦ';

  @override
  String get demoLocked => 'BẢN ĐẦY ĐỦ';
}

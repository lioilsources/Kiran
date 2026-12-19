// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get cancel => '취소';

  @override
  String get connect => '연결';

  @override
  String get gameOverEndless => '섹터 1에서 재정비 중 — 장비와 크레딧은 유지됩니다';

  @override
  String get waitingForHost => '호스트를 기다리는 중...';

  @override
  String get waitingForHostHint => '호스트가 준비되면 게임이 시작됩니다';

  @override
  String get vesselLost => '기체 손실';

  @override
  String scoreValue(String score) {
    return '점수: $score';
  }

  @override
  String creditsValue(String credits) {
    return '크레딧: $credits';
  }

  @override
  String get creditsPrefix => '크레딧: ';

  @override
  String get leaderboard => '순위표';

  @override
  String get achievements => '업적';

  @override
  String get redeploy => '재출격';

  @override
  String get resume => '계속';

  @override
  String get pause => '일시정지';

  @override
  String get paused => '일시정지됨';

  @override
  String get skins => '스킨';

  @override
  String get skin => '스킨';

  @override
  String get soundOn => '효과음: 켬';

  @override
  String get soundOff => '효과음: 끔';

  @override
  String get musicOn => '음악: 켬';

  @override
  String get musicOff => '음악: 끔';

  @override
  String get statsOn => '통계: 켬';

  @override
  String get statsOff => '통계: 끔';

  @override
  String get rateApp => '앱 평가하기';

  @override
  String get quitToDesktop => '데스크톱으로 나가기';

  @override
  String get selectSkin => '스킨 선택';

  @override
  String get quit => '종료';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get locked => '잠김';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'SH';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String sectorUnknownSpace(int level) {
    return '섹터 $level — 미지의 우주';
  }

  @override
  String get player2Joined => '플레이어 2가 참가했습니다!';

  @override
  String get player2Disconnected => '플레이어 2의 연결이 끊겼습니다';

  @override
  String get hostDisconnected => '호스트의 연결이 끊겼습니다';

  @override
  String maxLevelSold(String amount) {
    return '최대 레벨! \$$amount에 판매';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return '무기 레벨 $tier 해금';
  }

  @override
  String get cheatsEnabled => '치트 켜짐';

  @override
  String get cheatsDisabled => '치트 꺼짐';

  @override
  String get cheatsMaxed => '치트: 크레딧 최대, 모든 무기 해금';

  @override
  String get cheats => '치트';

  @override
  String get maxCredits => '크레딧 최대';

  @override
  String get sectionStats => '능력치';

  @override
  String get sectionLoadout => '장착 무기';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => '강화';

  @override
  String get sell => '판매';

  @override
  String get buy => '구매';

  @override
  String get commandCenter => '사령부';

  @override
  String get pilot => '파일럿';

  @override
  String get dps => 'DPS';

  @override
  String get score => '점수';

  @override
  String get nextWeapon => '다음 무기까지';

  @override
  String pointsValue(String points) {
    return '$points점';
  }

  @override
  String get slotFront => '전방';

  @override
  String get slotLeft => '왼쪽';

  @override
  String get slotRight => '오른쪽';

  @override
  String get slotGen => 'Gen';

  @override
  String get power => 'EN';

  @override
  String get startMission => '임무 시작';

  @override
  String get continueMission => '임무 계속';

  @override
  String get padControlsHint =>
      '[↑↓] 줄   [←→] 선택   [B] 구매/강화/교체   [X/Y] 판매   [OPTIONS] 계속';

  @override
  String get host => '호스트';

  @override
  String get connectToHost => '호스트에 연결';

  @override
  String hostingAt(String ip) {
    return '호스팅 중  $ip';
  }

  @override
  String ipValue(String ip) {
    return 'IP: $ip';
  }

  @override
  String get join => '참가';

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
  String get overload => '과부하';

  @override
  String weaponOff(String weapon) {
    return '$weapon 꺼짐 — 발전기 출력 부족';
  }

  @override
  String unlocksAt(String points) {
    return '$points점에서 해금';
  }

  @override
  String get swapHint => '두 손가락을 대고 있으면 두 번째 무기 세트로 발사';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: 더 강한 사격';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: 선체 수리';
  }

  @override
  String pickupShield(int amount) {
    return '보호막 +$amount, 더 빨리 충전';
  }

  @override
  String get pickupGenerator => '발전기 강화: 무기에 더 많은 에너지';

  @override
  String pickupCredits(String amount) {
    return '+$amount 크레딧, ComCenter에서 사용';
  }

  @override
  String nodeLevel(int level) {
    return '레벨 $level';
  }

  @override
  String get tutPickupWeapon => '무기 아이템은 무기 레벨을 올립니다: 피해 증가, 연사 속도 증가';

  @override
  String get tutPickupHealth => '수리 아이템은 선체를 고칩니다. 체력이 가득하면 최대 HP가 오릅니다';

  @override
  String get tutPickupShield => '실드는 선체보다 먼저 공격을 막고 스스로 충전됩니다';

  @override
  String get tutPickupGenerator =>
      '발전기는 무기에 전력을 공급합니다. 전력이 많을수록 더 많은 무기가 발사됩니다';

  @override
  String get tutPickupCredits => '크레딧으로 라운드 사이에 ComCenter에서 무기와 업그레이드를 구매하세요';

  @override
  String get tutBoss => '보스! 상단 바가 보스의 체력입니다. 계속 움직이며 사격하세요';

  @override
  String get tutLowHp => '선체 위험! 수리 아이템이나 ComCenter에서 고치세요';

  @override
  String get tutGenStarved => '무기가 발전기보다 많은 전력을 요구합니다: 업그레이드하세요';

  @override
  String get tutCanAfford => '업그레이드할 수 있습니다: 이번 라운드 후 ComCenter를 확인하세요';

  @override
  String get tutFly => '드래그해서 비행하세요. 손가락을 대고 있는 동안 무기가 발사됩니다';

  @override
  String get introCollect => '적이 떨어뜨리는 아이콘을 잡으세요';

  @override
  String get introShop => '라운드 사이에 ComCenter에서 크레딧을 사용하세요';

  @override
  String get objBoss => '목표: 적의 웨이브에서 살아남고 보스를 처치하세요';

  @override
  String get objSurvive => '목표: 적의 웨이브에서 살아남으세요';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits 크레딧 · $kills 격추';
  }

  @override
  String roundBestWeapon(String weapon) {
    return '최고의 무기: $weapon';
  }

  @override
  String get deathBoss => '보스의 공격은 강력합니다: 더 강한 실드가 시간을 벌어 줍니다';

  @override
  String get deathShield => 'ComCenter에서 실드를 업그레이드하세요: 선체보다 먼저 공격을 막습니다';

  @override
  String get deathGuns => '강한 무기는 적이 피해를 주기 전에 웨이브를 쓸어버립니다';
}

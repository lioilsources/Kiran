// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get ok => '확인';

  @override
  String get cancel => '취소';

  @override
  String get connect => '연결';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return '$hostName에 연결할 수 없습니다';
  }

  @override
  String get nearbyJoinFailedBody =>
      '호스트는 보였지만 연결이 이루어지지 않았습니다.\n\n근거리 플레이에는 P2P Wi-Fi가 필요한데, iOS는 개인용 핫스팟이 켜져 있으면 이를 끕니다. 두 기기 모두 핫스팟을 끄고 다시 시도하거나, 두 기기를 같은 Wi-Fi에 연결하세요.';

  @override
  String get gameOverCampaign => '임무 실패 — 장비와 크레딧은 유지됩니다. 사령부에서 다시 도전하세요.';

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
  String get mainMenu => '메인 메뉴';

  @override
  String get quitToDesktop => '데스크톱으로 나가기';

  @override
  String get selectSkin => '스킨 선택';

  @override
  String get difficulty => '난이도';

  @override
  String get language => '언어';

  @override
  String get languageAuto => '자동';

  @override
  String get difficultyEasy => '쉬움';

  @override
  String get difficultyNormal => '보통';

  @override
  String get difficultyHard => '어려움';

  @override
  String get difficultyLord => '로드';

  @override
  String get campaign => '캠페인';

  @override
  String get quit => '종료';

  @override
  String get restorePurchases => '구매 복원';

  @override
  String get locked => '잠김';

  @override
  String get mainMenuTooltip => '메인 메뉴';

  @override
  String nodeLevel(int level) {
    return '레벨 $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return '레벨 $level · 보스 $ordinal';
  }

  @override
  String get nodeLockedHint => '잠김. 이전 임무를 먼저 완료하세요.';

  @override
  String get flyAgain => '다시 출격';

  @override
  String get launch => '출격';

  @override
  String zoneLabel(int zone) {
    return '구역 $zone';
  }

  @override
  String get objectiveStar => '별';

  @override
  String get continueButton => '계속';

  @override
  String get replayNode => '임무 다시 하기';

  @override
  String get retry => '재도전';

  @override
  String get nodeCleared => '임무 완료';

  @override
  String get nodeFailed => '임무 실패';

  @override
  String get weaponTierUnlocked => '새 무기 등급 해금';

  @override
  String get onSaleInComCenter => '사령부에서 판매 중.';

  @override
  String get requiredTasksHint =>
      '필수 목표가 임무의 성패를 결정합니다. 다시 출격하세요 — 얻은 것은 그대로 남습니다.';

  @override
  String get objClear => '섹터 소탕';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '적 $count기 격추',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => '선체 피해 없이 완료';

  @override
  String objHull(int percent) {
    return '선체 $percent% 이상으로 완료';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$weapon(으)로 $count기 처치',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '측면 무기로 $count기 처치',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return '$weapon을(를) 전방에 장착하고 출격';
  }

  @override
  String objFlyWithSide(String weapon) {
    return '$weapon을(를) 측면에 장착하고 출격';
  }

  @override
  String get objBuySideGun => '사령부에서 측면 무기 구매';

  @override
  String objUpgradeGenerator(int level) {
    return '발전기를 레벨 $level까지 강화';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return '전방 무기를 레벨 $level까지 강화';
  }

  @override
  String objUpgradeSideGun(int level) {
    return '측면 무기를 레벨 $level까지 강화';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아이템 $count개 획득',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '편대 $count개 전멸',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => '소행성에 충돌하지 않기';

  @override
  String objUnderTime(int seconds) {
    return '$seconds초 안에 완료';
  }

  @override
  String get objStripBoss => '코어보다 먼저 보스의 모든 부품 파괴';

  @override
  String get joinCoopTitle => '협동 플레이 참가';

  @override
  String get cannotSearchNetwork => '이 네트워크에서는 검색할 수 없습니다';

  @override
  String get joinHintNearby =>
      '같은 Wi-Fi라면 모든 기기에서 됩니다. iPhone, iPad, Mac은 Wi-Fi 없이도 가까이 있으면 서로 찾을 수 있습니다 — 두 기기 모두 개인용 핫스팟을 끈 상태에서.';

  @override
  String get joinHintWifi => '두 플레이어가 같은 Wi-Fi에 있어야 합니다 — 개인용 핫스팟도 됩니다.';

  @override
  String noHostsYet(String hint) {
    return '아직 호스트가 없습니다. $hint';
  }

  @override
  String get lookingForHosts => '이 Wi-Fi와 주변에서 호스트를 찾는 중…';

  @override
  String get hostNearby => '근처 · Bluetooth / P2P Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · 같은 Wi-Fi';
  }

  @override
  String get enterIpManually => 'IP 직접 입력';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'SH';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — 보호막';
  }

  @override
  String get bossPartTurret => '포탑';

  @override
  String get bossPartShieldPod => '보호막 포드';

  @override
  String get bossPartThruster => '추진기';

  @override
  String get bossPartCannon => '캐논';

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
  String get launchMission => '임무 개시';

  @override
  String get startMission => '임무 시작';

  @override
  String get continueMission => '임무 계속';

  @override
  String get padControlsHint =>
      '[↑↓] 줄   [←→] 선택   [A] 구매/강화/교체   [X/Y] 판매   [OPTIONS] 계속';

  @override
  String get host => '호스트';

  @override
  String hostingAs(String name) {
    return '호스팅 중: $name';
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
  String joinConnecting(String target) {
    return '$target에 연결 중…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return '호스트가 응답하지 않습니다: $reason.\n\n두 플레이어가 같은 Wi-Fi(개인용 핫스팟도 가능)에 있어야 하고 호스트가 HOST를 눌러야 합니다. 주소를 확인하고 다시 시도하세요.';
  }

  @override
  String get lanJoinNoAnswer => '응답 없음';

  @override
  String objBossUnder(int seconds) {
    return '보스 코어를 등장 후 $seconds초 안에 파괴';
  }

  @override
  String get sectionHangar => '격납고';

  @override
  String get sectionVault => '보관함';

  @override
  String get rackSide => '측면';

  @override
  String get rackHull => '선체';

  @override
  String get rarityCommon => '일반';

  @override
  String get rarityRare => '희귀';

  @override
  String get rarityMythic => '신화';

  @override
  String get curse => '저주';

  @override
  String get modFit => '장착';

  @override
  String get modUnfit => '해제';

  @override
  String get modForge => '단조';

  @override
  String get forgeHint => '같은 등급 3개를 골라 상위 1개를 단조';

  @override
  String get vaultEmpty =>
      '아직 모드가 없습니다. 노드를 별 만점으로 클리어하거나, 보스를 빨리 잡거나, 무한 모드 보스를 격추하세요.';

  @override
  String modNeeds(String families) {
    return '$families와 작동';
  }

  @override
  String get modRackFull => '랙이 가득 참';

  @override
  String get modAlreadyFitted => '이미 장착됨';

  @override
  String get modWrongRack => '이 랙에 맞지 않음';

  @override
  String modsSpilled(int n) {
    return '모드 $n개가 보관함으로 돌아감';
  }

  @override
  String get hullLocked => '잠김';

  @override
  String hullUnlockBoss(int n) {
    return '캠페인 보스 $n 처치';
  }

  @override
  String get hullUnlockFinish => '캠페인 완료 또는 섹터 30 도달';

  @override
  String get statAgility => '기동';

  @override
  String get statHitbox => '피격';

  @override
  String get perkNone => '기본 기체';

  @override
  String get perkAfterimage => '정지 시 사격 ×1.5';

  @override
  String get perkBulwark => '실드를 넘은 피해 절반';

  @override
  String get perkOverclock => '용량 130%까지 무기 발사, 더 느리게';

  @override
  String get perkBattery => '무료 드론이 함께 비행';

  @override
  String get rewardTitle => '보상';

  @override
  String newHull(String name) {
    return '새 선체: $name';
  }

  @override
  String get socketEmpty => '비어 있음';

  @override
  String fxStreams(int n) {
    return '평행 사격 $n줄';
  }

  @override
  String fxFan(int n) {
    return '$n발 부채꼴';
  }

  @override
  String fxSalvo(int n) {
    return '$n연발';
  }

  @override
  String fxFireRate(String x) {
    return '연사 속도 ×$x';
  }

  @override
  String fxDamage(String x) {
    return '피해 ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return '탄속 ×$x';
  }

  @override
  String fxShotSize(String x) {
    return '탄 크기 ×$x';
  }

  @override
  String fxPower(String x) {
    return '전력 소모 ×$x';
  }

  @override
  String fxHoming(int n) {
    return '유도 +$n';
  }

  @override
  String fxPierce(int n) {
    return '$n개 목표 관통';
  }

  @override
  String get fxPierceAll => '모두 관통';

  @override
  String fxCrit(int pct, String x) {
    return '$pct% 확률로 피해 ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return '보스 치명타 ×$x';
  }

  @override
  String fxFork(int n) {
    return '처치 시 $n발 확산';
  }

  @override
  String get fxChain => '확산탄이 다시 확산';

  @override
  String get fxSplit => '명중 시 둘로 분열';

  @override
  String get fxFrost => '명중하면 적 감속';

  @override
  String get fxCrossfire => '측면 무기가 중앙 조준';

  @override
  String get fxRearguard => '측면 무기가 뒤로도 발사';

  @override
  String get fxOrbit => '탄이 구불구불 날아감';

  @override
  String fxBounce(int n) {
    return '벽에서 $n번 튕김';
  }

  @override
  String get fxBounceTop => '…위쪽에서도';

  @override
  String get fxOverdrive => '전력 빚으로도 발사';

  @override
  String get fxReactor => '용량 초과 무기도 천천히 발사';

  @override
  String fxGenPower(String x) {
    return '발전기 충전 ×$x';
  }

  @override
  String fxGenMax(String x) {
    return '발전기 용량 ×$x';
  }

  @override
  String get fxSurge => '발전기 가득: 사격 ×2';

  @override
  String fxSiphon(int pct) {
    return '처치 시 전력 $pct% 회복';
  }

  @override
  String fxHp(String x) {
    return '선체 ×$x';
  }

  @override
  String fxShield(String x) {
    return '실드 ×$x';
  }

  @override
  String fxRegen(String x) {
    return '실드 재생 ×$x';
  }

  @override
  String fxLeech(int n) {
    return '처치 시 HP $n 회복';
  }

  @override
  String get fxMagnet => '아이템을 끌어당김';

  @override
  String get fxMagnetAll => '모든 아이템을 끌어당김';

  @override
  String fxReflect(int pct) {
    return '실드에 맞은 탄의 $pct%를 반사';
  }

  @override
  String get fxReflectGuided => '반사탄 유도';

  @override
  String fxGhost(String sec) {
    return '선체 피격 후 $sec초 무적';
  }

  @override
  String get fxNova => '실드가 깨지면 화면 전체 폭발';

  @override
  String fxAgility(String x) {
    return '기동성 ×$x';
  }

  @override
  String fxHitbox(String x) {
    return '피격 판정 ×$x';
  }

  @override
  String fxCredits(String x) {
    return '크레딧 ×$x';
  }

  @override
  String fxScore(String x) {
    return '점수 ×$x';
  }

  @override
  String get fxSatellite => '전투 드론이 함께 비행';

  @override
  String get fxTimewarp => '선체 피격 시 시간 감속';

  @override
  String get fxGambler => '매 발이 무작위 무기';

  @override
  String get vaultAll => '전체';

  @override
  String get sigilMissUnknown => '알 수 없는 모양';

  @override
  String get sigilMissTooSlow => '너무 느림';

  @override
  String get sigilMissSkippedDot => '점을 건너뜀';

  @override
  String get sigilMissLeftRimEarly => '너무 일찍 놓음';

  @override
  String get sigilMissWrongDirection => '거꾸로 그림';

  @override
  String get sigilMissWrongLayer => '숄더 버튼이 다름';

  @override
  String get sigilDry => '충전 부족';

  @override
  String get sigilBusy => '이전 기술 진행 중';

  @override
  String get arena => '아레나';

  @override
  String get arenaBossParts => '보스 부품';

  @override
  String get arenaBareCore => '코어만';

  @override
  String get arenaCompanions => '동료기';

  @override
  String get arenaCharge => '충전';

  @override
  String get arenaChargeNormal => '보통';

  @override
  String get arenaSpeed => '세계 속도';

  @override
  String get arenaDrill => '연습';

  @override
  String get arenaFreePlay => '자유';

  @override
  String get arenaFight => '전투 시작';

  @override
  String get arenaNewBoss => '새 보스';

  @override
  String get arenaLeave => '아레나 나가기';

  @override
  String get arenaHint => '보스는 쓰러지는 즉시 돌아옵니다. 여기서는 아무것도 저장되지 않습니다.';

  @override
  String get arenaColCast => '성공';

  @override
  String get arenaColMiss => '실패';

  @override
  String get arenaColAvg => '평균';

  @override
  String get arenaColBest => '최고';

  @override
  String get arenaColTime => '최속';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return '보스 $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => '패드: 시길';

  @override
  String get padSchemeClassic => '패드: 클래식';

  @override
  String get padSouthpawOn => '왼손잡이: 켬';

  @override
  String get padSouthpawOff => '왼손잡이: 끔';

  @override
  String get sigilDescHop => '튕긴 방향으로 빠르게 도약';

  @override
  String get sigilDescSidestep => '필드를 가로지르는 긴 측면 이동';

  @override
  String get sigilDescStrike => '무거운 탄 세 발과 함께 돌진 후 복귀';

  @override
  String get sigilDescRetreat => '엄호 사격을 앞으로 쏘며 후퇴';

  @override
  String get sigilDescDash => '탄막을 뚫는 대각선 대시, 도중엔 무적';

  @override
  String get sigilDescRoll => '옆으로 배럴 롤, 무적';

  @override
  String get sigilDescShadow => '가장 가까운 적 아래에 붙어 계속 사격';

  @override
  String get sigilDescEcho => '그림자가 마지막 2초를 절반 피해로 재현';

  @override
  String get sigilDescLoop => '위로 공중제비: 탄이 아래로 지나감';

  @override
  String get sigilDescSlalom => '부채꼴 사격을 하며 필드를 S자로 가로지름';

  @override
  String get sigilDescCorkscrew => '사방으로 쏘며 나선형 전진, 무적';

  @override
  String get sigilDescSnapshot => '튕긴 방향으로 무거운 한 발';

  @override
  String get sigilDescBroadside => '양 측면에서 일제 사격';

  @override
  String get sigilDescVolley => '충전된 광선 다섯 줄기를 전방으로';

  @override
  String get sigilDescCaltrop => '탄을 삼키고 폭발하는 기뢰 설치';

  @override
  String get sigilDescFrenzy => '몇 초간 무기 연사가 빨라짐';

  @override
  String get sigilDescStasis => '적과 적의 탄이 절반 속도로 느려짐';

  @override
  String get sigilDescHalo => '실드가 4배 빠르게 재생되고 아무것도 뚫지 못함';

  @override
  String get sigilDescRadial => '16발의 원형 탄막';

  @override
  String get sigilDescStorm => '모든 무기가 무료로 최대 사격';

  @override
  String get sigilDescPing => '동료기가 튕긴 방향으로 집중 사격';

  @override
  String get sigilDescWingman => '그린 쪽 측면에 윙맨 호출';

  @override
  String get sigilDescHunter => '앞서 날며 목표를 고르는 헌터 호출';

  @override
  String get sigilDescWarden => '나를 노린 탄을 대신 맞는 가디언 호출';

  @override
  String get sigilDescFormation => '동료기가 넓은 대형과 쐐기 대형을 전환';

  @override
  String get sigilDescWhirl => '동료기가 주위를 돌며 탄을 막음';

  @override
  String get sigilDescSacrifice => '동료기가 돌진해 폭발하고 충전을 돌려줌';

  @override
  String get grimoire => '마법서';

  @override
  String get grimoireHint =>
      '오른쪽 스틱으로 그리세요. LB를 누르고 있으면 ARMS, RB는 WING, 둘 다 누르면 MEGA BLAST입니다.';

  @override
  String sigilCost(int cost) {
    return '비용 $cost';
  }

  @override
  String get sigilUntouchable => '무적';

  @override
  String get lessonWatch => '보기';

  @override
  String get lessonTrace => '따라 그리기';

  @override
  String get lessonSlow => '천천히';

  @override
  String get lessonLive => '실전';

  @override
  String get lessonStreak => '5회 연속';

  @override
  String get lessonLearned => '습득';

  @override
  String lessonTempo(int pct) {
    return '템포 $pct %';
  }

  @override
  String get hintHop => '오른쪽 스틱을 튕기세요';

  @override
  String get hintLoop => '원을 그리면 탄환 위로 넘어갑니다';

  @override
  String get hintStream => 'LT를 당기세요: 탄이 두세 줄로';

  @override
  String get arenaKata => '카타';

  @override
  String get arenaKataOff => '없음';

  @override
  String kataNext(String sigil, String secs) {
    return '다음 $sigil $secs초 후';
  }

  @override
  String get arenaGauntlet => '연속 도전';

  @override
  String get arenaOn => '켬';

  @override
  String get arenaOff => '끔';

  @override
  String gauntletRating(int rating, int best) {
    return '평가 $rating · 최고 $best';
  }

  @override
  String get duelWarning => '경고';

  @override
  String get duelHintPad1 => '오른쪽 스틱으로 조준하고 사격';

  @override
  String get duelHintPad2Rt => 'RT, LB 또는 RB를 누른 채 오른쪽 스틱으로 시질을 그린다';

  @override
  String get duelHintPad2Lt => 'LT, LB 또는 RB를 누른 채 오른쪽 스틱으로 시질을 그린다';

  @override
  String get duelHintClassic => '왼쪽 스틱으로 비행 · B, RB 또는 RT로 기수 방향 사격';

  @override
  String get duelHintKeys1 => '방향키로 조준하고 사격 · WASD로 비행';

  @override
  String get duelHintKeys2 => '스페이스로 기수 방향 사격 · 숫자 키패드로 시질을 그린다';

  @override
  String get arenaDuelBinding => '결투 자세';

  @override
  String get duelBindingRt => 'RT + 스틱';

  @override
  String get duelBindingLt => 'LT + 스틱';

  @override
  String get arenaDuelFrame => '패드의 앞쪽';

  @override
  String get duelFrameNose => '기수';

  @override
  String get duelFrameUp => '위';

  @override
  String get arenaDuelAimFires => '조준하면 사격';

  @override
  String get duelCutInFirst => '보스 클로즈업: 처음만';

  @override
  String get duelCutInAlways => '보스 클로즈업: 항상';

  @override
  String get duelCutInNever => '보스 클로즈업: 안 함';

  @override
  String get arenaDuelDrill => '결투 훈련';

  @override
  String get duelDrillOff => '없음';

  @override
  String get duelDrillAim => '조준하고 사격';

  @override
  String get duelDrillAimHow => '오른쪽 스틱을 보스에게 향하고 맞혀라';

  @override
  String get duelDrillHold => '기수 고정';

  @override
  String get duelDrillHoldHow => '자세 버튼을 누른 채 날면 기수가 그대로다';

  @override
  String get duelDrillDraw => '앞으로 그리기';

  @override
  String get duelDrillDrawHow => '자세를 잡고 보스 쪽으로 시질을 그려라';

  @override
  String get duelDrillTurn => '뒤돌기';

  @override
  String get duelDrillTurnHow => '보스가 아래에 있다: 기수를 돌려 맞혀라';

  @override
  String get duelDrillDone => '완료';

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
      '[↑↓] 줄   [←→] 선택   [ENTER] 구매/강화/교체   [DEL] 판매   [ESC] 계속';

  @override
  String get swapHintMouse => '마우스 오른쪽 버튼이나 Shift를 누르고 있으면 두 번째 무기로 쏩니다';

  @override
  String get tutFlyMouse => '마우스를 움직여 비행하세요. 왼쪽 버튼을 누르고 있으면 발사합니다';

  @override
  String get grimoireHintKeys =>
      '숫자 패드나 U I O / J K L / M , . 에서 모양을 입력하세요. Shift는 ARMS, Ctrl은 WING, 둘 다는 MEGA BLAST.';

  @override
  String get hintHopKeys => '숫자 패드 키 하나를 누르세요: 그쪽으로 도약합니다';

  @override
  String get hintLoopKeys => '숫자 패드로 원을 입력하세요: 탄환 위로 날아갑니다';

  @override
  String get hintStreamKeys => 'E를 누르세요: 두세 줄기. Q로 줄입니다';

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
  String get hintWeapon => '무기';

  @override
  String get hintAction => '동작';

  @override
  String get hintConfirm => '확인';

  @override
  String get hintHold => '길게 누르기';

  @override
  String get hintArea => '구역';

  @override
  String get hintScroll => '스크롤';

  @override
  String missingCredits(String amount) {
    return '$amount 크레딧 부족';
  }

  @override
  String get newBadge => '신규';

  @override
  String get skinOwned => '보유 중';

  @override
  String get skinActive => '사용 중';

  @override
  String get modeEndless => '무한';

  @override
  String get changeSkin => '스킨 변경';

  @override
  String get hintApplyResume => '적용하고 계속';

  @override
  String get hintBack => '뒤로';

  @override
  String get hintMode => '모드';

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

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get ok => '确定';

  @override
  String get cancel => '取消';

  @override
  String get connect => '连接';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return '无法连接至 $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      '已看到主机,但连接没有建立。\n\n近距离游玩需要点对点 Wi-Fi,而开启个人热点时 iOS 会将其关闭。请在两台设备上关闭个人热点后再试一次,或让两台设备连上同一个 Wi-Fi。';

  @override
  String get gameOverCampaign => '任务失败 — 保留装备与点数。请从指挥中心重新挑战。';

  @override
  String get gameOverEndless => '于第 1 区重建中 — 保留装备与点数';

  @override
  String get waitingForHost => '等待主机中...';

  @override
  String get waitingForHostHint => '主机准备好后游戏就会开始';

  @override
  String get vesselLost => '机体损毁';

  @override
  String scoreValue(String score) {
    return '分数:$score';
  }

  @override
  String creditsValue(String credits) {
    return '点数:$credits';
  }

  @override
  String get creditsPrefix => '点数:';

  @override
  String get leaderboard => '排行榜';

  @override
  String get achievements => '成就';

  @override
  String get redeploy => '重新出击';

  @override
  String get resume => '继续';

  @override
  String get pause => '暂停';

  @override
  String get paused => '已暂停';

  @override
  String get skins => '外观';

  @override
  String get skin => '外观';

  @override
  String get soundOn => '音效:开';

  @override
  String get soundOff => '音效:关';

  @override
  String get musicOn => '音乐:开';

  @override
  String get musicOff => '音乐:关';

  @override
  String get statsOn => '统计:开';

  @override
  String get statsOff => '统计:关';

  @override
  String get mainMenu => '主菜单';

  @override
  String get quitToDesktop => '返回桌面';

  @override
  String get selectSkin => '选择外观';

  @override
  String get difficulty => '难度';

  @override
  String get language => '语言';

  @override
  String get languageAuto => '自动';

  @override
  String get difficultyEasy => '简单';

  @override
  String get difficultyNormal => '普通';

  @override
  String get difficultyHard => '困难';

  @override
  String get difficultyLord => '君主';

  @override
  String get campaign => '战役';

  @override
  String get quit => '离开';

  @override
  String get restorePurchases => '恢复购买项目';

  @override
  String get locked => '未解锁';

  @override
  String get mainMenuTooltip => '主菜单';

  @override
  String nodeLevel(int level) {
    return '等级 $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return '等级 $level · 头目 $ordinal';
  }

  @override
  String get nodeLockedHint => '未解锁。请先完成前一个任务。';

  @override
  String get flyAgain => '再次出击';

  @override
  String get launch => '出击';

  @override
  String zoneLabel(int zone) {
    return '区域 $zone';
  }

  @override
  String get objectiveStar => '星星';

  @override
  String get continueButton => '继续';

  @override
  String get replayNode => '重玩任务';

  @override
  String get retry => '重试';

  @override
  String get nodeCleared => '任务完成';

  @override
  String get nodeFailed => '任务失败';

  @override
  String get weaponTierUnlocked => '新武器等级解锁';

  @override
  String get onSaleInComCenter => '已在指挥中心开卖。';

  @override
  String weaponGift(String weapon) {
    return '$weapon：赠礼，已放入机库。';
  }

  @override
  String get requiredTasksHint => '任务成败取决于必要目标。再飞一次吧 — 你获得的东西都会保留。';

  @override
  String get objClear => '肃清此区';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '击落 $count 架敌机',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => '船体不受任何伤害';

  @override
  String objHull(int percent) {
    return '以船体 $percent% 以上完成';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '用 $weapon 击破 $count 架',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '用侧翼武器击破 $count 架',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return '在前方装备 $weapon 出击';
  }

  @override
  String objFlyWithSide(String weapon) {
    return '在侧翼装备 $weapon 出击';
  }

  @override
  String get objBuySideGun => '在指挥中心购买侧翼武器';

  @override
  String objUpgradeGenerator(int level) {
    return '将发电机升级至 $level 级';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return '将前方武器升级至 $level 级';
  }

  @override
  String objUpgradeSideGun(int level) {
    return '将侧翼武器升级至 $level 级';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '收集 $count 个道具',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全灭 $count 个编队',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => '不撞上任何小行星';

  @override
  String objUnderTime(int seconds) {
    return '在 $seconds 秒内完成';
  }

  @override
  String get objStripBoss => '在核心之前摧毁头目的所有部件';

  @override
  String get joinCoopTitle => '加入合作模式';

  @override
  String get cannotSearchNetwork => '无法在此网络中搜索';

  @override
  String get joinHintNearby =>
      '只要在同一个 Wi-Fi,任何设备都能连接。iPhone、iPad 和 Mac 也能在没有 Wi-Fi 时找到附近的彼此 — 前提是两台都关闭个人热点。';

  @override
  String get joinHintWifi => '两位玩家必须在同一个 Wi-Fi — 使用个人热点也可以。';

  @override
  String noHostsYet(String hint) {
    return '尚未找到主机。$hint';
  }

  @override
  String get lookingForHosts => '正在此 Wi-Fi 及附近搜索主机…';

  @override
  String get hostNearby => '附近 · 蓝牙/点对点 Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · 同一个 Wi-Fi';
  }

  @override
  String get enterIpManually => '手动输入 IP';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => '护盾';

  @override
  String get hudPower => '能量';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — 护盾中';
  }

  @override
  String get bossPartTurret => '炮塔';

  @override
  String get bossPartShieldPod => '护盾舱';

  @override
  String get bossPartThruster => '推进器';

  @override
  String get bossPartCannon => '主炮';

  @override
  String sectorUnknownSpace(int level) {
    return '第 $level 区 — 未知宙域';
  }

  @override
  String get player2Joined => '玩家 2 已加入!';

  @override
  String get player2Disconnected => '玩家 2 已断线';

  @override
  String get hostDisconnected => '主机已断线';

  @override
  String maxLevelSold(String amount) {
    return '已达最高等级!以 \$$amount 售出';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return '武器等级 $tier 已解锁';
  }

  @override
  String get cheatsEnabled => '作弊已开启';

  @override
  String get cheatsDisabled => '作弊已关闭';

  @override
  String get cheatsMaxed => '作弊:点数全满,所有武器解锁';

  @override
  String get cheats => '作弊';

  @override
  String get maxCredits => '点数全满';

  @override
  String get sectionStats => '数值';

  @override
  String get sectionLoadout => '目前武装';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => '升级';

  @override
  String get sell => '卖出';

  @override
  String get buy => '购买';

  @override
  String get commandCenter => '指挥中心';

  @override
  String get pilot => '驾驶员';

  @override
  String get dps => 'DPS';

  @override
  String get score => '分数';

  @override
  String get nextWeapon => '下一件武器';

  @override
  String pointsValue(String points) {
    return '$points 分';
  }

  @override
  String get slotFront => '前方';

  @override
  String get slotLeft => '左';

  @override
  String get slotRight => '右';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => '护盾';

  @override
  String get power => '能量';

  @override
  String get launchMission => '开始任务';

  @override
  String get startMission => '开始任务';

  @override
  String get continueMission => '继续任务';

  @override
  String get padControlsHint =>
      '[↑↓] 行   [←→] 选择   [A] 购买/升级/切换   [X/Y] 出售   [OPTIONS] 继续';

  @override
  String get host => '建立主机';

  @override
  String hostingAs(String name) {
    return '主机:$name';
  }

  @override
  String get join => '加入';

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
  String get overload => '过载';

  @override
  String weaponOff(String weapon) {
    return '$weapon 关闭 — 发电机功率不足';
  }

  @override
  String unlocksAt(String points) {
    return '$points 分解锁';
  }

  @override
  String joinConnecting(String target) {
    return '正在连接 $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return '主机没有响应：$reason。\n\n两位玩家需要连接同一个 Wi-Fi（个人热点也可以），并且主机需要已按下 HOST。请检查地址后重试。';
  }

  @override
  String get lanJoinNoAnswer => '无响应';

  @override
  String objBossUnder(int seconds) {
    return '在首领核心出现后 $seconds 秒内摧毁它';
  }

  @override
  String get sectionHangar => '机库';

  @override
  String get sectionVault => '仓库';

  @override
  String get rackSide => '侧翼';

  @override
  String get rackHull => '船体';

  @override
  String get rarityCommon => '普通';

  @override
  String get rarityRare => '稀有';

  @override
  String get rarityMythic => '神话';

  @override
  String get curse => '诅咒';

  @override
  String get modFit => '装配';

  @override
  String get modUnfit => '卸下';

  @override
  String get modForge => '锻造';

  @override
  String get forgeHint => '选 3 个同稀有度的模组锻造 1 个更高级的';

  @override
  String get vaultEmpty => '还没有模组。满星通关节点、快速击败首领，或在无尽模式击落首领。';

  @override
  String modNeeds(String families) {
    return '适用于 $families';
  }

  @override
  String get modRackFull => '槽位已满';

  @override
  String get modAlreadyFitted => '已装配';

  @override
  String get modWrongRack => '不适合此槽位';

  @override
  String modsSpilled(int n) {
    return '$n 个模组已回到仓库';
  }

  @override
  String get hullLocked => '未解锁';

  @override
  String hullUnlockBoss(int n) {
    return '击败战役首领 $n';
  }

  @override
  String get hullUnlockFinish => '完成战役或到达第 30 区';

  @override
  String get statAgility => '机动';

  @override
  String get statHitbox => '判定';

  @override
  String get perkNone => '标准机体';

  @override
  String get perkAfterimage => '静止：射击 ×1.5';

  @override
  String get perkBulwark => '穿过护盾的伤害减半';

  @override
  String get perkOverclock => '可发射至 130% 容量的武器，速度较慢';

  @override
  String get perkBattery => '一架免费无人机随行';

  @override
  String get rewardTitle => '奖励';

  @override
  String newHull(String name) {
    return '新船体：$name';
  }

  @override
  String get socketEmpty => '空';

  @override
  String fxStreams(int n) {
    return '$n 道平行弹流';
  }

  @override
  String fxFan(int n) {
    return '$n 发扇形弹';
  }

  @override
  String fxSalvo(int n) {
    return '$n 连发';
  }

  @override
  String fxFireRate(String x) {
    return '射速 ×$x';
  }

  @override
  String fxDamage(String x) {
    return '伤害 ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return '弹速 ×$x';
  }

  @override
  String fxShotSize(String x) {
    return '弹体大小 ×$x';
  }

  @override
  String fxPower(String x) {
    return '耗能 ×$x';
  }

  @override
  String fxHoming(int n) {
    return '追踪 +$n';
  }

  @override
  String fxPierce(int n) {
    return '穿透 $n 个目标';
  }

  @override
  String get fxPierceAll => '穿透一切';

  @override
  String fxCrit(int pct, String x) {
    return '$pct% 概率造成 ×$x 伤害';
  }

  @override
  String fxBossCrit(String x) {
    return '对首领暴击 ×$x';
  }

  @override
  String fxFork(int n) {
    return '击杀时散射 $n 发';
  }

  @override
  String get fxChain => '散射弹再次散射';

  @override
  String get fxSplit => '命中时一分为二';

  @override
  String get fxFrost => '命中使敌人减速';

  @override
  String get fxCrossfire => '侧翼武器瞄向中央';

  @override
  String get fxRearguard => '侧翼武器也向后射击';

  @override
  String get fxOrbit => '子弹蛇行';

  @override
  String fxBounce(int n) {
    return '在墙壁反弹 $n 次';
  }

  @override
  String get fxBounceTop => '…以及顶部';

  @override
  String get fxOverdrive => '能量透支也能射击';

  @override
  String get fxReactor => '超出容量的武器也能缓慢射击';

  @override
  String fxGenPower(String x) {
    return '发电机充能 ×$x';
  }

  @override
  String fxGenMax(String x) {
    return '发电机容量 ×$x';
  }

  @override
  String get fxSurge => '发电机满载：射击 ×2';

  @override
  String fxSiphon(int pct) {
    return '击杀回复 $pct% 能量';
  }

  @override
  String fxHp(String x) {
    return '船体 ×$x';
  }

  @override
  String fxShield(String x) {
    return '护盾 ×$x';
  }

  @override
  String fxRegen(String x) {
    return '护盾回复 ×$x';
  }

  @override
  String fxLeech(int n) {
    return '击杀回复 $n 生命';
  }

  @override
  String get fxMagnet => '吸引道具';

  @override
  String get fxMagnetAll => '吸引所有道具';

  @override
  String fxReflect(int pct) {
    return '护盾反弹 $pct% 的子弹';
  }

  @override
  String get fxReflectGuided => '反弹弹追踪目标';

  @override
  String fxGhost(String sec) {
    return '船体受击后无敌 $sec 秒';
  }

  @override
  String get fxNova => '护盾破碎：全屏爆炸';

  @override
  String fxAgility(String x) {
    return '机动 ×$x';
  }

  @override
  String fxHitbox(String x) {
    return '判定范围 ×$x';
  }

  @override
  String fxCredits(String x) {
    return '积分 ×$x';
  }

  @override
  String fxScore(String x) {
    return '分数 ×$x';
  }

  @override
  String get fxSatellite => '一架战斗无人机随行';

  @override
  String get fxTimewarp => '船体受击时时间变慢';

  @override
  String get fxGambler => '每发都是随机武器';

  @override
  String get vaultAll => '全部';

  @override
  String get sigilMissUnknown => '未知图形';

  @override
  String get sigilMissTooSlow => '太慢了';

  @override
  String get sigilMissSkippedDot => '漏了一个点';

  @override
  String get sigilMissLeftRimEarly => '松开太早';

  @override
  String get sigilMissWrongDirection => '画反了';

  @override
  String get sigilMissWrongLayer => '肩键按错';

  @override
  String get sigilDry => '能量不足';

  @override
  String get sigilBusy => '上一个仍在进行';

  @override
  String get arena => '竞技场';

  @override
  String get arenaBossParts => '首领部件';

  @override
  String get arenaBareCore => '仅核心';

  @override
  String get arenaCompanions => '僚机';

  @override
  String get arenaCharge => '能量';

  @override
  String get arenaChargeNormal => '正常';

  @override
  String get arenaSpeed => '世界速度';

  @override
  String get arenaDrill => '练习';

  @override
  String get arenaFreePlay => '自由';

  @override
  String get arenaFight => '开战';

  @override
  String get arenaNewBoss => '新首领';

  @override
  String get arenaLeave => '离开竞技场';

  @override
  String get arenaHint => '首领一倒下就会重生。这里不会保存任何进度。';

  @override
  String get arenaColCast => '成功';

  @override
  String get arenaColMiss => '失败';

  @override
  String get arenaColAvg => '平均';

  @override
  String get arenaColBest => '最佳';

  @override
  String get arenaColTime => '最快';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return '首领 $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => '手柄：符印';

  @override
  String get padSchemeClassic => '手柄：经典';

  @override
  String get padSouthpawOn => '左手模式：开';

  @override
  String get padSouthpawOff => '左手模式：关';

  @override
  String get sigilDescHop => '朝摇杆拨动方向快速小跳';

  @override
  String get sigilDescSidestep => '横穿战场的长距离侧移';

  @override
  String get sigilDescStrike => '带三发重弹向前突进，再退回';

  @override
  String get sigilDescRetreat => '后撤，同时向前打出掩护火力';

  @override
  String get sigilDescDash => '斜向冲刺穿过弹幕，途中无敌';

  @override
  String get sigilDescRoll => '向侧面桶滚，无敌';

  @override
  String get sigilDescShadow => '锁定在最近敌人下方持续射击';

  @override
  String get sigilDescEcho => '影子以半伤重放你最近两秒的动作';

  @override
  String get sigilDescLoop => '从上方翻筋斗：子弹从你下方穿过';

  @override
  String get sigilDescSlalom => '以扇形火力 S 形横穿战场';

  @override
  String get sigilDescCorkscrew => '螺旋前进并向四周开火，无敌';

  @override
  String get sigilDescSnapshot => '朝摇杆拨动方向发射一发重弹';

  @override
  String get sigilDescBroadside => '从两侧齐射一轮';

  @override
  String get sigilDescVolley => '向前发射五道充能光束';

  @override
  String get sigilDescCaltrop => '布下一枚会吞噬子弹并爆炸的地雷';

  @override
  String get sigilDescFrenzy => '武器在几秒内射速加快';

  @override
  String get sigilDescStasis => '敌人和敌弹降为半速';

  @override
  String get sigilDescHalo => '护盾回复速度提升四倍，任何攻击都无法穿透';

  @override
  String get sigilDescRadial => '十六发子弹组成的圆环';

  @override
  String get sigilDescStorm => '所有武器免费全力开火';

  @override
  String get sigilDescPing => '僚机朝拨动方向集中火力';

  @override
  String get sigilDescWingman => '召唤一架护航机到你画向的一侧';

  @override
  String get sigilDescHunter => '召唤一架飞在前方并挑选目标的猎手';

  @override
  String get sigilDescWarden => '召唤一架替你挡下子弹的守卫';

  @override
  String get sigilDescFormation => '僚机在宽阵与楔形阵之间切换';

  @override
  String get sigilDescWhirl => '僚机环绕你并吞噬子弹';

  @override
  String get sigilDescSacrifice => '僚机俯冲自爆，返还能量';

  @override
  String get grimoire => '魔典';

  @override
  String get grimoireHint => '用右摇杆绘制。按住 LB 为 ARMS，RB 为 WING，同时按住为 MEGA BLAST。';

  @override
  String sigilCost(int cost) {
    return '消耗 $cost';
  }

  @override
  String get sigilUntouchable => '无敌';

  @override
  String get lessonWatch => '观看';

  @override
  String get lessonTrace => '描摹';

  @override
  String get lessonSlow => '慢速';

  @override
  String get lessonLive => '全速';

  @override
  String get lessonStreak => '连续五次';

  @override
  String get lessonLearned => '已掌握';

  @override
  String lessonTempo(int pct) {
    return '节奏 $pct %';
  }

  @override
  String get hintHop => '轻弹右摇杆';

  @override
  String get hintLoop => '画一个圆：从弹幕上方飞过';

  @override
  String get hintStream => '按住 LT：两道或三道弹流';

  @override
  String get arenaKata => '套路';

  @override
  String get arenaKataOff => '无';

  @override
  String kataNext(String sigil, String secs) {
    return '下一个 $sigil，$secs 秒后';
  }

  @override
  String get arenaGauntlet => '连战';

  @override
  String get arenaOn => '开';

  @override
  String get arenaOff => '关';

  @override
  String gauntletRating(int rating, int best) {
    return '评分 $rating · 最佳 $best';
  }

  @override
  String get duelWarning => '警告';

  @override
  String get duelHintPad1 => '右摇杆瞄准并射击';

  @override
  String get duelHintPad2Rt => '按住 RT、LB 或 RB：右摇杆绘制符印';

  @override
  String get duelHintPad2Lt => '按住 LT、LB 或 RB：右摇杆绘制符印';

  @override
  String get duelHintClassic => '左摇杆飞行 · B、RB 或 RT 朝机头方向射击';

  @override
  String get duelHintKeys1 => '方向键瞄准并射击 · WASD 飞行';

  @override
  String get duelHintKeys2 => '空格朝机头方向射击 · 数字小键盘绘制符印';

  @override
  String get arenaDuelBinding => '决斗架势';

  @override
  String get duelBindingRt => 'RT + 摇杆';

  @override
  String get duelBindingLt => 'LT + 摇杆';

  @override
  String get arenaDuelFrame => '手柄上的前方';

  @override
  String get duelFrameNose => '机头';

  @override
  String get duelFrameUp => '上方';

  @override
  String get arenaDuelAimFires => '瞄准即射击';

  @override
  String get duelCutInFirst => '首领特写：仅首次';

  @override
  String get duelCutInAlways => '首领特写：每次';

  @override
  String get duelCutInNever => '首领特写：从不';

  @override
  String get arenaDuelDrill => '决斗训练';

  @override
  String get duelDrillOff => '无';

  @override
  String get duelDrillAim => '瞄准射击';

  @override
  String get duelDrillAimHow => '把右摇杆对准首领并命中它';

  @override
  String get duelDrillHold => '锁定机头';

  @override
  String get duelDrillHoldHow => '按住架势键飞行：机头保持不动';

  @override
  String get duelDrillDraw => '向前绘制';

  @override
  String get duelDrillDrawHow => '在架势中朝首领方向绘制符印';

  @override
  String get duelDrillTurn => '掉头';

  @override
  String get duelDrillTurnHow => '首领在你下方：转动机头并命中它';

  @override
  String get duelDrillDone => '完成';

  @override
  String get swapHint => '两根手指按住时使用第二套武器射击';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv：火力更强';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP：船体已修复';
  }

  @override
  String pickupShield(int amount) {
    return '护盾 +$amount，充能更快';
  }

  @override
  String get pickupGenerator => '发电机升级：武器能量更多';

  @override
  String pickupCredits(String amount) {
    return '+$amount 积分，可在 ComCenter 使用';
  }

  @override
  String get tutPickupWeapon => '武器道具提升枪械等级：伤害更高，射速更快';

  @override
  String get tutPickupHealth => '维修道具修复船体；满血时还会提升 HP 上限';

  @override
  String get tutPickupShield => '护盾先于船体承受伤害，并会自动恢复';

  @override
  String get tutPickupGenerator => '发电机为武器供能：能量越多，开火的武器越多';

  @override
  String get tutPickupCredits => '回合之间可在 ComCenter 用积分购买武器和升级';

  @override
  String get tutBoss => 'BOSS！顶部的血条就是它的生命。保持移动，持续开火';

  @override
  String get tutLowHp => '船体告急！用维修道具或去 ComCenter 修复';

  @override
  String get tutGenStarved => '武器所需能量超过发电机供给：升级发电机';

  @override
  String get tutCanAfford => '积分够升级了：本回合后去 ComCenter 看看';

  @override
  String get tutFly => '拖动来飞行。手指按住时武器持续开火';

  @override
  String get introCollect => '收集敌人掉落的图标';

  @override
  String get introShop => '回合之间，在 ComCenter 花掉积分';

  @override
  String get objBoss => '目标：挺过敌潮并击败 Boss';

  @override
  String get objSurvive => '目标：挺过敌潮';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits 积分 · 击落 $kills';
  }

  @override
  String roundBestWeapon(String weapon) {
    return '最佳武器：$weapon';
  }

  @override
  String get deathBoss => 'Boss 火力凶猛：更强的护盾能为你争取时间';

  @override
  String get deathShield => '在 ComCenter 升级护盾：它先于船体承受伤害';

  @override
  String get deathGuns => '更强的武器能在敌潮伤到你之前将其清除';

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
      '[↑↓] 行   [←→] 选择   [ENTER] 购买/升级/切换   [DEL] 出售   [ESC] 继续';

  @override
  String get swapHintMouse => '按住鼠标右键或 Shift，用第二套武器射击';

  @override
  String get tutFlyMouse => '移动鼠标飞行，按住左键射击';

  @override
  String get grimoireHintKeys =>
      '在小键盘或 U I O / J K L / M , . 上输入图形。按住 Shift 为 ARMS，Ctrl 为 WING，两者同时为 MEGA BLAST。';

  @override
  String get hintHopKeys => '按一个小键盘键：朝那个方向跃迁';

  @override
  String get hintLoopKeys => '在小键盘上输入一个圆：飞越弹幕';

  @override
  String get hintStreamKeys => '按 E：两道或三道弹流。Q 减少';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => '再玩一次';

  @override
  String get hintWeapon => '武器';

  @override
  String get hintAction => '操作';

  @override
  String get hintConfirm => '确认';

  @override
  String get hintHold => '按住';

  @override
  String get hintArea => '区域';

  @override
  String get hintScroll => '滚动';

  @override
  String missingCredits(String amount) {
    return '还差 $amount 点数';
  }

  @override
  String get newBadge => '新';

  @override
  String get skinOwned => '已拥有';

  @override
  String get skinActive => '使用中';

  @override
  String get modeEndless => '无尽';

  @override
  String get changeSkin => '更换皮肤';

  @override
  String get hintApplyResume => '使用并继续';

  @override
  String get hintBack => '返回';

  @override
  String get hintMode => '模式';

  @override
  String objSigilRow(String name, int count) {
    return '连续使用 $count 次 $name';
  }

  @override
  String get newSigil => '新符印';

  @override
  String lessonStart(String name) {
    return '训练：$name';
  }

  @override
  String get lessonAgain => '重新练习';

  @override
  String get lessonNext => '继续';

  @override
  String sigilLocked(int mission) {
    return '尚未掌握：完成任务 $mission 后解锁';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · 免费';
  }

  @override
  String practiceDone(String name) {
    return '$name：完成！';
  }

  @override
  String tutFlyPad(String trigger) {
    return '左摇杆飞行，按住 $trigger 持续开火';
  }

  @override
  String get guideHopJax => 'Hop！轻轻一拨就行。';

  @override
  String get guideHopMira => '最省能量的闪避。';

  @override
  String get guideCharge => '符印要消耗能量，发电机的富余功率会把它补满。';

  @override
  String get guideSidestepJax => 'Sidestep，画一条横线。';

  @override
  String get guideSidestepMira => '半秒钟，横跨半个屏幕。';

  @override
  String get guideDrawHop => '该你了。轻弹右摇杆，方向随你。';

  @override
  String get guideDrawHopKeys => '该你了。按一个小键盘键，方向随你。';

  @override
  String get guideDrawAgain => '还差一点。沿着线再试一次。';

  @override
  String get guideRulesRow => '现在来真的：连续三次。';

  @override
  String get guideRulesReset => '失误了，或者中途画了别的符印，就得从头再来。';

  @override
  String get guideRulesMission => '下个任务也要连续三次。做不到，就别想往前走。';

  @override
  String get guideRulesFree => '规则就是这样。成功之前，都不消耗能量。';

  @override
  String get guideRulesAgain => '规则照旧：这里一遍，下个任务再来一遍。';

  @override
  String get guideGo => '上！';

  @override
  String guideHit(int count) {
    return '第 $count 次！';
  }

  @override
  String get guideSlip => '失误了，从零开始。';

  @override
  String get guideOther => '中途用了别的符印，从零开始。';

  @override
  String get guideDoneJax => '连续三次！这招归你了。';

  @override
  String get guideDoneMira => '下个任务照样来一遍。战场上见。';

  @override
  String get newCampaign => '新战役';

  @override
  String get newCampaignConfirm => '所有进度都将清除，再按一次确认';

  @override
  String objLayerRow(String name, int count) {
    return '连续使用 $count 次任意 $name 符印';
  }

  @override
  String objPing(int count) {
    return '召唤一架僚机，然后连续使用 $count 次 PING';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM：升到三挡 $count 次';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS：让 $count 发子弹擦身而过';
  }

  @override
  String objChain(int count) {
    return 'FLOW：连接 $count 个不同的符印';
  }

  @override
  String get objFlowS => '达到 FLOW S';

  @override
  String get objMega => '发射一次 MEGA BLAST';

  @override
  String objThrough(int count) {
    return '一次 LOOP 飞越 $count 发子弹';
  }

  @override
  String get newSkill => '新技能';

  @override
  String get campaignTeaches => '战役现在会逐个教你符印。你已经飞过的部分都算已掌握。';

  @override
  String get guideDrawShape => '该你了。用右摇杆画出这个图形。';

  @override
  String get guideDrawShapeKeys => '该你了。在小键盘上从头到尾依次按出这些点。';

  @override
  String guideDrawHeld(String button) {
    return '该你了。按住 $button 把它画出来。';
  }

  @override
  String guideArmsJax(String button) {
    return '按住 $button，画的就是 Arms。';
  }

  @override
  String get guideArmsMira => '图形一样，思路一样，只是这回变成了攻击。';

  @override
  String guideWingJax(String button) {
    return '按住 $button，进入 Wing 层。';
  }

  @override
  String get guideWingMira => '你不必孤军奋战。Wing 会召来僚机。';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream。开火时扣住 $button。';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream。E 升挡，Q 降挡。';

  @override
  String get guideOverstreamMira => '先是两道弹流，再到三道，全靠发电机供能。';

  @override
  String guideFocusJax(String button) {
    return 'Focus。按住 $button。';
  }

  @override
  String get guideFocusMira => '你会慢下来，并看到自己的判定点。子弹擦身而过能补充能量。';

  @override
  String get guideFlowJax => 'Flow。同一个符印绝不用两次。';

  @override
  String get guideFlowMira => '每接上一个新符印，评级就升一级：分数更高，能量更多。';

  @override
  String guideBreakMira(String button) {
    return '改主意了？按 $button 就能中断符印。';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast。按住 $button，等着。';
  }

  @override
  String get guideMegaMira => '护盾和发电机的能量汇成一道光束。松开就发射。';

  @override
  String get guideThroughJax => '教你一招：用 Loop 直接翻过弹墙。';

  @override
  String get guideThroughMira => '每发从你下方穿过的子弹都会返还能量，五发就回本半个 Loop。';

  @override
  String get guideFirstSJax => '最后一招：到 S 最省的路子。';

  @override
  String guideFirstSMira(String arms, String wing) {
    return '轻弹。$arms 加轻弹。$wing 加轻弹。这样来三轮。';
  }

  @override
  String get guideFinaleJax => '全教完了。你的魔典已经集齐。';

  @override
  String get guideFinaleMira => '竞技场和连战都开放了。去露一手吧。';

  @override
  String get guideDuelJax => '首领来了！这回是单挑。';

  @override
  String get guideDuelMira => '现在机头可以转向了，用右摇杆瞄准。';

  @override
  String get guideDuelMiraKeys => '现在机头可以转向了，用方向键瞄准。';

  @override
  String guideDuelDraw(String button) {
    return '要画符印，就按住 $button。你瞄准的方向就是前方。';
  }

  @override
  String get guideDuelDrawKeys => '符印输入和以前一样。你瞄准的方向就是前方。';

  @override
  String get guideRulesNext => '下个任务也要你做到同样的事。';

  @override
  String get guideRulesStar => '在下个任务里，这是一颗星，不是硬性要求。';

  @override
  String guideGoLayer(String button) {
    return '上！按住 $button，随便哪个，连续三次。';
  }

  @override
  String guideGoPing(String button) {
    return '先召一架僚机，再用 $button 加轻弹，连续三次。';
  }

  @override
  String get guideGoGear => '一扣到底，做三次，中间要松开。';

  @override
  String get guideGoGearKeys => '升到三挡，做三次，中间要降挡。';

  @override
  String get guideGoGraze => '按住别放，让三发子弹擦身而过。';

  @override
  String get guideGoChain => '三个不同的符印，一个接一个！';

  @override
  String get guideGoMega => '一发就够。放！';

  @override
  String get guideGoThrough => '弹墙来了。Loop！';

  @override
  String get guideGoFirstS => '该你了，一路冲到 S！';

  @override
  String get guideAlone => '没有僚机能听到你。先召唤一架吧。';

  @override
  String get guideBroken => '连锁断了，重新开始吧。';

  @override
  String get guideDoneSystem => '就是这样。这招归你了。';

  @override
  String get guideStrikeJax => 'Strike，从后往前！';

  @override
  String get guideStrikeMira => '冲上去，三发重弹，再撤回来。';

  @override
  String get guideRetreatJax => 'Retreat，从前往后。';

  @override
  String get guideRetreatMira => '往后撤，枪口照样不停。';

  @override
  String get guideDashJax => 'Dash，从一角到另一角。';

  @override
  String get guideDashMira => '直接穿过弹幕，冲到一半无敌。';

  @override
  String get guideRollJax => 'Roll，转四分之一圈。';

  @override
  String get guideRollMira => '一个桶滚，子弹直接穿过去。';

  @override
  String get guideShadowJax => 'Shadow，从上面画半圈。';

  @override
  String get guideShadowMira => '把你锁在最近的敌人下方，一直开火。';

  @override
  String get guideEchoJax => 'Echo，从下面画半圈。';

  @override
  String get guideEchoMira => '影子飞船重放你最近两秒的动作。火力翻倍！';

  @override
  String get guideLoopJax => 'Loop！画一整圈。';

  @override
  String get guideLoopMira => '翻上去再落下，子弹全从你脚下飞过。';

  @override
  String get guideSlalomJax => 'Slalom：画一个 Z。';

  @override
  String get guideSlalomMira => 'S 形横穿战场，一路扇形扫射。';

  @override
  String get guideCorkscrewJax => '还有 Corkscrew，连画两整圈！';

  @override
  String get guideCorkscrewMira => '螺旋前进，四面开火，什么都碰不到你。';

  @override
  String get guideSnapshotMira => '一发重弹，拨哪儿打哪儿。';

  @override
  String get guideBroadsideMira => '两侧同时开火，专治侧面的敌群。';

  @override
  String get guideVolleyJax => 'Volley，从后往前。';

  @override
  String get guideVolleyMira => '向前五道蓄能射线。融化首领就靠它。';

  @override
  String get guideCaltropMira => '一颗吃子弹的地雷，吃饱了就炸。';

  @override
  String get guideFrenzyJax => 'Frenzy，转四分之一圈。';

  @override
  String get guideFrenzyMira => '三秒内射速加快。新一波敌人来了就用。';

  @override
  String get guideStasisJax => 'Stasis！从上面画半圈。';

  @override
  String get guideStasisMira => '一切都慢到一半。喘口气，瞄准，闪避。';

  @override
  String get guideHaloJax => 'Halo，从下面画半圈。';

  @override
  String get guideHaloMira => '什么都打不进来，护盾回复还快四倍。';

  @override
  String get guideRadialJax => 'Radial：画一整圈。';

  @override
  String get guideRadialMira => '十六发子弹围成一圈。被包围了？很快就不是了。';

  @override
  String get guideStormJax => '压轴的来了。Storm，连画两整圈！';

  @override
  String get guideStormMira => '所有武器火力全开，还不要钱。快看！';

  @override
  String get guideWingmanJax => 'Wingman！画一条横线。';

  @override
  String get guideWingmanMira => '你往哪边画，僚机就从哪边加入。';

  @override
  String get guideHunterMira => '它飞在前面，帮你一个个点掉目标。';

  @override
  String get guideWardenMira => '你的保镖。打向你的子弹，它全接了。';

  @override
  String get guidePingJax => 'Ping，轻轻一拨。';

  @override
  String get guidePingMira => '所有僚机朝你指的方向集中火力。';

  @override
  String get guideFormationMira => '宽阵覆盖全场，楔形阵一举突破。';

  @override
  String get guideWhirlJax => 'Whirl，画一整圈。';

  @override
  String get guideWhirlMira => '僚机绕着你转，把来袭的子弹全吞掉。';

  @override
  String get guideSacrificeJax => '最后是 Sacrifice，从下面画半圈。';

  @override
  String get guideSacrificeMira => '它们俯冲过去自爆，能量还给你。';

  @override
  String get bossFight => '首领战';

  @override
  String get bossFightWon => '击败所有首领';

  @override
  String get bossFightBuild => '在完整版中，你可以亲手打造这样的飞船。';

  @override
  String get demoEndTitle => '试玩版结束';

  @override
  String get demoFullGame => '完整版包含全部20个任务、所有外观、竞技场和合作模式。你的进度会保留。';

  @override
  String get demoGetFull => '获取完整版';

  @override
  String get demoLocked => '完整版';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get ok => '確定';

  @override
  String get cancel => '取消';

  @override
  String get connect => '連線';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return '無法連線至 $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      '已看到主機,但連結沒有建立。\n\n近距離遊玩需要點對點 Wi-Fi,而開啟個人熱點時 iOS 會將其關閉。請在兩台裝置上關閉個人熱點後再試一次,或讓兩台裝置連上同一個 Wi-Fi。';

  @override
  String get gameOverCampaign => '任務失敗 — 保留裝備與點數。請從指揮中心重新挑戰。';

  @override
  String get gameOverEndless => '於第 1 區重建中 — 保留裝備與點數';

  @override
  String get waitingForHost => '等待主機中...';

  @override
  String get waitingForHostHint => '主機準備好後遊戲就會開始';

  @override
  String get vesselLost => '機體損毀';

  @override
  String scoreValue(String score) {
    return '分數:$score';
  }

  @override
  String creditsValue(String credits) {
    return '點數:$credits';
  }

  @override
  String get creditsPrefix => '點數:';

  @override
  String get leaderboard => '排行榜';

  @override
  String get achievements => '成就';

  @override
  String get redeploy => '重新出擊';

  @override
  String get resume => '繼續';

  @override
  String get pause => '暫停';

  @override
  String get paused => '已暫停';

  @override
  String get skins => '外觀';

  @override
  String get skin => '外觀';

  @override
  String get soundOn => '音效:開';

  @override
  String get soundOff => '音效:關';

  @override
  String get musicOn => '音樂:開';

  @override
  String get musicOff => '音樂:關';

  @override
  String get statsOn => '統計:開';

  @override
  String get statsOff => '統計:關';

  @override
  String get mainMenu => '主選單';

  @override
  String get quitToDesktop => '返回桌面';

  @override
  String get selectSkin => '選擇外觀';

  @override
  String get difficulty => '難度';

  @override
  String get language => '語言';

  @override
  String get languageAuto => '自動';

  @override
  String get difficultyEasy => '簡單';

  @override
  String get difficultyNormal => '普通';

  @override
  String get difficultyHard => '困難';

  @override
  String get difficultyLord => '君主';

  @override
  String get campaign => '戰役';

  @override
  String get quit => '離開';

  @override
  String get restorePurchases => '恢復購買項目';

  @override
  String get locked => '未解鎖';

  @override
  String get mainMenuTooltip => '主選單';

  @override
  String nodeLevel(int level) {
    return '等級 $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return '等級 $level · 頭目 $ordinal';
  }

  @override
  String get nodeLockedHint => '未解鎖。請先完成前一個任務。';

  @override
  String get flyAgain => '再次出擊';

  @override
  String get launch => '出擊';

  @override
  String zoneLabel(int zone) {
    return '區域 $zone';
  }

  @override
  String get objectiveStar => '星星';

  @override
  String get continueButton => '繼續';

  @override
  String get replayNode => '重玩任務';

  @override
  String get retry => '重試';

  @override
  String get nodeCleared => '任務完成';

  @override
  String get nodeFailed => '任務失敗';

  @override
  String get weaponTierUnlocked => '新武器等級解鎖';

  @override
  String get onSaleInComCenter => '已在指揮中心開賣。';

  @override
  String weaponGift(String weapon) {
    return '$weapon：贈禮，已放入機庫。';
  }

  @override
  String get requiredTasksHint => '任務成敗取決於必要目標。再飛一次吧 — 你獲得的東西都會保留。';

  @override
  String get objClear => '肅清此區';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '擊落 $count 架敵機',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => '船體不受任何傷害';

  @override
  String objHull(int percent) {
    return '以船體 $percent% 以上完成';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '用 $weapon 擊破 $count 架',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '用側翼武器擊破 $count 架',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return '在前方裝備 $weapon 出擊';
  }

  @override
  String objFlyWithSide(String weapon) {
    return '在側翼裝備 $weapon 出擊';
  }

  @override
  String get objBuySideGun => '在指揮中心購買側翼武器';

  @override
  String objUpgradeGenerator(int level) {
    return '將發電機升級至 $level 級';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return '將前方武器升級至 $level 級';
  }

  @override
  String objUpgradeSideGun(int level) {
    return '將側翼武器升級至 $level 級';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '收集 $count 個道具',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全滅 $count 個編隊',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => '不撞上任何小行星';

  @override
  String objUnderTime(int seconds) {
    return '在 $seconds 秒內完成';
  }

  @override
  String get objStripBoss => '在核心之前摧毀頭目的所有部件';

  @override
  String get joinCoopTitle => '加入合作模式';

  @override
  String get cannotSearchNetwork => '無法在此網路中搜尋';

  @override
  String get joinHintNearby =>
      '只要在同一個 Wi-Fi,任何裝置都能連線。iPhone、iPad 和 Mac 也能在沒有 Wi-Fi 時找到附近的彼此 — 前提是兩台都關閉個人熱點。';

  @override
  String get joinHintWifi => '兩位玩家必須在同一個 Wi-Fi — 使用個人熱點也可以。';

  @override
  String noHostsYet(String hint) {
    return '尚未找到主機。$hint';
  }

  @override
  String get lookingForHosts => '正在此 Wi-Fi 及附近搜尋主機…';

  @override
  String get hostNearby => '附近 · 藍牙/點對點 Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · 同一個 Wi-Fi';
  }

  @override
  String get enterIpManually => '手動輸入 IP';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => '護盾';

  @override
  String get hudPower => '能量';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — 護盾中';
  }

  @override
  String get bossPartTurret => '砲塔';

  @override
  String get bossPartShieldPod => '護盾艙';

  @override
  String get bossPartThruster => '推進器';

  @override
  String get bossPartCannon => '主砲';

  @override
  String sectorUnknownSpace(int level) {
    return '第 $level 區 — 未知宙域';
  }

  @override
  String get player2Joined => '玩家 2 已加入!';

  @override
  String get player2Disconnected => '玩家 2 已斷線';

  @override
  String get hostDisconnected => '主機已斷線';

  @override
  String maxLevelSold(String amount) {
    return '已達最高等級!以 \$$amount 售出';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return '武器等級 $tier 已解鎖';
  }

  @override
  String get cheatsEnabled => '作弊已開啟';

  @override
  String get cheatsDisabled => '作弊已關閉';

  @override
  String get cheatsMaxed => '作弊:點數全滿,所有武器解鎖';

  @override
  String get cheats => '作弊';

  @override
  String get maxCredits => '點數全滿';

  @override
  String get sectionStats => '數值';

  @override
  String get sectionLoadout => '目前武裝';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => '升級';

  @override
  String get sell => '賣出';

  @override
  String get buy => '購買';

  @override
  String get commandCenter => '指揮中心';

  @override
  String get pilot => '駕駛員';

  @override
  String get dps => 'DPS';

  @override
  String get score => '分數';

  @override
  String get nextWeapon => '下一件武器';

  @override
  String pointsValue(String points) {
    return '$points 分';
  }

  @override
  String get slotFront => '前方';

  @override
  String get slotLeft => '左';

  @override
  String get slotRight => '右';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => '護盾';

  @override
  String get power => '能量';

  @override
  String get launchMission => '開始任務';

  @override
  String get startMission => '開始任務';

  @override
  String get continueMission => '繼續任務';

  @override
  String get padControlsHint =>
      '[↑↓] 行   [←→] 選擇   [A] 購買/升級/切換   [X/Y] 出售   [OPTIONS] 繼續';

  @override
  String get host => '建立主機';

  @override
  String hostingAs(String name) {
    return '主機:$name';
  }

  @override
  String get join => '加入';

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
  String get overload => '過載';

  @override
  String weaponOff(String weapon) {
    return '$weapon 關閉 — 發電機功率不足';
  }

  @override
  String unlocksAt(String points) {
    return '$points 分解鎖';
  }

  @override
  String joinConnecting(String target) {
    return '正在連線至 $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return '主機沒有回應：$reason。\n\n兩位玩家需要連上同一個 Wi-Fi（個人熱點也可以），而且主機需要已按下 HOST。請檢查位址後再試一次。';
  }

  @override
  String get lanJoinNoAnswer => '沒有回應';

  @override
  String objBossUnder(int seconds) {
    return '在首領核心出現後 $seconds 秒內摧毀它';
  }

  @override
  String get sectionHangar => '機庫';

  @override
  String get sectionVault => '倉庫';

  @override
  String get rackSide => '側翼';

  @override
  String get rackHull => '船體';

  @override
  String get rarityCommon => '普通';

  @override
  String get rarityRare => '稀有';

  @override
  String get rarityMythic => '神話';

  @override
  String get curse => '詛咒';

  @override
  String get modFit => '裝配';

  @override
  String get modUnfit => '卸下';

  @override
  String get modForge => '鍛造';

  @override
  String get forgeHint => '選 3 個同稀有度的模組鍛造 1 個更高級的';

  @override
  String get vaultEmpty => '還沒有模組。滿星通關節點、快速擊敗首領，或在無盡模式擊落首領。';

  @override
  String modNeeds(String families) {
    return '適用於 $families';
  }

  @override
  String get modRackFull => '槽位已滿';

  @override
  String get modAlreadyFitted => '已裝配';

  @override
  String get modWrongRack => '不適合此槽位';

  @override
  String modsSpilled(int n) {
    return '$n 個模組已回到倉庫';
  }

  @override
  String get hullLocked => '未解鎖';

  @override
  String hullUnlockBoss(int n) {
    return '擊敗戰役首領 $n';
  }

  @override
  String get hullUnlockFinish => '完成戰役或到達第 30 區';

  @override
  String get statAgility => '機動';

  @override
  String get statHitbox => '判定';

  @override
  String get perkNone => '標準機體';

  @override
  String get perkAfterimage => '靜止：射擊 ×1.5';

  @override
  String get perkBulwark => '穿過護盾的傷害減半';

  @override
  String get perkOverclock => '可發射至 130% 容量的武器，速度較慢';

  @override
  String get perkBattery => '一架免費無人機隨行';

  @override
  String get rewardTitle => '獎勵';

  @override
  String newHull(String name) {
    return '新船體：$name';
  }

  @override
  String get socketEmpty => '空';

  @override
  String fxStreams(int n) {
    return '$n 道平行彈流';
  }

  @override
  String fxFan(int n) {
    return '$n 發扇形彈';
  }

  @override
  String fxSalvo(int n) {
    return '$n 連發';
  }

  @override
  String fxFireRate(String x) {
    return '射速 ×$x';
  }

  @override
  String fxDamage(String x) {
    return '傷害 ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return '彈速 ×$x';
  }

  @override
  String fxShotSize(String x) {
    return '彈體大小 ×$x';
  }

  @override
  String fxPower(String x) {
    return '耗能 ×$x';
  }

  @override
  String fxHoming(int n) {
    return '追蹤 +$n';
  }

  @override
  String fxPierce(int n) {
    return '穿透 $n 個目標';
  }

  @override
  String get fxPierceAll => '穿透一切';

  @override
  String fxCrit(int pct, String x) {
    return '$pct% 機率造成 ×$x 傷害';
  }

  @override
  String fxBossCrit(String x) {
    return '對首領暴擊 ×$x';
  }

  @override
  String fxFork(int n) {
    return '擊殺時散射 $n 發';
  }

  @override
  String get fxChain => '散射彈再次散射';

  @override
  String get fxSplit => '命中時一分為二';

  @override
  String get fxFrost => '命中使敵人減速';

  @override
  String get fxCrossfire => '側翼武器瞄向中央';

  @override
  String get fxRearguard => '側翼武器也向後射擊';

  @override
  String get fxOrbit => '子彈蛇行';

  @override
  String fxBounce(int n) {
    return '在牆壁反彈 $n 次';
  }

  @override
  String get fxBounceTop => '…以及頂部';

  @override
  String get fxOverdrive => '能量透支也能射擊';

  @override
  String get fxReactor => '超出容量的武器也能緩慢射擊';

  @override
  String fxGenPower(String x) {
    return '發電機充能 ×$x';
  }

  @override
  String fxGenMax(String x) {
    return '發電機容量 ×$x';
  }

  @override
  String get fxSurge => '發電機滿載：射擊 ×2';

  @override
  String fxSiphon(int pct) {
    return '擊殺回復 $pct% 能量';
  }

  @override
  String fxHp(String x) {
    return '船體 ×$x';
  }

  @override
  String fxShield(String x) {
    return '護盾 ×$x';
  }

  @override
  String fxRegen(String x) {
    return '護盾回復 ×$x';
  }

  @override
  String fxLeech(int n) {
    return '擊殺回復 $n 生命';
  }

  @override
  String get fxMagnet => '吸引道具';

  @override
  String get fxMagnetAll => '吸引所有道具';

  @override
  String fxReflect(int pct) {
    return '護盾反彈 $pct% 的子彈';
  }

  @override
  String get fxReflectGuided => '反彈彈追蹤目標';

  @override
  String fxGhost(String sec) {
    return '船體受擊後無敵 $sec 秒';
  }

  @override
  String get fxNova => '護盾破碎：全螢幕爆炸';

  @override
  String fxAgility(String x) {
    return '機動 ×$x';
  }

  @override
  String fxHitbox(String x) {
    return '判定範圍 ×$x';
  }

  @override
  String fxCredits(String x) {
    return '點數 ×$x';
  }

  @override
  String fxScore(String x) {
    return '分數 ×$x';
  }

  @override
  String get fxSatellite => '一架戰鬥無人機隨行';

  @override
  String get fxTimewarp => '船體受擊時時間變慢';

  @override
  String get fxGambler => '每發都是隨機武器';

  @override
  String get vaultAll => '全部';

  @override
  String get sigilMissUnknown => '未知圖形';

  @override
  String get sigilMissTooSlow => '太慢了';

  @override
  String get sigilMissSkippedDot => '漏了一個點';

  @override
  String get sigilMissLeftRimEarly => '放開太早';

  @override
  String get sigilMissWrongDirection => '畫反了';

  @override
  String get sigilMissWrongLayer => '肩鍵按錯';

  @override
  String get sigilDry => '能量不足';

  @override
  String get sigilBusy => '上一個仍在進行';

  @override
  String get arena => '競技場';

  @override
  String get arenaBossParts => '首領部件';

  @override
  String get arenaBareCore => '僅核心';

  @override
  String get arenaCompanions => '僚機';

  @override
  String get arenaCharge => '能量';

  @override
  String get arenaChargeNormal => '正常';

  @override
  String get arenaSpeed => '世界速度';

  @override
  String get arenaDrill => '練習';

  @override
  String get arenaFreePlay => '自由';

  @override
  String get arenaFight => '開戰';

  @override
  String get arenaNewBoss => '新首領';

  @override
  String get arenaLeave => '離開競技場';

  @override
  String get arenaHint => '首領一倒下就會重生。這裡不會儲存任何進度。';

  @override
  String get arenaColCast => '成功';

  @override
  String get arenaColMiss => '失敗';

  @override
  String get arenaColAvg => '平均';

  @override
  String get arenaColBest => '最佳';

  @override
  String get arenaColTime => '最快';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return '首領 $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => '手把：符印';

  @override
  String get padSchemeClassic => '手把：經典';

  @override
  String get padSouthpawOn => '左手模式：開';

  @override
  String get padSouthpawOff => '左手模式：關';

  @override
  String get sigilDescHop => '朝搖桿撥動方向快速小跳';

  @override
  String get sigilDescSidestep => '橫越戰場的長距離側移';

  @override
  String get sigilDescStrike => '帶三發重彈向前突進，再退回';

  @override
  String get sigilDescRetreat => '後撤，同時向前打出掩護火力';

  @override
  String get sigilDescDash => '斜向衝刺穿過彈幕，途中無敵';

  @override
  String get sigilDescRoll => '向側面桶滾，無敵';

  @override
  String get sigilDescShadow => '鎖定在最近敵人下方持續射擊';

  @override
  String get sigilDescEcho => '影子以半傷重放你最近兩秒的動作';

  @override
  String get sigilDescLoop => '從上方翻筋斗：子彈從你下方穿過';

  @override
  String get sigilDescSlalom => '以扇形火力 S 形橫越戰場';

  @override
  String get sigilDescCorkscrew => '螺旋前進並向四周開火，無敵';

  @override
  String get sigilDescSnapshot => '朝搖桿撥動方向發射一發重彈';

  @override
  String get sigilDescBroadside => '從兩側齊射一輪';

  @override
  String get sigilDescVolley => '向前發射五道充能光束';

  @override
  String get sigilDescCaltrop => '布下一枚會吞噬子彈並爆炸的地雷';

  @override
  String get sigilDescFrenzy => '武器在數秒內射速加快';

  @override
  String get sigilDescStasis => '敵人和敵彈降為半速';

  @override
  String get sigilDescHalo => '護盾回復速度提升四倍，任何攻擊都無法穿透';

  @override
  String get sigilDescRadial => '十六發子彈組成的圓環';

  @override
  String get sigilDescStorm => '所有武器免費全力開火';

  @override
  String get sigilDescPing => '僚機朝撥動方向集中火力';

  @override
  String get sigilDescWingman => '召喚一架護航機到你畫向的一側';

  @override
  String get sigilDescHunter => '召喚一架飛在前方並挑選目標的獵手';

  @override
  String get sigilDescWarden => '召喚一架替你擋下子彈的守衛';

  @override
  String get sigilDescFormation => '僚機在寬陣與楔形陣之間切換';

  @override
  String get sigilDescWhirl => '僚機環繞你並吞噬子彈';

  @override
  String get sigilDescSacrifice => '僚機俯衝自爆，返還能量';

  @override
  String get grimoire => '魔典';

  @override
  String get grimoireHint => '用右搖桿繪製。按住 LB 為 ARMS，RB 為 WING，同時按住為 MEGA BLAST。';

  @override
  String sigilCost(int cost) {
    return '消耗 $cost';
  }

  @override
  String get sigilUntouchable => '無敵';

  @override
  String get lessonWatch => '觀看';

  @override
  String get lessonTrace => '描摹';

  @override
  String get lessonSlow => '慢速';

  @override
  String get lessonLive => '全速';

  @override
  String get lessonStreak => '連續五次';

  @override
  String get lessonLearned => '已掌握';

  @override
  String lessonTempo(int pct) {
    return '節奏 $pct %';
  }

  @override
  String get hintHop => '輕彈右搖桿';

  @override
  String get hintLoop => '畫一個圓：從彈幕上方飛過';

  @override
  String get hintStream => '按住 LT：兩道或三道彈流';

  @override
  String get arenaKata => '套路';

  @override
  String get arenaKataOff => '無';

  @override
  String kataNext(String sigil, String secs) {
    return '下一個 $sigil，$secs 秒後';
  }

  @override
  String get arenaGauntlet => '連戰';

  @override
  String get arenaOn => '開';

  @override
  String get arenaOff => '關';

  @override
  String gauntletRating(int rating, int best) {
    return '評分 $rating · 最佳 $best';
  }

  @override
  String get duelWarning => '警告';

  @override
  String get duelHintPad1 => '右搖桿瞄準並射擊';

  @override
  String get duelHintPad2Rt => '按住 RT、LB 或 RB：右搖桿繪製符印';

  @override
  String get duelHintPad2Lt => '按住 LT、LB 或 RB：右搖桿繪製符印';

  @override
  String get duelHintClassic => '左搖桿飛行 · B、RB 或 RT 朝機頭方向射擊';

  @override
  String get duelHintKeys1 => '方向鍵瞄準並射擊 · WASD 飛行';

  @override
  String get duelHintKeys2 => '空白鍵朝機頭方向射擊 · 數字鍵盤繪製符印';

  @override
  String get arenaDuelBinding => '決鬥架勢';

  @override
  String get duelBindingRt => 'RT + 搖桿';

  @override
  String get duelBindingLt => 'LT + 搖桿';

  @override
  String get arenaDuelFrame => '手把上的前方';

  @override
  String get duelFrameNose => '機頭';

  @override
  String get duelFrameUp => '上方';

  @override
  String get arenaDuelAimFires => '瞄準即射擊';

  @override
  String get duelCutInFirst => '首領特寫：僅首次';

  @override
  String get duelCutInAlways => '首領特寫：每次';

  @override
  String get duelCutInNever => '首領特寫：從不';

  @override
  String get arenaDuelDrill => '決鬥訓練';

  @override
  String get duelDrillOff => '無';

  @override
  String get duelDrillAim => '瞄準射擊';

  @override
  String get duelDrillAimHow => '把右搖桿對準首領並命中它';

  @override
  String get duelDrillHold => '鎖定機頭';

  @override
  String get duelDrillHoldHow => '按住架勢鍵飛行：機頭保持不動';

  @override
  String get duelDrillDraw => '向前繪製';

  @override
  String get duelDrillDrawHow => '在架勢中朝首領方向繪製符印';

  @override
  String get duelDrillTurn => '迴轉';

  @override
  String get duelDrillTurnHow => '首領在你下方：轉動機頭並命中它';

  @override
  String get duelDrillDone => '完成';

  @override
  String get swapHint => '兩根手指按住時使用第二套武器射擊';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv：火力更強';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP：船體已修復';
  }

  @override
  String pickupShield(int amount) {
    return '護盾 +$amount，充能更快';
  }

  @override
  String get pickupGenerator => '發電機升級：武器能量更多';

  @override
  String pickupCredits(String amount) {
    return '+$amount 點數，可在 ComCenter 使用';
  }

  @override
  String get tutPickupWeapon => '武器道具提升槍械等級：傷害更高，射速更快';

  @override
  String get tutPickupHealth => '維修道具修復船體；滿血時還會提升 HP 上限';

  @override
  String get tutPickupShield => '護盾先於船體承受傷害，並會自動恢復';

  @override
  String get tutPickupGenerator => '發電機為武器供能：能量越多，開火的武器越多';

  @override
  String get tutPickupCredits => '回合之間可在 ComCenter 用點數購買武器和升級';

  @override
  String get tutBoss => 'BOSS！頂部的血條就是它的生命。保持移動，持續開火';

  @override
  String get tutLowHp => '船體告急！用維修道具或去 ComCenter 修復';

  @override
  String get tutGenStarved => '武器所需能量超過發電機供給：升級發電機';

  @override
  String get tutCanAfford => '點數夠升級了：本回合後去 ComCenter 看看';

  @override
  String get tutFly => '拖曳來飛行。手指按住時武器持續開火';

  @override
  String get introCollect => '收集敵人掉落的圖示';

  @override
  String get introShop => '回合之間，在 ComCenter 花掉點數';

  @override
  String get objBoss => '目標：撐過敵潮並擊敗 Boss';

  @override
  String get objSurvive => '目標：撐過敵潮';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits 點數 · 擊落 $kills';
  }

  @override
  String roundBestWeapon(String weapon) {
    return '最佳武器：$weapon';
  }

  @override
  String get deathBoss => 'Boss 火力兇猛：更強的護盾能為你爭取時間';

  @override
  String get deathShield => '在 ComCenter 升級護盾：它先於船體承受傷害';

  @override
  String get deathGuns => '更強的武器能在敵潮傷到你之前將其清除';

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
      '[↑↓] 列   [←→] 選擇   [ENTER] 購買/升級/切換   [DEL] 出售   [ESC] 繼續';

  @override
  String get swapHintMouse => '按住滑鼠右鍵或 Shift，用第二套武器射擊';

  @override
  String get tutFlyMouse => '移動滑鼠飛行，按住左鍵射擊';

  @override
  String get grimoireHintKeys =>
      '在數字鍵盤或 U I O / J K L / M , . 上輸入圖形。按住 Shift 為 ARMS，Ctrl 為 WING，兩者同時為 MEGA BLAST。';

  @override
  String get hintHopKeys => '按一個數字鍵：朝那個方向躍遷';

  @override
  String get hintLoopKeys => '在數字鍵盤上輸入一個圓：飛越彈幕';

  @override
  String get hintStreamKeys => '按 E：兩道或三道彈流。Q 減少';

  @override
  String get webDemoReplay => '再玩一次';

  @override
  String get hintWeapon => '武器';

  @override
  String get hintAction => '操作';

  @override
  String get hintConfirm => '確認';

  @override
  String get hintHold => '按住';

  @override
  String get hintArea => '區域';

  @override
  String get hintScroll => '捲動';

  @override
  String missingCredits(String amount) {
    return '還差 $amount 點數';
  }

  @override
  String get newBadge => '新';

  @override
  String get skinOwned => '已擁有';

  @override
  String get skinActive => '使用中';

  @override
  String get modeEndless => '無盡';

  @override
  String get changeSkin => '更換外觀';

  @override
  String get hintApplyResume => '使用並繼續';

  @override
  String get hintBack => '返回';

  @override
  String get hintMode => '模式';

  @override
  String objSigilRow(String name, int count) {
    return '連續使用 $count 次 $name';
  }

  @override
  String get newSigil => '新符印';

  @override
  String lessonStart(String name) {
    return '訓練：$name';
  }

  @override
  String get lessonAgain => '重新練習';

  @override
  String get lessonNext => '繼續';

  @override
  String sigilLocked(int mission) {
    return '尚未掌握：完成任務 $mission 後解鎖';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · 免費';
  }

  @override
  String practiceDone(String name) {
    return '$name：完成！';
  }

  @override
  String tutFlyPad(String trigger) {
    return '左搖桿飛行，按住 $trigger 持續開火';
  }

  @override
  String get guideHopJax => 'Hop！輕輕一撥就好。';

  @override
  String get guideHopMira => '最省能量的閃避。';

  @override
  String get guideCharge => '符印要消耗能量，發電機的多餘功率會把它補滿。';

  @override
  String get guideSidestepJax => 'Sidestep，畫一條橫線。';

  @override
  String get guideSidestepMira => '半秒鐘，橫跨半個螢幕。';

  @override
  String get guideDrawHop => '換你了。輕彈右搖桿，方向隨你。';

  @override
  String get guideDrawHopKeys => '換你了。按一個數字鍵，方向隨你。';

  @override
  String get guideDrawAgain => '還差一點。沿著線再試一次。';

  @override
  String get guideRulesRow => '現在來真的：連續三次。';

  @override
  String get guideRulesReset => '失誤了，或是中途畫了別的符印，就得從頭再來。';

  @override
  String get guideRulesMission => '下個任務也要連續三次。做不到，就別想往前走。';

  @override
  String get guideRulesFree => '規則就是這樣。成功之前，都不會消耗能量。';

  @override
  String get guideRulesAgain => '規則照舊：這裡一遍，下個任務再來一遍。';

  @override
  String get guideGo => '上！';

  @override
  String guideHit(int count) {
    return '第 $count 次！';
  }

  @override
  String get guideSlip => '失誤了，從零開始。';

  @override
  String get guideOther => '中途用了別的符印，從零開始。';

  @override
  String get guideDoneJax => '連續三次！這招是你的了。';

  @override
  String get guideDoneMira => '下個任務照樣來一遍。戰場上見。';

  @override
  String get newCampaign => '新戰役';

  @override
  String get newCampaignConfirm => '所有進度都將清除，再按一次確認';

  @override
  String objLayerRow(String name, int count) {
    return '連續使用 $count 次任意 $name 符印';
  }

  @override
  String objPing(int count) {
    return '召喚一架僚機，然後連續使用 $count 次 PING';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM：升到三檔 $count 次';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS：讓 $count 發子彈擦身而過';
  }

  @override
  String objChain(int count) {
    return 'FLOW：串接 $count 個不同的符印';
  }

  @override
  String get objFlowS => '達到 FLOW S';

  @override
  String get objMega => '發射一次 MEGA BLAST';

  @override
  String objThrough(int count) {
    return '一次 LOOP 飛越 $count 發子彈';
  }

  @override
  String get newSkill => '新技能';

  @override
  String get campaignTeaches => '戰役現在會逐一教你符印。你已經飛過的部分都算已掌握。';

  @override
  String get guideDrawShape => '換你了。用右搖桿畫出這個圖形。';

  @override
  String get guideDrawShapeKeys => '換你了。在數字鍵盤上從頭到尾依序按出這些點。';

  @override
  String guideDrawHeld(String button) {
    return '換你了。按住 $button 把它畫出來。';
  }

  @override
  String guideArmsJax(String button) {
    return '按住 $button，畫的就是 Arms。';
  }

  @override
  String get guideArmsMira => '圖形一樣，概念一樣，只是這次變成了攻擊。';

  @override
  String guideWingJax(String button) {
    return '按住 $button，進入 Wing 層。';
  }

  @override
  String get guideWingMira => '你不必孤軍奮戰。Wing 會召來僚機。';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream。開火時扣住 $button。';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream。E 升檔，Q 降檔。';

  @override
  String get guideOverstreamMira => '先是兩道彈流，再到三道，全靠發電機供能。';

  @override
  String guideFocusJax(String button) {
    return 'Focus。按住 $button。';
  }

  @override
  String get guideFocusMira => '你會慢下來，並看到自己的判定點。子彈擦身而過能補充能量。';

  @override
  String get guideFlowJax => 'Flow。同一個符印絕不用兩次。';

  @override
  String get guideFlowMira => '每接上一個新符印，評級就升一級：分數更高，能量更多。';

  @override
  String guideBreakMira(String button) {
    return '改變主意了？按 $button 就能中斷符印。';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast。按住 $button，等著。';
  }

  @override
  String get guideMegaMira => '護盾和發電機的能量匯成一道光束。放開就發射。';

  @override
  String get guideThroughJax => '教你一招：用 Loop 直接翻過彈牆。';

  @override
  String get guideThroughMira => '每發從你下方穿過的子彈都會返還能量，五發就賺回半個 Loop。';

  @override
  String get guideFirstSJax => '最後一招：到 S 最省的方法。';

  @override
  String guideFirstSMira(String arms, String wing) {
    return '輕彈。$arms 加輕彈。$wing 加輕彈。這樣來三輪。';
  }

  @override
  String get guideFinaleJax => '全部教完了。你的魔典已經集齊。';

  @override
  String get guideFinaleMira => '競技場和連戰都開放了。去露一手吧。';

  @override
  String get guideDuelJax => '首領來了！這次是單挑。';

  @override
  String get guideDuelMira => '現在機頭可以轉向了，用右搖桿瞄準。';

  @override
  String get guideDuelMiraKeys => '現在機頭可以轉向了，用方向鍵瞄準。';

  @override
  String guideDuelDraw(String button) {
    return '要畫符印，就按住 $button。你瞄準的方向就是前方。';
  }

  @override
  String get guideDuelDrawKeys => '符印輸入和以前一樣。你瞄準的方向就是前方。';

  @override
  String get guideRulesNext => '下個任務也要你做到同樣的事。';

  @override
  String get guideRulesStar => '在下個任務裡，這是一顆星，不是硬性要求。';

  @override
  String guideGoLayer(String button) {
    return '上！按住 $button，隨便哪個，連續三次。';
  }

  @override
  String guideGoPing(String button) {
    return '先召一架僚機，再用 $button 加輕彈，連續三次。';
  }

  @override
  String get guideGoGear => '一扣到底，做三次，中間要放開。';

  @override
  String get guideGoGearKeys => '升到三檔，做三次，中間要降檔。';

  @override
  String get guideGoGraze => '按住別放，讓三發子彈擦身而過。';

  @override
  String get guideGoChain => '三個不同的符印，一個接一個！';

  @override
  String get guideGoMega => '一發就夠。放！';

  @override
  String get guideGoThrough => '彈牆來了。Loop！';

  @override
  String get guideGoFirstS => '換你了，一路衝到 S！';

  @override
  String get guideAlone => '沒有僚機能聽到你。先召喚一架吧。';

  @override
  String get guideBroken => '連鎖斷了，重新開始吧。';

  @override
  String get guideDoneSystem => '就是這樣。這招是你的了。';

  @override
  String get guideStrikeJax => 'Strike，從後往前！';

  @override
  String get guideStrikeMira => '衝上去，三發重彈，再退回來。';

  @override
  String get guideRetreatJax => 'Retreat，從前往後。';

  @override
  String get guideRetreatMira => '往後退，槍口照樣不停。';

  @override
  String get guideDashJax => 'Dash，從一角到另一角。';

  @override
  String get guideDashMira => '直接穿過彈幕，衝到一半無敵。';

  @override
  String get guideRollJax => 'Roll，轉四分之一圈。';

  @override
  String get guideRollMira => '一個桶滾，子彈直接穿過去。';

  @override
  String get guideShadowJax => 'Shadow，從上面畫半圈。';

  @override
  String get guideShadowMira => '把你鎖在最近的敵人下方，一直開火。';

  @override
  String get guideEchoJax => 'Echo，從下面畫半圈。';

  @override
  String get guideEchoMira => '影子飛船重播你最近兩秒的動作。火力加倍！';

  @override
  String get guideLoopJax => 'Loop！畫一整圈。';

  @override
  String get guideLoopMira => '翻上去再落下，子彈全從你底下飛過。';

  @override
  String get guideSlalomJax => 'Slalom：畫一個 Z。';

  @override
  String get guideSlalomMira => 'S 形橫越戰場，一路扇形掃射。';

  @override
  String get guideCorkscrewJax => '還有 Corkscrew，連畫兩整圈！';

  @override
  String get guideCorkscrewMira => '螺旋前進，四面開火，什麼都碰不到你。';

  @override
  String get guideSnapshotMira => '一發重彈，撥哪裡打哪裡。';

  @override
  String get guideBroadsideMira => '兩側同時開火，專門對付側面的敵群。';

  @override
  String get guideVolleyJax => 'Volley，從後往前。';

  @override
  String get guideVolleyMira => '向前五道蓄能射線。融化頭目就靠它。';

  @override
  String get guideCaltropMira => '一顆會吃子彈的地雷，吃飽了就爆。';

  @override
  String get guideFrenzyJax => 'Frenzy，轉四分之一圈。';

  @override
  String get guideFrenzyMira => '三秒內射速變快。新一波敵人來就用。';

  @override
  String get guideStasisJax => 'Stasis！從上面畫半圈。';

  @override
  String get guideStasisMira => '一切都慢到一半。喘口氣，瞄準，閃避。';

  @override
  String get guideHaloJax => 'Halo，從下面畫半圈。';

  @override
  String get guideHaloMira => '什麼都打不進來，護盾回復還快四倍。';

  @override
  String get guideRadialJax => 'Radial：畫一整圈。';

  @override
  String get guideRadialMira => '十六發子彈圍成一圈。被包圍了？很快就不是了。';

  @override
  String get guideStormJax => '壓軸登場。Storm，連畫兩整圈！';

  @override
  String get guideStormMira => '所有武器火力全開，而且免費。快看！';

  @override
  String get guideWingmanJax => 'Wingman！畫一條橫線。';

  @override
  String get guideWingmanMira => '你往哪邊畫，僚機就從哪邊加入。';

  @override
  String get guideHunterMira => '它飛在前面，幫你一個個點掉目標。';

  @override
  String get guideWardenMira => '你的保鑣。打向你的子彈，它全包了。';

  @override
  String get guidePingJax => 'Ping，輕輕一撥。';

  @override
  String get guidePingMira => '所有僚機朝你指的方向集中火力。';

  @override
  String get guideFormationMira => '寬陣涵蓋全場，楔形陣一舉突破。';

  @override
  String get guideWhirlJax => 'Whirl，畫一整圈。';

  @override
  String get guideWhirlMira => '僚機繞著你轉，把來襲的子彈全吞掉。';

  @override
  String get guideSacrificeJax => '最後是 Sacrifice，從下面畫半圈。';

  @override
  String get guideSacrificeMira => '它們俯衝過去自爆，能量還給你。';

  @override
  String get bossFight => '首領戰';

  @override
  String get bossFightWon => '擊敗所有首領';

  @override
  String get bossFightBuild => '在完整版中，你可以親手打造這樣的飛船。';

  @override
  String get demoEndTitle => '試玩版結束';

  @override
  String get demoFullGame => '完整版包含全部20個任務、所有外觀、競技場和合作模式。你的進度會保留。';

  @override
  String get demoGetFull => '取得完整版';

  @override
  String get demoLocked => '完整版';
}

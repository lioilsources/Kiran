// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'AVBRYT';

  @override
  String get connect => 'ANSLUT';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Kunde inte ansluta till $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Värden syntes, men anslutningen kom inte upp.\n\nSpel i närheten kräver peer-to-peer-wifi, som iOS stänger av medan Internetdelning är på — stäng av delningen på båda enheterna och försök igen, eller anslut båda enheterna till samma wifi.';

  @override
  String get gameOverCampaign =>
      'Uppdraget misslyckades — utrustning och krediter finns kvar. Försök igen från Ledningscentralen.';

  @override
  String get gameOverEndless =>
      'Bygger om i Sektor 1 — utrustning och krediter finns kvar';

  @override
  String get waitingForHost => 'Väntar på värden...';

  @override
  String get waitingForHostHint => 'Spelet startar när värden är redo';

  @override
  String get vesselLost => 'SKEPPET FÖRLORAT';

  @override
  String scoreValue(String score) {
    return 'Poäng: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Krediter: $credits';
  }

  @override
  String get creditsPrefix => 'Krediter: ';

  @override
  String get leaderboard => 'TOPPLISTA';

  @override
  String get achievements => 'PRESTATIONER';

  @override
  String get redeploy => 'TILLBAKA I STRID';

  @override
  String get resume => 'FORTSÄTT';

  @override
  String get pause => 'PAUS';

  @override
  String get paused => 'PAUSAT';

  @override
  String get skins => 'SKINS';

  @override
  String get skin => 'SKIN';

  @override
  String get soundOn => 'LJUD: PÅ';

  @override
  String get soundOff => 'LJUD: AV';

  @override
  String get musicOn => 'MUSIK: PÅ';

  @override
  String get musicOff => 'MUSIK: AV';

  @override
  String get statsOn => 'STATISTIK: PÅ';

  @override
  String get statsOff => 'STATISTIK: AV';

  @override
  String get mainMenu => 'HUVUDMENY';

  @override
  String get quitToDesktop => 'AVSLUTA TILL SKRIVBORDET';

  @override
  String get selectSkin => 'VÄLJ SKIN';

  @override
  String get difficulty => 'SVÅRIGHETSGRAD';

  @override
  String get language => 'SPRÅK';

  @override
  String get languageAuto => 'AUTOMATISKT';

  @override
  String get difficultyEasy => 'LÄTT';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'SVÅR';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'KAMPANJ';

  @override
  String get quit => 'AVSLUTA';

  @override
  String get restorePurchases => 'ÅTERSTÄLL KÖP';

  @override
  String get locked => 'LÅST';

  @override
  String get mainMenuTooltip => 'Huvudmeny';

  @override
  String nodeLevel(int level) {
    return 'NIVÅ $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NIVÅ $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint => 'Låst. Klara föregående nod först.';

  @override
  String get flyAgain => 'FLYG IGEN';

  @override
  String get launch => 'STARTA';

  @override
  String zoneLabel(int zone) {
    return 'ZON $zone';
  }

  @override
  String get objectiveStar => 'STJÄRNA';

  @override
  String get continueButton => 'FORTSÄTT';

  @override
  String get replayNode => 'SPELA OM NODEN';

  @override
  String get retry => 'FÖRSÖK IGEN';

  @override
  String get nodeCleared => 'NODEN KLARAD';

  @override
  String get nodeFailed => 'NODEN MISSLYCKADES';

  @override
  String get weaponTierUnlocked => 'VAPENNIVÅ UPPLÅST';

  @override
  String get onSaleInComCenter => 'Till salu i Ledningscentralen.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: en gåva, den väntar i hangaren.';
  }

  @override
  String get requiredTasksHint =>
      'De obligatoriska uppgifterna avgör noden. Flyg den igen — det du tjänat behåller du.';

  @override
  String get objClear => 'Rensa sektorn';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skjut ner $count fiender',
      one: 'Skjut ner 1 fiende',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Ta ingen skrovskada';

  @override
  String objHull(int percent) {
    return 'Avsluta med över $percent% skrov';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Döda $count med $weapon',
      one: 'Döda 1 med $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Döda $count med dina sidokanoner',
      one: 'Döda 1 med dina sidokanoner',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Starta med $weapon längst fram';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Starta med $weapon på ett sidofäste';
  }

  @override
  String get objBuySideGun => 'Köp en sidokanon i Ledningscentralen';

  @override
  String objUpgradeGenerator(int level) {
    return 'Uppgradera generatorn till nivå $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Uppgradera frontkanonen till nivå $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Uppgradera en sidokanon till nivå $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fånga $count bonusar',
      one: 'Fånga 1 bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utplåna $count hela formationer',
      one: 'Utplåna 1 hel formation',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Kör inte in i någon asteroid';

  @override
  String objUnderTime(int seconds) {
    return 'Klara det inom $seconds s';
  }

  @override
  String get objStripBoss => 'Förstör alla bossens delar före kärnan';

  @override
  String get joinCoopTitle => 'Gå med i co-op';

  @override
  String get cannotSearchNetwork => 'Kan inte söka i det här nätverket';

  @override
  String get joinHintNearby =>
      'Samma wifi fungerar på alla enheter. iPhone, iPad och Mac hittar också varandra i närheten utan — med Internetdelning avstängd på båda.';

  @override
  String get joinHintWifi =>
      'Båda spelarna måste vara på samma wifi — Internetdelning fungerar också.';

  @override
  String noHostsYet(String hint) {
    return 'Inga värdar än. $hint';
  }

  @override
  String get lookingForHosts =>
      'Letar efter värdar på detta wifi och i närheten…';

  @override
  String get hostNearby => 'I närheten · Bluetooth / peer-to-peer-wifi';

  @override
  String hostSameWifi(String address) {
    return '$address · samma wifi';
  }

  @override
  String get enterIpManually => 'Ange IP manuellt';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'SK';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — SKÖLDAD';
  }

  @override
  String get bossPartTurret => 'Torn';

  @override
  String get bossPartShieldPod => 'Sköldmodul';

  @override
  String get bossPartThruster => 'Motor';

  @override
  String get bossPartCannon => 'Kanon';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sektor $level — Okänd rymd';
  }

  @override
  String get player2Joined => 'Spelare 2 är med!';

  @override
  String get player2Disconnected => 'Spelare 2 kopplade från';

  @override
  String get hostDisconnected => 'Värden kopplade från';

  @override
  String maxLevelSold(String amount) {
    return 'Max. nivå! Såld för \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Vapennivå $tier upplåst';
  }

  @override
  String get cheatsEnabled => 'Fusk på';

  @override
  String get cheatsDisabled => 'Fusk av';

  @override
  String get cheatsMaxed => 'FUSK: krediter maxade, alla vapen upplåsta';

  @override
  String get cheats => 'FUSK';

  @override
  String get maxCredits => 'MAX KREDITER';

  @override
  String get sectionStats => 'STATISTIK';

  @override
  String get sectionLoadout => 'UTRUSTNING';

  @override
  String levelShort(int level) {
    return 'Nv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'UPG';

  @override
  String get sell => 'SÄLJ';

  @override
  String get buy => 'KÖP';

  @override
  String get commandCenter => 'LEDNINGSCENTRAL';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'POÄNG';

  @override
  String get nextWeapon => 'NÄSTA VAPEN';

  @override
  String pointsValue(String points) {
    return '$points p';
  }

  @override
  String get slotFront => 'Fram';

  @override
  String get slotLeft => 'Vänster';

  @override
  String get slotRight => 'Höger';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Sköld';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'SKICKA UT UPPDRAG';

  @override
  String get startMission => 'STARTA UPPDRAG';

  @override
  String get continueMission => 'FORTSÄTT UPPDRAG';

  @override
  String get padControlsHint =>
      '[↑↓] Rad   [←→] Välj   [A] Köp/Uppgradera/Byt   [X/Y] Sälj   [OPTIONS] Fortsätt uppdrag';

  @override
  String get host => 'VÄRD';

  @override
  String hostingAs(String name) {
    return 'VÄRD som $name';
  }

  @override
  String get join => 'GÅ MED';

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
  String get overload => 'ÖVERBELASTNING';

  @override
  String weaponOff(String weapon) {
    return '$weapon AV — för svag generator';
  }

  @override
  String unlocksAt(String points) {
    return 'Låses upp vid $points p';
  }

  @override
  String joinConnecting(String target) {
    return 'Ansluter till $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Värden svarade inte: $reason.\n\nBåda spelarna måste vara på samma wifi (Internetdelning fungerar också) och värden måste ha tryckt på VÄRD. Kontrollera adressen och försök igen.';
  }

  @override
  String get lanJoinNoAnswer => 'inget svar';

  @override
  String objBossUnder(int seconds) {
    return 'Förstör bossens kärna inom $seconds s efter att den dykt upp';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'VALV';

  @override
  String get rackSide => 'Sida';

  @override
  String get rackHull => 'Skrov';

  @override
  String get rarityCommon => 'VANLIG';

  @override
  String get rarityRare => 'SÄLLSYNT';

  @override
  String get rarityMythic => 'MYTISK';

  @override
  String get curse => 'FÖRBANNELSE';

  @override
  String get modFit => 'MONTERA';

  @override
  String get modUnfit => 'DEMONTERA';

  @override
  String get modForge => 'SMEDJA';

  @override
  String get forgeHint =>
      'Välj 3 av samma sällsynthet för att smida 1 av nästa';

  @override
  String get vaultEmpty =>
      'Inga moddar än. Klara en nod med alla stjärnor, besegra en boss snabbt eller skjut ner en boss i oändligt läge.';

  @override
  String modNeeds(String families) {
    return 'Fungerar med $families';
  }

  @override
  String get modRackFull => 'Stället är fullt';

  @override
  String get modAlreadyFitted => 'Redan monterad';

  @override
  String get modWrongRack => 'Passar inte i detta ställ';

  @override
  String modsSpilled(int n) {
    return '$n moddar tillbaka i valvet';
  }

  @override
  String get hullLocked => 'Låst';

  @override
  String hullUnlockBoss(int n) {
    return 'Besegra kampanjboss $n';
  }

  @override
  String get hullUnlockFinish => 'Klara kampanjen eller nå sektor 30';

  @override
  String get statAgility => 'SMI';

  @override
  String get statHitbox => 'TRÄFF';

  @override
  String get perkNone => 'Standardskepp';

  @override
  String get perkAfterimage => 'Stå still: skott ×1,5';

  @override
  String get perkBulwark => 'Skada förbi skölden halveras';

  @override
  String get perkOverclock =>
      'Skjuter upp till 130 % av kapaciteten, långsammare';

  @override
  String get perkBattery => 'En gratis stridsdrönare flyger med';

  @override
  String get rewardTitle => 'BELÖNING';

  @override
  String newHull(String name) {
    return 'Nytt skrov: $name';
  }

  @override
  String get socketEmpty => 'tom';

  @override
  String fxStreams(int n) {
    return '$n parallella strålar';
  }

  @override
  String fxFan(int n) {
    return 'Solfjäder av $n skott';
  }

  @override
  String fxSalvo(int n) {
    return 'Salva på $n skott';
  }

  @override
  String fxFireRate(String x) {
    return 'Eldhastighet ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Skada ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Skotthastighet ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Skottstorlek ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Energiförbrukning ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Målsökande +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Går igenom $n mål';
  }

  @override
  String get fxPierceAll => 'Går igenom allt';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % chans till ×$x skada';
  }

  @override
  String fxBossCrit(String x) {
    return '×$x kritiska mot bossar';
  }

  @override
  String fxFork(int n) {
    return 'Dödande skott sprider $n skott';
  }

  @override
  String get fxChain => 'Spridda skott sprids igen';

  @override
  String get fxSplit => 'Delas i två vid träff';

  @override
  String get fxFrost => 'Träffar saktar ner fiender';

  @override
  String get fxCrossfire => 'Sidokanonerna siktar inåt';

  @override
  String get fxRearguard => 'Sidokanonerna skjuter även bakåt';

  @override
  String get fxOrbit => 'Skotten slingrar sig';

  @override
  String fxBounce(int n) {
    return 'Studsar mot väggarna $n×';
  }

  @override
  String get fxBounceTop => '…och mot toppen';

  @override
  String get fxOverdrive => 'Skjuter på energiskuld';

  @override
  String get fxReactor => 'Vapen över kapaciteten skjuter ändå, långsamt';

  @override
  String fxGenPower(String x) {
    return 'Generatorladdning ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Generatorkapacitet ×$x';
  }

  @override
  String get fxSurge => 'Full generator: skott ×2';

  @override
  String fxSiphon(int pct) {
    return 'Dödande skott fyller på $pct % energi';
  }

  @override
  String fxHp(String x) {
    return 'Skrov ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Sköld ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Sköldåterladdning ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Dödande skott helar $n HP';
  }

  @override
  String get fxMagnet => 'Drar till sig bonusar';

  @override
  String get fxMagnetAll => 'Drar till sig alla bonusar';

  @override
  String fxReflect(int pct) {
    return '$pct % av skotten studsar tillbaka från skölden';
  }

  @override
  String get fxReflectGuided => 'Reflekterade skott söker mål';

  @override
  String fxGhost(String sec) {
    return 'Oantastlig i $sec s efter en skrovträff';
  }

  @override
  String get fxNova => 'Skölden brister: hela skärmen får en smäll';

  @override
  String fxAgility(String x) {
    return 'Smidighet ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Träffyta ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Krediter ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Poäng ×$x';
  }

  @override
  String get fxSatellite => 'En stridsdrönare flyger med';

  @override
  String get fxTimewarp => 'En skrovträff saktar ner tiden';

  @override
  String get fxGambler => 'Varje skott är ett slumpvapen';

  @override
  String get vaultAll => 'ALLA';

  @override
  String get sigilMissUnknown => 'okänd form';

  @override
  String get sigilMissTooSlow => 'för långsamt';

  @override
  String get sigilMissSkippedDot => 'hoppade över en punkt';

  @override
  String get sigilMissLeftRimEarly => 'släppte för tidigt';

  @override
  String get sigilMissWrongDirection => 'ritad baklänges';

  @override
  String get sigilMissWrongLayer => 'fel axelknapp';

  @override
  String get sigilDry => 'för lite laddning';

  @override
  String get sigilBusy => 'förra pågår fortfarande';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'BOSSDELAR';

  @override
  String get arenaBareCore => 'bar kärna';

  @override
  String get arenaCompanions => 'FÖLJESLAGARE';

  @override
  String get arenaCharge => 'LADDNING';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'VÄRLDSHASTIGHET';

  @override
  String get arenaDrill => 'ÖVNING';

  @override
  String get arenaFreePlay => 'FRITT SPEL';

  @override
  String get arenaFight => 'SLÅSS';

  @override
  String get arenaNewBoss => 'NY BOSS';

  @override
  String get arenaLeave => 'LÄMNA ARENAN';

  @override
  String get arenaHint =>
      'Bossen kommer tillbaka så fort den dör. Inget här sparas.';

  @override
  String get arenaColCast => 'KAST';

  @override
  String get arenaColMiss => 'MISS';

  @override
  String get arenaColAvg => 'SNITT';

  @override
  String get arenaColBest => 'BÄST';

  @override
  String get arenaColTime => 'SNABBAST';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bossar $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILL';

  @override
  String get padSchemeClassic => 'PAD: KLASSISK';

  @override
  String get padSouthpawOn => 'VÄNSTERHÄNT: PÅ';

  @override
  String get padSouthpawOff => 'VÄNSTERHÄNT: AV';

  @override
  String get sigilDescHop => 'Ett snabbt hopp åt det håll du snärtar';

  @override
  String get sigilDescSidestep => 'Ett långt sidsteg över fältet';

  @override
  String get sigilDescStrike =>
      'Utfall framåt med tre tunga skott, sedan tillbaka';

  @override
  String get sigilDescRetreat => 'Dra dig tillbaka medan täckeld går framåt';

  @override
  String get sigilDescDash =>
      'En diagonal rusning genom elden, oåtkomlig mitt i';

  @override
  String get sigilDescRoll => 'En tunnroll åt sidan, oåtkomlig';

  @override
  String get sigilDescShadow =>
      'Lås dig under närmaste fiende och fortsätt skjuta';

  @override
  String get sigilDescEcho =>
      'En skugga upprepar dina två senaste sekunder med halv skada';

  @override
  String get sigilDescLoop => 'Looping över toppen: skotten passerar under dig';

  @override
  String get sigilDescSlalom => 'En S-kurva över fältet med solfjäderseld';

  @override
  String get sigilDescCorkscrew =>
      'Korkskruv framåt med eld runt om, oåtkomlig';

  @override
  String get sigilDescSnapshot => 'Ett tungt skott åt det håll du snärtar';

  @override
  String get sigilDescBroadside => 'En salva från båda flankerna';

  @override
  String get sigilDescVolley => 'Fem laddade strålar framåt';

  @override
  String get sigilDescCaltrop =>
      'Släpp en mina som sväljer skott och exploderar';

  @override
  String get sigilDescFrenzy => 'Vapnen skjuter snabbare i några sekunder';

  @override
  String get sigilDescStasis =>
      'Fiender och deras skott saktar ner till halv fart';

  @override
  String get sigilDescHalo =>
      'Skölden laddas fyra gånger snabbare och inget tränger igenom';

  @override
  String get sigilDescRadial => 'En ring av sexton skott';

  @override
  String get sigilDescStorm => 'Alla vapen för fullt, gratis';

  @override
  String get sigilDescPing => 'Följeslagarna fokuserar elden dit du snärtar';

  @override
  String get sigilDescWingman =>
      'Kalla en flygkamrat till flanken du ritade mot';

  @override
  String get sigilDescHunter =>
      'Kalla en jägare som flyger före och väljer mål';

  @override
  String get sigilDescWarden => 'Kalla en väktare som tar skotten åt dig';

  @override
  String get sigilDescFormation => 'Följeslagarna växlar mellan bred och kil';

  @override
  String get sigilDescWhirl => 'Följeslagarna cirklar runt dig och äter skott';

  @override
  String get sigilDescSacrifice =>
      'Följeslagarna dyker och exploderar, ger tillbaka laddning';

  @override
  String get grimoire => 'GRIMOAR';

  @override
  String get grimoireHint =>
      'Rita med höger spak. Håll LB för VAPEN, RB för VINGE, båda för MEGASMÄLL.';

  @override
  String sigilCost(int cost) {
    return 'kostar $cost';
  }

  @override
  String get sigilUntouchable => 'oåtkomlig';

  @override
  String get lessonWatch => 'TITTA';

  @override
  String get lessonTrace => 'RITA AV';

  @override
  String get lessonSlow => 'LÅNGSAMT';

  @override
  String get lessonLive => 'FULL FART';

  @override
  String get lessonStreak => 'FEM I RAD';

  @override
  String get lessonLearned => 'INLÄRD';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Snärta höger spak';

  @override
  String get hintLoop => 'Rita en cirkel: du flyger över skotten';

  @override
  String get hintStream => 'Kläm LT: två eller tre strålar';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'INGEN';

  @override
  String kataNext(String sigil, String secs) {
    return 'nästa $sigil om $secs s';
  }

  @override
  String get arenaGauntlet => 'GATLOPP';

  @override
  String get arenaOn => 'PÅ';

  @override
  String get arenaOff => 'AV';

  @override
  String gauntletRating(int rating, int best) {
    return 'Betyg $rating · bäst $best';
  }

  @override
  String get duelWarning => 'VARNING';

  @override
  String get duelHintPad1 => 'Höger spak siktar och skjuter';

  @override
  String get duelHintPad2Rt => 'Håll RT, LB eller RB: höger spak ritar sigill';

  @override
  String get duelHintPad2Lt => 'Håll LT, LB eller RB: höger spak ritar sigill';

  @override
  String get duelHintClassic =>
      'Vänster spak flyger · B, RB eller RT skjuter dit nosen pekar';

  @override
  String get duelHintKeys1 => 'Pilarna siktar och skjuter · WASD flyger';

  @override
  String get duelHintKeys2 =>
      'Mellanslag skjuter dit nosen pekar · numpaden ritar sigill';

  @override
  String get arenaDuelBinding => 'DUELLSTÄLLNING';

  @override
  String get duelBindingRt => 'RT + SPAK';

  @override
  String get duelBindingLt => 'LT + SPAK';

  @override
  String get arenaDuelFrame => 'PAD FRAMÅT';

  @override
  String get duelFrameNose => 'NOSEN';

  @override
  String get duelFrameUp => 'UPP';

  @override
  String get arenaDuelAimFires => 'SIKTE SKJUTER';

  @override
  String get duelCutInFirst => 'BOSSNÄRBILD: FÖRSTA GÅNGEN';

  @override
  String get duelCutInAlways => 'BOSSNÄRBILD: ALLTID';

  @override
  String get duelCutInNever => 'BOSSNÄRBILD: ALDRIG';

  @override
  String get arenaDuelDrill => 'DUELLÖVNING';

  @override
  String get duelDrillOff => 'INGEN';

  @override
  String get duelDrillAim => 'SIKTA OCH SKJUT';

  @override
  String get duelDrillAimHow => 'Rikta höger spak mot bossen och träffa den';

  @override
  String get duelDrillHold => 'HÅLL NOSEN';

  @override
  String get duelDrillHoldHow =>
      'Håll en ställningsknapp och flyg: nosen ligger still';

  @override
  String get duelDrillDraw => 'RITA FRAMÅT';

  @override
  String get duelDrillDrawHow => 'I ställningen, rita ett sigill mot bossen';

  @override
  String get duelDrillTurn => 'VÄND OM';

  @override
  String get duelDrillTurnHow =>
      'Bossen är under dig: vänd nosen och träffa den';

  @override
  String get duelDrillDone => 'KLART';

  @override
  String get swapHint =>
      'Med två fingrar skjuter du med din andra vapenuppsättning';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: kraftigare skott';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: skrovet reparerat';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount sköld, laddas snabbare';
  }

  @override
  String get pickupGenerator => 'Bättre generator: mer kraft till vapnen';

  @override
  String pickupCredits(String amount) {
    return '+$amount krediter till ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Vapenbonusar höjer vapnets nivå: mer skada, snabbare eld';

  @override
  String get tutPickupHealth =>
      'Reparationer lagar skrovet; vid full hälsa höjs max HP';

  @override
  String get tutPickupShield =>
      'Skölden tar träffar före skrovet och laddar upp sig själv';

  @override
  String get tutPickupGenerator =>
      'Generatorn driver vapnen: mer kraft håller fler vapen igång';

  @override
  String get tutPickupCredits =>
      'Krediter köper vapen och uppgraderingar i ComCenter mellan rundor';

  @override
  String get tutBoss =>
      'BOSS! Dess hälsa är mätaren överst. Rör på dig och skjut';

  @override
  String get tutLowHp =>
      'Skrovet är svagt! Reparationer eller ComCenter fixar det';

  @override
  String get tutGenStarved =>
      'Vapnen vill ha mer kraft än generatorn ger: uppgradera den';

  @override
  String get tutCanAfford =>
      'Du har råd med en uppgradering: besök ComCenter efter rundan';

  @override
  String get tutFly =>
      'Dra för att flyga. Vapnen skjuter medan fingret är nere';

  @override
  String get introCollect => 'Fånga ikonerna som fienderna tappar';

  @override
  String get introShop => 'Mellan rundorna spenderar du krediter i ComCenter';

  @override
  String get objBoss => 'Mål: överlev vågorna och besegra bossen';

  @override
  String get objSurvive => 'Mål: överlev vågorna';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits krediter · $kills nedskjutna';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Bästa vapen: $weapon';
  }

  @override
  String get deathBoss =>
      'Bossens skott tar hårt: en starkare sköld köper dig tid';

  @override
  String get deathShield =>
      'Uppgradera skölden i ComCenter: den tar träffar före skrovet';

  @override
  String get deathGuns =>
      'Starkare vapen rensar vågorna innan de hinner skada dig';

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
      '[↑↓] Rad   [←→] Välj   [ENTER] Köp/Uppgradera/Byt   [DEL] Sälj   [ESC] Fortsätt';

  @override
  String get swapHintMouse =>
      'Håll höger musknapp eller Shift för att skjuta med dina andra vapen';

  @override
  String get tutFlyMouse =>
      'Rör musen för att flyga. Håll vänster knapp för att skjuta';

  @override
  String get grimoireHintKeys =>
      'Skriv formerna på det numeriska tangentbordet eller på U I O / J K L / M , . Håll Shift för ARMS, Ctrl för WING, båda för MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Tryck på en siffertangent: du hoppar åt det hållet';

  @override
  String get hintLoopKeys =>
      'Skriv en cirkel på siffertangenterna: du flyger över skotten';

  @override
  String get hintStreamKeys =>
      'Tryck E: två eller tre strålar. Q backar ett steg';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'SPELA IGEN';

  @override
  String get hintWeapon => 'Vapen';

  @override
  String get hintAction => 'Åtgärd';

  @override
  String get hintConfirm => 'Bekräfta';

  @override
  String get hintHold => 'håll in';

  @override
  String get hintArea => 'Sektion';

  @override
  String get hintScroll => 'Rulla';

  @override
  String missingCredits(String amount) {
    return 'Saknar $amount krediter';
  }

  @override
  String get newBadge => 'NY';

  @override
  String get skinOwned => 'Ägd';

  @override
  String get skinActive => 'Aktiv';

  @override
  String get modeEndless => 'ÄNDLÖS';

  @override
  String get changeSkin => 'BYT SKIN';

  @override
  String get hintApplyResume => 'Använd och fortsätt';

  @override
  String get hintBack => 'Tillbaka';

  @override
  String get hintMode => 'Läge';

  @override
  String objSigilRow(String name, int count) {
    return 'Använd $name $count gånger i rad';
  }

  @override
  String get newSigil => 'NYTT SIGILL';

  @override
  String lessonStart(String name) {
    return 'TRÄNING: $name';
  }

  @override
  String get lessonAgain => 'LEKTIONEN IGEN';

  @override
  String get lessonNext => 'VIDARE';

  @override
  String sigilLocked(int mission) {
    return 'inte inlärt än: efter uppdrag $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · gratis';
  }

  @override
  String practiceDone(String name) {
    return '$name: klart!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Vänster spak flyger. Håll $trigger för att fortsätta skjuta';
  }

  @override
  String get guideHopJax => 'Hop! En snärt, inget mer.';

  @override
  String get guideHopMira => 'Billigare kan du inte väja undan.';

  @override
  String get guideCharge =>
      'Sigill kostar laddning. Överskott från generatorn fyller på den.';

  @override
  String get guideSidestepJax => 'Sidestep, ett streck i sidled.';

  @override
  String get guideSidestepMira => 'Halva skärmen på en halv sekund.';

  @override
  String get guideDrawHop =>
      'Din tur. Snärta höger spak, åt vilket håll du vill.';

  @override
  String get guideDrawHopKeys =>
      'Din tur. Tryck på en siffertangent, vilket håll som helst.';

  @override
  String get guideDrawAgain => 'Inte riktigt. Följ linjen och försök igen.';

  @override
  String get guideRulesRow => 'Nu på riktigt: tre i rad.';

  @override
  String get guideRulesReset =>
      'En miss eller ett annat sigill emellan, och du börjar om.';

  @override
  String get guideRulesMission =>
      'Nästa uppdrag kräver också tre i rad. Annars kommer du inte vidare.';

  @override
  String get guideRulesFree =>
      'Det är reglerna. Tills du klarar det kostar det ingen laddning.';

  @override
  String get guideRulesAgain => 'Samma regler: här, och igen i nästa uppdrag.';

  @override
  String get guideGo => 'Kör!';

  @override
  String guideHit(int count) {
    return 'Det var nummer $count!';
  }

  @override
  String get guideSlip => 'En miss. Tillbaka till noll.';

  @override
  String get guideOther => 'Ett annat sigill emellan. Tillbaka till noll.';

  @override
  String get guideDoneJax => 'Tre i rad. Nu är det ditt.';

  @override
  String get guideDoneMira => 'Samma sak i nästa uppdrag. Vi ses där ute.';

  @override
  String get newCampaign => 'NY KAMPANJ';

  @override
  String get newCampaignConfirm => 'ALLA FRAMSTEG GÅR FÖRLORADE. TRYCK IGEN';

  @override
  String objLayerRow(String name, int count) {
    return 'Använd valfritt $name-sigill $count gånger i rad';
  }

  @override
  String objPing(int count) {
    return 'Kalla på en följeslagare och använd sedan PING $count gånger i rad';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: lägg i trean $count gånger';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: låt $count skott snudda dig';
  }

  @override
  String objChain(int count) {
    return 'FLOW: länka ihop $count olika sigill';
  }

  @override
  String get objFlowS => 'Nå FLOW S';

  @override
  String get objMega => 'Avfyra en MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Flyg över $count skott i en enda LOOP';
  }

  @override
  String get newSkill => 'NY FÄRDIGHET';

  @override
  String get campaignTeaches =>
      'Kampanjen lär nu ut sigill ett i taget. Det du redan har flugit räknas som inlärt.';

  @override
  String get guideDrawShape => 'Din tur. Rita den här formen med höger spak.';

  @override
  String get guideDrawShapeKeys =>
      'Din tur. Tryck punkterna på siffertangenterna, från början till slut.';

  @override
  String guideDrawHeld(String button) {
    return 'Din tur. Håll $button och rita.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Håll $button, så ritar du Arms.';
  }

  @override
  String get guideArmsMira => 'Samma form, samma idé. Men nu anfaller den.';

  @override
  String guideWingJax(String button) {
    return 'Håll $button för Wing-lagret.';
  }

  @override
  String get guideWingMira =>
      'Du är inte ensam där ute. Wing kallar in följeslagare.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Kläm in $button medan du skjuter.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E växlar upp, Q växlar ner.';

  @override
  String get guideOverstreamMira =>
      'Två strålar, sedan tre. Din generator betalar för dem.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Håll $button.';
  }

  @override
  String get guideFocusMira =>
      'Du saktar in och ser din hitbox. Nästan-träffar ger laddning.';

  @override
  String get guideFlowJax => 'Flow. Aldrig samma sigill två gånger.';

  @override
  String get guideFlowMira =>
      'Varje nytt sigill höjer betyget: mer poäng, mer laddning.';

  @override
  String guideBreakMira(String button) {
    return 'Ångrat dig? $button avbryter ett sigill.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Håll $button och vänta.';
  }

  @override
  String get guideMegaMira =>
      'Sköld och generator går in i en enda stråle. Släpp för att skjuta.';

  @override
  String get guideThroughJax => 'Ett trick: Loop, rakt över en vägg av skott.';

  @override
  String get guideThroughMira =>
      'Varje skott under dig ger laddning. Fem betalar tillbaka en halv Loop.';

  @override
  String get guideFirstSJax => 'Sista tricket: den billigaste vägen till S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Snärta. $arms och snärta. $wing och snärta. Tre varv.';
  }

  @override
  String get guideFinaleJax => 'Det var allt. Din grimoar är komplett.';

  @override
  String get guideFinaleMira =>
      'Arenan och gatloppet är öppna. Visa vad du kan.';

  @override
  String get guideDuelJax => 'En boss! Det här är en duell.';

  @override
  String get guideDuelMira =>
      'Skeppets nos vrider sig nu. Du siktar med höger spak.';

  @override
  String get guideDuelMiraKeys =>
      'Skeppets nos vrider sig nu. Du siktar med piltangenterna.';

  @override
  String guideDuelDraw(String button) {
    return 'Håll $button för att rita ett sigill. Framåt är dit du siktar.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigill knappar du in som förut. Framåt är dit du siktar.';

  @override
  String get guideRulesNext => 'Nästa uppdrag kräver samma sak av dig.';

  @override
  String get guideRulesStar =>
      'I nästa uppdrag ger det en stjärna. Det är inget måste.';

  @override
  String guideGoLayer(String button) {
    return 'Kör! Tre valfria med $button, i rad.';
  }

  @override
  String guideGoPing(String button) {
    return 'Kalla in någon. Sedan $button och en snärt, tre i rad.';
  }

  @override
  String get guideGoGear => 'Hela vägen i botten, tre gånger. Släpp emellan.';

  @override
  String get guideGoGearKeys => 'Upp på trean, tre gånger. Växla ner emellan.';

  @override
  String get guideGoGraze => 'Håll in, och låt tre skott svischa tätt förbi.';

  @override
  String get guideGoChain => 'Tre olika, direkt efter varandra!';

  @override
  String get guideGoMega => 'En räcker. Släpp loss den!';

  @override
  String get guideGoThrough => 'Här kommer väggen. Loop!';

  @override
  String get guideGoFirstS => 'Din tur, hela vägen till S!';

  @override
  String get guideAlone =>
      'Ingen är där och hör dig. Kalla på en följeslagare först.';

  @override
  String get guideBroken => 'Kedjan brast. Börja om.';

  @override
  String get guideDoneSystem => 'Där satt den. Nu är det ditt.';

  @override
  String get guideStrikeJax => 'Strike, bakifrån och fram!';

  @override
  String get guideStrikeMira => 'Utfall, tre tunga skott och tillbaka igen.';

  @override
  String get guideRetreatJax => 'Retreat, framifrån och bak.';

  @override
  String get guideRetreatMira => 'Du backar, men vapnen pratar vidare.';

  @override
  String get guideDashJax => 'Dash, från hörn till hörn.';

  @override
  String get guideDashMira => 'Rakt igenom elden. Oåtkomlig halvvägs.';

  @override
  String get guideRollJax => 'Roll, en kvarts cirkel.';

  @override
  String get guideRollMira => 'En tunnroll. Kulorna går rakt igenom dig.';

  @override
  String get guideShadowJax => 'Shadow, en halvcirkel på ovansidan.';

  @override
  String get guideShadowMira =>
      'Den låser dig under närmaste fiende, och du skjuter vidare.';

  @override
  String get guideEchoJax => 'Echo, en halvcirkel på undersidan.';

  @override
  String get guideEchoMira =>
      'En skugga upprepar dina två senaste sekunder. Dubbel eldkraft.';

  @override
  String get guideLoopJax => 'Loop! En hel cirkel.';

  @override
  String get guideLoopMira => 'Upp och över. Deras skott passerar under dig.';

  @override
  String get guideSlalomJax => 'Slalom: rita ett Z.';

  @override
  String get guideSlalomMira =>
      'En S-kurva över fältet med en solfjäder av skott.';

  @override
  String get guideCorkscrewJax => 'Och Corkscrew, två hela cirklar!';

  @override
  String get guideCorkscrewMira =>
      'Snurrande framåt, eld åt alla håll, och inget kan träffa dig.';

  @override
  String get guideSnapshotMira => 'Ett tungt skott, exakt dit du snärtar.';

  @override
  String get guideBroadsideMira =>
      'Båda flankerna öppnar eld. Gjort för svärmar från sidan.';

  @override
  String get guideVolleyJax => 'Volley, bakifrån och fram.';

  @override
  String get guideVolleyMira =>
      'Fem laddade strålar framåt. Den smälter bossar.';

  @override
  String get guideCaltropMira => 'En mina som sväljer skott och sedan smäller.';

  @override
  String get guideFrenzyJax => 'Frenzy, en kvarts cirkel.';

  @override
  String get guideFrenzyMira =>
      'Snabbare vapen i tre sekunder. Spara det till en ny våg.';

  @override
  String get guideStasisJax => 'Stasis! En halvcirkel på ovansidan.';

  @override
  String get guideStasisMira =>
      'Allt går i halv fart. Andas, sikta, väj undan.';

  @override
  String get guideHaloJax => 'Halo, en halvcirkel på undersidan.';

  @override
  String get guideHaloMira =>
      'Inget tränger igenom, och skölden laddas fyra gånger snabbare.';

  @override
  String get guideRadialJax => 'Radial: en hel cirkel.';

  @override
  String get guideRadialMira =>
      'Sexton skott i en ring. Omringad? Inte länge till.';

  @override
  String get guideStormJax => 'Och nu den stora. Storm, två hela cirklar!';

  @override
  String get guideStormMira =>
      'Alla vapen för fullt, helt gratis. Kolla in det där!';

  @override
  String get guideWingmanJax => 'Wingman! Ett streck i sidled.';

  @override
  String get guideWingmanMira =>
      'En flygkamrat ansluter på den sida du ritar mot.';

  @override
  String get guideHunterMira => 'Den flyger före och plockar mål åt dig.';

  @override
  String get guideWardenMira =>
      'Din livvakt. Den sväljer skotten som var avsedda för dig.';

  @override
  String get guidePingJax => 'Ping, bara en snärt.';

  @override
  String get guidePingMira => 'Alla följeslagare samlar elden dit du pekar.';

  @override
  String get guideFormationMira =>
      'Bred för att täcka fältet, kil för att bryta igenom.';

  @override
  String get guideWhirlJax => 'Whirl, en hel cirkel.';

  @override
  String get guideWhirlMira =>
      'Följeslagarna kretsar runt dig och sväljer skotten.';

  @override
  String get guideSacrificeJax => 'Och Sacrifice, en halvcirkel på undersidan.';

  @override
  String get guideSacrificeMira =>
      'De dyker in och exploderar, och du får tillbaka laddningen.';

  @override
  String get bossFight => 'BOSSTRID';

  @override
  String get bossFightWon => 'ALLA BOSSAR BESEGRADE';

  @override
  String get bossFightBuild =>
      'I hela spelet bygger du sådana här skepp själv.';

  @override
  String get demoEndTitle => 'DEMOT ÄR SLUT';

  @override
  String get demoFullGame =>
      'Hela spelet har alla 20 uppdrag, alla skins, arenan och co-op. Du behåller dina framsteg.';

  @override
  String get demoGetFull => 'SKAFFA HELA SPELET';

  @override
  String get demoLocked => 'HELA SPELET';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get ok => 'D\'ACORD';

  @override
  String get cancel => 'CANCEL·LA';

  @override
  String get connect => 'CONNECTA';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'No s\'ha pogut connectar a $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'L\'amfitrió era visible, però l\'enllaç no s\'ha establert.\n\nEl joc a prop necessita Wi-Fi d\'igual a igual, que l\'iOS desactiva mentre el Punt d\'accés personal és actiu — desactiva el punt d\'accés als dos dispositius i torna-ho a provar, o connecta tots dos dispositius a la mateixa Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Missió fallida — equipament i crèdits conservats. Torna-ho a provar des del Centre de comandament.';

  @override
  String get gameOverEndless =>
      'Reconstruint al Sector 1 — equipament i crèdits conservats';

  @override
  String get waitingForHost => 'Esperant l\'amfitrió...';

  @override
  String get waitingForHostHint =>
      'La partida començarà quan l\'amfitrió estigui a punt';

  @override
  String get vesselLost => 'NAU PERDUDA';

  @override
  String scoreValue(String score) {
    return 'Puntuació: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Crèdits: $credits';
  }

  @override
  String get creditsPrefix => 'Crèdits: ';

  @override
  String get leaderboard => 'CLASSIFICACIÓ';

  @override
  String get achievements => 'ASSOLIMENTS';

  @override
  String get redeploy => 'TORNA AL COMBAT';

  @override
  String get resume => 'CONTINUA';

  @override
  String get pause => 'PAUSA';

  @override
  String get paused => 'EN PAUSA';

  @override
  String get skins => 'ASPECTES';

  @override
  String get skin => 'ASPECTE';

  @override
  String get soundOn => 'SO: ACTIVAT';

  @override
  String get soundOff => 'SO: DESACTIVAT';

  @override
  String get musicOn => 'MÚSICA: ACTIVADA';

  @override
  String get musicOff => 'MÚSICA: DESACTIVADA';

  @override
  String get statsOn => 'ESTADÍSTIQUES: ACTIVADES';

  @override
  String get statsOff => 'ESTADÍSTIQUES: DESACTIVADES';

  @override
  String get mainMenu => 'MENÚ PRINCIPAL';

  @override
  String get quitToDesktop => 'SURT A L\'ESCRIPTORI';

  @override
  String get selectSkin => 'TRIA L\'ASPECTE';

  @override
  String get difficulty => 'DIFICULTAT';

  @override
  String get language => 'IDIOMA';

  @override
  String get languageAuto => 'AUTOMÀTIC';

  @override
  String get difficultyEasy => 'FÀCIL';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'DIFÍCIL';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'CAMPANYA';

  @override
  String get quit => 'SURT';

  @override
  String get restorePurchases => 'RESTAURA LES COMPRES';

  @override
  String get locked => 'BLOQUEJAT';

  @override
  String get mainMenuTooltip => 'Menú principal';

  @override
  String nodeLevel(int level) {
    return 'NIVELL $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NIVELL $level · CAP $ordinal';
  }

  @override
  String get nodeLockedHint => 'Bloquejat. Supera primer el node anterior.';

  @override
  String get flyAgain => 'VOLA DE NOU';

  @override
  String get launch => 'ENLAIRA\'T';

  @override
  String zoneLabel(int zone) {
    return 'ZONA $zone';
  }

  @override
  String get objectiveStar => 'ESTRELLA';

  @override
  String get continueButton => 'CONTINUA';

  @override
  String get replayNode => 'REPETEIX EL NODE';

  @override
  String get retry => 'TORNA-HO A PROVAR';

  @override
  String get nodeCleared => 'NODE SUPERAT';

  @override
  String get nodeFailed => 'NODE FALLIT';

  @override
  String get weaponTierUnlocked => 'NIVELL D\'ARMES DESBLOQUEJAT';

  @override
  String get onSaleInComCenter => 'A la venda al Centre de comandament.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: un regal, t\'espera a l\'hangar.';
  }

  @override
  String get requiredTasksHint =>
      'Les tasques obligatòries decideixen el node. Torna-hi a volar — el que has guanyat és teu.';

  @override
  String get objClear => 'Neteja el sector';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abat $count enemics',
      one: 'Abat 1 enemic',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'No rebis danys al buc';

  @override
  String objHull(int percent) {
    return 'Acaba amb més del $percent% de buc';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimina\'n $count amb el $weapon',
      one: 'Elimina\'n 1 amb el $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimina\'n $count amb els canons laterals',
      one: 'Elimina\'n 1 amb els canons laterals',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Enlaira\'t amb el $weapon al davant';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Enlaira\'t amb el $weapon en un suport lateral';
  }

  @override
  String get objBuySideGun => 'Compra un canó lateral al Centre de comandament';

  @override
  String objUpgradeGenerator(int level) {
    return 'Millora el generador fins al nivell $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Millora el canó frontal fins al nivell $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Millora un canó lateral fins al nivell $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Agafa $count bonificacions',
      one: 'Agafa 1 bonificació',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Destrueix $count formacions senceres',
      one: 'Destrueix 1 formació sencera',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'No xoquis amb cap asteroide';

  @override
  String objUnderTime(int seconds) {
    return 'Acaba en menys de $seconds s';
  }

  @override
  String get objStripBoss =>
      'Destrueix totes les parts del cap abans del nucli';

  @override
  String get joinCoopTitle => 'Uneix-te al cooperatiu';

  @override
  String get cannotSearchNetwork => 'No es pot cercar en aquesta xarxa';

  @override
  String get joinHintNearby =>
      'La mateixa Wi-Fi funciona en qualsevol dispositiu. L\'iPhone, l\'iPad i el Mac també es troben a prop sense Wi-Fi — amb el Punt d\'accés personal desactivat a tots dos.';

  @override
  String get joinHintWifi =>
      'Tots dos jugadors han d\'estar a la mateixa Wi-Fi — també funciona un Punt d\'accés personal.';

  @override
  String noHostsYet(String hint) {
    return 'Encara no hi ha amfitrions. $hint';
  }

  @override
  String get lookingForHosts => 'Cercant amfitrions en aquesta Wi-Fi i a prop…';

  @override
  String get hostNearby => 'A prop · Bluetooth / Wi-Fi d\'igual a igual';

  @override
  String hostSameWifi(String address) {
    return '$address · mateixa Wi-Fi';
  }

  @override
  String get enterIpManually => 'Introdueix la IP manualment';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'ESC';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — AMB ESCUT';
  }

  @override
  String get bossPartTurret => 'Torreta';

  @override
  String get bossPartShieldPod => 'Mòdul d\'escut';

  @override
  String get bossPartThruster => 'Propulsor';

  @override
  String get bossPartCannon => 'Canó';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sector $level — Espai desconegut';
  }

  @override
  String get player2Joined => 'El jugador 2 s\'ha unit!';

  @override
  String get player2Disconnected => 'El jugador 2 s\'ha desconnectat';

  @override
  String get hostDisconnected => 'L\'amfitrió s\'ha desconnectat';

  @override
  String maxLevelSold(String amount) {
    return 'Nivell màxim! Venut per \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Nivell d\'armes $tier desbloquejat';
  }

  @override
  String get cheatsEnabled => 'Trucs activats';

  @override
  String get cheatsDisabled => 'Trucs desactivats';

  @override
  String get cheatsMaxed =>
      'TRUC: crèdits al màxim, totes les armes desbloquejades';

  @override
  String get cheats => 'TRUCS';

  @override
  String get maxCredits => 'CRÈDITS MÀXIMS';

  @override
  String get sectionStats => 'ESTADÍSTIQUES';

  @override
  String get sectionLoadout => 'EQUIPAMENT';

  @override
  String levelShort(int level) {
    return 'Nv.$level';
  }

  @override
  String get max => 'MÀX';

  @override
  String get upgradeShort => 'MILL';

  @override
  String get sell => 'VEN';

  @override
  String get buy => 'COMPRA';

  @override
  String get commandCenter => 'CENTRE DE COMANDAMENT';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'PUNTUACIÓ';

  @override
  String get nextWeapon => 'ARMA SEGÜENT';

  @override
  String pointsValue(String points) {
    return '$points pts';
  }

  @override
  String get slotFront => 'Davant';

  @override
  String get slotLeft => 'Esquerra';

  @override
  String get slotRight => 'Dreta';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Escut';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'LLANÇA LA MISSIÓ';

  @override
  String get startMission => 'COMENÇA LA MISSIÓ';

  @override
  String get continueMission => 'CONTINUA LA MISSIÓ';

  @override
  String get padControlsHint =>
      '[↑↓] Fila   [←→] Tria   [A] Compra/Millora/Canvia   [X/Y] Ven   [OPTIONS] Continua la missió';

  @override
  String get host => 'AMFITRIÓ';

  @override
  String hostingAs(String name) {
    return 'AMFITRIÓ com a $name';
  }

  @override
  String get join => 'UNEIX-T\'HI';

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
  String get overload => 'SOBRECÀRREGA';

  @override
  String weaponOff(String weapon) {
    return '$weapon DESACTIVAT — generador massa feble';
  }

  @override
  String unlocksAt(String points) {
    return 'Es desbloqueja amb $points pts';
  }

  @override
  String joinConnecting(String target) {
    return 'Connectant a $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'L\'amfitrió no ha respost: $reason.\n\nTots dos jugadors han d\'estar a la mateixa Wi-Fi (també funciona un Punt d\'accés personal) i l\'amfitrió ha d\'haver premut AMFITRIÓ. Comprova l\'adreça i torna-ho a provar.';
  }

  @override
  String get lanJoinNoAnswer => 'sense resposta';

  @override
  String objBossUnder(int seconds) {
    return 'Destrueix el nucli del cap en $seconds s des que arriba';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'CAMBRA';

  @override
  String get rackSide => 'Lateral';

  @override
  String get rackHull => 'Buc';

  @override
  String get rarityCommon => 'COMÚ';

  @override
  String get rarityRare => 'RAR';

  @override
  String get rarityMythic => 'MÍTIC';

  @override
  String get curse => 'MALEDICCIÓ';

  @override
  String get modFit => 'MUNTA';

  @override
  String get modUnfit => 'DESMUNTA';

  @override
  String get modForge => 'FARGA';

  @override
  String get forgeHint =>
      'Tria\'n 3 d\'una raresa per forjar-ne 1 de la següent';

  @override
  String get vaultEmpty =>
      'Encara no tens mods. Supera un node amb totes les estrelles, venç un cap ràpidament o abat un cap en mode infinit.';

  @override
  String modNeeds(String families) {
    return 'Funciona amb $families';
  }

  @override
  String get modRackFull => 'Suport ple';

  @override
  String get modAlreadyFitted => 'Ja muntat';

  @override
  String get modWrongRack => 'No encaixa en aquest suport';

  @override
  String modsSpilled(int n) {
    return '$n mods tornen a la cambra';
  }

  @override
  String get hullLocked => 'Bloquejat';

  @override
  String hullUnlockBoss(int n) {
    return 'Venç el cap de campanya $n';
  }

  @override
  String get hullUnlockFinish => 'Acaba la campanya o arriba al sector 30';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'IMP';

  @override
  String get perkNone => 'Nau de sèrie';

  @override
  String get perkAfterimage => 'Quiet: trets ×1,5';

  @override
  String get perkBulwark =>
      'El dany que travessa l\'escut es redueix a la meitat';

  @override
  String get perkOverclock => 'Dispara fins al 130 % de capacitat, més lent';

  @override
  String get perkBattery => 'Un dron de combat gratuït t\'acompanya';

  @override
  String get rewardTitle => 'RECOMPENSA';

  @override
  String newHull(String name) {
    return 'Buc nou: $name';
  }

  @override
  String get socketEmpty => 'buit';

  @override
  String fxStreams(int n) {
    return '$n raigs paral·lels';
  }

  @override
  String fxFan(int n) {
    return 'Ventall de $n trets';
  }

  @override
  String fxSalvo(int n) {
    return 'Salva de $n trets';
  }

  @override
  String fxFireRate(String x) {
    return 'Cadència ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Dany ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Velocitat dels trets ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Mida dels trets ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Consum d\'energia ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Guiatge +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Travessa $n objectius';
  }

  @override
  String get fxPierceAll => 'Ho travessa tot';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % de probabilitat de dany ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Crítics ×$x contra caps';
  }

  @override
  String fxFork(int n) {
    return 'Les baixes escampen $n trets';
  }

  @override
  String get fxChain => 'Els trets escampats s\'escampen de nou';

  @override
  String get fxSplit => 'Es divideix en dos en impactar';

  @override
  String get fxFrost => 'Els impactes alenteixen els enemics';

  @override
  String get fxCrossfire => 'Els canons laterals apunten cap endins';

  @override
  String get fxRearguard => 'Els canons laterals també disparen enrere';

  @override
  String get fxOrbit => 'Els trets ondulen';

  @override
  String fxBounce(int n) {
    return 'Rebota a les parets $n×';
  }

  @override
  String get fxBounceTop => '…i al sostre';

  @override
  String get fxOverdrive => 'Dispara a crèdit d\'energia';

  @override
  String get fxReactor =>
      'Les armes per sobre de la capacitat disparen igualment, a poc a poc';

  @override
  String fxGenPower(String x) {
    return 'Recàrrega del generador ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Capacitat del generador ×$x';
  }

  @override
  String get fxSurge => 'Generador ple: trets ×2';

  @override
  String fxSiphon(int pct) {
    return 'Les baixes recarreguen un $pct % d\'energia';
  }

  @override
  String fxHp(String x) {
    return 'Buc ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Escut ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Regeneració de l\'escut ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Les baixes curen $n HP';
  }

  @override
  String get fxMagnet => 'Atrau les bonificacions';

  @override
  String get fxMagnetAll => 'Atrau totes les bonificacions';

  @override
  String fxReflect(int pct) {
    return 'El $pct % dels trets reboten a l\'escut';
  }

  @override
  String get fxReflectGuided => 'Els trets reflectits es guien sols';

  @override
  String fxGhost(String sec) {
    return 'Intocable $sec s després d\'un impacte al buc';
  }

  @override
  String get fxNova => 'L\'escut es trenca: explosió a tota la pantalla';

  @override
  String fxAgility(String x) {
    return 'Agilitat ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Zona d\'impacte ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Crèdits ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Puntuació ×$x';
  }

  @override
  String get fxSatellite => 'Un dron de combat t\'acompanya';

  @override
  String get fxTimewarp => 'Un impacte al buc alenteix el temps';

  @override
  String get fxGambler => 'Cada tret és una arma a l\'atzar';

  @override
  String get vaultAll => 'TOT';

  @override
  String get sigilMissUnknown => 'forma desconeguda';

  @override
  String get sigilMissTooSlow => 'massa lent';

  @override
  String get sigilMissSkippedDot => 't\'has saltat un punt';

  @override
  String get sigilMissLeftRimEarly => 'has deixat anar massa aviat';

  @override
  String get sigilMissWrongDirection => 'dibuixat al revés';

  @override
  String get sigilMissWrongLayer => 'botó d\'espatlla incorrecte';

  @override
  String get sigilDry => 'no hi ha prou càrrega';

  @override
  String get sigilBusy => 'l\'anterior encara és activa';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'PARTS DEL BOSS';

  @override
  String get arenaBareCore => 'nucli nu';

  @override
  String get arenaCompanions => 'COMPANYS';

  @override
  String get arenaCharge => 'CÀRREGA';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'VELOCITAT DEL MÓN';

  @override
  String get arenaDrill => 'EXERCICI';

  @override
  String get arenaFreePlay => 'JOC LLIURE';

  @override
  String get arenaFight => 'LLUITA';

  @override
  String get arenaNewBoss => 'NOU BOSS';

  @override
  String get arenaLeave => 'SURT DE L\'ARENA';

  @override
  String get arenaHint =>
      'El boss torna en el moment que mor. Aquí no es desa res.';

  @override
  String get arenaColCast => 'LLANÇ.';

  @override
  String get arenaColMiss => 'ERRADA';

  @override
  String get arenaColAvg => 'MITJ.';

  @override
  String get arenaColBest => 'MILLOR';

  @override
  String get arenaColTime => 'MÉS RÀPID';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bosses $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILS';

  @override
  String get padSchemeClassic => 'PAD: CLÀSSIC';

  @override
  String get padSouthpawOn => 'ESQUERRÀ: SÍ';

  @override
  String get padSouthpawOff => 'ESQUERRÀ: NO';

  @override
  String get sigilDescHop => 'Un salt ràpid cap on llisques';

  @override
  String get sigilDescSidestep => 'Un llarg pas lateral pel camp';

  @override
  String get sigilDescStrike => 'Envestida amb tres trets pesants i tornada';

  @override
  String get sigilDescRetreat =>
      'Retirada mentre el foc de cobertura va endavant';

  @override
  String get sigilDescDash =>
      'Una esbatussada en diagonal pel foc, intocable a mig camí';

  @override
  String get sigilDescRoll => 'Un tonell cap al costat, intocable';

  @override
  String get sigilDescShadow =>
      'Fixa\'t sota l\'enemic més proper i continua disparant';

  @override
  String get sigilDescEcho =>
      'Una ombra repeteix els teus últims dos segons a mig dany';

  @override
  String get sigilDescLoop => 'Un looping per dalt: els trets passen per sota';

  @override
  String get sigilDescSlalom => 'Una corba en S pel camp amb foc en ventall';

  @override
  String get sigilDescCorkscrew =>
      'Tirabuixó endavant disparant arreu, intocable';

  @override
  String get sigilDescSnapshot => 'Un tret pesant cap on llisques';

  @override
  String get sigilDescBroadside => 'Una salva pels dos flancs';

  @override
  String get sigilDescVolley => 'Cinc raigs carregats endavant';

  @override
  String get sigilDescCaltrop =>
      'Deixa una mina que s\'empassa trets i esclata';

  @override
  String get sigilDescFrenzy => 'Les armes disparen més ràpid uns segons';

  @override
  String get sigilDescStasis =>
      'Els enemics i els seus trets van a mitja velocitat';

  @override
  String get sigilDescHalo =>
      'L\'escut es recarrega quatre cops més ràpid i res no passa';

  @override
  String get sigilDescRadial => 'Un anell de setze trets';

  @override
  String get sigilDescStorm => 'Totes les armes a ple rendiment, de franc';

  @override
  String get sigilDescPing => 'Els companys concentren el foc cap on llisques';

  @override
  String get sigilDescWingman =>
      'Crida un escorta al flanc cap on has dibuixat';

  @override
  String get sigilDescHunter =>
      'Crida un caçador que vola al davant i tria objectius';

  @override
  String get sigilDescWarden => 'Crida un guardià que rep els trets per tu';

  @override
  String get sigilDescFormation => 'Els companys alternen entre oberta i falca';

  @override
  String get sigilDescWhirl =>
      'Els companys giren al teu voltant i s\'empassen trets';

  @override
  String get sigilDescSacrifice =>
      'Els companys es llancen i esclaten, i retornen càrrega';

  @override
  String get grimoire => 'GRIMORI';

  @override
  String get grimoireHint =>
      'Dibuixa amb l\'estic dret. Mantén LB per ARMES, RB per ALA, tots dos per MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'cost $cost';
  }

  @override
  String get sigilUntouchable => 'intocable';

  @override
  String get lessonWatch => 'MIRA';

  @override
  String get lessonTrace => 'RESSEGUEIX';

  @override
  String get lessonSlow => 'LENT';

  @override
  String get lessonLive => 'VELOCITAT PLENA';

  @override
  String get lessonStreak => 'CINC SEGUITS';

  @override
  String get lessonLearned => 'APRÈS';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Llisca l\'estic dret';

  @override
  String get hintLoop => 'Dibuixa un cercle: voles per sobre dels trets';

  @override
  String get hintStream => 'Prem LT: dos o tres raigs';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'CAP';

  @override
  String kataNext(String sigil, String secs) {
    return 'següent $sigil en $secs s';
  }

  @override
  String get arenaGauntlet => 'DESAFIAMENT';

  @override
  String get arenaOn => 'SÍ';

  @override
  String get arenaOff => 'NO';

  @override
  String gauntletRating(int rating, int best) {
    return 'Nota $rating · millor $best';
  }

  @override
  String get duelWarning => 'ALERTA';

  @override
  String get duelHintPad1 => 'L\'estic dret apunta i dispara';

  @override
  String get duelHintPad2Rt =>
      'Mantén RT, LB o RB: l\'estic dret dibuixa sigils';

  @override
  String get duelHintPad2Lt =>
      'Mantén LT, LB o RB: l\'estic dret dibuixa sigils';

  @override
  String get duelHintClassic =>
      'L\'estic esquerre vola · B, RB o RT disparen cap al morro';

  @override
  String get duelHintKeys1 => 'Fletxes apunten i disparen · WASD vola';

  @override
  String get duelHintKeys2 =>
      'Espai dispara cap al morro · el teclat numèric dibuixa sigils';

  @override
  String get arenaDuelBinding => 'POSTURA DE DUEL';

  @override
  String get duelBindingRt => 'RT + ESTIC';

  @override
  String get duelBindingLt => 'LT + ESTIC';

  @override
  String get arenaDuelFrame => 'ENDAVANT DEL PAD';

  @override
  String get duelFrameNose => 'EL MORRO';

  @override
  String get duelFrameUp => 'AMUNT';

  @override
  String get arenaDuelAimFires => 'APUNTAR DISPARA';

  @override
  String get duelCutInFirst => 'PRIMER PLA DEL BOSS: 1A VEGADA';

  @override
  String get duelCutInAlways => 'PRIMER PLA DEL BOSS: SEMPRE';

  @override
  String get duelCutInNever => 'PRIMER PLA DEL BOSS: MAI';

  @override
  String get arenaDuelDrill => 'EXERCICI DE DUEL';

  @override
  String get duelDrillOff => 'CAP';

  @override
  String get duelDrillAim => 'APUNTA I DISPARA';

  @override
  String get duelDrillAimHow => 'Apunta l\'estic dret al boss i encerta\'l';

  @override
  String get duelDrillHold => 'MANTÉN EL MORRO';

  @override
  String get duelDrillHoldHow =>
      'Mantén un botó de postura i vola: el morro no es mou';

  @override
  String get duelDrillDraw => 'DIBUIXA ENDAVANT';

  @override
  String get duelDrillDrawHow => 'En postura, dibuixa un sigil cap al boss';

  @override
  String get duelDrillTurn => 'GIRA\'T';

  @override
  String get duelDrillTurnHow =>
      'El boss és a sota: gira el morro i encerta\'l';

  @override
  String get duelDrillDone => 'FET';

  @override
  String get swapHint => 'Amb dos dits dispares el segon joc d\'armes';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: trets més forts';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: buc reparat';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount d\'escut, es recarrega més ràpid';
  }

  @override
  String get pickupGenerator =>
      'Generador millorat: més energia per a les armes';

  @override
  String pickupCredits(String amount) {
    return '+$amount crèdits per gastar al ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Els power-ups d\'arma pugen el nivell: més dany, tret més ràpid';

  @override
  String get tutPickupHealth =>
      'Les reparacions arreglen el buc; si estàs bé, pugen l\'HP màxim';

  @override
  String get tutPickupShield =>
      'L\'escut rep els cops abans que el buc i es recarrega sol';

  @override
  String get tutPickupGenerator =>
      'El generador alimenta les armes: més energia, més armes disparant';

  @override
  String get tutPickupCredits =>
      'Amb crèdits compres armes i millores al ComCenter entre rondes';

  @override
  String get tutBoss =>
      'BOSS! La seva vida és la barra de dalt. Mou-te i dispara';

  @override
  String get tutLowHp => 'Buc baix! Una reparació o el ComCenter l\'arreglen';

  @override
  String get tutGenStarved =>
      'Les armes volen més energia que el generador: millora\'l';

  @override
  String get tutCanAfford =>
      'Et pots permetre una millora: passa pel ComCenter després';

  @override
  String get tutFly => 'Arrossega per volar. Les armes disparen mentre toques';

  @override
  String get introCollect => 'Atrapa les icones que deixen els enemics';

  @override
  String get introShop => 'Entre rondes, gasta els crèdits al ComCenter';

  @override
  String get objBoss => 'Objectiu: sobreviu a les onades i vènç el boss';

  @override
  String get objSurvive => 'Objectiu: sobreviu a les onades';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits crèdits · $kills baixes';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Millor arma: $weapon';
  }

  @override
  String get deathBoss =>
      'Els trets del boss fan mal: un escut millor et dona temps';

  @override
  String get deathShield =>
      'Millora l\'escut al ComCenter: rep els cops abans que el buc';

  @override
  String get deathGuns =>
      'Armes més fortes netegen onades abans que et facin mal';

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
      '[↑↓] Fila   [←→] Tria   [ENTER] Comprar/Millorar/Canviar   [SUPR] Vendre   [ESC] Continuar';

  @override
  String get swapHintMouse =>
      'Mantén el botó dret del ratolí o Maj per disparar amb les armes secundàries';

  @override
  String get tutFlyMouse =>
      'Mou el ratolí per volar. Mantén el botó esquerre per disparar';

  @override
  String get grimoireHintKeys =>
      'Escriu les formes al teclat numèric o a U I O / J K L / M , . Mantén Maj per a ARMS, Ctrl per a WING, totes dues per a MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Prem una tecla del teclat numèric: saltes cap a aquell costat';

  @override
  String get hintLoopKeys =>
      'Escriu un cercle al teclat numèric: voles per sobre dels trets';

  @override
  String get hintStreamKeys => 'Prem E: dos o tres raigs. Q en treu un';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'TORNA A JUGAR';

  @override
  String get hintWeapon => 'Arma';

  @override
  String get hintAction => 'Acció';

  @override
  String get hintConfirm => 'Confirma';

  @override
  String get hintHold => 'mantén';

  @override
  String get hintArea => 'Secció';

  @override
  String get hintScroll => 'Desplaça';

  @override
  String missingCredits(String amount) {
    return 'Falten $amount crèdits';
  }

  @override
  String get newBadge => 'NOU';

  @override
  String get skinOwned => 'En propietat';

  @override
  String get skinActive => 'Actiu';

  @override
  String get modeEndless => 'INFINIT';

  @override
  String get changeSkin => 'CANVIA LA SKIN';

  @override
  String get hintApplyResume => 'Usa i continua';

  @override
  String get hintBack => 'Enrere';

  @override
  String get hintMode => 'Mode';

  @override
  String objSigilRow(String name, int count) {
    return 'Fes servir $name $count cops seguits';
  }

  @override
  String get newSigil => 'SIGIL NOU';

  @override
  String lessonStart(String name) {
    return 'PRÀCTICA: $name';
  }

  @override
  String get lessonAgain => 'REPETEIX LA LLIÇÓ';

  @override
  String get lessonNext => 'SEGÜENT';

  @override
  String sigilLocked(int mission) {
    return 'encara no el saps: després de la missió $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · de franc';
  }

  @override
  String practiceDone(String name) {
    return '$name: fet!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'L\'estic esquerre vola. Mantén $trigger per disparar sense parar';
  }

  @override
  String get guideHopJax => 'Hop! Un toc i prou.';

  @override
  String get guideHopMira => 'No hi ha esquiva més barata.';

  @override
  String get guideCharge =>
      'Els sigils gasten càrrega. L\'energia sobrant del generador la reposa.';

  @override
  String get guideSidestepJax => 'Sidestep, una línia de banda a banda.';

  @override
  String get guideSidestepMira => 'Mitja pantalla en mig segon.';

  @override
  String get guideDrawHop => 'Et toca. Llisca l\'estic dret cap on vulguis.';

  @override
  String get guideDrawHopKeys =>
      'Et toca. Prem una tecla del teclat numèric, la que vulguis.';

  @override
  String get guideDrawAgain =>
      'Encara no. Segueix la línia i torna-ho a provar.';

  @override
  String get guideRulesRow => 'Ara de debò: tres de seguides.';

  @override
  String get guideRulesReset =>
      'Si falles o dibuixes un altre sigil entremig, tornes a començar.';

  @override
  String get guideRulesMission =>
      'La pròxima missió també en vol tres de seguides. Si no, no passes.';

  @override
  String get guideRulesFree =>
      'Aquestes són les regles. Fins que te\'n surtis, no gastes càrrega.';

  @override
  String get guideRulesAgain =>
      'Les mateixes regles: aquí i després a la pròxima missió.';

  @override
  String get guideGo => 'Som-hi!';

  @override
  String guideHit(int count) {
    return 'I en van $count!';
  }

  @override
  String get guideSlip => 'Una errada. Tornem a zero.';

  @override
  String get guideOther => 'Un altre sigil entremig. Tornem a zero.';

  @override
  String get guideDoneJax => 'Tres de seguides. Ja és teu.';

  @override
  String get guideDoneMira =>
      'El mateix a la pròxima missió. Ens veiem allà dalt.';

  @override
  String get newCampaign => 'NOVA CAMPANYA';

  @override
  String get newCampaignConfirm => 'ES PERDRÀ TOT EL PROGRÉS. TORNA A PRÉMER';

  @override
  String objLayerRow(String name, int count) {
    return 'Fes servir qualsevol sigil $name $count cops seguits';
  }

  @override
  String objPing(int count) {
    return 'Crida un company i fes servir PING $count cops seguits';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: posa la tercera marxa $count cops';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: deixa que $count trets et passin fregant';
  }

  @override
  String objChain(int count) {
    return 'FLOW: encadena $count sigils diferents';
  }

  @override
  String get objFlowS => 'Arriba a FLOW S';

  @override
  String get objMega => 'Dispara un MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Passa per sobre de $count trets amb un sol LOOP';
  }

  @override
  String get newSkill => 'NOVA HABILITAT';

  @override
  String get campaignTeaches =>
      'Ara la campanya ensenya els sigils d\'un en un. El que ja has jugat compta com a après.';

  @override
  String get guideDrawShape =>
      'Et toca. Dibuixa aquesta forma amb l\'estic dret.';

  @override
  String get guideDrawShapeKeys =>
      'Et toca. Marca\'n els punts al teclat numèric, de cap a cap.';

  @override
  String guideDrawHeld(String button) {
    return 'Et toca. Mantén $button i dibuixa\'l.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Mantén $button i ja dibuixes a Arms.';
  }

  @override
  String get guideArmsMira =>
      'La mateixa forma, la mateixa idea. Però ara ataca.';

  @override
  String guideWingJax(String button) {
    return 'Mantén $button per a la capa Wing.';
  }

  @override
  String get guideWingMira =>
      'Allà fora tens companyia. Wing crida els companys.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Prem $button mentre dispares.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E puja de marxa, Q redueix.';

  @override
  String get guideOverstreamMira =>
      'Dos raigs, després tres. Els paga el teu generador.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Mantén $button.';
  }

  @override
  String get guideFocusMira =>
      'Vas més lent i veus la teva zona d\'impacte. Cada fregada dona càrrega.';

  @override
  String get guideFlowJax => 'Flow. Mai el mateix sigil dos cops.';

  @override
  String get guideFlowMira =>
      'Cada sigil nou apuja la nota: més punts, més càrrega.';

  @override
  String guideBreakMira(String button) {
    return 'Has canviat d\'idea? $button talla el sigil.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Mantén $button i espera.';
  }

  @override
  String get guideMegaMira =>
      'Escut i generador van a un sol raig. Deixa anar per disparar.';

  @override
  String get guideThroughJax => 'Un truc: Loop per sobre d\'un mur de trets.';

  @override
  String get guideThroughMira =>
      'Cada tret que et passa per sota dona càrrega. Cinc tornen mig Loop.';

  @override
  String get guideFirstSJax => 'Últim truc: el camí més barat cap a la S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Un toc. $arms i toc. $wing i toc. Tres voltes així.';
  }

  @override
  String get guideFinaleJax => 'Això és tot. El teu grimori és complet.';

  @override
  String get guideFinaleMira =>
      'L\'arena i el desafiament són oberts. Vinga, a lluir-te!';

  @override
  String get guideDuelJax => 'Un boss! Això és un duel.';

  @override
  String get guideDuelMira => 'Ara el morro gira. Apuntes amb l\'estic dret.';

  @override
  String get guideDuelMiraKeys => 'Ara el morro gira. Apuntes amb les fletxes.';

  @override
  String guideDuelDraw(String button) {
    return 'Per dibuixar un sigil, mantén $button. Endavant és cap on apuntes.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Els sigils s\'escriuen com abans. Endavant és cap on apuntes.';

  @override
  String get guideRulesNext => 'La pròxima missió et demana el mateix.';

  @override
  String get guideRulesStar =>
      'A la pròxima missió val una estrella, no és obligatori.';

  @override
  String guideGoLayer(String button) {
    return 'Som-hi! Tres qualssevol amb $button, seguits.';
  }

  @override
  String guideGoPing(String button) {
    return 'Crida un company. Després $button i un toc, tres cops seguits.';
  }

  @override
  String get guideGoGear => 'Fins al fons, tres cops. Entremig, deixa anar.';

  @override
  String get guideGoGearKeys =>
      'Fins a la tercera marxa, tres cops. Entremig, redueix.';

  @override
  String get guideGoGraze => 'Mantén-lo, i que tres trets et passin fregant.';

  @override
  String get guideGoChain => 'Tres de diferents, l\'un rere l\'altre!';

  @override
  String get guideGoMega => 'Amb un n\'hi ha prou. Deixa\'l anar!';

  @override
  String get guideGoThrough => 'Ja ve el mur. Loop!';

  @override
  String get guideGoFirstS => 'Et toca, fins a la S!';

  @override
  String get guideAlone =>
      'No hi ha ningú que et senti. Primer crida un company.';

  @override
  String get guideBroken => 'La cadena s\'ha trencat. Torna a començar.';

  @override
  String get guideDoneSystem => 'Això mateix. Ja és teu.';

  @override
  String get guideStrikeJax => 'Strike, de darrere cap endavant!';

  @override
  String get guideStrikeMira => 'Envestida, tres trets pesants i cap enrere.';

  @override
  String get guideRetreatJax => 'Retreat, de davant cap enrere.';

  @override
  String get guideRetreatMira => 'Recules, i les armes no callen.';

  @override
  String get guideDashJax => 'Dash, de punta a punta en diagonal.';

  @override
  String get guideDashMira =>
      'De dret a través del foc. A mig camí, res no et toca.';

  @override
  String get guideRollJax => 'Roll, un quart de volta.';

  @override
  String get guideRollMira => 'Un tonell. Els trets et travessen.';

  @override
  String get guideShadowJax => 'Shadow, mig cercle per dalt.';

  @override
  String get guideShadowMira =>
      'Et fixa sota l\'enemic més proper i continua disparant.';

  @override
  String get guideEchoJax => 'Echo, mig cercle per baix.';

  @override
  String get guideEchoMira =>
      'Una ombra repeteix els teus últims dos segons. Doble foc.';

  @override
  String get guideLoopJax => 'Loop! Un cercle sencer.';

  @override
  String get guideLoopMira =>
      'Amunt i per sobre. Els seus trets et passen per sota.';

  @override
  String get guideSlalomJax => 'Slalom: dibuixa una Z.';

  @override
  String get guideSlalomMira => 'Una corba en S pel camp, amb foc en ventall.';

  @override
  String get guideCorkscrewJax => 'I Corkscrew, dos cercles sencers!';

  @override
  String get guideCorkscrewMira =>
      'Tirabuixó endavant, foc arreu, i res no et pot tocar.';

  @override
  String get guideSnapshotMira => 'Un tret pesant, exactament cap on llisques.';

  @override
  String get guideBroadsideMira =>
      'Els dos flancs obren foc. Ideal contra eixams laterals.';

  @override
  String get guideVolleyJax => 'Volley, de darrere cap endavant.';

  @override
  String get guideVolleyMira =>
      'Cinc raigs carregats endavant. Això fon qualsevol boss.';

  @override
  String get guideCaltropMira =>
      'Una mina que s\'empassa trets i després esclata.';

  @override
  String get guideFrenzyJax => 'Frenzy, un quart de volta.';

  @override
  String get guideFrenzyMira =>
      'Tres segons d\'armes més ràpides. Guarda\'l per a una nova onada.';

  @override
  String get guideStasisJax => 'Stasis! Mig cercle per dalt.';

  @override
  String get guideStasisMira =>
      'Tot va a mitja velocitat. Respira, apunta, esquiva.';

  @override
  String get guideHaloJax => 'Halo, mig cercle per baix.';

  @override
  String get guideHaloMira =>
      'Res no passa, i l\'escut es recarrega quatre cops més ràpid.';

  @override
  String get guideRadialJax => 'Radial: un cercle sencer.';

  @override
  String get guideRadialMira =>
      'Setze trets en anell. T\'envolten? No per gaire estona.';

  @override
  String get guideStormJax => 'I ara el gros. Storm, dos cercles sencers!';

  @override
  String get guideStormMira =>
      'Totes les armes a tot drap, de franc. Mira això!';

  @override
  String get guideWingmanJax => 'Wingman! Una línia de banda a banda.';

  @override
  String get guideWingmanMira =>
      'Un escorta se t\'afegeix pel costat cap on has dibuixat.';

  @override
  String get guideHunterMira => 'Vola al davant i va abatent objectius per tu.';

  @override
  String get guideWardenMira =>
      'El teu guardaespatlles. S\'empassa els trets que eren per a tu.';

  @override
  String get guidePingJax => 'Ping, només un toc.';

  @override
  String get guidePingMira =>
      'Tots els companys concentren el foc cap on assenyales.';

  @override
  String get guideFormationMira =>
      'Oberta per cobrir el camp, en falca per obrir-se pas.';

  @override
  String get guideWhirlJax => 'Whirl, un cercle sencer.';

  @override
  String get guideWhirlMira =>
      'Els companys giren al teu voltant i s\'empassen els trets.';

  @override
  String get guideSacrificeJax => 'I Sacrifice, mig cercle per baix.';

  @override
  String get guideSacrificeMira =>
      'Es llancen i esclaten, i tu recuperes càrrega.';

  @override
  String get bossFight => 'COMBAT DE BOSSOS';

  @override
  String get bossFightWon => 'TOTS ELS BOSSOS VENÇUTS';

  @override
  String get bossFightBuild => 'Al joc complet construeixes naus com aquesta.';

  @override
  String get demoEndTitle => 'FI DE LA DEMO';

  @override
  String get demoFullGame =>
      'El joc complet té les 20 missions, tots els aspectes, l\'arena i el cooperatiu. Conserves el teu progrés.';

  @override
  String get demoGetFull => 'ACONSEGUEIX EL JOC COMPLET';

  @override
  String get demoLocked => 'JOC COMPLET';
}

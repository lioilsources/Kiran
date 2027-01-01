// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ANULEAZĂ';

  @override
  String get connect => 'CONECTEAZĂ';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Nu s-a putut conecta la $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Gazda era vizibilă, dar legătura nu s-a stabilit.\n\nJocul în apropiere are nevoie de Wi-Fi peer-to-peer, pe care iOS îl oprește cât timp Hotspotul personal este pornit — opriți hotspotul pe ambele dispozitive și încercați din nou sau conectați ambele dispozitive la aceeași rețea Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Misiune eșuată — echipamentul și creditele rămân. Reîncercați din Centrul de comandă.';

  @override
  String get gameOverEndless =>
      'Reconstrucție în Sectorul 1 — echipamentul și creditele rămân';

  @override
  String get waitingForHost => 'Se așteaptă gazda...';

  @override
  String get waitingForHostHint => 'Jocul începe când gazda este pregătită';

  @override
  String get vesselLost => 'NAVĂ PIERDUTĂ';

  @override
  String scoreValue(String score) {
    return 'Scor: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Credite: $credits';
  }

  @override
  String get creditsPrefix => 'Credite: ';

  @override
  String get leaderboard => 'CLASAMENT';

  @override
  String get achievements => 'REALIZĂRI';

  @override
  String get redeploy => 'ÎNAPOI ÎN LUPTĂ';

  @override
  String get resume => 'CONTINUĂ';

  @override
  String get pause => 'PAUZĂ';

  @override
  String get paused => 'ÎN PAUZĂ';

  @override
  String get skins => 'SKINURI';

  @override
  String get skin => 'SKIN';

  @override
  String get soundOn => 'SUNET: PORNIT';

  @override
  String get soundOff => 'SUNET: OPRIT';

  @override
  String get musicOn => 'MUZICĂ: PORNITĂ';

  @override
  String get musicOff => 'MUZICĂ: OPRITĂ';

  @override
  String get statsOn => 'STATISTICI: PORNITE';

  @override
  String get statsOff => 'STATISTICI: OPRITE';

  @override
  String get mainMenu => 'MENIU PRINCIPAL';

  @override
  String get quitToDesktop => 'IEȘIRE PE DESKTOP';

  @override
  String get selectSkin => 'ALEGE SKINUL';

  @override
  String get difficulty => 'DIFICULTATE';

  @override
  String get language => 'LIMBĂ';

  @override
  String get languageAuto => 'AUTOMAT';

  @override
  String get difficultyEasy => 'UȘOR';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'GREU';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'CAMPANIE';

  @override
  String get quit => 'IEȘIRE';

  @override
  String get restorePurchases => 'RESTABILEȘTE ACHIZIȚIILE';

  @override
  String get locked => 'BLOCAT';

  @override
  String get mainMenuTooltip => 'Meniu principal';

  @override
  String nodeLevel(int level) {
    return 'NIVELUL $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NIVELUL $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint => 'Blocat. Terminați mai întâi nodul anterior.';

  @override
  String get flyAgain => 'ZBOARĂ DIN NOU';

  @override
  String get launch => 'LANSARE';

  @override
  String zoneLabel(int zone) {
    return 'ZONA $zone';
  }

  @override
  String get objectiveStar => 'STEA';

  @override
  String get continueButton => 'CONTINUĂ';

  @override
  String get replayNode => 'REJOACĂ NODUL';

  @override
  String get retry => 'REÎNCEARCĂ';

  @override
  String get nodeCleared => 'NOD TERMINAT';

  @override
  String get nodeFailed => 'NOD EȘUAT';

  @override
  String get weaponTierUnlocked => 'NIVEL DE ARME DEBLOCAT';

  @override
  String get onSaleInComCenter => 'De vânzare în Centrul de comandă.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: un cadou, vă așteaptă în hangar.';
  }

  @override
  String get requiredTasksHint =>
      'Sarcinile obligatorii decid nodul. Zburați-l din nou — ce ați câștigat rămâne al vostru.';

  @override
  String get objClear => 'Curățați sectorul';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Doborâți $count de inamici',
      few: 'Doborâți $count inamici',
      one: 'Doborâți 1 inamic',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Nu suferiți nicio avarie la carenă';

  @override
  String objHull(int percent) {
    return 'Terminați cu carena peste $percent%';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Distrugeți $count de inamici cu $weapon',
      few: 'Distrugeți $count inamici cu $weapon',
      one: 'Distrugeți 1 inamic cu $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Distrugeți $count de inamici cu tunurile laterale',
      few: 'Distrugeți $count inamici cu tunurile laterale',
      one: 'Distrugeți 1 inamic cu tunurile laterale',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Decolați cu $weapon în față';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Decolați cu $weapon pe o montură laterală';
  }

  @override
  String get objBuySideGun => 'Cumpărați un tun lateral în Centrul de comandă';

  @override
  String objUpgradeGenerator(int level) {
    return 'Îmbunătățiți generatorul la nivelul $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Îmbunătățiți tunul frontal la nivelul $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Îmbunătățiți un tun lateral la nivelul $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Prindeți $count de bonusuri',
      few: 'Prindeți $count bonusuri',
      one: 'Prindeți 1 bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Distrugeți $count de formații întregi',
      few: 'Distrugeți $count formații întregi',
      one: 'Distrugeți 1 formație întreagă',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Nu loviți niciun asteroid';

  @override
  String objUnderTime(int seconds) {
    return 'Terminați în $seconds s';
  }

  @override
  String get objStripBoss =>
      'Distrugeți fiecare parte a bossului înaintea nucleului';

  @override
  String get joinCoopTitle => 'Intră în co-op';

  @override
  String get cannotSearchNetwork => 'Nu se poate căuta în această rețea';

  @override
  String get joinHintNearby =>
      'Aceeași rețea Wi-Fi merge pe orice dispozitiv. iPhone, iPad și Mac se găsesc și în apropiere fără ea — cu Hotspotul personal oprit pe ambele.';

  @override
  String get joinHintWifi =>
      'Ambii jucători trebuie să fie în aceeași rețea Wi-Fi — merge și un Hotspot personal.';

  @override
  String noHostsYet(String hint) {
    return 'Încă nicio gazdă. $hint';
  }

  @override
  String get lookingForHosts =>
      'Se caută gazde în această rețea Wi-Fi și în apropiere…';

  @override
  String get hostNearby => 'În apropiere · Bluetooth / Wi-Fi peer-to-peer';

  @override
  String hostSameWifi(String address) {
    return '$address · aceeași rețea Wi-Fi';
  }

  @override
  String get enterIpManually => 'Introdu IP-ul manual';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'SC';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — PROTEJAT DE SCUT';
  }

  @override
  String get bossPartTurret => 'Turelă';

  @override
  String get bossPartShieldPod => 'Modul de scut';

  @override
  String get bossPartThruster => 'Propulsor';

  @override
  String get bossPartCannon => 'Tun';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sectorul $level — Spațiu necunoscut';
  }

  @override
  String get player2Joined => 'Jucătorul 2 s-a alăturat!';

  @override
  String get player2Disconnected => 'Jucătorul 2 s-a deconectat';

  @override
  String get hostDisconnected => 'Gazda s-a deconectat';

  @override
  String maxLevelSold(String amount) {
    return 'Nivel maxim! Vândut pentru \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Nivelul de arme $tier deblocat';
  }

  @override
  String get cheatsEnabled => 'Coduri activate';

  @override
  String get cheatsDisabled => 'Coduri dezactivate';

  @override
  String get cheatsMaxed => 'COD: credite la maximum, toate armele deblocate';

  @override
  String get cheats => 'CODURI';

  @override
  String get maxCredits => 'CREDITE MAXIME';

  @override
  String get sectionStats => 'STATISTICI';

  @override
  String get sectionLoadout => 'ECHIPAMENT';

  @override
  String levelShort(int level) {
    return 'Nv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'ÎMB';

  @override
  String get sell => 'VINDE';

  @override
  String get buy => 'CUMPĂRĂ';

  @override
  String get commandCenter => 'CENTRUL DE COMANDĂ';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'SCOR';

  @override
  String get nextWeapon => 'URMĂTOAREA ARMĂ';

  @override
  String pointsValue(String points) {
    return '$points pct';
  }

  @override
  String get slotFront => 'Față';

  @override
  String get slotLeft => 'Stânga';

  @override
  String get slotRight => 'Dreapta';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Scut';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'LANSEAZĂ MISIUNEA';

  @override
  String get startMission => 'ÎNCEPE MISIUNEA';

  @override
  String get continueMission => 'CONTINUĂ MISIUNEA';

  @override
  String get padControlsHint =>
      '[↑↓] Rând   [←→] Selecție   [A] Cumpără/Îmbunătățește/Schimbă   [X/Y] Vinde   [OPTIONS] Continuă misiunea';

  @override
  String get host => 'GĂZDUIEȘTE';

  @override
  String hostingAs(String name) {
    return 'GĂZDUIEȘTI ca $name';
  }

  @override
  String get join => 'ALĂTURĂ-TE';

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
  String get overload => 'SUPRASARCINĂ';

  @override
  String weaponOff(String weapon) {
    return '$weapon OPRIT — generator prea slab';
  }

  @override
  String unlocksAt(String points) {
    return 'Se deblochează la $points pct';
  }

  @override
  String joinConnecting(String target) {
    return 'Conectare la $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Gazda nu a răspuns: $reason.\n\nAmbii jucători trebuie să fie în aceeași rețea Wi-Fi (merge și un Hotspot personal), iar gazda trebuie să fi apăsat GĂZDUIEȘTE. Verificați adresa și încercați din nou.';
  }

  @override
  String get lanJoinNoAnswer => 'niciun răspuns';

  @override
  String objBossUnder(int seconds) {
    return 'Distrugeți nucleul bossului în $seconds s de la sosirea lui';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'SEIF';

  @override
  String get rackSide => 'Lateral';

  @override
  String get rackHull => 'Carenă';

  @override
  String get rarityCommon => 'COMUN';

  @override
  String get rarityRare => 'RAR';

  @override
  String get rarityMythic => 'MITIC';

  @override
  String get curse => 'BLESTEM';

  @override
  String get modFit => 'MONTEAZĂ';

  @override
  String get modUnfit => 'DEMONTEAZĂ';

  @override
  String get modForge => 'FORJĂ';

  @override
  String get forgeHint =>
      'Alegeți 3 de aceeași raritate pentru a forja 1 de raritatea următoare';

  @override
  String get vaultEmpty =>
      'Încă niciun mod. Terminați un nod cu toate stelele, învingeți repede un boss sau doborâți un boss în modul nesfârșit.';

  @override
  String modNeeds(String families) {
    return 'Merge cu $families';
  }

  @override
  String get modRackFull => 'Suport plin';

  @override
  String get modAlreadyFitted => 'Deja montat';

  @override
  String get modWrongRack => 'Nu se potrivește acestui suport';

  @override
  String modsSpilled(int n) {
    return 'Moduri înapoi în seif: $n';
  }

  @override
  String get hullLocked => 'Blocat';

  @override
  String hullUnlockBoss(int n) {
    return 'Învingeți bossul de campanie $n';
  }

  @override
  String get hullUnlockFinish =>
      'Terminați campania sau ajungeți în sectorul 30';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'ȚNT';

  @override
  String get perkNone => 'Navă de serie';

  @override
  String get perkAfterimage => 'Stați pe loc: focuri ×1,5';

  @override
  String get perkBulwark => 'Daunele trecute de scut se înjumătățesc';

  @override
  String get perkOverclock => 'Trage până la 130 % din capacitate, mai lent';

  @override
  String get perkBattery => 'O dronă de luptă gratuită vă însoțește';

  @override
  String get rewardTitle => 'RECOMPENSĂ';

  @override
  String newHull(String name) {
    return 'Carenă nouă: $name';
  }

  @override
  String get socketEmpty => 'gol';

  @override
  String fxStreams(int n) {
    return '$n fluxuri paralele';
  }

  @override
  String fxFan(int n) {
    return 'Evantai de $n focuri';
  }

  @override
  String fxSalvo(int n) {
    return 'Salvă de $n focuri';
  }

  @override
  String fxFireRate(String x) {
    return 'Cadență ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Daune ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Viteza proiectilelor ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Mărimea proiectilelor ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Consum de energie ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Ghidare +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Străpunge $n ținte';
  }

  @override
  String get fxPierceAll => 'Străpunge orice';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % șansă de daune ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Critice ×$x pe bossi';
  }

  @override
  String fxFork(int n) {
    return 'Doborârile împrăștie $n focuri';
  }

  @override
  String get fxChain => 'Focurile împrăștiate se împrăștie din nou';

  @override
  String get fxSplit => 'Se desparte în două la impact';

  @override
  String get fxFrost => 'Loviturile încetinesc inamicii';

  @override
  String get fxCrossfire => 'Tunurile laterale țintesc spre interior';

  @override
  String get fxRearguard => 'Tunurile laterale trag și înapoi';

  @override
  String get fxOrbit => 'Focurile șerpuiesc';

  @override
  String fxBounce(int n) {
    return 'Ricoșează din pereți de $n×';
  }

  @override
  String get fxBounceTop => '…și din partea de sus';

  @override
  String get fxOverdrive => 'Trage pe datorie de energie';

  @override
  String get fxReactor => 'Armele peste capacitate trag totuși, încet';

  @override
  String fxGenPower(String x) {
    return 'Reîncărcare generator ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Capacitate generator ×$x';
  }

  @override
  String get fxSurge => 'Generator plin: focuri ×2';

  @override
  String fxSiphon(int pct) {
    return 'Doborârile reîncarcă $pct % energie';
  }

  @override
  String fxHp(String x) {
    return 'Carenă ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Scut ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Regenerare scut ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Doborârile vindecă $n HP';
  }

  @override
  String get fxMagnet => 'Atrage bonusurile';

  @override
  String get fxMagnetAll => 'Atrage orice bonus';

  @override
  String fxReflect(int pct) {
    return '$pct % din focuri ricoșează din scut înapoi';
  }

  @override
  String get fxReflectGuided => 'Focurile reflectate se autoghidează';

  @override
  String fxGhost(String sec) {
    return 'Invulnerabil $sec s după o lovitură în carenă';
  }

  @override
  String get fxNova => 'Scutul cedează: tot ecranul încasează o explozie';

  @override
  String fxAgility(String x) {
    return 'Agilitate ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Zonă de impact ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Credite ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Scor ×$x';
  }

  @override
  String get fxSatellite => 'O dronă de luptă vă însoțește';

  @override
  String get fxTimewarp => 'O lovitură în carenă încetinește timpul';

  @override
  String get fxGambler => 'Fiecare foc e o armă aleatorie';

  @override
  String get vaultAll => 'TOATE';

  @override
  String get sigilMissUnknown => 'formă necunoscută';

  @override
  String get sigilMissTooSlow => 'prea încet';

  @override
  String get sigilMissSkippedDot => 'ai sărit un punct';

  @override
  String get sigilMissLeftRimEarly => 'eliberat prea devreme';

  @override
  String get sigilMissWrongDirection => 'desenat invers';

  @override
  String get sigilMissWrongLayer => 'buton de umăr greșit';

  @override
  String get sigilDry => 'încărcare insuficientă';

  @override
  String get sigilBusy => 'cel anterior încă rulează';

  @override
  String get arena => 'ARENĂ';

  @override
  String get arenaBossParts => 'PĂRȚI DE BOSS';

  @override
  String get arenaBareCore => 'nucleu expus';

  @override
  String get arenaCompanions => 'ÎNSOȚITORI';

  @override
  String get arenaCharge => 'ÎNCĂRCARE';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'VITEZA LUMII';

  @override
  String get arenaDrill => 'EXERCIȚIU';

  @override
  String get arenaFreePlay => 'JOC LIBER';

  @override
  String get arenaFight => 'LUPTĂ';

  @override
  String get arenaNewBoss => 'BOSS NOU';

  @override
  String get arenaLeave => 'IEȘI DIN ARENĂ';

  @override
  String get arenaHint =>
      'Bossul revine imediat ce moare. Nimic de aici nu se salvează.';

  @override
  String get arenaColCast => 'FOLOSIRI';

  @override
  String get arenaColMiss => 'RATĂRI';

  @override
  String get arenaColAvg => 'MEDIE';

  @override
  String get arenaColBest => 'RECORD';

  @override
  String get arenaColTime => 'CEL MAI RAPID';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Boși $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILII';

  @override
  String get padSchemeClassic => 'PAD: CLASIC';

  @override
  String get padSouthpawOn => 'STÂNGACI: DA';

  @override
  String get padSouthpawOff => 'STÂNGACI: NU';

  @override
  String get sigilDescHop => 'Un salt rapid în direcția gestului';

  @override
  String get sigilDescSidestep => 'Un pas lateral lung peste câmp';

  @override
  String get sigilDescStrike =>
      'Atac înainte cu trei focuri grele, apoi înapoi';

  @override
  String get sigilDescRetreat => 'Retragere cu foc de acoperire înainte';

  @override
  String get sigilDescDash =>
      'Țâșnire diagonală prin foc, intangibil la mijloc';

  @override
  String get sigilDescRoll => 'Un tonou lateral, intangibil';

  @override
  String get sigilDescShadow =>
      'Fixare sub cel mai apropiat inamic, cu foc continuu';

  @override
  String get sigilDescEcho =>
      'O umbră îți repetă ultimele două secunde cu daune înjumătățite';

  @override
  String get sigilDescLoop => 'Looping pe deasupra: focurile trec pe dedesubt';

  @override
  String get sigilDescSlalom => 'O curbă în S peste câmp cu foc în evantai';

  @override
  String get sigilDescCorkscrew => 'Tirbușon înainte cu foc în jur, intangibil';

  @override
  String get sigilDescSnapshot => 'Un foc greu în direcția gestului';

  @override
  String get sigilDescBroadside => 'O salvă din ambele flancuri';

  @override
  String get sigilDescVolley => 'Cinci raze încărcate înainte';

  @override
  String get sigilDescCaltrop =>
      'Lasă o mină care înghite focuri și explodează';

  @override
  String get sigilDescFrenzy => 'Armele trag mai repede câteva secunde';

  @override
  String get sigilDescStasis =>
      'Inamicii și focurile lor încetinesc la jumătate';

  @override
  String get sigilDescHalo =>
      'Scutul se reîncarcă de patru ori mai repede și nimic nu trece';

  @override
  String get sigilDescRadial => 'Un inel de șaisprezece focuri';

  @override
  String get sigilDescStorm => 'Toate armele trag la maximum, gratuit';

  @override
  String get sigilDescPing =>
      'Însoțitorii concentrează focul în direcția gestului';

  @override
  String get sigilDescWingman => 'Cheamă un coechipier pe flancul desenat';

  @override
  String get sigilDescHunter =>
      'Cheamă un vânător care zboară înainte și alege ținte';

  @override
  String get sigilDescWarden =>
      'Cheamă un gardian care primește focurile în locul tău';

  @override
  String get sigilDescFormation => 'Însoțitorii comută între larg și pană';

  @override
  String get sigilDescWhirl =>
      'Însoțitorii se rotesc în jurul tău și absorb focuri';

  @override
  String get sigilDescSacrifice =>
      'Însoțitorii plonjează și explodează, returnând încărcare';

  @override
  String get grimoire => 'GRIMOAR';

  @override
  String get grimoireHint =>
      'Desenează cu stickul drept. LB pentru ARME, RB pentru ARIPĂ, ambele pentru MEGA EXPLOZIE.';

  @override
  String sigilCost(int cost) {
    return 'cost $cost';
  }

  @override
  String get sigilUntouchable => 'intangibil';

  @override
  String get lessonWatch => 'PRIVEȘTE';

  @override
  String get lessonTrace => 'DESENEAZĂ';

  @override
  String get lessonSlow => 'ÎNCET';

  @override
  String get lessonLive => 'VITEZĂ MAXIMĂ';

  @override
  String get lessonStreak => 'CINCI LA RÂND';

  @override
  String get lessonLearned => 'ÎNVĂȚAT';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Mișcă scurt stickul drept';

  @override
  String get hintLoop => 'Desenează un cerc: zbori peste focuri';

  @override
  String get hintStream => 'Apasă LT: două sau trei fascicule';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'NICIUNA';

  @override
  String kataNext(String sigil, String secs) {
    return 'următorul $sigil în $secs s';
  }

  @override
  String get arenaGauntlet => 'PROBA DE FOC';

  @override
  String get arenaOn => 'DA';

  @override
  String get arenaOff => 'NU';

  @override
  String gauntletRating(int rating, int best) {
    return 'Scor $rating · record $best';
  }

  @override
  String get duelWarning => 'ATENȚIE';

  @override
  String get duelHintPad1 => 'Stickul drept țintește și trage';

  @override
  String get duelHintPad2Rt =>
      'Ține RT, LB sau RB: stickul drept desenează sigilii';

  @override
  String get duelHintPad2Lt =>
      'Ține LT, LB sau RB: stickul drept desenează sigilii';

  @override
  String get duelHintClassic =>
      'Stickul stâng zboară · B, RB sau RT trag unde arată botul';

  @override
  String get duelHintKeys1 => 'Săgețile țintesc și trag · WASD zboară';

  @override
  String get duelHintKeys2 =>
      'Space trage unde arată botul · tastatura numerică desenează sigilii';

  @override
  String get arenaDuelBinding => 'POZIȚIE DE DUEL';

  @override
  String get duelBindingRt => 'RT + STICK';

  @override
  String get duelBindingLt => 'LT + STICK';

  @override
  String get arenaDuelFrame => 'ÎNAINTE PE PAD';

  @override
  String get duelFrameNose => 'BOTUL';

  @override
  String get duelFrameUp => 'SUS';

  @override
  String get arenaDuelAimFires => 'ȚINTIREA TRAGE';

  @override
  String get duelCutInFirst => 'PRIM-PLAN BOSS: PRIMA DATĂ';

  @override
  String get duelCutInAlways => 'PRIM-PLAN BOSS: MEREU';

  @override
  String get duelCutInNever => 'PRIM-PLAN BOSS: NICIODATĂ';

  @override
  String get arenaDuelDrill => 'EXERCIȚIU DE DUEL';

  @override
  String get duelDrillOff => 'NICIUNUL';

  @override
  String get duelDrillAim => 'ȚINTEȘTE ȘI TRAGE';

  @override
  String get duelDrillAimHow =>
      'Îndreaptă stickul drept spre boss și lovește-l';

  @override
  String get duelDrillHold => 'ȚINE BOTUL';

  @override
  String get duelDrillHoldHow =>
      'Ține un buton de poziție și zboară: botul rămâne fix';

  @override
  String get duelDrillDraw => 'DESENEAZĂ ÎNAINTE';

  @override
  String get duelDrillDrawHow => 'În poziție, desenează un sigiliu spre boss';

  @override
  String get duelDrillTurn => 'ÎNTOARCE-TE';

  @override
  String get duelDrillTurnHow =>
      'Bossul e sub tine: întoarce botul și lovește-l';

  @override
  String get duelDrillDone => 'GATA';

  @override
  String get swapHint => 'Cu două degete tragi cu al doilea set de arme';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: focuri mai puternice';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: carcasă reparată';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount scut, se reîncarcă mai repede';
  }

  @override
  String get pickupGenerator =>
      'Generator mai bun: mai multă energie pentru arme';

  @override
  String pickupCredits(String amount) {
    return '+$amount credite pentru ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Bonusurile de armă cresc nivelul: mai mult damage, foc mai rapid';

  @override
  String get tutPickupHealth =>
      'Reparațiile refac carena; la viață plină cresc HP maxim';

  @override
  String get tutPickupShield =>
      'Scutul preia loviturile înaintea carenei și se reîncarcă singur';

  @override
  String get tutPickupGenerator =>
      'Generatorul alimentează armele: mai multă energie, mai multe arme';

  @override
  String get tutPickupCredits =>
      'Cu credite cumperi arme și upgrade-uri în ComCenter între runde';

  @override
  String get tutBoss => 'BOSS! Viața lui e bara de sus. Mișcă-te și trage';

  @override
  String get tutLowHp =>
      'Carena e slabă! O reparii cu bonusuri sau în ComCenter';

  @override
  String get tutGenStarved =>
      'Armele cer mai multă energie decât dă generatorul: îmbunătățește-l';

  @override
  String get tutCanAfford =>
      'Îți permiți un upgrade: intră în ComCenter după runda asta';

  @override
  String get tutFly =>
      'Trage cu degetul ca să zbori. Armele trag cât ții degetul';

  @override
  String get introCollect => 'Prinde iconițele lăsate de inamici';

  @override
  String get introShop => 'Între runde, cheltuie creditele în ComCenter';

  @override
  String get objBoss =>
      'Obiectiv: supraviețuiește valurilor și învinge boss-ul';

  @override
  String get objSurvive => 'Obiectiv: supraviețuiește valurilor';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits credite · $kills doborâți';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Cea mai bună armă: $weapon';
  }

  @override
  String get deathBoss =>
      'Boss-ul lovește tare: un scut mai puternic îți dă timp';

  @override
  String get deathShield =>
      'Îmbunătățește scutul în ComCenter: preia loviturile înaintea carenei';

  @override
  String get deathGuns =>
      'Arme mai puternice curăță valurile înainte să te rănească';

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
      '[↑↓] Rând   [←→] Alege   [ENTER] Cumpără/Îmbunătățește/Schimbă   [DEL] Vinde   [ESC] Continuă';

  @override
  String get swapHintMouse =>
      'Ține apăsat butonul drept al mouse-ului sau Shift ca să tragi cu armele secundare';

  @override
  String get tutFlyMouse =>
      'Mișcă mouse-ul ca să zbori. Ține apăsat butonul stâng ca să tragi';

  @override
  String get grimoireHintKeys =>
      'Tastează formele pe tastatura numerică sau pe U I O / J K L / M , . Ține Shift pentru ARMS, Ctrl pentru WING, ambele pentru MEGA BLAST.';

  @override
  String get hintHopKeys => 'Apasă o tastă numerică: sari în acea direcție';

  @override
  String get hintLoopKeys =>
      'Tastează un cerc pe tastatura numerică: zbori peste gloanțe';

  @override
  String get hintStreamKeys => 'Apasă E: două sau trei fluxuri. Q dă înapoi';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'JOACĂ DIN NOU';

  @override
  String get hintWeapon => 'Armă';

  @override
  String get hintAction => 'Acțiune';

  @override
  String get hintConfirm => 'Confirmă';

  @override
  String get hintHold => 'ține apăsat';

  @override
  String get hintArea => 'Secțiune';

  @override
  String get hintScroll => 'Derulează';

  @override
  String missingCredits(String amount) {
    return 'Lipsesc $amount credite';
  }

  @override
  String get newBadge => 'NOU';

  @override
  String get skinOwned => 'Deținut';

  @override
  String get skinActive => 'Activ';

  @override
  String get modeEndless => 'INFINIT';

  @override
  String get changeSkin => 'SCHIMBĂ SKINUL';

  @override
  String get hintApplyResume => 'Folosește și continuă';

  @override
  String get hintBack => 'Înapoi';

  @override
  String get hintMode => 'Mod';

  @override
  String objSigilRow(String name, int count) {
    return 'Folosiți $name de $count ori la rând';
  }

  @override
  String get newSigil => 'SIGILIU NOU';

  @override
  String lessonStart(String name) {
    return 'LECȚIE: $name';
  }

  @override
  String get lessonAgain => 'REPETĂ LECȚIA';

  @override
  String get lessonNext => 'MAI DEPARTE';

  @override
  String sigilLocked(int mission) {
    return 'încă neînvățat: după misiunea $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · gratuit';
  }

  @override
  String practiceDone(String name) {
    return '$name: gata!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Zbori cu stickul stâng. Ține $trigger ca să tragi continuu';
  }

  @override
  String get guideHopJax => 'Hop! Un gest scurt, atât.';

  @override
  String get guideHopMira => 'Eschivă mai ieftină nu există.';

  @override
  String get guideCharge =>
      'Sigiliile costă încărcare. O reface surplusul generatorului.';

  @override
  String get guideSidestepJax => 'Sidestep, o linie de-a latul.';

  @override
  String get guideSidestepMira => 'Jumătate de ecran în jumătate de secundă.';

  @override
  String get guideDrawHop =>
      'Rândul tău. Mișcă scurt stickul drept, încotro vrei.';

  @override
  String get guideDrawHopKeys =>
      'Rândul tău. Apasă o tastă numerică, în orice direcție.';

  @override
  String get guideDrawAgain => 'Nu chiar. Urmează linia și mai încearcă.';

  @override
  String get guideRulesRow => 'Acum pe bune: de trei ori la rând.';

  @override
  String get guideRulesReset =>
      'Dacă greșești sau desenezi alt sigiliu între ele, o iei de la capăt.';

  @override
  String get guideRulesMission =>
      'Și misiunea următoare cere trei la rând. Fără ele, nu treci.';

  @override
  String get guideRulesFree =>
      'Astea sunt regulile. Până reușești, nu te costă încărcare.';

  @override
  String get guideRulesAgain =>
      'Aceleași reguli: aici și apoi în misiunea următoare.';

  @override
  String get guideGo => 'Dă-i drumul!';

  @override
  String guideHit(int count) {
    return '$count la număr!';
  }

  @override
  String get guideSlip => 'Ai greșit. Înapoi la zero.';

  @override
  String get guideOther => 'Alt sigiliu între ele. Înapoi la zero.';

  @override
  String get guideDoneJax => 'Trei la rând. Acum e al tău.';

  @override
  String get guideDoneMira =>
      'La fel și în misiunea următoare. Ne vedem acolo sus.';

  @override
  String get newCampaign => 'CAMPANIE NOUĂ';

  @override
  String get newCampaignConfirm => 'PIERZI TOT PROGRESUL. APASĂ DIN NOU';

  @override
  String objLayerRow(String name, int count) {
    return 'Folosiți orice sigiliu $name de $count ori la rând';
  }

  @override
  String objPing(int count) {
    return 'Chemați un însoțitor, apoi folosiți PING de $count ori la rând';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: băgați în treapta a treia de $count ori';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: lăsați $count focuri să treacă razant';
  }

  @override
  String objChain(int count) {
    return 'FLOW: înlănțuiți $count sigilii diferite';
  }

  @override
  String get objFlowS => 'Ajungeți la FLOW S';

  @override
  String get objMega => 'Trageți un MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Treceți peste $count focuri cu un singur LOOP';
  }

  @override
  String get newSkill => 'ABILITATE NOUĂ';

  @override
  String get campaignTeaches =>
      'Campania te învață acum sigiliile pe rând. Ce ai jucat deja se consideră învățat.';

  @override
  String get guideDrawShape =>
      'Rândul tău. Desenează forma asta cu stickul drept.';

  @override
  String get guideDrawShapeKeys =>
      'Rândul tău. Apasă-i punctele pe tastatura numerică, cap-coadă.';

  @override
  String guideDrawHeld(String button) {
    return 'Rândul tău. Ține $button și desenează.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Ține $button și desenezi în Arms.';
  }

  @override
  String get guideArmsMira =>
      'Aceeași formă, aceeași idee. Doar că acum atacă.';

  @override
  String guideWingJax(String button) {
    return 'Ține $button pentru stratul Wing.';
  }

  @override
  String get guideWingMira =>
      'Acolo sus ai cu cine zbura. Wing cheamă însoțitori.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Apasă $button în timp ce tragi.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E urcă o treaptă, Q coboară.';

  @override
  String get guideOverstreamMira =>
      'Două fluxuri, apoi trei. Le plătește generatorul.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Ține $button.';
  }

  @override
  String get guideFocusMira =>
      'Încetinești și îți vezi hitboxul. Focurile razante dau încărcare.';

  @override
  String get guideFlowJax => 'Flow. Niciodată același sigiliu de două ori.';

  @override
  String get guideFlowMira =>
      'Fiecare sigiliu nou ridică nota: mai multe puncte și încărcare.';

  @override
  String guideBreakMira(String button) {
    return 'Te-ai răzgândit? $button întrerupe sigiliul.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Ține $button și așteaptă.';
  }

  @override
  String get guideMegaMira =>
      'Scutul și generatorul intră într-o singură rază. Dă drumul și tragi.';

  @override
  String get guideThroughJax => 'Un truc: Loop drept peste un zid de focuri.';

  @override
  String get guideThroughMira =>
      'Fiecare foc de sub tine dă încărcare. Cinci întorc jumătate de Loop.';

  @override
  String get guideFirstSJax => 'Ultimul truc: cel mai ieftin drum spre S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Un gest. $arms și un gest. $wing și un gest. De trei ori tot așa.';
  }

  @override
  String get guideFinaleJax => 'Asta e tot. Grimoarul tău e complet.';

  @override
  String get guideFinaleMira =>
      'Arena și proba de foc sunt deschise. Arată ce poți.';

  @override
  String get guideDuelJax => 'Un boss! De data asta e duel.';

  @override
  String get guideDuelMira =>
      'Acum botul navei se rotește. Țintești cu stickul drept.';

  @override
  String get guideDuelMiraKeys =>
      'Acum botul navei se rotește. Țintești cu săgețile.';

  @override
  String guideDuelDraw(String button) {
    return 'Ca să desenezi un sigiliu, ține $button. Înainte e încotro țintești.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigiliile se tastează ca înainte. Înainte e încotro țintești.';

  @override
  String get guideRulesNext => 'Misiunea următoare îți cere același lucru.';

  @override
  String get guideRulesStar =>
      'În misiunea următoare e pentru o stea, nu e obligatoriu.';

  @override
  String guideGoLayer(String button) {
    return 'Hai! Oricare trei cu $button, la rând.';
  }

  @override
  String guideGoPing(String button) {
    return 'Cheamă un însoțitor. Apoi $button și un gest, de trei ori la rând.';
  }

  @override
  String get guideGoGear => 'Până la capăt, de trei ori. Între ele, dă drumul.';

  @override
  String get guideGoGearKeys =>
      'Până în treapta a treia, de trei ori. Între ele, coboară.';

  @override
  String get guideGoGraze =>
      'Ține apăsat și lasă trei focuri să treacă razant.';

  @override
  String get guideGoChain => 'Trei diferite, unul după altul!';

  @override
  String get guideGoMega => 'Unul ajunge. Dă-i drumul!';

  @override
  String get guideGoThrough => 'Vine zidul. Loop!';

  @override
  String get guideGoFirstS => 'Rândul tău, până la S!';

  @override
  String get guideAlone => 'N-are cine să te audă. Cheamă întâi un însoțitor.';

  @override
  String get guideBroken => 'Lanțul s-a rupt. Ia-o de la capăt.';

  @override
  String get guideDoneSystem => 'Asta e. Acum e al tău.';

  @override
  String get guideStrikeJax => 'Strike, din spate în față!';

  @override
  String get guideStrikeMira =>
      'Te arunci înainte, trei focuri grele, și înapoi.';

  @override
  String get guideRetreatJax => 'Retreat, din față în spate.';

  @override
  String get guideRetreatMira => 'Te retragi, dar armele nu tac.';

  @override
  String get guideDashJax => 'Dash, din colț în colț.';

  @override
  String get guideDashMira =>
      'Drept prin focul lor. La mijloc, nimic nu te atinge.';

  @override
  String get guideRollJax => 'Roll, un sfert de cerc.';

  @override
  String get guideRollMira => 'Un tonou. Focurile trec prin tine.';

  @override
  String get guideShadowJax => 'Shadow, semicerc pe deasupra.';

  @override
  String get guideShadowMira =>
      'Te fixează sub cel mai apropiat inamic și trage întruna.';

  @override
  String get guideEchoJax => 'Echo, semicerc pe dedesubt.';

  @override
  String get guideEchoMira =>
      'O umbră îți repetă ultimele două secunde. Foc dublu.';

  @override
  String get guideLoopJax => 'Loop! Un cerc întreg.';

  @override
  String get guideLoopMira => 'În sus și peste ei. Focurile trec pe sub tine.';

  @override
  String get guideSlalomJax => 'Slalom: desenează un Z.';

  @override
  String get guideSlalomMira => 'O curbă în S peste câmp, cu foc în evantai.';

  @override
  String get guideCorkscrewJax => 'Și Corkscrew, două cercuri întregi!';

  @override
  String get guideCorkscrewMira =>
      'Tirbușon înainte, foc peste tot, și nimic nu te atinge.';

  @override
  String get guideSnapshotMira => 'Un foc greu, exact încotro faci gestul.';

  @override
  String get guideBroadsideMira =>
      'Trag ambele flancuri. Numai bun pentru roiuri din lateral.';

  @override
  String get guideVolleyJax => 'Volley, din spate în față.';

  @override
  String get guideVolleyMira =>
      'Cinci raze încărcate înainte. Asta topește orice boss.';

  @override
  String get guideCaltropMira => 'O mină care înghite focuri, apoi explodează.';

  @override
  String get guideFrenzyJax => 'Frenzy, un sfert de cerc.';

  @override
  String get guideFrenzyMira =>
      'Trei secunde de foc mai rapid. Păstrează-l pentru un val nou.';

  @override
  String get guideStasisJax => 'Stasis! Semicerc pe deasupra.';

  @override
  String get guideStasisMira =>
      'Totul încetinește la jumătate. Respiră, țintește, eschivează.';

  @override
  String get guideHaloJax => 'Halo, semicerc pe dedesubt.';

  @override
  String get guideHaloMira =>
      'Nimic nu trece, iar scutul se reîncarcă de patru ori mai repede.';

  @override
  String get guideRadialJax => 'Radial: un cerc întreg.';

  @override
  String get guideRadialMira =>
      'Șaisprezece focuri în inel. Te-au încercuit? Nu pentru mult timp.';

  @override
  String get guideStormJax => 'Și acum cel mare. Storm, două cercuri întregi!';

  @override
  String get guideStormMira => 'Toate armele la maximum, gratuit. Ia uite!';

  @override
  String get guideWingmanJax => 'Wingman! O linie de-a latul.';

  @override
  String get guideWingmanMira =>
      'Un coechipier vine pe partea spre care ai desenat.';

  @override
  String get guideHunterMira => 'Zboară înainte și doboară ținte pentru tine.';

  @override
  String get guideWardenMira =>
      'Garda ta de corp. Înghite focurile menite ție.';

  @override
  String get guidePingJax => 'Ping, doar un gest scurt.';

  @override
  String get guidePingMira => 'Toți însoțitorii concentrează focul unde arăți.';

  @override
  String get guideFormationMira =>
      'Larg ca să acoperi câmpul, pană ca să străpungi.';

  @override
  String get guideWhirlJax => 'Whirl, un cerc întreg.';

  @override
  String get guideWhirlMira =>
      'Însoțitorii se rotesc în jurul tău și înghit focurile.';

  @override
  String get guideSacrificeJax => 'Și Sacrifice, semicerc pe dedesubt.';

  @override
  String get guideSacrificeMira =>
      'Plonjează și explodează, iar tu îți recapeți încărcarea.';

  @override
  String get bossFight => 'LUPTĂ CU BOȘII';

  @override
  String get bossFightWon => 'TOȚI BOȘII ÎNVINȘI';

  @override
  String get bossFightBuild => 'În jocul complet construiești astfel de nave.';

  @override
  String get demoEndTitle => 'SFÂRȘITUL DEMO-ULUI';

  @override
  String get demoFullGame =>
      'Jocul complet are toate cele 20 de misiuni, toate skinurile, arena și modul co-op. Progresul tău se păstrează.';

  @override
  String get demoGetFull => 'OBȚINE JOCUL COMPLET';

  @override
  String get demoLocked => 'JOCUL COMPLET';
}

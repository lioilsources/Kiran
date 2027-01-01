// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'AVBRYT';

  @override
  String get connect => 'KOBLE TIL';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Kunne ikke koble til $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Verten var synlig, men forbindelsen kom ikke opp.\n\nSpill i nærheten krever node-til-node-Wi-Fi, som iOS slår av mens Delt Internett er på — slå av delingen på begge enhetene og prøv igjen, eller koble begge enhetene til samme Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Oppdraget mislyktes — utstyr og kreditter beholdes. Prøv igjen fra Kommandosentralen.';

  @override
  String get gameOverEndless =>
      'Bygger opp igjen i Sektor 1 — utstyr og kreditter beholdes';

  @override
  String get waitingForHost => 'Venter på vert...';

  @override
  String get waitingForHostHint => 'Spillet starter når verten er klar';

  @override
  String get vesselLost => 'SKIPET TAPT';

  @override
  String scoreValue(String score) {
    return 'Poeng: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Kreditter: $credits';
  }

  @override
  String get creditsPrefix => 'Kreditter: ';

  @override
  String get leaderboard => 'TOPPLISTE';

  @override
  String get achievements => 'PRESTASJONER';

  @override
  String get redeploy => 'TILBAKE I KAMP';

  @override
  String get resume => 'FORTSETT';

  @override
  String get pause => 'PAUSE';

  @override
  String get paused => 'PAUSET';

  @override
  String get skins => 'SKINS';

  @override
  String get skin => 'SKIN';

  @override
  String get soundOn => 'LYD: PÅ';

  @override
  String get soundOff => 'LYD: AV';

  @override
  String get musicOn => 'MUSIKK: PÅ';

  @override
  String get musicOff => 'MUSIKK: AV';

  @override
  String get statsOn => 'STATISTIKK: PÅ';

  @override
  String get statsOff => 'STATISTIKK: AV';

  @override
  String get mainMenu => 'HOVEDMENY';

  @override
  String get quitToDesktop => 'AVSLUTT TIL SKRIVEBORDET';

  @override
  String get selectSkin => 'VELG SKIN';

  @override
  String get difficulty => 'VANSKELIGHETSGRAD';

  @override
  String get language => 'SPRÅK';

  @override
  String get languageAuto => 'AUTOMATISK';

  @override
  String get difficultyEasy => 'LETT';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'VANSKELIG';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'KAMPANJE';

  @override
  String get quit => 'AVSLUTT';

  @override
  String get restorePurchases => 'GJENOPPRETT KJØP';

  @override
  String get locked => 'LÅST';

  @override
  String get mainMenuTooltip => 'Hovedmeny';

  @override
  String nodeLevel(int level) {
    return 'NIVÅ $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NIVÅ $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint => 'Låst. Klar forrige node først.';

  @override
  String get flyAgain => 'FLY IGJEN';

  @override
  String get launch => 'AVGANG';

  @override
  String zoneLabel(int zone) {
    return 'SONE $zone';
  }

  @override
  String get objectiveStar => 'STJERNE';

  @override
  String get continueButton => 'FORTSETT';

  @override
  String get replayNode => 'SPILL NODEN IGJEN';

  @override
  String get retry => 'PRØV IGJEN';

  @override
  String get nodeCleared => 'NODE KLART';

  @override
  String get nodeFailed => 'NODE MISLYKTES';

  @override
  String get weaponTierUnlocked => 'VÅPENNIVÅ LÅST OPP';

  @override
  String get onSaleInComCenter => 'Til salgs i Kommandosentralen.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: en gave, den venter i hangaren.';
  }

  @override
  String get requiredTasksHint =>
      'De påkrevde oppgavene avgjør noden. Fly den igjen — det du har tjent, beholder du.';

  @override
  String get objClear => 'Rydd sektoren';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skyt ned $count fiender',
      one: 'Skyt ned 1 fiende',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Ikke ta skade på skroget';

  @override
  String objHull(int percent) {
    return 'Avslutt med over $percent% skrog';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Drep $count med $weapon',
      one: 'Drep 1 med $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Drep $count med sidekanonene',
      one: 'Drep 1 med sidekanonene',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Fly ut med $weapon foran';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Fly ut med $weapon på et sidefeste';
  }

  @override
  String get objBuySideGun => 'Kjøp en sidekanon i Kommandosentralen';

  @override
  String objUpgradeGenerator(int level) {
    return 'Oppgrader generatoren til nivå $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Oppgrader frontkanonen til nivå $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Oppgrader en sidekanon til nivå $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plukk opp $count bonuser',
      one: 'Plukk opp 1 bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utslett $count hele formasjoner',
      one: 'Utslett 1 hel formasjon',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Ikke kollider med noen asteroider';

  @override
  String objUnderTime(int seconds) {
    return 'Fullfør innen $seconds s';
  }

  @override
  String get objStripBoss => 'Ødelegg alle bossens deler før kjernen';

  @override
  String get joinCoopTitle => 'Bli med i co-op';

  @override
  String get cannotSearchNetwork => 'Kan ikke søke i dette nettverket';

  @override
  String get joinHintNearby =>
      'Samme Wi-Fi fungerer på alle enheter. iPhone, iPad og Mac finner også hverandre i nærheten uten — med Delt Internett av på begge.';

  @override
  String get joinHintWifi =>
      'Begge spillerne må være på samme Wi-Fi — Delt Internett fungerer også.';

  @override
  String noHostsYet(String hint) {
    return 'Ingen verter ennå. $hint';
  }

  @override
  String get lookingForHosts =>
      'Leter etter verter på dette Wi-Fi-nettet og i nærheten…';

  @override
  String get hostNearby => 'I nærheten · Bluetooth / node-til-node-Wi-Fi';

  @override
  String hostSameWifi(String address) {
    return '$address · samme Wi-Fi';
  }

  @override
  String get enterIpManually => 'Skriv inn IP manuelt';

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
    return '$name — SKJERMET';
  }

  @override
  String get bossPartTurret => 'Tårn';

  @override
  String get bossPartShieldPod => 'Skjoldmodul';

  @override
  String get bossPartThruster => 'Motor';

  @override
  String get bossPartCannon => 'Kanon';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sektor $level — Ukjent rom';
  }

  @override
  String get player2Joined => 'Spiller 2 er med!';

  @override
  String get player2Disconnected => 'Spiller 2 koblet fra';

  @override
  String get hostDisconnected => 'Verten koblet fra';

  @override
  String maxLevelSold(String amount) {
    return 'Maks nivå! Solgt for \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Våpennivå $tier låst opp';
  }

  @override
  String get cheatsEnabled => 'Juksekoder på';

  @override
  String get cheatsDisabled => 'Juksekoder av';

  @override
  String get cheatsMaxed => 'JUKS: kreditter maksimert, alle våpen låst opp';

  @override
  String get cheats => 'JUKS';

  @override
  String get maxCredits => 'MAKS KREDITTER';

  @override
  String get sectionStats => 'STATISTIKK';

  @override
  String get sectionLoadout => 'UTSTYR';

  @override
  String levelShort(int level) {
    return 'Nv.$level';
  }

  @override
  String get max => 'MAKS';

  @override
  String get upgradeShort => 'OPPG';

  @override
  String get sell => 'SELG';

  @override
  String get buy => 'KJØP';

  @override
  String get commandCenter => 'KOMMANDOSENTRAL';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'POENG';

  @override
  String get nextWeapon => 'NESTE VÅPEN';

  @override
  String pointsValue(String points) {
    return '$points p';
  }

  @override
  String get slotFront => 'Front';

  @override
  String get slotLeft => 'Venstre';

  @override
  String get slotRight => 'Høyre';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Skjold';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'SEND UT OPPDRAG';

  @override
  String get startMission => 'START OPPDRAG';

  @override
  String get continueMission => 'FORTSETT OPPDRAG';

  @override
  String get padControlsHint =>
      '[↑↓] Rad   [←→] Velg   [A] Kjøp/Oppgrader/Bytt   [X/Y] Selg   [OPTIONS] Fortsett oppdrag';

  @override
  String get host => 'VERT';

  @override
  String hostingAs(String name) {
    return 'VERT som $name';
  }

  @override
  String get join => 'BLI MED';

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
  String get overload => 'OVERBELASTNING';

  @override
  String weaponOff(String weapon) {
    return '$weapon AV — for svak generator';
  }

  @override
  String unlocksAt(String points) {
    return 'Låses opp ved $points p';
  }

  @override
  String joinConnecting(String target) {
    return 'Kobler til $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Verten svarte ikke: $reason.\n\nBegge spillerne må være på samme Wi-Fi (Delt Internett fungerer også), og verten må ha trykket VERT. Sjekk adressen og prøv igjen.';
  }

  @override
  String get lanJoinNoAnswer => 'intet svar';

  @override
  String objBossUnder(int seconds) {
    return 'Ødelegg bossens kjerne innen $seconds s etter at den dukker opp';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'HVELV';

  @override
  String get rackSide => 'Side';

  @override
  String get rackHull => 'Skrog';

  @override
  String get rarityCommon => 'VANLIG';

  @override
  String get rarityRare => 'SJELDEN';

  @override
  String get rarityMythic => 'MYTISK';

  @override
  String get curse => 'FORBANNELSE';

  @override
  String get modFit => 'MONTER';

  @override
  String get modUnfit => 'DEMONTER';

  @override
  String get modForge => 'SMIE';

  @override
  String get forgeHint => 'Velg 3 av samme sjeldenhet for å smi 1 av neste';

  @override
  String get vaultEmpty =>
      'Ingen modder ennå. Klar en node med alle stjerner, slå en boss raskt eller skyt ned en boss i endeløs modus.';

  @override
  String modNeeds(String families) {
    return 'Virker med $families';
  }

  @override
  String get modRackFull => 'Stativet er fullt';

  @override
  String get modAlreadyFitted => 'Allerede montert';

  @override
  String get modWrongRack => 'Passer ikke i dette stativet';

  @override
  String modsSpilled(int n) {
    return '$n modder tilbake i hvelvet';
  }

  @override
  String get hullLocked => 'Låst';

  @override
  String hullUnlockBoss(int n) {
    return 'Slå kampanjeboss $n';
  }

  @override
  String get hullUnlockFinish => 'Fullfør kampanjen eller nå sektor 30';

  @override
  String get statAgility => 'SMI';

  @override
  String get statHitbox => 'TREFF';

  @override
  String get perkNone => 'Standardskip';

  @override
  String get perkAfterimage => 'Stå stille: skudd ×1,5';

  @override
  String get perkBulwark => 'Skade forbi skjoldet halveres';

  @override
  String get perkOverclock => 'Skyter opptil 130 % av kapasiteten, saktere';

  @override
  String get perkBattery => 'En gratis kampdrone flyr med';

  @override
  String get rewardTitle => 'BELØNNING';

  @override
  String newHull(String name) {
    return 'Nytt skrog: $name';
  }

  @override
  String get socketEmpty => 'tom';

  @override
  String fxStreams(int n) {
    return '$n parallelle stråler';
  }

  @override
  String fxFan(int n) {
    return 'Vifte av $n skudd';
  }

  @override
  String fxSalvo(int n) {
    return 'Salve på $n skudd';
  }

  @override
  String fxFireRate(String x) {
    return 'Skuddtakt ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Skade ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Prosjektilfart ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Prosjektilstørrelse ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Energibruk ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Målsøkende +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Går gjennom $n mål';
  }

  @override
  String get fxPierceAll => 'Går gjennom alt';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % sjanse for ×$x skade';
  }

  @override
  String fxBossCrit(String x) {
    return '×$x kritiske mot bosser';
  }

  @override
  String fxFork(int n) {
    return 'Drap sprer $n skudd';
  }

  @override
  String get fxChain => 'Spredte skudd sprer seg igjen';

  @override
  String get fxSplit => 'Deler seg i to ved treff';

  @override
  String get fxFrost => 'Treff bremser fiender';

  @override
  String get fxCrossfire => 'Sidekanonene sikter innover';

  @override
  String get fxRearguard => 'Sidekanonene skyter også bakover';

  @override
  String get fxOrbit => 'Skuddene slynger seg';

  @override
  String fxBounce(int n) {
    return 'Spretter av veggene $n×';
  }

  @override
  String get fxBounceTop => '…og av toppen';

  @override
  String get fxOverdrive => 'Skyter på energigjeld';

  @override
  String get fxReactor => 'Våpen over kapasitet skyter likevel, sakte';

  @override
  String fxGenPower(String x) {
    return 'Generatorlading ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Generatorkapasitet ×$x';
  }

  @override
  String get fxSurge => 'Full generator: skudd ×2';

  @override
  String fxSiphon(int pct) {
    return 'Drap fyller på $pct % energi';
  }

  @override
  String fxHp(String x) {
    return 'Skrog ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Skjold ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Skjoldgjenoppbygging ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Drap helbreder $n HP';
  }

  @override
  String get fxMagnet => 'Trekker til seg bonuser';

  @override
  String get fxMagnetAll => 'Trekker til seg alle bonuser';

  @override
  String fxReflect(int pct) {
    return '$pct % av skuddene spretter tilbake fra skjoldet';
  }

  @override
  String get fxReflectGuided => 'Reflekterte skudd søker mål';

  @override
  String fxGhost(String sec) {
    return 'Urørlig i $sec s etter et skrogtreff';
  }

  @override
  String get fxNova => 'Skjoldet brister: hele skjermen får en eksplosjon';

  @override
  String fxAgility(String x) {
    return 'Smidighet ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Treffsone ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Kreditter ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Poeng ×$x';
  }

  @override
  String get fxSatellite => 'En kampdrone flyr med';

  @override
  String get fxTimewarp => 'Et skrogtreff bremser tiden';

  @override
  String get fxGambler => 'Hvert skudd er et tilfeldig våpen';

  @override
  String get vaultAll => 'ALLE';

  @override
  String get sigilMissUnknown => 'ukjent form';

  @override
  String get sigilMissTooSlow => 'for sakte';

  @override
  String get sigilMissSkippedDot => 'hoppet over et punkt';

  @override
  String get sigilMissLeftRimEarly => 'sluppet for tidlig';

  @override
  String get sigilMissWrongDirection => 'tegnet baklengs';

  @override
  String get sigilMissWrongLayer => 'feil skulderknapp';

  @override
  String get sigilDry => 'ikke nok ladning';

  @override
  String get sigilBusy => 'forrige kjører fortsatt';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'BOSSDELER';

  @override
  String get arenaBareCore => 'naken kjerne';

  @override
  String get arenaCompanions => 'LEDSAGERE';

  @override
  String get arenaCharge => 'LADNING';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'VERDENSFART';

  @override
  String get arenaDrill => 'ØVELSE';

  @override
  String get arenaFreePlay => 'FRI SPILL';

  @override
  String get arenaFight => 'KJEMP';

  @override
  String get arenaNewBoss => 'NY BOSS';

  @override
  String get arenaLeave => 'FORLAT ARENA';

  @override
  String get arenaHint =>
      'Bossen kommer tilbake i det den dør. Ingenting lagres her.';

  @override
  String get arenaColCast => 'KAST';

  @override
  String get arenaColMiss => 'BOM';

  @override
  String get arenaColAvg => 'SNITT';

  @override
  String get arenaColBest => 'BESTE';

  @override
  String get arenaColTime => 'RASKEST';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bosser $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILER';

  @override
  String get padSchemeClassic => 'PAD: KLASSISK';

  @override
  String get padSouthpawOn => 'VENSTREHENDT: PÅ';

  @override
  String get padSouthpawOff => 'VENSTREHENDT: AV';

  @override
  String get sigilDescHop => 'Et raskt hopp dit du sveiper';

  @override
  String get sigilDescSidestep => 'Et langt sidesteg over feltet';

  @override
  String get sigilDescStrike =>
      'Utfall fremover med tre tunge skudd, så tilbake';

  @override
  String get sigilDescRetreat =>
      'Trekk deg tilbake mens dekningsild går fremover';

  @override
  String get sigilDescDash => 'Et diagonalt rush gjennom ild, urørlig midtveis';

  @override
  String get sigilDescRoll => 'En tønnerull til siden, urørlig';

  @override
  String get sigilDescShadow =>
      'Lås deg under nærmeste fiende og fortsett å skyte';

  @override
  String get sigilDescEcho =>
      'En skygge gjentar dine siste to sekunder med halv skade';

  @override
  String get sigilDescLoop => 'Loop over toppen: skudd passerer under deg';

  @override
  String get sigilDescSlalom => 'En S-kurve over feltet med vifteild';

  @override
  String get sigilDescCorkscrew =>
      'Korketrekker fremover med ild rundt, urørlig';

  @override
  String get sigilDescSnapshot => 'Ett tungt skudd dit du sveiper';

  @override
  String get sigilDescBroadside => 'En salve fra begge flanker';

  @override
  String get sigilDescVolley => 'Fem ladde stråler fremover';

  @override
  String get sigilDescCaltrop =>
      'Slipp en mine som sluker skudd og eksploderer';

  @override
  String get sigilDescFrenzy => 'Våpnene skyter raskere i noen sekunder';

  @override
  String get sigilDescStasis => 'Fiender og skuddene deres går i halv fart';

  @override
  String get sigilDescHalo =>
      'Skjoldet lades fire ganger raskere og ingenting slipper gjennom';

  @override
  String get sigilDescRadial => 'En ring av seksten skudd';

  @override
  String get sigilDescStorm => 'Alle våpen skyter for fullt, gratis';

  @override
  String get sigilDescPing => 'Ledsagerne samler ilden dit du sveiper';

  @override
  String get sigilDescWingman => 'Kall en vingmann til flanken du tegnet mot';

  @override
  String get sigilDescHunter => 'Kall en jeger som flyr foran og velger mål';

  @override
  String get sigilDescWarden => 'Kall en vokter som tar skuddene ment for deg';

  @override
  String get sigilDescFormation => 'Ledsagerne bytter mellom bred og kile';

  @override
  String get sigilDescWhirl => 'Ledsagerne sirkler rundt deg og sluker skudd';

  @override
  String get sigilDescSacrifice =>
      'Ledsagerne stuper og eksploderer, gir ladning tilbake';

  @override
  String get grimoire => 'GRIMOIRE';

  @override
  String get grimoireHint =>
      'Tegn med høyre stikke. Hold LB for ARMS, RB for WING, begge for MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'pris $cost';
  }

  @override
  String get sigilUntouchable => 'urørlig';

  @override
  String get lessonWatch => 'SE';

  @override
  String get lessonTrace => 'TEGN ETTER';

  @override
  String get lessonSlow => 'SAKTE';

  @override
  String get lessonLive => 'FULL FART';

  @override
  String get lessonStreak => 'FEM PÅ RAD';

  @override
  String get lessonLearned => 'LÆRT';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Sveip høyre stikke';

  @override
  String get hintLoop => 'Tegn en sirkel: du flyr over skuddene';

  @override
  String get hintStream => 'Klem LT: to eller tre stråler';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'INGEN';

  @override
  String kataNext(String sigil, String secs) {
    return 'neste $sigil om $secs s';
  }

  @override
  String get arenaGauntlet => 'GAUNTLET';

  @override
  String get arenaOn => 'PÅ';

  @override
  String get arenaOff => 'AV';

  @override
  String gauntletRating(int rating, int best) {
    return 'Vurdering $rating · beste $best';
  }

  @override
  String get duelWarning => 'ADVARSEL';

  @override
  String get duelHintPad1 => 'Høyre stikke sikter og skyter';

  @override
  String get duelHintPad2Rt =>
      'Hold RT, LB eller RB: høyre stikke tegner sigiler';

  @override
  String get duelHintPad2Lt =>
      'Hold LT, LB eller RB: høyre stikke tegner sigiler';

  @override
  String get duelHintClassic =>
      'Venstre stikke flyr · B, RB eller RT skyter dit nesen peker';

  @override
  String get duelHintKeys1 => 'Piltaster sikter og skyter · WASD flyr';

  @override
  String get duelHintKeys2 =>
      'Mellomrom skyter dit nesen peker · talltastaturet tegner sigiler';

  @override
  String get arenaDuelBinding => 'DUELLSTILLING';

  @override
  String get duelBindingRt => 'RT + STIKKE';

  @override
  String get duelBindingLt => 'LT + STIKKE';

  @override
  String get arenaDuelFrame => 'PAD FREMOVER';

  @override
  String get duelFrameNose => 'NESEN';

  @override
  String get duelFrameUp => 'OPP';

  @override
  String get arenaDuelAimFires => 'SIKTING SKYTER';

  @override
  String get duelCutInFirst => 'BOSS NÆRBILDE: FØRSTE GANG';

  @override
  String get duelCutInAlways => 'BOSS NÆRBILDE: ALLTID';

  @override
  String get duelCutInNever => 'BOSS NÆRBILDE: ALDRI';

  @override
  String get arenaDuelDrill => 'DUELLØVELSE';

  @override
  String get duelDrillOff => 'INGEN';

  @override
  String get duelDrillAim => 'SIKT OG SKYT';

  @override
  String get duelDrillAimHow => 'Pek høyre stikke mot bossen og treff den';

  @override
  String get duelDrillHold => 'HOLD NESEN';

  @override
  String get duelDrillHoldHow =>
      'Hold en stillingsknapp og fly: nesen står stille';

  @override
  String get duelDrillDraw => 'TEGN FREMOVER';

  @override
  String get duelDrillDrawHow => 'I stillingen, tegn en sigil mot bossen';

  @override
  String get duelDrillTurn => 'SNU';

  @override
  String get duelDrillTurnHow => 'Bossen er under deg: snu nesen og treff den';

  @override
  String get duelDrillDone => 'FERDIG';

  @override
  String get swapHint => 'Med to fingre skyter du med det andre våpensettet';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: kraftigere skudd';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: skroget er reparert';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount skjold, lades raskere';
  }

  @override
  String get pickupGenerator => 'Bedre generator: mer kraft til våpnene';

  @override
  String pickupCredits(String amount) {
    return '+$amount kreditter til ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Våpenoppgraderinger øker nivået: mer skade, raskere skudd';

  @override
  String get tutPickupHealth =>
      'Reparasjoner fikser skroget; ved full helse øker de maks HP';

  @override
  String get tutPickupShield =>
      'Skjoldet tar treff før skroget og lader seg opp selv';

  @override
  String get tutPickupGenerator =>
      'Generatoren driver våpnene: mer kraft holder flere våpen i gang';

  @override
  String get tutPickupCredits =>
      'Kreditter kjøper våpen og oppgraderinger i ComCenter mellom rundene';

  @override
  String get tutBoss =>
      'BOSS! Helsen er linjen øverst. Hold deg i bevegelse og skyt';

  @override
  String get tutLowHp =>
      'Skroget er svakt! Reparasjoner eller ComCenter fikser det';

  @override
  String get tutGenStarved =>
      'Våpnene vil ha mer kraft enn generatoren gir: oppgrader den';

  @override
  String get tutCanAfford =>
      'Du har råd til en oppgradering: sjekk ComCenter etter runden';

  @override
  String get tutFly => 'Dra for å fly. Våpnene skyter mens fingeren er nede';

  @override
  String get introCollect => 'Fang ikonene fiendene slipper';

  @override
  String get introShop => 'Mellom rundene bruker du kreditter i ComCenter';

  @override
  String get objBoss => 'Mål: overlev bølgene og slå bossen';

  @override
  String get objSurvive => 'Mål: overlev bølgene';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits kreditter · $kills nedskutt';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Beste våpen: $weapon';
  }

  @override
  String get deathBoss =>
      'Bossens skudd treffer hardt: et sterkere skjold gir deg tid';

  @override
  String get deathShield =>
      'Oppgrader skjoldet i ComCenter: det tar treff før skroget';

  @override
  String get deathGuns =>
      'Sterkere våpen rydder bølgene før de rekker å skade deg';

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
      '[↑↓] Rad   [←→] Velg   [ENTER] Kjøp/Oppgrader/Bytt   [DEL] Selg   [ESC] Fortsett';

  @override
  String get swapHintMouse =>
      'Hold høyre museknapp eller Shift for å skyte med de andre våpnene dine';

  @override
  String get tutFlyMouse =>
      'Beveg musen for å fly. Hold venstre knapp for å skyte';

  @override
  String get grimoireHintKeys =>
      'Skriv formene på talltastaturet eller på U I O / J K L / M , . Hold Shift for ARMS, Ctrl for WING, begge for MEGA BLAST.';

  @override
  String get hintHopKeys => 'Trykk én talltast: du hopper den veien';

  @override
  String get hintLoopKeys =>
      'Skriv en sirkel på talltastaturet: du flyr over skuddene';

  @override
  String get hintStreamKeys => 'Trykk E: to eller tre stråler. Q går tilbake';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'SPILL IGJEN';

  @override
  String get hintWeapon => 'Våpen';

  @override
  String get hintAction => 'Handling';

  @override
  String get hintConfirm => 'Bekreft';

  @override
  String get hintHold => 'hold inne';

  @override
  String get hintArea => 'Seksjon';

  @override
  String get hintScroll => 'Rull';

  @override
  String missingCredits(String amount) {
    return 'Mangler $amount kreditter';
  }

  @override
  String get newBadge => 'NY';

  @override
  String get skinOwned => 'Eid';

  @override
  String get skinActive => 'Aktiv';

  @override
  String get modeEndless => 'ENDELØS';

  @override
  String get changeSkin => 'BYTT SKIN';

  @override
  String get hintApplyResume => 'Bruk og fly videre';

  @override
  String get hintBack => 'Tilbake';

  @override
  String get hintMode => 'Modus';

  @override
  String objSigilRow(String name, int count) {
    return 'Bruk $name $count ganger på rad';
  }

  @override
  String get newSigil => 'NYTT SIGIL';

  @override
  String lessonStart(String name) {
    return 'TRENING: $name';
  }

  @override
  String get lessonAgain => 'LEKSJONEN IGJEN';

  @override
  String get lessonNext => 'VIDERE';

  @override
  String sigilLocked(int mission) {
    return 'ikke lært ennå: etter oppdrag $mission';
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
    return 'Venstre stikke flyr. Hold $trigger for å skyte uten stans';
  }

  @override
  String get guideHopJax => 'Hop! Et lite sveip, ikke noe mer.';

  @override
  String get guideHopMira => 'Billigere kan du ikke komme unna.';

  @override
  String get guideCharge =>
      'Sigiler koster ladning. Overskudd fra generatoren fyller den opp.';

  @override
  String get guideSidestepJax => 'Sidestep, en strek på tvers.';

  @override
  String get guideSidestepMira => 'Halve skjermen på et halvt sekund.';

  @override
  String get guideDrawHop => 'Din tur. Sveip høyre stikke, akkurat dit du vil.';

  @override
  String get guideDrawHopKeys =>
      'Din tur. Trykk én talltast, retningen velger du selv.';

  @override
  String get guideDrawAgain => 'Ikke helt. Følg streken og prøv igjen.';

  @override
  String get guideRulesRow => 'Nå på ordentlig: tre på rad.';

  @override
  String get guideRulesReset =>
      'Et feilskjær eller et annet sigil imellom, og du starter på nytt.';

  @override
  String get guideRulesMission =>
      'Neste oppdrag krever også tre på rad. Ellers kommer du ikke videre.';

  @override
  String get guideRulesFree =>
      'Sånn er reglene. Til du får det til, koster det ingen ladning.';

  @override
  String get guideRulesAgain => 'Samme regler: her, og igjen i neste oppdrag.';

  @override
  String get guideGo => 'Kjør!';

  @override
  String guideHit(int count) {
    return 'Det er nummer $count!';
  }

  @override
  String get guideSlip => 'Det glapp. Tilbake til null.';

  @override
  String get guideOther => 'Et annet sigil imellom. Tilbake til null.';

  @override
  String get guideDoneJax => 'Tre på rad. Nå er det ditt.';

  @override
  String get guideDoneMira => 'Det samme i neste oppdrag. Vi ses der ute.';

  @override
  String get newCampaign => 'NY KAMPANJE';

  @override
  String get newCampaignConfirm => 'ALL FREMGANG GÅR TAPT. TRYKK IGJEN';

  @override
  String objLayerRow(String name, int count) {
    return 'Bruk et valgfritt $name-sigil $count ganger på rad';
  }

  @override
  String objPing(int count) {
    return 'Kall inn en ledsager, og bruk så PING $count ganger på rad';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: gir opp til tredje gir $count ganger';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: la $count skudd streife deg';
  }

  @override
  String objChain(int count) {
    return 'FLOW: lenk sammen $count ulike sigiler';
  }

  @override
  String get objFlowS => 'Nå FLOW S';

  @override
  String get objMega => 'Fyr av en MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Fly over $count skudd i én LOOP';
  }

  @override
  String get newSkill => 'NY FERDIGHET';

  @override
  String get campaignTeaches =>
      'Kampanjen lærer deg nå sigiler ett for ett. Det du har fløyet, teller som lært.';

  @override
  String get guideDrawShape => 'Din tur. Tegn denne formen med høyre stikke.';

  @override
  String get guideDrawShapeKeys =>
      'Din tur. Trykk punktene på talltastaturet, fra ende til ende.';

  @override
  String guideDrawHeld(String button) {
    return 'Din tur. Hold $button og tegn det.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Hold $button, så tegner du Arms.';
  }

  @override
  String get guideArmsMira => 'Samme form, samme idé. Men nå angriper den.';

  @override
  String guideWingJax(String button) {
    return 'Hold $button for Wing-laget.';
  }

  @override
  String get guideWingMira =>
      'Du er ikke alene der ute. Wing kaller inn ledsagere.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Klem inn $button mens du skyter.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E girer opp, Q girer ned.';

  @override
  String get guideOverstreamMira =>
      'To stråler, så tre. Generatoren din betaler for dem.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Hold $button.';
  }

  @override
  String get guideFocusMira =>
      'Du bremser ned og ser hitboksen din. Nestentreff gir ladning.';

  @override
  String get guideFlowJax => 'Flow. Aldri samme sigil to ganger.';

  @override
  String get guideFlowMira =>
      'Hvert nytt sigil hever karakteren: mer poeng, mer ladning.';

  @override
  String guideBreakMira(String button) {
    return 'Ombestemt deg? $button avbryter et sigil.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Hold $button og vent.';
  }

  @override
  String get guideMegaMira =>
      'Skjold og generator går inn i én stråle. Slipp for å skyte.';

  @override
  String get guideThroughJax => 'Et triks: Loop rett over en vegg av skudd.';

  @override
  String get guideThroughMira =>
      'Hvert skudd under deg gir ladning. Fem betaler tilbake en halv Loop.';

  @override
  String get guideFirstSJax => 'Siste triks: den billigste veien til S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Sveip. $arms og sveip. $wing og sveip. Tre runder.';
  }

  @override
  String get guideFinaleJax => 'Det var alt. Grimoiren din er komplett.';

  @override
  String get guideFinaleMira => 'Arenaen og gauntlet er åpne. Vis hva du kan.';

  @override
  String get guideDuelJax => 'En boss! Dette er en duell.';

  @override
  String get guideDuelMira =>
      'Nesen på skipet svinger nå. Du sikter med høyre stikke.';

  @override
  String get guideDuelMiraKeys =>
      'Nesen på skipet svinger nå. Du sikter med piltastene.';

  @override
  String guideDuelDraw(String button) {
    return 'Hold $button for å tegne et sigil. Fremover er dit du sikter.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigiler taster du som før. Fremover er dit du sikter.';

  @override
  String get guideRulesNext => 'Neste oppdrag krever det samme av deg.';

  @override
  String get guideRulesStar =>
      'I neste oppdrag gir det en stjerne. Det er ikke et krav.';

  @override
  String guideGoLayer(String button) {
    return 'Kjør! Tre valgfrie med $button, på rad.';
  }

  @override
  String guideGoPing(String button) {
    return 'Kall inn en. Så $button og et sveip, tre på rad.';
  }

  @override
  String get guideGoGear => 'Helt i bunn, tre ganger. Slipp imellom.';

  @override
  String get guideGoGearKeys =>
      'Opp i tredje gir, tre ganger. Gir ned imellom.';

  @override
  String get guideGoGraze => 'Hold den inne, og la tre skudd stryke forbi.';

  @override
  String get guideGoChain => 'Tre forskjellige, rett etter hverandre!';

  @override
  String get guideGoMega => 'Én holder. Fyr løs!';

  @override
  String get guideGoThrough => 'Her kommer veggen. Loop!';

  @override
  String get guideGoFirstS => 'Din tur, helt til S!';

  @override
  String get guideAlone =>
      'Det er ingen der til å høre det. Kall inn en ledsager først.';

  @override
  String get guideBroken => 'Kjeden røk. Start på nytt.';

  @override
  String get guideDoneSystem => 'Der satt den. Nå er det ditt.';

  @override
  String get guideStrikeJax => 'Strike, bakfra og frem!';

  @override
  String get guideStrikeMira => 'Utfall, tre tunge skudd og tilbake igjen.';

  @override
  String get guideRetreatJax => 'Retreat, forfra og bakover.';

  @override
  String get guideRetreatMira =>
      'Du trekker deg tilbake, men våpnene prater videre.';

  @override
  String get guideDashJax => 'Dash, fra hjørne til hjørne.';

  @override
  String get guideDashMira => 'Rett gjennom ilden. Urørlig midtveis.';

  @override
  String get guideRollJax => 'Roll, en kvart sirkel.';

  @override
  String get guideRollMira => 'En tønnerull. Kulene går rett gjennom deg.';

  @override
  String get guideShadowJax => 'Shadow, en halvsirkel over toppen.';

  @override
  String get guideShadowMira =>
      'Den låser deg under nærmeste fiende, og du skyter videre.';

  @override
  String get guideEchoJax => 'Echo, en halvsirkel på undersiden.';

  @override
  String get guideEchoMira =>
      'En skygge gjentar dine siste to sekunder. Dobbel ildkraft.';

  @override
  String get guideLoopJax => 'Loop! Én hel sirkel.';

  @override
  String get guideLoopMira => 'Opp og over. Skuddene deres passerer under deg.';

  @override
  String get guideSlalomJax => 'Slalom: tegn en Z.';

  @override
  String get guideSlalomMira => 'En S-kurve over feltet med en vifte av skudd.';

  @override
  String get guideCorkscrewJax => 'Og Corkscrew, to hele sirkler!';

  @override
  String get guideCorkscrewMira =>
      'Snurrende fremover, ild til alle kanter, og ingenting treffer deg.';

  @override
  String get guideSnapshotMira => 'Ett tungt skudd, nøyaktig dit du sveiper.';

  @override
  String get guideBroadsideMira =>
      'Begge flanker åpner ild. Laget for svermer fra siden.';

  @override
  String get guideVolleyJax => 'Volley, bakfra og frem.';

  @override
  String get guideVolleyMira =>
      'Fem ladde stråler fremover. Den smelter bosser.';

  @override
  String get guideCaltropMira => 'En mine som sluker skudd og så går i lufta.';

  @override
  String get guideFrenzyJax => 'Frenzy, en kvart sirkel.';

  @override
  String get guideFrenzyMira =>
      'Raskere våpen i tre sekunder. Bruk det på en fersk bølge.';

  @override
  String get guideStasisJax => 'Stasis! En halvsirkel over toppen.';

  @override
  String get guideStasisMira =>
      'Alt går i halv fart. Pust, sikt, kom deg unna.';

  @override
  String get guideHaloJax => 'Halo, en halvsirkel på undersiden.';

  @override
  String get guideHaloMira =>
      'Ingenting slipper gjennom, og skjoldet lades fire ganger raskere.';

  @override
  String get guideRadialJax => 'Radial: én hel sirkel.';

  @override
  String get guideRadialMira =>
      'Seksten skudd i en ring. Omringet? Ikke lenge.';

  @override
  String get guideStormJax => 'Og så den store. Storm, to hele sirkler!';

  @override
  String get guideStormMira =>
      'Alle våpen for fullt, helt gratis. Se på det der!';

  @override
  String get guideWingmanJax => 'Wingman! En strek på tvers.';

  @override
  String get guideWingmanMira =>
      'En vingmann slår følge på den siden du tegner mot.';

  @override
  String get guideHunterMira => 'Den flyr foran og plukker ned mål for deg.';

  @override
  String get guideWardenMira =>
      'Livvakten din. Den sluker skuddene som var ment for deg.';

  @override
  String get guidePingJax => 'Ping, bare et sveip.';

  @override
  String get guidePingMira => 'Alle ledsagerne samler ilden dit du peker.';

  @override
  String get guideFormationMira =>
      'Bred for å dekke feltet, kile for å bryte gjennom.';

  @override
  String get guideWhirlJax => 'Whirl, en hel sirkel.';

  @override
  String get guideWhirlMira =>
      'Ledsagerne sirkler rundt deg og sluker skuddene.';

  @override
  String get guideSacrificeJax => 'Og Sacrifice, en halvsirkel på undersiden.';

  @override
  String get guideSacrificeMira =>
      'De stuper inn og eksploderer, og du får ladningen tilbake.';

  @override
  String get bossFight => 'BOSSKAMP';

  @override
  String get bossFightWon => 'ALLE BOSSER BESEIRET';

  @override
  String get bossFightBuild => 'I fullversjonen bygger du slike skip selv.';

  @override
  String get demoEndTitle => 'DEMOEN ER SLUTT';

  @override
  String get demoFullGame =>
      'Fullversjonen har alle 20 oppdragene, alle skins, arenaen og co-op. Du beholder fremgangen din.';

  @override
  String get demoGetFull => 'SKAFF FULLVERSJONEN';

  @override
  String get demoLocked => 'FULLVERSJON';
}

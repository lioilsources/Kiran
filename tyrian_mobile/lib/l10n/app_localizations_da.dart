// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ANNULLER';

  @override
  String get connect => 'FORBIND';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Kunne ikke oprette forbindelse til $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Værten var synlig, men forbindelsen kom ikke op.\n\nSpil i nærheden kræver peer-to-peer-wi-fi, som iOS slår fra, mens Internetdeling er slået til — slå deling fra på begge enheder og prøv igen, eller sæt begge enheder på samme wi-fi.';

  @override
  String get gameOverCampaign =>
      'Mission mislykket — udstyr og kreditter bevares. Prøv igen fra Kommandocentralen.';

  @override
  String get gameOverEndless =>
      'Genopbygger i Sektor 1 — udstyr og kreditter bevares';

  @override
  String get waitingForHost => 'Venter på vært...';

  @override
  String get waitingForHostHint => 'Spillet starter, når værten er klar';

  @override
  String get vesselLost => 'SKIB TABT';

  @override
  String scoreValue(String score) {
    return 'Point: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Kreditter: $credits';
  }

  @override
  String get creditsPrefix => 'Kreditter: ';

  @override
  String get leaderboard => 'RANGLISTE';

  @override
  String get achievements => 'PRÆSTATIONER';

  @override
  String get redeploy => 'TILBAGE I KAMP';

  @override
  String get resume => 'FORTSÆT';

  @override
  String get pause => 'PAUSE';

  @override
  String get paused => 'PAUSET';

  @override
  String get skins => 'SKINS';

  @override
  String get skin => 'SKIN';

  @override
  String get soundOn => 'LYD: TIL';

  @override
  String get soundOff => 'LYD: FRA';

  @override
  String get musicOn => 'MUSIK: TIL';

  @override
  String get musicOff => 'MUSIK: FRA';

  @override
  String get statsOn => 'STATISTIK: TIL';

  @override
  String get statsOff => 'STATISTIK: FRA';

  @override
  String get mainMenu => 'HOVEDMENU';

  @override
  String get quitToDesktop => 'AFSLUT TIL SKRIVEBORD';

  @override
  String get selectSkin => 'VÆLG SKIN';

  @override
  String get difficulty => 'SVÆRHEDSGRAD';

  @override
  String get language => 'SPROG';

  @override
  String get languageAuto => 'AUTOMATISK';

  @override
  String get difficultyEasy => 'LET';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'SVÆR';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'KAMPAGNE';

  @override
  String get quit => 'AFSLUT';

  @override
  String get restorePurchases => 'GENDAN KØB';

  @override
  String get locked => 'LÅST';

  @override
  String get mainMenuTooltip => 'Hovedmenu';

  @override
  String nodeLevel(int level) {
    return 'NIVEAU $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NIVEAU $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint => 'Låst. Klar den forrige knude først.';

  @override
  String get flyAgain => 'FLYV IGEN';

  @override
  String get launch => 'AFGANG';

  @override
  String zoneLabel(int zone) {
    return 'ZONE $zone';
  }

  @override
  String get objectiveStar => 'STJERNE';

  @override
  String get continueButton => 'FORTSÆT';

  @override
  String get replayNode => 'SPIL KNUDE IGEN';

  @override
  String get retry => 'PRØV IGEN';

  @override
  String get nodeCleared => 'KNUDE KLARET';

  @override
  String get nodeFailed => 'KNUDE MISLYKKET';

  @override
  String get weaponTierUnlocked => 'VÅBENNIVEAU LÅST OP';

  @override
  String get onSaleInComCenter => 'Til salg i Kommandocentralen.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: en gave, den venter i hangaren.';
  }

  @override
  String get requiredTasksHint =>
      'De påkrævede opgaver afgør knuden. Flyv den igen — det, du har tjent, beholder du.';

  @override
  String get objClear => 'Ryd sektoren';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skyd $count fjender ned',
      one: 'Skyd 1 fjende ned',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Tag ingen skade på skroget';

  @override
  String objHull(int percent) {
    return 'Slut med over $percent% skrog';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dræb $count med $weapon',
      one: 'Dræb 1 med $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dræb $count med dine sidekanoner',
      one: 'Dræb 1 med dine sidekanoner',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Flyv ud med $weapon forrest';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Flyv ud med $weapon på en sidemontering';
  }

  @override
  String get objBuySideGun => 'Køb en sidekanon i Kommandocentralen';

  @override
  String objUpgradeGenerator(int level) {
    return 'Opgrader din generator til niveau $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Opgrader din frontkanon til niveau $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Opgrader en sidekanon til niveau $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saml $count bonusser op',
      one: 'Saml 1 bonus op',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Udslet $count hele formationer',
      one: 'Udslet 1 hel formation',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Ram ingen asteroider';

  @override
  String objUnderTime(int seconds) {
    return 'Gennemfør inden for $seconds s';
  }

  @override
  String get objStripBoss => 'Ødelæg alle bossens dele før kernen';

  @override
  String get joinCoopTitle => 'Deltag i co-op';

  @override
  String get cannotSearchNetwork => 'Kan ikke søge på dette netværk';

  @override
  String get joinHintNearby =>
      'Samme wi-fi virker på alle enheder. iPhone, iPad og Mac finder også hinanden i nærheden uden — med Internetdeling slået fra på begge.';

  @override
  String get joinHintWifi =>
      'Begge spillere skal være på samme wi-fi — Internetdeling virker også.';

  @override
  String noHostsYet(String hint) {
    return 'Ingen værter endnu. $hint';
  }

  @override
  String get lookingForHosts =>
      'Leder efter værter på dette wi-fi og i nærheden…';

  @override
  String get hostNearby => 'I nærheden · Bluetooth / peer-to-peer-wi-fi';

  @override
  String hostSameWifi(String address) {
    return '$address · samme wi-fi';
  }

  @override
  String get enterIpManually => 'Indtast IP manuelt';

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
    return '$name — SKJOLDBESKYTTET';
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
    return 'Sektor $level — Ukendt rum';
  }

  @override
  String get player2Joined => 'Spiller 2 er med!';

  @override
  String get player2Disconnected => 'Spiller 2 har afbrudt';

  @override
  String get hostDisconnected => 'Værten har afbrudt';

  @override
  String maxLevelSold(String amount) {
    return 'Maks. niveau! Solgt for \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Våbenniveau $tier låst op';
  }

  @override
  String get cheatsEnabled => 'Snydekoder slået til';

  @override
  String get cheatsDisabled => 'Snydekoder slået fra';

  @override
  String get cheatsMaxed => 'SNYD: kreditter maksimeret, alle våben låst op';

  @override
  String get cheats => 'SNYD';

  @override
  String get maxCredits => 'MAKS. KREDITTER';

  @override
  String get sectionStats => 'STATISTIK';

  @override
  String get sectionLoadout => 'UDSTYR';

  @override
  String levelShort(int level) {
    return 'Niv.$level';
  }

  @override
  String get max => 'MAKS';

  @override
  String get upgradeShort => 'OPG';

  @override
  String get sell => 'SÆLG';

  @override
  String get buy => 'KØB';

  @override
  String get commandCenter => 'KOMMANDOCENTRAL';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'POINT';

  @override
  String get nextWeapon => 'NÆSTE VÅBEN';

  @override
  String pointsValue(String points) {
    return '$points p';
  }

  @override
  String get slotFront => 'Front';

  @override
  String get slotLeft => 'Venstre';

  @override
  String get slotRight => 'Højre';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Skjold';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'SEND MISSION AFSTED';

  @override
  String get startMission => 'START MISSION';

  @override
  String get continueMission => 'FORTSÆT MISSION';

  @override
  String get padControlsHint =>
      '[↑↓] Række   [←→] Vælg   [A] Køb/Opgrader/Skift   [X/Y] Sælg   [OPTIONS] Fortsæt mission';

  @override
  String get host => 'VÆRT';

  @override
  String hostingAs(String name) {
    return 'VÆRT som $name';
  }

  @override
  String get join => 'DELTAG';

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
    return '$weapon FRA — generatoren er for svag';
  }

  @override
  String unlocksAt(String points) {
    return 'Låses op ved $points p';
  }

  @override
  String joinConnecting(String target) {
    return 'Forbinder til $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Værten svarede ikke: $reason.\n\nBegge spillere skal være på samme wi-fi (Internetdeling virker også), og værten skal have trykket på VÆRT. Tjek adressen og prøv igen.';
  }

  @override
  String get lanJoinNoAnswer => 'intet svar';

  @override
  String objBossUnder(int seconds) {
    return 'Ødelæg bossens kerne inden for $seconds s efter dens ankomst';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'BOKS';

  @override
  String get rackSide => 'Side';

  @override
  String get rackHull => 'Skrog';

  @override
  String get rarityCommon => 'ALMINDELIG';

  @override
  String get rarityRare => 'SJÆLDEN';

  @override
  String get rarityMythic => 'MYTISK';

  @override
  String get curse => 'FORBANDELSE';

  @override
  String get modFit => 'MONTER';

  @override
  String get modUnfit => 'AFMONTER';

  @override
  String get modForge => 'SMEDJE';

  @override
  String get forgeHint =>
      'Vælg 3 af samme sjældenhed for at smede 1 af den næste';

  @override
  String get vaultEmpty =>
      'Ingen mods endnu. Klar en knude med alle stjerner, slå en boss hurtigt, eller skyd en boss ned i endeløs tilstand.';

  @override
  String modNeeds(String families) {
    return 'Virker med $families';
  }

  @override
  String get modRackFull => 'Stativet er fuldt';

  @override
  String get modAlreadyFitted => 'Allerede monteret';

  @override
  String get modWrongRack => 'Passer ikke til dette stativ';

  @override
  String modsSpilled(int n) {
    return '$n mods tilbage i boksen';
  }

  @override
  String get hullLocked => 'Låst';

  @override
  String hullUnlockBoss(int n) {
    return 'Slå kampagnebos $n';
  }

  @override
  String get hullUnlockFinish => 'Gennemfør kampagnen eller nå sektor 30';

  @override
  String get statAgility => 'MAN';

  @override
  String get statHitbox => 'TRÆF';

  @override
  String get perkNone => 'Standardskib';

  @override
  String get perkAfterimage => 'Hold stille: skud ×1,5';

  @override
  String get perkBulwark => 'Skade forbi skjoldet halveres';

  @override
  String get perkOverclock => 'Skyder op til 130 % af kapaciteten, langsommere';

  @override
  String get perkBattery => 'En gratis kampdrone flyver med';

  @override
  String get rewardTitle => 'BELØNNING';

  @override
  String newHull(String name) {
    return 'Nyt skrog: $name';
  }

  @override
  String get socketEmpty => 'tom';

  @override
  String fxStreams(int n) {
    return '$n parallelle stråler';
  }

  @override
  String fxFan(int n) {
    return 'Vifte af $n skud';
  }

  @override
  String fxSalvo(int n) {
    return 'Salve på $n skud';
  }

  @override
  String fxFireRate(String x) {
    return 'Skudhastighed ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Skade ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Projektilfart ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Projektilstørrelse ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Energiforbrug ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Målsøgende +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Går gennem $n mål';
  }

  @override
  String get fxPierceAll => 'Går gennem alt';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % chance for ×$x skade';
  }

  @override
  String fxBossCrit(String x) {
    return '×$x kritiske på bosser';
  }

  @override
  String fxFork(int n) {
    return 'Drab spreder $n skud';
  }

  @override
  String get fxChain => 'Spredte skud spreder igen';

  @override
  String get fxSplit => 'Deler sig i to ved træf';

  @override
  String get fxFrost => 'Træffere sænker fjenders fart';

  @override
  String get fxCrossfire => 'Sidekanoner peger indad';

  @override
  String get fxRearguard => 'Sidekanoner skyder også bagud';

  @override
  String get fxOrbit => 'Skud slynger sig';

  @override
  String fxBounce(int n) {
    return 'Preller af væggene $n×';
  }

  @override
  String get fxBounceTop => '…og af toppen';

  @override
  String get fxOverdrive => 'Skyder på energigæld';

  @override
  String get fxReactor => 'Våben over kapacitet skyder stadig, langsomt';

  @override
  String fxGenPower(String x) {
    return 'Generatoropladning ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Generatorkapacitet ×$x';
  }

  @override
  String get fxSurge => 'Fuld generator: skud ×2';

  @override
  String fxSiphon(int pct) {
    return 'Drab genfylder $pct % energi';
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
    return 'Skjoldgendannelse ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Drab heler $n HP';
  }

  @override
  String get fxMagnet => 'Trækker bonusser til sig';

  @override
  String get fxMagnetAll => 'Trækker alle bonusser til sig';

  @override
  String fxReflect(int pct) {
    return '$pct % af skuddene preller tilbage fra skjoldet';
  }

  @override
  String get fxReflectGuided => 'Tilbagekastede skud søger mål';

  @override
  String fxGhost(String sec) {
    return 'Urørlig i $sec s efter et skrogtræf';
  }

  @override
  String get fxNova => 'Skjoldet brister: hele skærmen får en eksplosion';

  @override
  String fxAgility(String x) {
    return 'Manøvredygtighed ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Træfzone ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Kreditter ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Point ×$x';
  }

  @override
  String get fxSatellite => 'En kampdrone flyver med';

  @override
  String get fxTimewarp => 'Et skrogtræf sænker tiden';

  @override
  String get fxGambler => 'Hvert skud er et tilfældigt våben';

  @override
  String get vaultAll => 'ALLE';

  @override
  String get sigilMissUnknown => 'ukendt form';

  @override
  String get sigilMissTooSlow => 'for langsomt';

  @override
  String get sigilMissSkippedDot => 'sprang et punkt over';

  @override
  String get sigilMissLeftRimEarly => 'slap for tidligt';

  @override
  String get sigilMissWrongDirection => 'tegnet baglæns';

  @override
  String get sigilMissWrongLayer => 'forkert skulderknap';

  @override
  String get sigilDry => 'ikke nok ladning';

  @override
  String get sigilBusy => 'den forrige kører stadig';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'BOSSDELE';

  @override
  String get arenaBareCore => 'bar kerne';

  @override
  String get arenaCompanions => 'LEDSAGERE';

  @override
  String get arenaCharge => 'LADNING';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'VERDENSHASTIGHED';

  @override
  String get arenaDrill => 'ØVELSE';

  @override
  String get arenaFreePlay => 'FRIT SPIL';

  @override
  String get arenaFight => 'KÆMP';

  @override
  String get arenaNewBoss => 'NY BOSS';

  @override
  String get arenaLeave => 'FORLAD ARENA';

  @override
  String get arenaHint =>
      'Bossen vender tilbage, så snart den dør. Intet her gemmes.';

  @override
  String get arenaColCast => 'KAST';

  @override
  String get arenaColMiss => 'MISS';

  @override
  String get arenaColAvg => 'GNS';

  @override
  String get arenaColBest => 'BEDST';

  @override
  String get arenaColTime => 'HURTIGST';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bosser $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILLER';

  @override
  String get padSchemeClassic => 'PAD: KLASSISK';

  @override
  String get padSouthpawOn => 'VENSTREHÅNDET: TIL';

  @override
  String get padSouthpawOff => 'VENSTREHÅNDET: FRA';

  @override
  String get sigilDescHop => 'Et hurtigt hop i den retning, du svirper';

  @override
  String get sigilDescSidestep => 'Et langt sidetrin over banen';

  @override
  String get sigilDescStrike => 'Fremstød med tre tunge skud, så tilbage';

  @override
  String get sigilDescRetreat => 'Træk dig tilbage under dækningsild fremad';

  @override
  String get sigilDescDash =>
      'Et diagonalt spurt gennem ilden, urørlig midtvejs';

  @override
  String get sigilDescRoll => 'En tønderulning til siden, urørlig';

  @override
  String get sigilDescShadow =>
      'Lås dig under nærmeste fjende og bliv ved at skyde';

  @override
  String get sigilDescEcho =>
      'En skygge gentager dine sidste to sekunder med halv skade';

  @override
  String get sigilDescLoop => 'Et loop over toppen: skud passerer under dig';

  @override
  String get sigilDescSlalom => 'En S-kurve over banen med vifteild';

  @override
  String get sigilDescCorkscrew =>
      'Proptrækker fremad med ild hele vejen rundt, urørlig';

  @override
  String get sigilDescSnapshot => 'Ét tungt skud i den retning, du svirper';

  @override
  String get sigilDescBroadside => 'En salve ud af begge flanker';

  @override
  String get sigilDescVolley => 'Fem ladede stråler fremad';

  @override
  String get sigilDescCaltrop => 'Smid en mine, der sluger skud og eksploderer';

  @override
  String get sigilDescFrenzy => 'Kanonerne skyder hurtigere i et par sekunder';

  @override
  String get sigilDescStasis => 'Fjender og deres skud sænkes til halv fart';

  @override
  String get sigilDescHalo =>
      'Skjoldet lader fire gange hurtigere, og intet slipper igennem';

  @override
  String get sigilDescRadial => 'En ring af seksten skud';

  @override
  String get sigilDescStorm => 'Alle kanoner skyder for fuld kraft, gratis';

  @override
  String get sigilDescPing => 'Ledsagerne samler ilden, hvor du svirper';

  @override
  String get sigilDescWingman =>
      'Kald en wingman til den flanke, du tegnede mod';

  @override
  String get sigilDescHunter =>
      'Kald en jæger, der flyver forrest og vælger mål';

  @override
  String get sigilDescWarden => 'Kald en vogter, der tager skuddene for dig';

  @override
  String get sigilDescFormation => 'Ledsagerne skifter mellem bred og kile';

  @override
  String get sigilDescWhirl => 'Ledsagerne kredser om dig og sluger skud';

  @override
  String get sigilDescSacrifice =>
      'Ledsagerne styrtdykker og eksploderer og giver ladning tilbage';

  @override
  String get grimoire => 'GRIMOIRE';

  @override
  String get grimoireHint =>
      'Tegn med højre stik. Hold LB for VÅBEN, RB for VINGE, begge for MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'pris $cost';
  }

  @override
  String get sigilUntouchable => 'urørlig';

  @override
  String get lessonWatch => 'SE';

  @override
  String get lessonTrace => 'TEGN EFTER';

  @override
  String get lessonSlow => 'LANGSOMT';

  @override
  String get lessonLive => 'FULD FART';

  @override
  String get lessonStreak => 'FEM I TRÆK';

  @override
  String get lessonLearned => 'LÆRT';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Svirp med højre stik';

  @override
  String get hintLoop => 'Tegn en cirkel: du flyver over skuddene';

  @override
  String get hintStream => 'Klem LT: to eller tre stråler';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'INGEN';

  @override
  String kataNext(String sigil, String secs) {
    return 'næste $sigil om $secs s';
  }

  @override
  String get arenaGauntlet => 'GAUNTLET';

  @override
  String get arenaOn => 'TIL';

  @override
  String get arenaOff => 'FRA';

  @override
  String gauntletRating(int rating, int best) {
    return 'Rating $rating · bedst $best';
  }

  @override
  String get duelWarning => 'ADVARSEL';

  @override
  String get duelHintPad1 => 'Højre stik sigter og skyder';

  @override
  String get duelHintPad2Rt =>
      'Hold RT, LB eller RB: højre stik tegner sigiller';

  @override
  String get duelHintPad2Lt =>
      'Hold LT, LB eller RB: højre stik tegner sigiller';

  @override
  String get duelHintClassic =>
      'Venstre stik flyver · B, RB eller RT skyder, hvor næsen peger';

  @override
  String get duelHintKeys1 => 'Pile sigter og skyder · WASD flyver';

  @override
  String get duelHintKeys2 =>
      'Mellemrum skyder, hvor næsen peger · numpad tegner sigiller';

  @override
  String get arenaDuelBinding => 'DUELSTILLING';

  @override
  String get duelBindingRt => 'RT + STIK';

  @override
  String get duelBindingLt => 'LT + STIK';

  @override
  String get arenaDuelFrame => 'PAD FREMAD';

  @override
  String get duelFrameNose => 'NÆSEN';

  @override
  String get duelFrameUp => 'OP';

  @override
  String get arenaDuelAimFires => 'SIGTE SKYDER';

  @override
  String get duelCutInFirst => 'BOSS-NÆRBILLEDE: FØRSTE GANG';

  @override
  String get duelCutInAlways => 'BOSS-NÆRBILLEDE: ALTID';

  @override
  String get duelCutInNever => 'BOSS-NÆRBILLEDE: ALDRIG';

  @override
  String get arenaDuelDrill => 'DUELØVELSE';

  @override
  String get duelDrillOff => 'INGEN';

  @override
  String get duelDrillAim => 'SIGT OG SKYD';

  @override
  String get duelDrillAimHow => 'Peg højre stik mod bossen og ram den';

  @override
  String get duelDrillHold => 'HOLD NÆSEN';

  @override
  String get duelDrillHoldHow =>
      'Hold en stillingsknap og flyv: næsen bliver, hvor den er';

  @override
  String get duelDrillDraw => 'TEGN FREMAD';

  @override
  String get duelDrillDrawHow => 'I stillingen, tegn en sigil mod bossen';

  @override
  String get duelDrillTurn => 'VEND OM';

  @override
  String get duelDrillTurnHow => 'Bossen er under dig: drej næsen og ram den';

  @override
  String get duelDrillDone => 'FÆRDIG';

  @override
  String get swapHint => 'Med to fingre skyder du med dit andet våbensæt';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: stærkere skud';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: skroget er repareret';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount skjold, lader hurtigere op';
  }

  @override
  String get pickupGenerator => 'Bedre generator: mere kraft til våbnene';

  @override
  String pickupCredits(String amount) {
    return '+$amount kreditter til ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Våben-pickups hæver våbnets niveau: mere skade, hurtigere skud';

  @override
  String get tutPickupHealth =>
      'Reparationer lapper skroget; ved fuld styrke hæver de maks. HP';

  @override
  String get tutPickupShield =>
      'Skjoldet tager træffere før skroget og lader selv op';

  @override
  String get tutPickupGenerator =>
      'Generatoren driver våbnene: mere kraft holder flere våben i gang';

  @override
  String get tutPickupCredits =>
      'Kreditter køber våben og opgraderinger i ComCenter mellem runder';

  @override
  String get tutBoss =>
      'BOSS! Dens liv er bjælken øverst. Bliv ved at bevæge dig og skyde';

  @override
  String get tutLowHp =>
      'Skroget er lavt! Reparationer eller ComCenter fikser det';

  @override
  String get tutGenStarved =>
      'Våbnene vil have mere kraft end generatoren giver: opgradér den';

  @override
  String get tutCanAfford =>
      'Du har råd til en opgradering: tjek ComCenter efter runden';

  @override
  String get tutFly =>
      'Træk for at flyve. Våbnene skyder, mens fingeren er nede';

  @override
  String get introCollect => 'Fang ikonerne, som fjender taber';

  @override
  String get introShop => 'Mellem runder bruger du kreditter i ComCenter';

  @override
  String get objBoss => 'Mål: overlev bølgerne og besejr bossen';

  @override
  String get objSurvive => 'Mål: overlev bølgerne';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits kreditter · $kills drab';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Bedste våben: $weapon';
  }

  @override
  String get deathBoss =>
      'Bossens skud rammer hårdt: et stærkere skjold køber tid';

  @override
  String get deathShield =>
      'Opgradér skjoldet i ComCenter: det tager træffere før skroget';

  @override
  String get deathGuns => 'Stærkere våben rydder bølger, før de kan skade dig';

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
      '[↑↓] Række   [←→] Vælg   [ENTER] Køb/Opgrader/Skift   [DEL] Sælg   [ESC] Fortsæt';

  @override
  String get swapHintMouse =>
      'Hold højre museknap eller Shift nede for at skyde med dine andre våben';

  @override
  String get tutFlyMouse =>
      'Bevæg musen for at flyve. Hold venstre knap nede for at skyde';

  @override
  String get grimoireHintKeys =>
      'Skriv formerne på det numeriske tastatur eller på U I O / J K L / M , . Hold Shift for ARMS, Ctrl for WING, begge for MEGA BLAST.';

  @override
  String get hintHopKeys => 'Tryk på én taltast: du hopper den vej';

  @override
  String get hintLoopKeys =>
      'Skriv en cirkel på taltastaturet: du flyver over skuddene';

  @override
  String get hintStreamKeys => 'Tryk E: to eller tre stråler. Q går tilbage';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'SPIL IGEN';

  @override
  String get hintWeapon => 'Våben';

  @override
  String get hintAction => 'Handling';

  @override
  String get hintConfirm => 'Bekræft';

  @override
  String get hintHold => 'hold nede';

  @override
  String get hintArea => 'Sektion';

  @override
  String get hintScroll => 'Rul';

  @override
  String missingCredits(String amount) {
    return 'Mangler $amount kreditter';
  }

  @override
  String get newBadge => 'NY';

  @override
  String get skinOwned => 'Ejet';

  @override
  String get skinActive => 'Aktiv';

  @override
  String get modeEndless => 'ENDELØS';

  @override
  String get changeSkin => 'SKIFT SKIN';

  @override
  String get hintApplyResume => 'Brug og flyv videre';

  @override
  String get hintBack => 'Tilbage';

  @override
  String get hintMode => 'Tilstand';

  @override
  String objSigilRow(String name, int count) {
    return 'Brug $name $count gange i træk';
  }

  @override
  String get newSigil => 'NYT SIGIL';

  @override
  String lessonStart(String name) {
    return 'TRÆNING: $name';
  }

  @override
  String get lessonAgain => 'LEKTIONEN IGEN';

  @override
  String get lessonNext => 'VIDERE';

  @override
  String sigilLocked(int mission) {
    return 'ikke lært endnu: efter mission $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · gratis';
  }

  @override
  String practiceDone(String name) {
    return '$name: klaret!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Venstre stik flyver. Hold $trigger for at blive ved med at skyde';
  }

  @override
  String get guideHopJax => 'Hop! Et svirp, ikke andet.';

  @override
  String get guideHopMira => 'Billigere kan du ikke undvige.';

  @override
  String get guideCharge =>
      'Sigiller koster ladning. Overskud fra generatoren fylder den op.';

  @override
  String get guideSidestepJax => 'Sidestep, en streg på tværs.';

  @override
  String get guideSidestepMira => 'Den halve skærm på et halvt sekund.';

  @override
  String get guideDrawHop =>
      'Din tur. Svirp med højre stik, lige hvorhen du vil.';

  @override
  String get guideDrawHopKeys =>
      'Din tur. Tryk på én taltast, retningen er ligegyldig.';

  @override
  String get guideDrawAgain => 'Ikke helt. Følg stregen, og prøv igen.';

  @override
  String get guideRulesRow => 'Nu for alvor: tre i træk.';

  @override
  String get guideRulesReset =>
      'En smutter eller et andet sigil imellem, og du starter forfra.';

  @override
  String get guideRulesMission =>
      'Næste mission kræver også tre i træk. Ellers kommer du ikke videre.';

  @override
  String get guideRulesFree =>
      'Sådan er reglerne. Indtil den sidder, koster det ingen ladning.';

  @override
  String get guideRulesAgain => 'Samme regler: her og igen i næste mission.';

  @override
  String get guideGo => 'Kom så!';

  @override
  String guideHit(int count) {
    return 'Det er nummer $count!';
  }

  @override
  String get guideSlip => 'En smutter. Tilbage til nul.';

  @override
  String get guideOther => 'Et andet sigil imellem. Tilbage til nul.';

  @override
  String get guideDoneJax => 'Tre i træk. Nu er det dit.';

  @override
  String get guideDoneMira => 'Det samme i næste mission. Vi ses derude.';

  @override
  String get newCampaign => 'NY KAMPAGNE';

  @override
  String get newCampaignConfirm => 'ALLE FREMSKRIDT GÅR TABT. TRYK IGEN';

  @override
  String objLayerRow(String name, int count) {
    return 'Brug et valgfrit $name-sigil $count gange i træk';
  }

  @override
  String objPing(int count) {
    return 'Tilkald en ledsager, og brug så PING $count gange i træk';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: skift til tredje gear $count gange';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: lad $count skud strejfe dig';
  }

  @override
  String objChain(int count) {
    return 'FLOW: kæd $count forskellige sigiller sammen';
  }

  @override
  String get objFlowS => 'Nå FLOW S';

  @override
  String get objMega => 'Affyr en MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Flyv over $count skud i ét LOOP';
  }

  @override
  String get newSkill => 'NY FÆRDIGHED';

  @override
  String get campaignTeaches =>
      'Kampagnen lærer dig nu sigiller ét ad gangen. Det, du har fløjet, tæller som lært.';

  @override
  String get guideDrawShape => 'Din tur. Tegn formen her med højre stik.';

  @override
  String get guideDrawShapeKeys =>
      'Din tur. Tryk punkterne på det numeriske tastatur fra ende til anden.';

  @override
  String guideDrawHeld(String button) {
    return 'Din tur. Hold $button, og tegn det.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Hold $button, så tegner du Arms.';
  }

  @override
  String get guideArmsMira => 'Samme form, samme idé. Nu angriber den bare.';

  @override
  String guideWingJax(String button) {
    return 'Hold $button for at bruge Wing-laget.';
  }

  @override
  String get guideWingMira =>
      'Du er ikke alene derude. Wing tilkalder ledsagere.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Klem $button ind, mens du skyder.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E gearer op, Q gearer ned.';

  @override
  String get guideOverstreamMira =>
      'To stråler, så tre. Din generator betaler for dem.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Hold $button.';
  }

  @override
  String get guideFocusMira =>
      'Du sænker farten og ser din hitbox. Skud lige forbi giver ladning.';

  @override
  String get guideFlowJax => 'Flow. Aldrig det samme sigil to gange.';

  @override
  String get guideFlowMira =>
      'Hvert nyt sigil hæver karakteren: flere point, mere ladning.';

  @override
  String guideBreakMira(String button) {
    return 'Skiftet mening? $button afbryder et sigil.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Hold $button, og vent.';
  }

  @override
  String get guideMegaMira =>
      'Skjold og generator samles i én stråle. Slip for at skyde.';

  @override
  String get guideThroughJax => 'Et trick: Loop lige hen over en mur af skud.';

  @override
  String get guideThroughMira =>
      'Hvert skud under dig giver ladning. Fem betaler et halvt Loop tilbage.';

  @override
  String get guideFirstSJax => 'Sidste trick: den billigste vej til S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Svirp. $arms og svirp. $wing og svirp. Tre omgange.';
  }

  @override
  String get guideFinaleJax => 'Det var det hele. Din grimoire er komplet.';

  @override
  String get guideFinaleMira =>
      'Arenaen og gauntlet er åbne. Vis, hvad du kan.';

  @override
  String get guideDuelJax => 'En boss! Det her er en duel.';

  @override
  String get guideDuelMira =>
      'Skibets næse drejer nu. Du sigter med højre stik.';

  @override
  String get guideDuelMiraKeys =>
      'Skibets næse drejer nu. Du sigter med piletasterne.';

  @override
  String guideDuelDraw(String button) {
    return 'Hold $button for at tegne et sigil. Fremad er dér, du sigter.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigiller taster du som før. Fremad er dér, du sigter.';

  @override
  String get guideRulesNext => 'Næste mission kræver det samme af dig.';

  @override
  String get guideRulesStar =>
      'I næste mission giver det en stjerne. Det er ikke et krav.';

  @override
  String guideGoLayer(String button) {
    return 'Kom så! Tre valgfrie med $button, i træk.';
  }

  @override
  String guideGoPing(String button) {
    return 'Kald en ind. Så $button og et svirp, tre i træk.';
  }

  @override
  String get guideGoGear => 'Helt i bund, tre gange. Slip imellem.';

  @override
  String get guideGoGearKeys =>
      'Op i tredje gear, tre gange. Gear ned imellem.';

  @override
  String get guideGoGraze => 'Hold den, og lad tre skud stryge lige forbi.';

  @override
  String get guideGoChain => 'Tre forskellige, lige efter hinanden!';

  @override
  String get guideGoMega => 'Én er nok. Fyr den af!';

  @override
  String get guideGoThrough => 'Her kommer muren. Loop!';

  @override
  String get guideGoFirstS => 'Din tur, hele vejen til S!';

  @override
  String get guideAlone =>
      'Der er ingen til at høre det. Kald en ledsager først.';

  @override
  String get guideBroken => 'Kæden brød. Start forfra.';

  @override
  String get guideDoneSystem => 'Sådan. Nu er det dit.';

  @override
  String get guideStrikeJax => 'Strike, bagfra og frem!';

  @override
  String get guideStrikeMira =>
      'Frem i et ryk, tre tunge skud og tilbage igen.';

  @override
  String get guideRetreatJax => 'Retreat, forfra og tilbage.';

  @override
  String get guideRetreatMira => 'Du trækker dig, men kanonerne taler videre.';

  @override
  String get guideDashJax => 'Dash, fra hjørne til hjørne.';

  @override
  String get guideDashMira => 'Lige gennem ilden. Urørlig midtvejs.';

  @override
  String get guideRollJax => 'Roll, en kvart cirkel.';

  @override
  String get guideRollMira => 'En tønderulning. Skuddene går lige igennem dig.';

  @override
  String get guideShadowJax => 'Shadow, en halvcirkel over toppen.';

  @override
  String get guideShadowMira =>
      'Den låser dig under nærmeste fjende, og du skyder videre.';

  @override
  String get guideEchoJax => 'Echo, en halvcirkel nedenunder.';

  @override
  String get guideEchoMira =>
      'En skygge gentager dine sidste to sekunder. Dobbelt ildkraft.';

  @override
  String get guideLoopJax => 'Loop! Én hel cirkel.';

  @override
  String get guideLoopMira => 'Op og over. Deres skud passerer under dig.';

  @override
  String get guideSlalomJax => 'Slalom: tegn et Z.';

  @override
  String get guideSlalomMira => 'En S-kurve over banen med en vifte af skud.';

  @override
  String get guideCorkscrewJax => 'Og Corkscrew, to hele cirkler!';

  @override
  String get guideCorkscrewMira =>
      'Snurrende frem, ild til alle sider, og intet kan ramme dig.';

  @override
  String get guideSnapshotMira =>
      'Ét tungt skud, præcis derhen hvor du svirper.';

  @override
  String get guideBroadsideMira =>
      'Begge flanker åbner ild. Skabt til sværme fra siden.';

  @override
  String get guideVolleyJax => 'Volley, bagfra og frem.';

  @override
  String get guideVolleyMira =>
      'Fem ladede stråler fremad. Den smelter bosser.';

  @override
  String get guideCaltropMira =>
      'En mine, der sluger skud og så springer i luften.';

  @override
  String get guideFrenzyJax => 'Frenzy, en kvart cirkel.';

  @override
  String get guideFrenzyMira =>
      'Hurtigere kanoner i tre sekunder. Brug det på en frisk bølge.';

  @override
  String get guideStasisJax => 'Stasis! En halvcirkel over toppen.';

  @override
  String get guideStasisMira =>
      'Alt går ned i halv fart. Træk vejret, sigt, undvig.';

  @override
  String get guideHaloJax => 'Halo, en halvcirkel nedenunder.';

  @override
  String get guideHaloMira =>
      'Intet slipper igennem, og skjoldet lader fire gange hurtigere.';

  @override
  String get guideRadialJax => 'Radial: én hel cirkel.';

  @override
  String get guideRadialMira =>
      'Seksten skud i en ring. Omringet? Ikke ret længe.';

  @override
  String get guideStormJax => 'Og så den store. Storm, to hele cirkler!';

  @override
  String get guideStormMira =>
      'Alle kanoner for fuld kraft, helt gratis. Se lige der!';

  @override
  String get guideWingmanJax => 'Wingman! En streg på tværs.';

  @override
  String get guideWingmanMira =>
      'En wingman slutter sig til på den side, du tegner mod.';

  @override
  String get guideHunterMira => 'Den flyver forrest og plukker målene for dig.';

  @override
  String get guideWardenMira =>
      'Din bodyguard. Den sluger de skud, der var til dig.';

  @override
  String get guidePingJax => 'Ping, bare et svirp.';

  @override
  String get guidePingMira => 'Alle ledsagere samler ilden dér, hvor du peger.';

  @override
  String get guideFormationMira =>
      'Bred for at dække banen, kile for at bryde igennem.';

  @override
  String get guideWhirlJax => 'Whirl, en hel cirkel.';

  @override
  String get guideWhirlMira => 'Ledsagerne kredser om dig og sluger skuddene.';

  @override
  String get guideSacrificeJax => 'Og Sacrifice, en halvcirkel nedenunder.';

  @override
  String get guideSacrificeMira =>
      'De styrtdykker og eksploderer, og du får din ladning igen.';

  @override
  String get bossFight => 'BOSSKAMP';

  @override
  String get bossFightWon => 'ALLE BOSSER BESEJRET';

  @override
  String get bossFightBuild =>
      'I det fulde spil bygger du selv skibe som dette.';

  @override
  String get demoEndTitle => 'DEMOEN ER SLUT';

  @override
  String get demoFullGame =>
      'Det fulde spil har alle 20 missioner, alle skins, arenaen og co-op. Du beholder dine fremskridt.';

  @override
  String get demoGetFull => 'HENT DET FULDE SPIL';

  @override
  String get demoLocked => 'FULDT SPIL';
}

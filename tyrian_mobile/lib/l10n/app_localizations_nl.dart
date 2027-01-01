// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ANNULEREN';

  @override
  String get connect => 'VERBINDEN';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Kan geen verbinding maken met $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'De host was zichtbaar, maar de verbinding kwam niet tot stand.\n\nSpelen in de buurt vereist peer-to-peer-wifi, dat iOS uitschakelt zolang Persoonlijke hotspot aan staat — zet de hotspot op beide apparaten uit en probeer het opnieuw, of zet beide apparaten op hetzelfde wifinetwerk.';

  @override
  String get gameOverCampaign =>
      'Missie mislukt — uitrusting en credits blijven behouden. Probeer opnieuw vanuit het Commandocentrum.';

  @override
  String get gameOverEndless =>
      'Herbouwen in Sector 1 — uitrusting en credits blijven behouden';

  @override
  String get waitingForHost => 'Wachten op host...';

  @override
  String get waitingForHostHint => 'Het spel begint zodra de host klaar is';

  @override
  String get vesselLost => 'SCHIP VERLOREN';

  @override
  String scoreValue(String score) {
    return 'Score: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Credits: $credits';
  }

  @override
  String get creditsPrefix => 'Credits: ';

  @override
  String get leaderboard => 'RANGLIJST';

  @override
  String get achievements => 'PRESTATIES';

  @override
  String get redeploy => 'OPNIEUW INZETTEN';

  @override
  String get resume => 'HERVATTEN';

  @override
  String get pause => 'PAUZE';

  @override
  String get paused => 'GEPAUZEERD';

  @override
  String get skins => 'SKINS';

  @override
  String get skin => 'SKIN';

  @override
  String get soundOn => 'GELUID: AAN';

  @override
  String get soundOff => 'GELUID: UIT';

  @override
  String get musicOn => 'MUZIEK: AAN';

  @override
  String get musicOff => 'MUZIEK: UIT';

  @override
  String get statsOn => 'STATISTIEK: AAN';

  @override
  String get statsOff => 'STATISTIEK: UIT';

  @override
  String get mainMenu => 'HOOFDMENU';

  @override
  String get quitToDesktop => 'NAAR BUREAUBLAD';

  @override
  String get selectSkin => 'KIES SKIN';

  @override
  String get difficulty => 'MOEILIJKHEID';

  @override
  String get language => 'TAAL';

  @override
  String get languageAuto => 'AUTOMATISCH';

  @override
  String get difficultyEasy => 'MAKKELIJK';

  @override
  String get difficultyNormal => 'NORMAAL';

  @override
  String get difficultyHard => 'MOEILIJK';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'CAMPAGNE';

  @override
  String get quit => 'STOPPEN';

  @override
  String get restorePurchases => 'AANKOPEN HERSTELLEN';

  @override
  String get locked => 'VERGRENDELD';

  @override
  String get mainMenuTooltip => 'Hoofdmenu';

  @override
  String nodeLevel(int level) {
    return 'LEVEL $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'LEVEL $level · BAAS $ordinal';
  }

  @override
  String get nodeLockedHint =>
      'Vergrendeld. Voltooi eerst het vorige knooppunt.';

  @override
  String get flyAgain => 'OPNIEUW VLIEGEN';

  @override
  String get launch => 'LANCEREN';

  @override
  String zoneLabel(int zone) {
    return 'ZONE $zone';
  }

  @override
  String get objectiveStar => 'STER';

  @override
  String get continueButton => 'DOORGAAN';

  @override
  String get replayNode => 'KNOOPPUNT OPNIEUW';

  @override
  String get retry => 'OPNIEUW';

  @override
  String get nodeCleared => 'KNOOPPUNT VOLTOOID';

  @override
  String get nodeFailed => 'KNOOPPUNT MISLUKT';

  @override
  String get weaponTierUnlocked => 'WAPENNIVEAU ONTGRENDELD';

  @override
  String get onSaleInComCenter => 'Te koop in het Commandocentrum.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: een cadeau, ligt klaar in de hangar.';
  }

  @override
  String get requiredTasksHint =>
      'De verplichte taken bepalen het knooppunt. Vlieg het opnieuw — wat je hebt verdiend, houd je.';

  @override
  String get objClear => 'Zuiver de sector';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Schiet $count vijanden neer',
      one: 'Schiet 1 vijand neer',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Loop geen rompschade op';

  @override
  String objHull(int percent) {
    return 'Eindig met meer dan $percent% romp';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vernietig $count vijanden met de $weapon',
      one: 'Vernietig 1 vijand met de $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vernietig $count vijanden met je zijkanonnen',
      one: 'Vernietig 1 vijand met je zijkanonnen',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Vertrek met de $weapon voorop';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Vertrek met de $weapon op een zijmontage';
  }

  @override
  String get objBuySideGun => 'Koop een zijkanon in het Commandocentrum';

  @override
  String objUpgradeGenerator(int level) {
    return 'Upgrade je generator naar level $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Upgrade je frontkanon naar level $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Upgrade een zijkanon naar level $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vang $count bonussen',
      one: 'Vang 1 bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vernietig $count complete formaties',
      one: 'Vernietig 1 complete formatie',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Ram geen enkele asteroïde';

  @override
  String objUnderTime(int seconds) {
    return 'Voltooi binnen $seconds s';
  }

  @override
  String get objStripBoss => 'Vernietig elk deel van de baas vóór de kern';

  @override
  String get joinCoopTitle => 'Co-op deelnemen';

  @override
  String get cannotSearchNetwork => 'Kan dit netwerk niet doorzoeken';

  @override
  String get joinHintNearby =>
      'Hetzelfde wifinetwerk werkt op elk apparaat. iPhone, iPad en Mac vinden elkaar ook zonder wifi in de buurt — met Persoonlijke hotspot uit op beide.';

  @override
  String get joinHintWifi =>
      'Beide spelers moeten op hetzelfde wifinetwerk zitten — een Persoonlijke hotspot werkt ook.';

  @override
  String noHostsYet(String hint) {
    return 'Nog geen hosts. $hint';
  }

  @override
  String get lookingForHosts =>
      'Zoeken naar hosts op deze wifi en in de buurt…';

  @override
  String get hostNearby => 'In de buurt · Bluetooth / peer-to-peer-wifi';

  @override
  String hostSameWifi(String address) {
    return '$address · zelfde wifi';
  }

  @override
  String get enterIpManually => 'IP handmatig invoeren';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'SCH';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — AFGESCHERMD';
  }

  @override
  String get bossPartTurret => 'Geschutskoepel';

  @override
  String get bossPartShieldPod => 'Schildmodule';

  @override
  String get bossPartThruster => 'Stuwraket';

  @override
  String get bossPartCannon => 'Kanon';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sector $level — Onbekende ruimte';
  }

  @override
  String get player2Joined => 'Speler 2 doet mee!';

  @override
  String get player2Disconnected => 'Speler 2 heeft de verbinding verbroken';

  @override
  String get hostDisconnected => 'Host heeft de verbinding verbroken';

  @override
  String maxLevelSold(String amount) {
    return 'Max. level! Verkocht voor \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Wapenniveau $tier ontgrendeld';
  }

  @override
  String get cheatsEnabled => 'Cheats ingeschakeld';

  @override
  String get cheatsDisabled => 'Cheats uitgeschakeld';

  @override
  String get cheatsMaxed => 'CHEAT: credits maximaal, alle wapens ontgrendeld';

  @override
  String get cheats => 'CHEATS';

  @override
  String get maxCredits => 'MAX. CREDITS';

  @override
  String get sectionStats => 'STATISTIEKEN';

  @override
  String get sectionLoadout => 'UITRUSTING';

  @override
  String levelShort(int level) {
    return 'Lv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'UPG';

  @override
  String get sell => 'VERKOOP';

  @override
  String get buy => 'KOOP';

  @override
  String get commandCenter => 'COMMANDOCENTRUM';

  @override
  String get pilot => 'Piloot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'SCORE';

  @override
  String get nextWeapon => 'VOLGEND WAPEN';

  @override
  String pointsValue(String points) {
    return '$points ptn';
  }

  @override
  String get slotFront => 'Voor';

  @override
  String get slotLeft => 'Links';

  @override
  String get slotRight => 'Rechts';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Schild';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'MISSIE LANCEREN';

  @override
  String get startMission => 'MISSIE STARTEN';

  @override
  String get continueMission => 'MISSIE VERVOLGEN';

  @override
  String get padControlsHint =>
      '[↑↓] Rij   [←→] Kiezen   [A] Kopen/Upgraden/Wisselen   [X/Y] Verkopen   [OPTIONS] Missie vervolgen';

  @override
  String get host => 'HOSTEN';

  @override
  String hostingAs(String name) {
    return 'HOST als $name';
  }

  @override
  String get join => 'DEELNEMEN';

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
  String get overload => 'OVERBELAST';

  @override
  String weaponOff(String weapon) {
    return '$weapon UIT — generator te zwak';
  }

  @override
  String unlocksAt(String points) {
    return 'Ontgrendelt bij $points ptn';
  }

  @override
  String joinConnecting(String target) {
    return 'Verbinden met $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'De host gaf geen antwoord: $reason.\n\nBeide spelers moeten op hetzelfde wifinetwerk zitten (een Persoonlijke hotspot werkt ook) en de host moet op HOSTEN hebben gedrukt. Controleer het adres en probeer het opnieuw.';
  }

  @override
  String get lanJoinNoAnswer => 'geen antwoord';

  @override
  String objBossUnder(int seconds) {
    return 'Vernietig de kern van de baas binnen $seconds s na zijn komst';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'KLUIS';

  @override
  String get rackSide => 'Zij';

  @override
  String get rackHull => 'Romp';

  @override
  String get rarityCommon => 'GEWOON';

  @override
  String get rarityRare => 'ZELDZAAM';

  @override
  String get rarityMythic => 'MYTHISCH';

  @override
  String get curse => 'VLOEK';

  @override
  String get modFit => 'INBOUWEN';

  @override
  String get modUnfit => 'UITBOUWEN';

  @override
  String get modForge => 'SMIDSE';

  @override
  String get forgeHint =>
      'Kies er 3 van één zeldzaamheid om 1 van de volgende te smeden';

  @override
  String get vaultEmpty =>
      'Nog geen mods. Voltooi een knooppunt met alle sterren, versla snel een baas of schiet een baas neer in eindeloze modus.';

  @override
  String modNeeds(String families) {
    return 'Werkt met $families';
  }

  @override
  String get modRackFull => 'Rek vol';

  @override
  String get modAlreadyFitted => 'Al ingebouwd';

  @override
  String get modWrongRack => 'Past niet in dit rek';

  @override
  String modsSpilled(int n) {
    return '$n mods terug in de kluis';
  }

  @override
  String get hullLocked => 'Vergrendeld';

  @override
  String hullUnlockBoss(int n) {
    return 'Versla campagnebaas $n';
  }

  @override
  String get hullUnlockFinish => 'Voltooi de campagne of bereik sector 30';

  @override
  String get statAgility => 'WEN';

  @override
  String get statHitbox => 'RAAK';

  @override
  String get perkNone => 'Standaardschip';

  @override
  String get perkAfterimage => 'Stilstaan: schoten ×1,5';

  @override
  String get perkBulwark => 'Schade voorbij het schild wordt gehalveerd';

  @override
  String get perkOverclock => 'Vuurt tot 130 % van de capaciteit, trager';

  @override
  String get perkBattery => 'Een gratis gevechtsdrone vliegt mee';

  @override
  String get rewardTitle => 'BELONING';

  @override
  String newHull(String name) {
    return 'Nieuwe romp: $name';
  }

  @override
  String get socketEmpty => 'leeg';

  @override
  String fxStreams(int n) {
    return '$n parallelle stralen';
  }

  @override
  String fxFan(int n) {
    return 'Waaier van $n schoten';
  }

  @override
  String fxSalvo(int n) {
    return 'Salvo van $n schoten';
  }

  @override
  String fxFireRate(String x) {
    return 'Vuursnelheid ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Schade ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Kogelsnelheid ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Kogelgrootte ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Energieverbruik ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Doelzoekend +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Gaat door $n doelen heen';
  }

  @override
  String get fxPierceAll => 'Gaat overal doorheen';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % kans op ×$x schade';
  }

  @override
  String fxBossCrit(String x) {
    return '×$x crits op bazen';
  }

  @override
  String fxFork(int n) {
    return 'Kills sproeien $n schoten';
  }

  @override
  String get fxChain => 'Gesproeide schoten sproeien opnieuw';

  @override
  String get fxSplit => 'Splitst in tweeën bij een treffer';

  @override
  String get fxFrost => 'Treffers vertragen vijanden';

  @override
  String get fxCrossfire => 'Zijkanonnen richten naar binnen';

  @override
  String get fxRearguard => 'Zijkanonnen vuren ook naar achteren';

  @override
  String get fxOrbit => 'Schoten slingeren';

  @override
  String fxBounce(int n) {
    return 'Kaatst $n× van de wanden';
  }

  @override
  String get fxBounceTop => '…en van de bovenkant';

  @override
  String get fxOverdrive => 'Vuurt op energieschuld';

  @override
  String get fxReactor => 'Overbelaste wapens vuren toch, langzaam';

  @override
  String fxGenPower(String x) {
    return 'Generatorlading ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Generatorcapaciteit ×$x';
  }

  @override
  String get fxSurge => 'Volle generator: schoten ×2';

  @override
  String fxSiphon(int pct) {
    return 'Kills vullen $pct % energie aan';
  }

  @override
  String fxHp(String x) {
    return 'Romp ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Schild ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Schildherstel ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Kills herstellen $n HP';
  }

  @override
  String get fxMagnet => 'Trekt bonussen aan';

  @override
  String get fxMagnetAll => 'Trekt elke bonus aan';

  @override
  String fxReflect(int pct) {
    return '$pct % van de schoten kaatst terug van het schild';
  }

  @override
  String get fxReflectGuided => 'Teruggekaatste schoten zoeken hun doel';

  @override
  String fxGhost(String sec) {
    return 'Onaantastbaar $sec s na een rompschot';
  }

  @override
  String get fxNova => 'Schild breekt: het hele scherm krijgt een klap';

  @override
  String fxAgility(String x) {
    return 'Wendbaarheid ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Raakzone ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Credits ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Score ×$x';
  }

  @override
  String get fxSatellite => 'Een gevechtsdrone vliegt mee';

  @override
  String get fxTimewarp => 'Een rompschot vertraagt de tijd';

  @override
  String get fxGambler => 'Elk schot is een willekeurig wapen';

  @override
  String get vaultAll => 'ALLE';

  @override
  String get sigilMissUnknown => 'onbekende vorm';

  @override
  String get sigilMissTooSlow => 'te traag';

  @override
  String get sigilMissSkippedDot => 'punt overgeslagen';

  @override
  String get sigilMissLeftRimEarly => 'te vroeg losgelaten';

  @override
  String get sigilMissWrongDirection => 'achterstevoren getekend';

  @override
  String get sigilMissWrongLayer => 'verkeerde schouderknop';

  @override
  String get sigilDry => 'niet genoeg lading';

  @override
  String get sigilBusy => 'vorige loopt nog';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'BAASDELEN';

  @override
  String get arenaBareCore => 'kale kern';

  @override
  String get arenaCompanions => 'GEZELLEN';

  @override
  String get arenaCharge => 'LADING';

  @override
  String get arenaChargeNormal => 'NORMAAL';

  @override
  String get arenaSpeed => 'WERELDSNELHEID';

  @override
  String get arenaDrill => 'OEFENING';

  @override
  String get arenaFreePlay => 'VRIJ SPEL';

  @override
  String get arenaFight => 'VECHT';

  @override
  String get arenaNewBoss => 'NIEUWE BAAS';

  @override
  String get arenaLeave => 'ARENA VERLATEN';

  @override
  String get arenaHint =>
      'De baas keert terug zodra hij sterft. Niets wordt hier opgeslagen.';

  @override
  String get arenaColCast => 'CAST';

  @override
  String get arenaColMiss => 'MIS';

  @override
  String get arenaColAvg => 'GEM';

  @override
  String get arenaColBest => 'BESTE';

  @override
  String get arenaColTime => 'SNELSTE';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bazen $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILS';

  @override
  String get padSchemeClassic => 'PAD: KLASSIEK';

  @override
  String get padSouthpawOn => 'LINKSHANDIG: AAN';

  @override
  String get padSouthpawOff => 'LINKSHANDIG: UIT';

  @override
  String get sigilDescHop => 'Een snelle sprong in je veegrichting';

  @override
  String get sigilDescSidestep => 'Een lange zijstap over het veld';

  @override
  String get sigilDescStrike =>
      'Uitval naar voren met drie zware schoten, dan terug';

  @override
  String get sigilDescRetreat =>
      'Terugvallen terwijl dekkingsvuur vooruit gaat';

  @override
  String get sigilDescDash =>
      'Diagonale sprint door vuur, halverwege onaantastbaar';

  @override
  String get sigilDescRoll => 'Een rolbeweging opzij, onaantastbaar';

  @override
  String get sigilDescShadow =>
      'Hang onder de dichtstbijzijnde vijand en blijf vuren';

  @override
  String get sigilDescEcho =>
      'Een schaduw herhaalt je laatste twee seconden op halve schade';

  @override
  String get sigilDescLoop => 'Looping over de top: schoten gaan onder je door';

  @override
  String get sigilDescSlalom => 'Een S-bocht over het veld met waaiervuur';

  @override
  String get sigilDescCorkscrew =>
      'Kurkentrekker vooruit, vuur rondom, onaantastbaar';

  @override
  String get sigilDescSnapshot => 'Eén zwaar schot in je veegrichting';

  @override
  String get sigilDescBroadside => 'Een salvo uit beide flanken';

  @override
  String get sigilDescVolley => 'Vijf geladen stralen vooruit';

  @override
  String get sigilDescCaltrop => 'Leg een mijn die schoten opslokt en ontploft';

  @override
  String get sigilDescFrenzy => 'Wapens vuren een paar seconden sneller';

  @override
  String get sigilDescStasis => 'Vijanden en hun schoten op halve snelheid';

  @override
  String get sigilDescHalo =>
      'Schild laadt vier keer sneller en niets komt erdoor';

  @override
  String get sigilDescRadial => 'Een ring van zestien schoten';

  @override
  String get sigilDescStorm => 'Elk wapen vuurt voluit, gratis';

  @override
  String get sigilDescPing => 'Gezellen richten hun vuur waar je veegt';

  @override
  String get sigilDescWingman => 'Roep een wingman naar de getekende flank';

  @override
  String get sigilDescHunter =>
      'Roep een jager die vooruit vliegt en doelen kiest';

  @override
  String get sigilDescWarden =>
      'Roep een wachter die de schoten voor jou opvangt';

  @override
  String get sigilDescFormation => 'Gezellen wisselen tussen breed en wig';

  @override
  String get sigilDescWhirl => 'Gezellen cirkelen om je heen en vangen schoten';

  @override
  String get sigilDescSacrifice =>
      'Gezellen duiken en ontploffen, lading terug';

  @override
  String get grimoire => 'GRIMOIRE';

  @override
  String get grimoireHint =>
      'Teken met de rechterstick. LB voor ARMS, RB voor WING, beide voor MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'kost $cost';
  }

  @override
  String get sigilUntouchable => 'onaantastbaar';

  @override
  String get lessonWatch => 'KIJK';

  @override
  String get lessonTrace => 'NATEKENEN';

  @override
  String get lessonSlow => 'LANGZAAM';

  @override
  String get lessonLive => 'VOLLE SNELHEID';

  @override
  String get lessonStreak => 'VIJF OP RIJ';

  @override
  String get lessonLearned => 'GELEERD';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Veeg met de rechterstick';

  @override
  String get hintLoop => 'Teken een cirkel: je vliegt over de schoten';

  @override
  String get hintStream => 'Knijp LT: twee of drie stralen';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'GEEN';

  @override
  String kataNext(String sigil, String secs) {
    return 'volgende $sigil over $secs s';
  }

  @override
  String get arenaGauntlet => 'UITPUTTINGSSLAG';

  @override
  String get arenaOn => 'AAN';

  @override
  String get arenaOff => 'UIT';

  @override
  String gauntletRating(int rating, int best) {
    return 'Score $rating · beste $best';
  }

  @override
  String get duelWarning => 'WAARSCHUWING';

  @override
  String get duelHintPad1 => 'Rechterstick richt en vuurt';

  @override
  String get duelHintPad2Rt =>
      'Houd RT, LB of RB: de rechterstick tekent sigils';

  @override
  String get duelHintPad2Lt =>
      'Houd LT, LB of RB: de rechterstick tekent sigils';

  @override
  String get duelHintClassic =>
      'Linkerstick vliegt · B, RB of RT vuren waar de neus wijst';

  @override
  String get duelHintKeys1 => 'Pijltjes richten en vuren · WASD vliegt';

  @override
  String get duelHintKeys2 =>
      'Spatie vuurt waar de neus wijst · numpad tekent sigils';

  @override
  String get arenaDuelBinding => 'DUELHOUDING';

  @override
  String get duelBindingRt => 'RT + STICK';

  @override
  String get duelBindingLt => 'LT + STICK';

  @override
  String get arenaDuelFrame => 'PAD VOORUIT';

  @override
  String get duelFrameNose => 'DE NEUS';

  @override
  String get duelFrameUp => 'OMHOOG';

  @override
  String get arenaDuelAimFires => 'RICHTEN VUURT';

  @override
  String get duelCutInFirst => 'BAAS CLOSE-UP: EERSTE KEER';

  @override
  String get duelCutInAlways => 'BAAS CLOSE-UP: ALTIJD';

  @override
  String get duelCutInNever => 'BAAS CLOSE-UP: NOOIT';

  @override
  String get arenaDuelDrill => 'DUELOEFENING';

  @override
  String get duelDrillOff => 'GEEN';

  @override
  String get duelDrillAim => 'RICHT EN VUUR';

  @override
  String get duelDrillAimHow => 'Richt de rechterstick op de baas en raak hem';

  @override
  String get duelDrillHold => 'HOUD DE NEUS';

  @override
  String get duelDrillHoldHow =>
      'Houd een houdingsknop en vlieg: de neus blijft staan';

  @override
  String get duelDrillDraw => 'TEKEN VOORUIT';

  @override
  String get duelDrillDrawHow =>
      'Teken in de houding een sigil richting de baas';

  @override
  String get duelDrillTurn => 'OMKEREN';

  @override
  String get duelDrillTurnHow =>
      'De baas is onder je: draai de neus en raak hem';

  @override
  String get duelDrillDone => 'KLAAR';

  @override
  String get swapHint => 'Met twee vingers vuur je je tweede wapenset af';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: sterkere schoten';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: romp gerepareerd';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount schild, laadt sneller op';
  }

  @override
  String get pickupGenerator => 'Betere generator: meer energie voor je wapens';

  @override
  String pickupCredits(String amount) {
    return '+$amount credits voor het ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Wapen-pickups verhogen het niveau: meer schade, sneller vuren';

  @override
  String get tutPickupHealth =>
      'Reparaties herstellen de romp; bij volle romp verhogen ze max HP';

  @override
  String get tutPickupShield =>
      'Het schild vangt treffers op vóór de romp en laadt zelf bij';

  @override
  String get tutPickupGenerator =>
      'De generator voedt je wapens: meer vermogen, meer wapens die vuren';

  @override
  String get tutPickupCredits =>
      'Met credits koop je wapens en upgrades in het ComCenter tussen rondes';

  @override
  String get tutBoss =>
      'BAAS! Zijn leven is de balk bovenaan. Blijf bewegen en vuren';

  @override
  String get tutLowHp =>
      'Romp bijna kapot! Een reparatie of het ComCenter helpt';

  @override
  String get tutGenStarved =>
      'Je wapens willen meer vermogen dan de generator geeft: upgrade hem';

  @override
  String get tutCanAfford =>
      'Je kunt een upgrade betalen: ga na deze ronde naar het ComCenter';

  @override
  String get tutFly =>
      'Sleep om te vliegen. Je wapens vuren zolang je vinger op het scherm is';

  @override
  String get introCollect => 'Vang de iconen die vijanden laten vallen';

  @override
  String get introShop => 'Besteed tussen rondes je credits in het ComCenter';

  @override
  String get objBoss => 'Doel: overleef de golven en versla de baas';

  @override
  String get objSurvive => 'Doel: overleef de golven';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits credits · $kills neergehaald';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Beste wapen: $weapon';
  }

  @override
  String get deathBoss =>
      'Bazen schieten hard: een sterker schild geeft je tijd';

  @override
  String get deathShield =>
      'Upgrade het schild in het ComCenter: het vangt treffers vóór de romp';

  @override
  String get deathGuns =>
      'Sterkere wapens ruimen golven op voordat ze je raken';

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
      '[↑↓] Rij   [←→] Kiezen   [ENTER] Kopen/Verbeteren/Wisselen   [DEL] Verkopen   [ESC] Doorgaan';

  @override
  String get swapHintMouse =>
      'Houd de rechtermuisknop of Shift ingedrukt om met je tweede wapens te vuren';

  @override
  String get tutFlyMouse =>
      'Beweeg de muis om te vliegen. Houd de linkerknop ingedrukt om te vuren';

  @override
  String get grimoireHintKeys =>
      'Typ de vormen op het numerieke toetsenblok of op U I O / J K L / M , . Houd Shift voor ARMS, Ctrl voor WING, beide voor MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Tik één toets van het numerieke blok: je springt die kant op';

  @override
  String get hintLoopKeys =>
      'Typ een cirkel op het numerieke blok: je vliegt over de kogels';

  @override
  String get hintStreamKeys => 'Druk op E: twee of drie stralen. Q gaat terug';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'OPNIEUW SPELEN';

  @override
  String get hintWeapon => 'Wapen';

  @override
  String get hintAction => 'Actie';

  @override
  String get hintConfirm => 'Bevestigen';

  @override
  String get hintHold => 'vasthouden';

  @override
  String get hintArea => 'Sectie';

  @override
  String get hintScroll => 'Scrollen';

  @override
  String missingCredits(String amount) {
    return '$amount credits tekort';
  }

  @override
  String get newBadge => 'NIEUW';

  @override
  String get skinOwned => 'In bezit';

  @override
  String get skinActive => 'Actief';

  @override
  String get modeEndless => 'EINDELOOS';

  @override
  String get changeSkin => 'SKIN WISSELEN';

  @override
  String get hintApplyResume => 'Gebruiken en verder';

  @override
  String get hintBack => 'Terug';

  @override
  String get hintMode => 'Modus';

  @override
  String objSigilRow(String name, int count) {
    return 'Gebruik $name $count keer op rij';
  }

  @override
  String get newSigil => 'NIEUW SIGIL';

  @override
  String lessonStart(String name) {
    return 'TRAINING: $name';
  }

  @override
  String get lessonAgain => 'LES OPNIEUW';

  @override
  String get lessonNext => 'VERDER';

  @override
  String sigilLocked(int mission) {
    return 'nog niet geleerd: na missie $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · gratis';
  }

  @override
  String practiceDone(String name) {
    return '$name: gelukt!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Linkerstick vliegt. Houd $trigger vast om te blijven vuren';
  }

  @override
  String get guideHopJax => 'Hop! Even vegen, meer niet.';

  @override
  String get guideHopMira => 'Goedkoper ontwijken bestaat niet.';

  @override
  String get guideCharge =>
      'Sigils kosten lading. Wat je generator overhoudt, vult die aan.';

  @override
  String get guideSidestepJax => 'Sidestep, een streep opzij.';

  @override
  String get guideSidestepMira => 'Een half scherm in een halve seconde.';

  @override
  String get guideDrawHop =>
      'Jouw beurt. Veeg met de rechterstick, maakt niet uit waarheen.';

  @override
  String get guideDrawHopKeys =>
      'Jouw beurt. Tik één toets van het numerieke blok, welke kant ook.';

  @override
  String get guideDrawAgain =>
      'Net niet. Volg de lijn en probeer het nog eens.';

  @override
  String get guideRulesRow => 'Nu voor het echt: drie keer op rij.';

  @override
  String get guideRulesReset =>
      'Een misser of een ander sigil ertussen, en je begint opnieuw.';

  @override
  String get guideRulesMission =>
      'De volgende missie wil er ook drie op rij. Anders kom je niet verder.';

  @override
  String get guideRulesFree =>
      'Dat zijn de regels. Tot het je lukt, kost het geen lading.';

  @override
  String get guideRulesAgain =>
      'Zelfde regels: hier, en straks weer in de volgende missie.';

  @override
  String get guideGo => 'Gaan!';

  @override
  String guideHit(int count) {
    return 'Dat is nummer $count!';
  }

  @override
  String get guideSlip => 'Een misser. Terug naar nul.';

  @override
  String get guideOther => 'Een ander sigil ertussen. Terug naar nul.';

  @override
  String get guideDoneJax => 'Drie op rij. Nu is het van jou.';

  @override
  String get guideDoneMira =>
      'In de volgende missie nog eens. Tot in het veld.';

  @override
  String get newCampaign => 'NIEUWE CAMPAGNE';

  @override
  String get newCampaignConfirm =>
      'ALLE VOORTGANG GAAT VERLOREN. DRUK NOGMAALS';

  @override
  String objLayerRow(String name, int count) {
    return 'Gebruik $count keer op rij een willekeurig $name-sigil';
  }

  @override
  String objPing(int count) {
    return 'Roep een gezel en gebruik dan $count keer op rij PING';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: schakel $count keer naar de derde versnelling';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: laat $count schoten rakelings langs je gaan';
  }

  @override
  String objChain(int count) {
    return 'FLOW: rijg $count verschillende sigils aaneen';
  }

  @override
  String get objFlowS => 'Haal FLOW S';

  @override
  String get objMega => 'Vuur een MEGA BLAST af';

  @override
  String objThrough(int count) {
    return 'Vlieg met één LOOP over $count schoten';
  }

  @override
  String get newSkill => 'NIEUWE VAARDIGHEID';

  @override
  String get campaignTeaches =>
      'De campagne leert je sigils nu één voor één. Wat je al gevlogen hebt, telt als geleerd.';

  @override
  String get guideDrawShape =>
      'Jouw beurt. Teken deze vorm met de rechterstick.';

  @override
  String get guideDrawShapeKeys =>
      'Jouw beurt. Tik de punten op het numerieke blok, van begin tot eind.';

  @override
  String guideDrawHeld(String button) {
    return 'Jouw beurt. Houd $button vast en teken.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Houd $button vast en je tekent Arms.';
  }

  @override
  String get guideArmsMira =>
      'Zelfde vorm, zelfde idee. Alleen valt hij nu aan.';

  @override
  String guideWingJax(String button) {
    return 'Houd $button vast voor de Wing-laag.';
  }

  @override
  String get guideWingMira =>
      'Je bent daar niet alleen. Wing roept gezellen op.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Knijp $button in terwijl je vuurt.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E schakelt op, Q schakelt terug.';

  @override
  String get guideOverstreamMira =>
      'Twee stralen, dan drie. Je generator betaalt ervoor.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Houd $button vast.';
  }

  @override
  String get guideFocusMira =>
      'Je vertraagt en ziet je hitbox. Schoten die net missen geven lading.';

  @override
  String get guideFlowJax => 'Flow. Nooit twee keer hetzelfde sigil.';

  @override
  String get guideFlowMira =>
      'Elk nieuw sigil verhoogt je rang: meer score, meer lading.';

  @override
  String guideBreakMira(String button) {
    return 'Toch maar niet? $button breekt een sigil af.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Houd $button vast en wacht.';
  }

  @override
  String get guideMegaMira =>
      'Schild en generator gaan in één straal. Laat los om te vuren.';

  @override
  String get guideThroughJax => 'Een truc: Loop, zo over een muur van schoten.';

  @override
  String get guideThroughMira =>
      'Elk schot onder je geeft lading. Vijf betalen een halve Loop terug.';

  @override
  String get guideFirstSJax => 'Laatste truc: de goedkoopste weg naar S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Veeg. $arms en veeg. $wing en veeg. Drie rondjes.';
  }

  @override
  String get guideFinaleJax => 'Dat was alles. Je grimoire is compleet.';

  @override
  String get guideFinaleMira =>
      'De arena en de uitputtingsslag zijn open. Laat zien wat je kunt.';

  @override
  String get guideDuelJax => 'Een baas! Dit wordt een duel.';

  @override
  String get guideDuelMira =>
      'De neus van je schip draait nu. Je richt met de rechterstick.';

  @override
  String get guideDuelMiraKeys =>
      'De neus van je schip draait nu. Je richt met de pijltjes.';

  @override
  String guideDuelDraw(String button) {
    return 'Sigil tekenen? Houd $button vast. Vooruit is waar je richt.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigils tik je zoals eerst. Vooruit is waar je richt.';

  @override
  String get guideRulesNext => 'De volgende missie wil hetzelfde van je.';

  @override
  String get guideRulesStar =>
      'In de volgende missie is het goed voor een ster. Het hoeft niet.';

  @override
  String guideGoLayer(String button) {
    return 'Gaan! Drie naar keuze met $button, op rij.';
  }

  @override
  String guideGoPing(String button) {
    return 'Roep er een op. Dan $button en vegen, drie keer op rij.';
  }

  @override
  String get guideGoGear =>
      'Helemaal indrukken, drie keer. Laat tussendoor los.';

  @override
  String get guideGoGearKeys =>
      'Drie keer naar de derde versnelling. Schakel tussendoor terug.';

  @override
  String get guideGoGraze =>
      'Houd vast, en laat drie schoten rakelings langsgaan.';

  @override
  String get guideGoChain => 'Drie verschillende, meteen na elkaar!';

  @override
  String get guideGoMega => 'Eén is genoeg. Laat maar gaan!';

  @override
  String get guideGoThrough => 'Daar komt de muur. Loop!';

  @override
  String get guideGoFirstS => 'Jouw beurt, helemaal tot S!';

  @override
  String get guideAlone => 'Er is niemand die je hoort. Roep eerst een gezel.';

  @override
  String get guideBroken => 'De ketting is gebroken. Begin opnieuw.';

  @override
  String get guideDoneSystem => 'Dat is het. Nu is het van jou.';

  @override
  String get guideStrikeJax => 'Strike, van achter naar voren!';

  @override
  String get guideStrikeMira => 'Uitvallen, drie zware schoten en weer terug.';

  @override
  String get guideRetreatJax => 'Retreat, van voren naar achter.';

  @override
  String get guideRetreatMira => 'Terugvallen, en je wapens praten door.';

  @override
  String get guideDashJax => 'Dash, van hoek naar hoek.';

  @override
  String get guideDashMira => 'Dwars door hun vuur. Halverwege onaantastbaar.';

  @override
  String get guideRollJax => 'Roll, een kwart cirkel.';

  @override
  String get guideRollMira => 'Een rol opzij. Kogels gaan zo door je heen.';

  @override
  String get guideShadowJax => 'Shadow, halve cirkel bovenlangs.';

  @override
  String get guideShadowMira =>
      'Je hangt onder de dichtstbijzijnde vijand en blijft vuren.';

  @override
  String get guideEchoJax => 'Echo, halve cirkel onderlangs.';

  @override
  String get guideEchoMira =>
      'Een schaduw herhaalt je laatste twee seconden. Dubbel vuur.';

  @override
  String get guideLoopJax => 'Loop! Eén hele cirkel.';

  @override
  String get guideLoopMira =>
      'Omhoog en eroverheen. Hun schoten gaan onder je door.';

  @override
  String get guideSlalomJax => 'Slalom: teken een Z.';

  @override
  String get guideSlalomMira =>
      'Een S-bocht over het veld, met een waaier van schoten.';

  @override
  String get guideCorkscrewJax => 'En Corkscrew, twee hele cirkels!';

  @override
  String get guideCorkscrewMira =>
      'Tollend vooruit, vuur rondom, en niets kan je raken.';

  @override
  String get guideSnapshotMira =>
      'Eén zwaar schot, precies waar je heen veegt.';

  @override
  String get guideBroadsideMira =>
      'Beide flanken vuren. Gemaakt voor zwermen van opzij.';

  @override
  String get guideVolleyJax => 'Volley, van achter naar voren.';

  @override
  String get guideVolleyMira =>
      'Vijf geladen stralen vooruit. Daar smelt elke baas van.';

  @override
  String get guideCaltropMira =>
      'Een mijn die schoten opslokt en dan ontploft.';

  @override
  String get guideFrenzyJax => 'Frenzy, een kwart cirkel.';

  @override
  String get guideFrenzyMira =>
      'Drie seconden sneller vuren. Bewaar het voor een verse golf.';

  @override
  String get guideStasisJax => 'Stasis! Halve cirkel bovenlangs.';

  @override
  String get guideStasisMira =>
      'Alles zakt naar halve snelheid. Adem, richt, ontwijk.';

  @override
  String get guideHaloJax => 'Halo, halve cirkel onderlangs.';

  @override
  String get guideHaloMira =>
      'Niets komt erdoor, en je schild laadt vier keer sneller.';

  @override
  String get guideRadialJax => 'Radial: één hele cirkel.';

  @override
  String get guideRadialMira =>
      'Zestien schoten in een ring. Omsingeld? Niet lang meer.';

  @override
  String get guideStormJax => 'En nu de grote. Storm, twee hele cirkels!';

  @override
  String get guideStormMira => 'Elk wapen voluit, en gratis. Moet je zien!';

  @override
  String get guideWingmanJax => 'Wingman! Een streep opzij.';

  @override
  String get guideWingmanMira =>
      'Er komt een wingman bij aan de kant waar je naartoe tekent.';

  @override
  String get guideHunterMira =>
      'Vliegt vooruit en schakelt doelen voor je uit.';

  @override
  String get guideWardenMira =>
      'Je bodyguard. Slokt de schoten op die voor jou zijn.';

  @override
  String get guidePingJax => 'Ping, alleen even vegen.';

  @override
  String get guidePingMira =>
      'Al je gezellen vuren op de plek die je aanwijst.';

  @override
  String get guideFormationMira =>
      'Breed om het veld te dekken, een wig om door te breken.';

  @override
  String get guideWhirlJax => 'Whirl, een hele cirkel.';

  @override
  String get guideWhirlMira =>
      'Gezellen cirkelen om je heen en slokken het vuur op.';

  @override
  String get guideSacrificeJax => 'En Sacrifice, halve cirkel onderlangs.';

  @override
  String get guideSacrificeMira =>
      'Ze duiken erin en ontploffen, en jij krijgt je lading terug.';

  @override
  String get bossFight => 'BAASGEVECHT';

  @override
  String get bossFightWon => 'ALLE BAZEN VERSLAGEN';

  @override
  String get bossFightBuild =>
      'In de volledige game bouw je zulke schepen zelf.';

  @override
  String get demoEndTitle => 'EINDE VAN DE DEMO';

  @override
  String get demoFullGame =>
      'De volledige game heeft alle 20 missies, alle skins, de arena en co-op. Je voortgang blijft behouden.';

  @override
  String get demoGetFull => 'VOLLEDIGE GAME HALEN';

  @override
  String get demoLocked => 'VOLLEDIGE GAME';
}

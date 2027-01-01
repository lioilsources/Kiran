// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ZRUŠIŤ';

  @override
  String get connect => 'PRIPOJIŤ';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Nepodarilo sa pripojiť k $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Hostiteľ bol viditeľný, ale spojenie sa nenadviazalo.\n\nHra v blízkosti potrebuje Wi-Fi peer-to-peer, ktoré iOS vypína, keď je zapnutý Osobný hotspot — vypnite hotspot na oboch zariadeniach a skúste to znova, alebo pripojte obe zariadenia k rovnakej Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Misia zlyhala — výbava a kredity zostávajú. Skúste znova z Veliteľského centra.';

  @override
  String get gameOverEndless =>
      'Obnova v Sektore 1 — výbava a kredity zostávajú';

  @override
  String get waitingForHost => 'Čaká sa na hostiteľa...';

  @override
  String get waitingForHostHint => 'Hra začne, keď bude hostiteľ pripravený';

  @override
  String get vesselLost => 'LOĎ STRATENÁ';

  @override
  String scoreValue(String score) {
    return 'Skóre: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Kredity: $credits';
  }

  @override
  String get creditsPrefix => 'Kredity: ';

  @override
  String get leaderboard => 'REBRÍČEK';

  @override
  String get achievements => 'ÚSPECHY';

  @override
  String get redeploy => 'DO BOJA';

  @override
  String get resume => 'POKRAČOVAŤ';

  @override
  String get pause => 'PAUZA';

  @override
  String get paused => 'POZASTAVENÉ';

  @override
  String get skins => 'VZHĽADY';

  @override
  String get skin => 'VZHĽAD';

  @override
  String get soundOn => 'ZVUK: ZAP';

  @override
  String get soundOff => 'ZVUK: VYP';

  @override
  String get musicOn => 'HUDBA: ZAP';

  @override
  String get musicOff => 'HUDBA: VYP';

  @override
  String get statsOn => 'ŠTATISTIKY: ZAP';

  @override
  String get statsOff => 'ŠTATISTIKY: VYP';

  @override
  String get mainMenu => 'HLAVNÉ MENU';

  @override
  String get quitToDesktop => 'UKONČIŤ NA PLOCHU';

  @override
  String get selectSkin => 'VYBERTE VZHĽAD';

  @override
  String get difficulty => 'OBTIAŽNOSŤ';

  @override
  String get language => 'JAZYK';

  @override
  String get languageAuto => 'AUTOMATICKY';

  @override
  String get difficultyEasy => 'ĽAHKÁ';

  @override
  String get difficultyNormal => 'NORMÁLNA';

  @override
  String get difficultyHard => 'ŤAŽKÁ';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'KAMPAŇ';

  @override
  String get quit => 'KONIEC';

  @override
  String get restorePurchases => 'OBNOVIŤ NÁKUPY';

  @override
  String get locked => 'ZAMKNUTÉ';

  @override
  String get mainMenuTooltip => 'Hlavné menu';

  @override
  String nodeLevel(int level) {
    return 'ÚROVEŇ $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'ÚROVEŇ $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint =>
      'Zamknuté. Najprv dokončite predchádzajúci uzol.';

  @override
  String get flyAgain => 'LETIEŤ ZNOVA';

  @override
  String get launch => 'ŠTART';

  @override
  String zoneLabel(int zone) {
    return 'ZÓNA $zone';
  }

  @override
  String get objectiveStar => 'HVIEZDA';

  @override
  String get continueButton => 'POKRAČOVAŤ';

  @override
  String get replayNode => 'ZOPAKOVAŤ UZOL';

  @override
  String get retry => 'ZNOVA';

  @override
  String get nodeCleared => 'UZOL SPLNENÝ';

  @override
  String get nodeFailed => 'UZOL NESPLNENÝ';

  @override
  String get weaponTierUnlocked => 'ODOMKNUTÁ ÚROVEŇ ZBRANÍ';

  @override
  String get onSaleInComCenter => 'Na predaj vo Veliteľskom centre.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: darček, čaká v hangári.';
  }

  @override
  String get requiredTasksHint =>
      'O uzle rozhodujú povinné úlohy. Leťte ho znova — čo ste získali, vám zostane.';

  @override
  String get objClear => 'Vyčistite sektor';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostreľte $count nepriateľov',
      many: 'Zostreľte $count nepriateľa',
      few: 'Zostreľte $count nepriateľov',
      one: 'Zostreľte 1 nepriateľa',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Neutrpte žiadne poškodenie trupu';

  @override
  String objHull(int percent) {
    return 'Dokončite s trupom nad $percent %';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zničte $count nepriateľov zbraňou $weapon',
      many: 'Zničte $count nepriateľa zbraňou $weapon',
      few: 'Zničte $count nepriateľov zbraňou $weapon',
      one: 'Zničte 1 nepriateľa zbraňou $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zničte $count nepriateľov bočnými zbraňami',
      many: 'Zničte $count nepriateľa bočnými zbraňami',
      few: 'Zničte $count nepriateľov bočnými zbraňami',
      one: 'Zničte 1 nepriateľa bočnými zbraňami',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Odštartujte so zbraňou $weapon vpredu';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Odštartujte so zbraňou $weapon na boku';
  }

  @override
  String get objBuySideGun => 'Kúpte bočnú zbraň vo Veliteľskom centre';

  @override
  String objUpgradeGenerator(int level) {
    return 'Vylepšite generátor na úroveň $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Vylepšite prednú zbraň na úroveň $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Vylepšite bočnú zbraň na úroveň $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chyťte $count bonusov',
      many: 'Chyťte $count bonusu',
      few: 'Chyťte $count bonusy',
      one: 'Chyťte 1 bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zničte $count celých formácií',
      many: 'Zničte $count celej formácie',
      few: 'Zničte $count celé formácie',
      one: 'Zničte 1 celú formáciu',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Nenarazte do žiadneho asteroidu';

  @override
  String objUnderTime(int seconds) {
    return 'Dokončite do $seconds s';
  }

  @override
  String get objStripBoss => 'Zničte všetky časti bossa pred jadrom';

  @override
  String get joinCoopTitle => 'Pripojiť sa ku co-opu';

  @override
  String get cannotSearchNetwork => 'V tejto sieti nemožno hľadať';

  @override
  String get joinHintNearby =>
      'Rovnaká Wi-Fi funguje na každom zariadení. iPhone, iPad a Mac sa nájdu aj v blízkosti bez nej — s vypnutým Osobným hotspotom na oboch.';

  @override
  String get joinHintWifi =>
      'Obaja hráči musia byť na rovnakej Wi-Fi — funguje aj Osobný hotspot.';

  @override
  String noHostsYet(String hint) {
    return 'Zatiaľ žiadni hostitelia. $hint';
  }

  @override
  String get lookingForHosts =>
      'Hľadajú sa hostitelia na tejto Wi-Fi a v blízkosti…';

  @override
  String get hostNearby => 'V blízkosti · Bluetooth / Wi-Fi peer-to-peer';

  @override
  String hostSameWifi(String address) {
    return '$address · rovnaká Wi-Fi';
  }

  @override
  String get enterIpManually => 'Zadať IP ručne';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'ŠT';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — CHRÁNENÝ ŠTÍTOM';
  }

  @override
  String get bossPartTurret => 'Veža';

  @override
  String get bossPartShieldPod => 'Štítový modul';

  @override
  String get bossPartThruster => 'Motor';

  @override
  String get bossPartCannon => 'Kanón';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sektor $level — Neznámy vesmír';
  }

  @override
  String get player2Joined => 'Hráč 2 sa pripojil!';

  @override
  String get player2Disconnected => 'Hráč 2 sa odpojil';

  @override
  String get hostDisconnected => 'Hostiteľ sa odpojil';

  @override
  String maxLevelSold(String amount) {
    return 'Max. úroveň! Predané za \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Odomknutá úroveň zbrane $tier';
  }

  @override
  String get cheatsEnabled => 'Cheaty zapnuté';

  @override
  String get cheatsDisabled => 'Cheaty vypnuté';

  @override
  String get cheatsMaxed => 'CHEAT: kredity na maxime, všetky zbrane odomknuté';

  @override
  String get cheats => 'CHEATY';

  @override
  String get maxCredits => 'MAX. KREDITY';

  @override
  String get sectionStats => 'ŠTATISTIKY';

  @override
  String get sectionLoadout => 'VÝBAVA';

  @override
  String levelShort(int level) {
    return 'Úr.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'VYL';

  @override
  String get sell => 'PREDAŤ';

  @override
  String get buy => 'KÚPIŤ';

  @override
  String get commandCenter => 'VELITEĽSKÉ CENTRUM';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'SKÓRE';

  @override
  String get nextWeapon => 'ĎALŠIA ZBRAŇ';

  @override
  String pointsValue(String points) {
    return '$points b.';
  }

  @override
  String get slotFront => 'Predok';

  @override
  String get slotLeft => 'Vľavo';

  @override
  String get slotRight => 'Vpravo';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Štít';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'SPUSTIŤ MISIU';

  @override
  String get startMission => 'ZAČAŤ MISIU';

  @override
  String get continueMission => 'POKRAČOVAŤ V MISII';

  @override
  String get padControlsHint =>
      '[↑↓] Riadok   [←→] Výber   [A] Kúpiť/Vylepšiť/Prepnúť   [X/Y] Predať   [OPTIONS] Pokračovať v misii';

  @override
  String get host => 'HOSTIŤ';

  @override
  String hostingAs(String name) {
    return 'HOSTÍTE ako $name';
  }

  @override
  String get join => 'PRIPOJIŤ';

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
  String get overload => 'PREŤAŽENIE';

  @override
  String weaponOff(String weapon) {
    return '$weapon VYP — slabý generátor';
  }

  @override
  String unlocksAt(String points) {
    return 'Odomkne sa pri $points b.';
  }

  @override
  String joinConnecting(String target) {
    return 'Pripája sa k $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Hostiteľ neodpovedal: $reason.\n\nObaja hráči musia byť na rovnakej Wi-Fi (funguje aj Osobný hotspot) a hostiteľ musí stlačiť HOSTIŤ. Skontrolujte adresu a skúste to znova.';
  }

  @override
  String get lanJoinNoAnswer => 'bez odpovede';

  @override
  String objBossUnder(int seconds) {
    return 'Zničte jadro bossa do $seconds s od jeho príchodu';
  }

  @override
  String get sectionHangar => 'HANGÁR';

  @override
  String get sectionVault => 'TREZOR';

  @override
  String get rackSide => 'Bok';

  @override
  String get rackHull => 'Trup';

  @override
  String get rarityCommon => 'BEŽNÝ';

  @override
  String get rarityRare => 'VZÁCNY';

  @override
  String get rarityMythic => 'MÝTICKÝ';

  @override
  String get curse => 'KLIATBA';

  @override
  String get modFit => 'OSADIŤ';

  @override
  String get modUnfit => 'VYBRAŤ';

  @override
  String get modForge => 'KOVÁČSTVO';

  @override
  String get forgeHint => 'Vyberte 3 jednej vzácnosti a ukujte 1 vyššej';

  @override
  String get vaultEmpty =>
      'Zatiaľ žiadne mody. Dokončite uzol na všetky hviezdy, porazte bossa rýchlo alebo zostreľte bossa v nekonečnom režime.';

  @override
  String modNeeds(String families) {
    return 'Funguje s: $families';
  }

  @override
  String get modRackFull => 'Stojan je plný';

  @override
  String get modAlreadyFitted => 'Už je osadený';

  @override
  String get modWrongRack => 'Nehodí sa do tohto stojana';

  @override
  String modsSpilled(int n) {
    return 'Modov späť v trezore: $n';
  }

  @override
  String get hullLocked => 'Zamknutý';

  @override
  String hullUnlockBoss(int n) {
    return 'Porazte bossa kampane $n';
  }

  @override
  String get hullUnlockFinish => 'Dokončite kampaň alebo dosiahnite sektor 30';

  @override
  String get statAgility => 'OBR';

  @override
  String get statHitbox => 'ZÁS';

  @override
  String get perkNone => 'Sériová loď';

  @override
  String get perkAfterimage => 'Stojte na mieste: strely ×1,5';

  @override
  String get perkBulwark => 'Poškodenie za štítom je polovičné';

  @override
  String get perkOverclock =>
      'Strieľa zo zbraní až do 130 % kapacity, pomalšie';

  @override
  String get perkBattery => 'Letí s vami bezplatný bojový dron';

  @override
  String get rewardTitle => 'ODMENA';

  @override
  String newHull(String name) {
    return 'Nový trup: $name';
  }

  @override
  String get socketEmpty => 'prázdne';

  @override
  String fxStreams(int n) {
    return 'Paralelné prúdy: $n';
  }

  @override
  String fxFan(int n) {
    return 'Vejár striel: $n';
  }

  @override
  String fxSalvo(int n) {
    return 'Salva $n striel';
  }

  @override
  String fxFireRate(String x) {
    return 'Kadencia ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Poškodenie ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Rýchlosť striel ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Veľkosť striel ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Spotreba energie ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Navádzanie +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Prestrelí ciele: $n';
  }

  @override
  String get fxPierceAll => 'Prestrelí všetko';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % šanca na poškodenie ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Kritické zásahy ×$x na bossov';
  }

  @override
  String fxFork(int n) {
    return 'Zostrely rozprášia strely: $n';
  }

  @override
  String get fxChain => 'Rozprášené strely sa rozprášia znova';

  @override
  String get fxSplit => 'Pri zásahu sa rozdelí na dve';

  @override
  String get fxFrost => 'Zásahy spomaľujú nepriateľov';

  @override
  String get fxCrossfire => 'Bočné zbrane mieria dovnútra';

  @override
  String get fxRearguard => 'Bočné zbrane strieľajú aj dozadu';

  @override
  String get fxOrbit => 'Strely sa vlnia';

  @override
  String fxBounce(int n) {
    return 'Odráža sa od stien $n×';
  }

  @override
  String get fxBounceTop => '…aj od vrchu';

  @override
  String get fxOverdrive => 'Strieľa na dlh energie';

  @override
  String get fxReactor => 'Preťažené zbrane stále strieľajú, pomaly';

  @override
  String fxGenPower(String x) {
    return 'Nabíjanie generátora ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Kapacita generátora ×$x';
  }

  @override
  String get fxSurge => 'Plný generátor: strely ×2';

  @override
  String fxSiphon(int pct) {
    return 'Zostrely doplnia $pct % energie';
  }

  @override
  String fxHp(String x) {
    return 'Trup ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Štít ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Regenerácia štítu ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Zostrely liečia $n HP';
  }

  @override
  String get fxMagnet => 'Priťahuje bonusy';

  @override
  String get fxMagnetAll => 'Priťahuje každý bonus';

  @override
  String fxReflect(int pct) {
    return '$pct % striel sa od štítu odrazí späť';
  }

  @override
  String get fxReflectGuided => 'Odrazené strely sa navádzajú';

  @override
  String fxGhost(String sec) {
    return 'Nedotknuteľný $sec s po zásahu trupu';
  }

  @override
  String get fxNova => 'Prasknutý štít: výbuch cez celú obrazovku';

  @override
  String fxAgility(String x) {
    return 'Obratnosť ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Zásahová zóna ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Kredity ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Skóre ×$x';
  }

  @override
  String get fxSatellite => 'Letí s vami bojový dron';

  @override
  String get fxTimewarp => 'Zásah trupu spomalí čas';

  @override
  String get fxGambler => 'Každá strela je náhodná zbraň';

  @override
  String get vaultAll => 'VŠETKO';

  @override
  String get sigilMissUnknown => 'neznámy tvar';

  @override
  String get sigilMissTooSlow => 'príliš pomaly';

  @override
  String get sigilMissSkippedDot => 'vynechaný bod';

  @override
  String get sigilMissLeftRimEarly => 'pustené príliš skoro';

  @override
  String get sigilMissWrongDirection => 'nakreslené opačne';

  @override
  String get sigilMissWrongLayer => 'nesprávne bočné tlačidlo';

  @override
  String get sigilDry => 'nedostatok náboja';

  @override
  String get sigilBusy => 'predchádzajúci ešte beží';

  @override
  String get arena => 'ARÉNA';

  @override
  String get arenaBossParts => 'ČASTI BOSSA';

  @override
  String get arenaBareCore => 'holé jadro';

  @override
  String get arenaCompanions => 'SPOLOČNÍCI';

  @override
  String get arenaCharge => 'NÁBOJ';

  @override
  String get arenaChargeNormal => 'NORMÁLNY';

  @override
  String get arenaSpeed => 'RÝCHLOSŤ SVETA';

  @override
  String get arenaDrill => 'CVIČENIE';

  @override
  String get arenaFreePlay => 'VOĽNÁ HRA';

  @override
  String get arenaFight => 'BOJ';

  @override
  String get arenaNewBoss => 'NOVÝ BOSS';

  @override
  String get arenaLeave => 'OPUSTIŤ ARÉNU';

  @override
  String get arenaHint => 'Boss sa vráti hneď, ako zomrie. Nič sa tu neukladá.';

  @override
  String get arenaColCast => 'POUŽITIA';

  @override
  String get arenaColMiss => 'CHYBY';

  @override
  String get arenaColAvg => 'PRIEMER';

  @override
  String get arenaColBest => 'NAJLEPŠIE';

  @override
  String get arenaColTime => 'NAJRÝCHLEJŠIE';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bossovia $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'OVLÁDAČ: SIGILY';

  @override
  String get padSchemeClassic => 'OVLÁDAČ: KLASIKA';

  @override
  String get padSouthpawOn => 'ĽAVÁK: ZAP';

  @override
  String get padSouthpawOff => 'ĽAVÁK: VYP';

  @override
  String get sigilDescHop => 'Rýchly skok v smere švihu';

  @override
  String get sigilDescSidestep => 'Dlhý úkrok naprieč poľom';

  @override
  String get sigilDescStrike => 'Výpad vpred s tromi ťažkými strelami a späť';

  @override
  String get sigilDescRetreat => 'Ústup, zatiaľ čo krycia paľba letí vpred';

  @override
  String get sigilDescDash => 'Šikmý prienik paľbou, v polovici nezraniteľný';

  @override
  String get sigilDescRoll => 'Výkrut do strany, nezraniteľný';

  @override
  String get sigilDescShadow =>
      'Zaves sa pod najbližšieho nepriateľa a strieľaj';

  @override
  String get sigilDescEcho =>
      'Tieň zopakuje tvoje posledné dve sekundy za polovičné poškodenie';

  @override
  String get sigilDescLoop => 'Looping cez vrch: strely prejdú pod tebou';

  @override
  String get sigilDescSlalom =>
      'Esovitá krivka naprieč poľom s vejárovou paľbou';

  @override
  String get sigilDescCorkscrew =>
      'Vývrtka vpred so streľbou dookola, nezraniteľný';

  @override
  String get sigilDescSnapshot => 'Jedna ťažká strela v smere švihu';

  @override
  String get sigilDescBroadside => 'Salva z oboch bokov';

  @override
  String get sigilDescVolley => 'Päť nabitých lúčov vpred';

  @override
  String get sigilDescCaltrop => 'Odhoď mínu, ktorá pohltí strely a vybuchne';

  @override
  String get sigilDescFrenzy => 'Zbrane na pár sekúnd strieľajú rýchlejšie';

  @override
  String get sigilDescStasis => 'Nepriatelia a ich strely spomalia na polovicu';

  @override
  String get sigilDescHalo =>
      'Štít sa nabíja štyrikrát rýchlejšie a nič neprejde';

  @override
  String get sigilDescRadial => 'Kruh šestnástich striel';

  @override
  String get sigilDescStorm => 'Všetky zbrane naplno, zadarmo';

  @override
  String get sigilDescPing => 'Spoločníci sústredia paľbu v smere švihu';

  @override
  String get sigilDescWingman => 'Privolaj krídelníka na bok, kam si kreslil';

  @override
  String get sigilDescHunter =>
      'Privolaj lovca, ktorý letí vpred a vyberá ciele';

  @override
  String get sigilDescWarden => 'Privolaj strážcu, ktorý chytá strely za teba';

  @override
  String get sigilDescFormation =>
      'Spoločníci prepínajú medzi širokou a klinom';

  @override
  String get sigilDescWhirl => 'Spoločníci krúžia okolo teba a pohlcujú strely';

  @override
  String get sigilDescSacrifice =>
      'Spoločníci sa vrhnú a vybuchnú, vrátia náboj';

  @override
  String get grimoire => 'GRIMOÁR';

  @override
  String get grimoireHint =>
      'Kresli pravou páčkou. LB pre ZBRANE, RB pre KRÍDLO, obe pre MEGA VÝBUCH.';

  @override
  String sigilCost(int cost) {
    return 'cena $cost';
  }

  @override
  String get sigilUntouchable => 'nezraniteľný';

  @override
  String get lessonWatch => 'POZERAJ';

  @override
  String get lessonTrace => 'OBKRESLI';

  @override
  String get lessonSlow => 'POMALY';

  @override
  String get lessonLive => 'PLNÁ RÝCHLOSŤ';

  @override
  String get lessonStreak => 'PÄŤ ZA SEBOU';

  @override
  String get lessonLearned => 'NAUČENÉ';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Švihni pravou páčkou';

  @override
  String get hintLoop => 'Nakresli kruh: preletíš nad strelami';

  @override
  String get hintStream => 'Stlač LT: dva alebo tri prúdy';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'ŽIADNA';

  @override
  String kataNext(String sigil, String secs) {
    return 'ďalší $sigil o $secs s';
  }

  @override
  String get arenaGauntlet => 'SKÚŠKA';

  @override
  String get arenaOn => 'ZAP';

  @override
  String get arenaOff => 'VYP';

  @override
  String gauntletRating(int rating, int best) {
    return 'Hodnotenie $rating · najlepšie $best';
  }

  @override
  String get duelWarning => 'POZOR';

  @override
  String get duelHintPad1 => 'Pravá páčka mieri a strieľa';

  @override
  String get duelHintPad2Rt => 'Drž RT, LB alebo RB: pravá páčka kreslí sigily';

  @override
  String get duelHintPad2Lt => 'Drž LT, LB alebo RB: pravá páčka kreslí sigily';

  @override
  String get duelHintClassic =>
      'Ľavá páčka letí · B, RB alebo RT strieľajú, kam mieri nos';

  @override
  String get duelHintKeys1 => 'Šípky mieria a strieľajú · WASD letí';

  @override
  String get duelHintKeys2 =>
      'Medzerník strieľa, kam mieri nos · numerická klávesnica kreslí sigily';

  @override
  String get arenaDuelBinding => 'DUELOVÝ POSTOJ';

  @override
  String get duelBindingRt => 'RT + PÁČKA';

  @override
  String get duelBindingLt => 'LT + PÁČKA';

  @override
  String get arenaDuelFrame => 'VPRED NA OVLÁDAČI';

  @override
  String get duelFrameNose => 'NOS';

  @override
  String get duelFrameUp => 'HORE';

  @override
  String get arenaDuelAimFires => 'MIERENIE STRIEĽA';

  @override
  String get duelCutInFirst => 'ZÁBER NA BOSSA: PRVÝKRÁT';

  @override
  String get duelCutInAlways => 'ZÁBER NA BOSSA: VŽDY';

  @override
  String get duelCutInNever => 'ZÁBER NA BOSSA: NIKDY';

  @override
  String get arenaDuelDrill => 'DUELOVÝ VÝCVIK';

  @override
  String get duelDrillOff => 'ŽIADNY';

  @override
  String get duelDrillAim => 'MIER A STREĽ';

  @override
  String get duelDrillAimHow => 'Namier pravú páčku na bossa a zasiahni ho';

  @override
  String get duelDrillHold => 'DRŽ NOS';

  @override
  String get duelDrillHoldHow =>
      'Drž tlačidlo postoja a leť: nos zostane na mieste';

  @override
  String get duelDrillDraw => 'KRESLI VPRED';

  @override
  String get duelDrillDrawHow => 'V postoji nakresli sigil smerom k bossovi';

  @override
  String get duelDrillTurn => 'OTOČ SA';

  @override
  String get duelDrillTurnHow => 'Boss je pod tebou: otoč nos a zasiahni ho';

  @override
  String get duelDrillDone => 'HOTOVO';

  @override
  String get swapHint => 'Dvoma prstami strieľaš druhou sadou zbraní';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: silnejšia streľba';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: trup opravený';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount štítu, rýchlejšie sa dobíja';
  }

  @override
  String get pickupGenerator => 'Silnejší generátor: viac energie pre zbrane';

  @override
  String pickupCredits(String amount) {
    return '+$amount kreditov na nákupy v ComCenteri';
  }

  @override
  String get tutPickupWeapon =>
      'Zbraňové power-upy zvyšujú úroveň zbrane: viac poškodenia, rýchlejšia paľba';

  @override
  String get tutPickupHealth =>
      'Opravy opravia trup; keď si v kondícii, zvýšia aj maximum HP';

  @override
  String get tutPickupShield =>
      'Štít chytá zásahy skôr než trup a sám sa dobíja';

  @override
  String get tutPickupGenerator =>
      'Generátor napája zbrane: viac energie udrží v paľbe viac zbraní';

  @override
  String get tutPickupCredits =>
      'Za kredity kúpiš zbrane a vylepšenia v ComCenteri medzi kolami';

  @override
  String get tutBoss => 'BOSS! Jeho zdravie je lišta hore. Hýb sa a strieľaj';

  @override
  String get tutLowHp => 'Trup je na dne! Opraví ho oprava alebo ComCenter';

  @override
  String get tutGenStarved =>
      'Zbrane chcú viac energie, než dá generátor: vylepši ho';

  @override
  String get tutCanAfford =>
      'Máš na vylepšenie: po tomto kole zájdi do ComCentra';

  @override
  String get tutFly => 'Ťahaj prstom a leť. Zbrane strieľajú, kým držíš prst';

  @override
  String get introCollect => 'Chytaj ikony, ktoré padajú z nepriateľov';

  @override
  String get introShop => 'Medzi kolami minieš kredity v ComCenteri';

  @override
  String get objBoss => 'Cieľ: prežiť vlny a poraziť bossa';

  @override
  String get objSurvive => 'Cieľ: prežiť vlny';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits kreditov · $kills zostrelov';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Najlepšia zbraň: $weapon';
  }

  @override
  String get deathBoss => 'Strely bossa bolia: silnejší štít ti kúpi čas';

  @override
  String get deathShield =>
      'Vylepši štít v ComCenteri: chytá zásahy skôr než trup';

  @override
  String get deathGuns => 'Silnejšie zbrane zmetú vlny skôr, než ti ublížia';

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
      '[↑↓] Riadok   [←→] Výber   [ENTER] Kúpiť/Vylepšiť/Prepnúť   [DEL] Predať   [ESC] Pokračovať';

  @override
  String get swapHintMouse =>
      'Drž pravé tlačidlo myši alebo Shift a strieľaš druhou sadou zbraní';

  @override
  String get tutFlyMouse => 'Hýb myšou a leť. Drž ľavé tlačidlo a strieľaš';

  @override
  String get grimoireHintKeys =>
      'Píš tvary na numerickej klávesnici alebo na U I O / J K L / M , . Drž Shift pre ARMS, Ctrl pre WING, oba pre MEGA BLAST.';

  @override
  String get hintHopKeys => 'Ťukni na jeden kláves numpadu: skočíš tým smerom';

  @override
  String get hintLoopKeys => 'Napíš na numpade kruh: preletíš ponad strely';

  @override
  String get hintStreamKeys => 'Stlač E: dva alebo tri prúdy. Q uberie';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'HRAŤ ZNOVA';

  @override
  String get hintWeapon => 'Zbraň';

  @override
  String get hintAction => 'Akcia';

  @override
  String get hintConfirm => 'Potvrdiť';

  @override
  String get hintHold => 'podržať';

  @override
  String get hintArea => 'Oblasť';

  @override
  String get hintScroll => 'Posun';

  @override
  String missingCredits(String amount) {
    return 'Chýba $amount kreditov';
  }

  @override
  String get newBadge => 'NOVÉ';

  @override
  String get skinOwned => 'Vlastníš';

  @override
  String get skinActive => 'Aktívny';

  @override
  String get modeEndless => 'NEKONEČNÁ';

  @override
  String get changeSkin => 'ZMENIŤ SKIN';

  @override
  String get hintApplyResume => 'Použiť a pokračovať';

  @override
  String get hintBack => 'Späť';

  @override
  String get hintMode => 'Režim';

  @override
  String objSigilRow(String name, int count) {
    return 'Použite $name $count× za sebou';
  }

  @override
  String get newSigil => 'NOVÝ SIGIL';

  @override
  String lessonStart(String name) {
    return 'VÝCVIK: $name';
  }

  @override
  String get lessonAgain => 'ZOPAKOVAŤ LEKCIU';

  @override
  String get lessonNext => 'ĎALEJ';

  @override
  String sigilLocked(int mission) {
    return 'ešte nenaučené: až po misii $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · zadarmo';
  }

  @override
  String practiceDone(String name) {
    return '$name: splnené!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Ľavou páčkou letíš. Drž $trigger a strieľaš bez prestávky';
  }

  @override
  String get guideHopJax => 'Hop! Len švihnutie, nič viac.';

  @override
  String get guideHopMira => 'Lacnejší úhyb neexistuje.';

  @override
  String get guideCharge =>
      'Sigily stoja náboj. Dopĺňa ho prebytok z generátora.';

  @override
  String get guideSidestepJax => 'Sidestep, čiara naprieč.';

  @override
  String get guideSidestepMira => 'Pol obrazovky za pol sekundy.';

  @override
  String get guideDrawHop => 'Teraz ty. Švihni pravou páčkou, kam len chceš.';

  @override
  String get guideDrawHopKeys =>
      'Teraz ty. Ťukni na jeden kláves numpadu, smer je na tebe.';

  @override
  String get guideDrawAgain => 'Ešte nie. Drž sa čiary a skús to znova.';

  @override
  String get guideRulesRow => 'Teraz naostro: trikrát za sebou.';

  @override
  String get guideRulesReset =>
      'Keď sa pomýliš alebo nakreslíš iný sigil, ideš od nuly.';

  @override
  String get guideRulesMission =>
      'Aj ďalšia misia chce tri za sebou. Bez nich ťa ďalej nepustí.';

  @override
  String get guideRulesFree =>
      'Také sú pravidlá. Kým to nesplníš, nestojí ťa to náboj.';

  @override
  String get guideRulesAgain => 'Pravidlá poznáš: platia tu aj v ďalšej misii.';

  @override
  String get guideGo => 'Do toho!';

  @override
  String guideHit(int count) {
    return 'Máš $count!';
  }

  @override
  String get guideSlip => 'Nevyšlo to. Späť na nulu.';

  @override
  String get guideOther => 'Medzitým iný sigil. Späť na nulu.';

  @override
  String get guideDoneJax => 'Tri za sebou. Je tvoj.';

  @override
  String get guideDoneMira => 'V ďalšej misii to isté. Vidíme sa v boji.';

  @override
  String get newCampaign => 'NOVÁ KAMPAŇ';

  @override
  String get newCampaignConfirm => 'CELÝ POSTUP SA ZMAŽE. STLAČTE ZNOVA';

  @override
  String objLayerRow(String name, int count) {
    return 'Použite ľubovoľný sigil $name $count× za sebou';
  }

  @override
  String objPing(int count) {
    return 'Privolajte spoločníka a použite PING $count× za sebou';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: zaraďte $count× tretí stupeň';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: nechajte sa $count× tesne minúť strelou';
  }

  @override
  String objChain(int count) {
    return 'FLOW: nadviažte $count rôzne sigily';
  }

  @override
  String get objFlowS => 'Dosiahnite FLOW S';

  @override
  String get objMega => 'Vypáľte MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Jeden LOOP ponad strely: $count naraz';
  }

  @override
  String get newSkill => 'NOVÁ ZRUČNOSŤ';

  @override
  String get campaignTeaches =>
      'Kampaň teraz učí sigily po jednom. Čo už máš odlietané, platí ako naučené.';

  @override
  String get guideDrawShape => 'Teraz ty. Nakresli tento tvar pravou páčkou.';

  @override
  String get guideDrawShapeKeys =>
      'Teraz ty. Vyťukaj jeho body na numpade, od kraja po kraj.';

  @override
  String guideDrawHeld(String button) {
    return 'Teraz ty. Drž $button a nakresli to.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Drž $button a kreslíš Arms.';
  }

  @override
  String get guideArmsMira => 'Rovnaký tvar, rovnaký zámer. Teraz však útočí.';

  @override
  String guideWingJax(String button) {
    return 'Drž $button a si vo vrstve Wing.';
  }

  @override
  String get guideWingMira =>
      'Nikto tu nemusí letieť sólo. Wing volá spoločníkov.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Pri streľbe stláčaj $button.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E radí nahor, Q nadol.';

  @override
  String get guideOverstreamMira =>
      'Dva prúdy, potom tri. Platí ich tvoj generátor.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Drž $button.';
  }

  @override
  String get guideFocusMira =>
      'Spomalíš a uvidíš svoj hitbox. Strely tesne vedľa dávajú náboj.';

  @override
  String get guideFlowJax => 'Flow. Nikdy nie dvakrát ten istý sigil.';

  @override
  String get guideFlowMira =>
      'Každý ďalší dvíha známku: viac bodov, viac náboja.';

  @override
  String guideBreakMira(String button) {
    return 'Zmena plánu? $button sigil utne.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Drž $button a čakaj.';
  }

  @override
  String get guideMegaMira =>
      'Štít aj generátor idú do jedného lúča. Pusti a vypáliš.';

  @override
  String get guideThroughJax => 'Trik: Loop rovno ponad stenu striel.';

  @override
  String get guideThroughMira =>
      'Každá strela pod tebou dáva náboj. Päť vráti pol ceny za Loop.';

  @override
  String get guideFirstSJax => 'Posledný trik: najlacnejšia cesta na S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Švih. $arms a švih. $wing a švih. Trikrát dokola.';
  }

  @override
  String get guideFinaleJax => 'To je všetko. Tvoj grimoár je úplný.';

  @override
  String get guideFinaleMira =>
      'Aréna aj skúška sú otvorené. Bež sa predviesť.';

  @override
  String get guideDuelJax => 'Boss! Toto je duel.';

  @override
  String get guideDuelMira => 'Nos lode sa teraz otáča. Mieriš pravou páčkou.';

  @override
  String get guideDuelMiraKeys => 'Nos lode sa teraz otáča. Mieriš šípkami.';

  @override
  String guideDuelDraw(String button) {
    return 'Na sigil podrž $button. Vpred je tam, kam mieriš.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigily ťukáš ako predtým. Vpred je tam, kam mieriš.';

  @override
  String get guideRulesNext => 'Ďalšia misia chce od teba to isté.';

  @override
  String get guideRulesStar => 'V ďalšej misii je to hviezda, nie povinnosť.';

  @override
  String guideGoLayer(String button) {
    return 'Do toho! Tri ľubovoľné s $button, za sebou.';
  }

  @override
  String guideGoPing(String button) {
    return 'Privolaj parťáka. Potom $button a švih, trikrát za sebou.';
  }

  @override
  String get guideGoGear => 'Až na doraz, trikrát. Medzitým pusti.';

  @override
  String get guideGoGearKeys => 'Na tretí stupeň, trikrát. Medzitým podraď.';

  @override
  String get guideGoGraze =>
      'Drž ho a nechaj tri strely preletieť tesne vedľa.';

  @override
  String get guideGoChain => 'Tri rôzne, hneď po sebe!';

  @override
  String get guideGoMega => 'Jeden stačí. Páľ!';

  @override
  String get guideGoThrough => 'Stena letí. Loop!';

  @override
  String get guideGoFirstS => 'Teraz ty, až na S!';

  @override
  String get guideAlone => 'Nemá ťa kto počuť. Najprv privolaj spoločníka.';

  @override
  String get guideBroken => 'Reťaz sa pretrhla. Začni znova.';

  @override
  String get guideDoneSystem => 'To je ono. Už je to tvoje.';

  @override
  String get guideStrikeJax => 'Strike, zozadu dopredu!';

  @override
  String get guideStrikeMira => 'Výpad, tri ťažké strely a zase späť.';

  @override
  String get guideRetreatJax => 'Retreat, spredu dozadu.';

  @override
  String get guideRetreatMira => 'Cúvaš a zbrane hovoria ďalej.';

  @override
  String get guideDashJax => 'Dash, z rohu do rohu.';

  @override
  String get guideDashMira => 'Rovno cez ich paľbu. V polovici ťa nič netrafí.';

  @override
  String get guideRollJax => 'Roll, štvrťkruh.';

  @override
  String get guideRollMira => 'Výkrut. Strely prejdú rovno cez teba.';

  @override
  String get guideShadowJax => 'Shadow, polkruh vrchom.';

  @override
  String get guideShadowMira =>
      'Drží ťa pod najbližším nepriateľom a páliš ďalej.';

  @override
  String get guideEchoJax => 'Echo, polkruh spodom.';

  @override
  String get guideEchoMira =>
      'Tieň zopakuje tvoje posledné dve sekundy. Dvojnásobná paľba.';

  @override
  String get guideLoopJax => 'Loop! Jeden celý kruh.';

  @override
  String get guideLoopMira => 'Hore a ponad. Ich strely preletia pod tebou.';

  @override
  String get guideSlalomJax => 'Slalom: nakresli Z.';

  @override
  String get guideSlalomMira => 'Esíčko cez celé pole a k tomu vejár striel.';

  @override
  String get guideCorkscrewJax => 'A Corkscrew, dva celé kruhy!';

  @override
  String get guideCorkscrewMira =>
      'Vývrtka vpred, paľba všade okolo a nič ťa netrafí.';

  @override
  String get guideSnapshotMira => 'Jedna ťažká strela presne tam, kam švihneš.';

  @override
  String get guideBroadsideMira =>
      'Pália oba boky. Ako stvorené na roje zo strán.';

  @override
  String get guideVolleyJax => 'Volley, zozadu dopredu.';

  @override
  String get guideVolleyMira => 'Päť nabitých lúčov vpred. Toto taví bossov.';

  @override
  String get guideCaltropMira => 'Mína, ktorá hltá strely a potom vybuchne.';

  @override
  String get guideFrenzyJax => 'Frenzy, štvrťkruh.';

  @override
  String get guideFrenzyMira =>
      'Tri sekundy rýchlejšej paľby. Šetri si ho na novú vlnu.';

  @override
  String get guideStasisJax => 'Stasis! Polkruh vrchom.';

  @override
  String get guideStasisMira =>
      'Všetko spomalí na polovicu. Nadýchni sa, zamier, uhni.';

  @override
  String get guideHaloJax => 'Halo, polkruh spodom.';

  @override
  String get guideHaloMira =>
      'Nič neprejde a štít sa nabíja štyrikrát rýchlejšie.';

  @override
  String get guideRadialJax => 'Radial: jeden celý kruh.';

  @override
  String get guideRadialMira =>
      'Šestnásť striel dokola. Obkľúčenie? Nie nadlho.';

  @override
  String get guideStormJax => 'A teraz ten veľký. Storm, dva celé kruhy!';

  @override
  String get guideStormMira => 'Všetky zbrane naplno a zadarmo. Pozri na to!';

  @override
  String get guideWingmanJax => 'Wingman! Čiara naprieč.';

  @override
  String get guideWingmanMira =>
      'Krídelník sa pridá na tú stranu, kam kreslíš.';

  @override
  String get guideHunterMira => 'Letí vpredu a skladá ciele za teba.';

  @override
  String get guideWardenMira =>
      'Tvoj bodyguard. Žerie strely, čo mieria na teba.';

  @override
  String get guidePingJax => 'Ping, iba švih.';

  @override
  String get guidePingMira => 'Všetci spoločníci pália tam, kam ukážeš.';

  @override
  String get guideFormationMira => 'Široko na celé pole, klin na prieraz.';

  @override
  String get guideWhirlJax => 'Whirl, celý kruh.';

  @override
  String get guideWhirlMira => 'Spoločníci krúžia okolo teba a hltajú paľbu.';

  @override
  String get guideSacrificeJax => 'A Sacrifice, polkruh spodom.';

  @override
  String get guideSacrificeMira =>
      'Vrhnú sa vpred, vybuchnú a vrátia ti náboj.';

  @override
  String get bossFight => 'SÚBOJ S BOSSOM';

  @override
  String get bossFightWon => 'VŠETCI BOSSOVIA PORAZENÍ';

  @override
  String get bossFightBuild => 'V plnej hre si takéto lode postavíš.';

  @override
  String get demoEndTitle => 'KONIEC DEMA';

  @override
  String get demoFullGame =>
      'Plná hra má všetkých 20 misií, všetky vzhľady, arénu a co-op. Postup ti zostane.';

  @override
  String get demoGetFull => 'ZÍSKAŤ PLNÚ HRU';

  @override
  String get demoLocked => 'PLNÁ HRA';
}

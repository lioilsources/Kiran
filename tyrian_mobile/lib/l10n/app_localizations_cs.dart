// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ZRUŠIT';

  @override
  String get connect => 'PŘIPOJIT';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Nelze se připojit k $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Hostitel byl vidět, ale spojení se nenavázalo.\n\nHra na blízko potřebuje Wi-Fi peer-to-peer, kterou iOS vypíná, když je zapnutý osobní hotspot. Vypněte hotspot na obou zařízeních a zkuste to znovu, nebo obě zařízení připojte ke stejné Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Mise selhala — výbava i kredity zůstávají. Zkus to znovu z Velitelského centra.';

  @override
  String get gameOverEndless =>
      'Obnova v sektoru 1 — výbava i kredity zůstávají';

  @override
  String get waitingForHost => 'Čekám na hostitele...';

  @override
  String get waitingForHostHint => 'Hra začne, až bude hostitel připraven';

  @override
  String get vesselLost => 'LOĎ ZNIČENA';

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
  String get leaderboard => 'ŽEBŘÍČEK';

  @override
  String get achievements => 'ÚSPĚCHY';

  @override
  String get redeploy => 'ZNOVU DO AKCE';

  @override
  String get resume => 'POKRAČOVAT';

  @override
  String get pause => 'PAUZA';

  @override
  String get paused => 'POZASTAVENO';

  @override
  String get skins => 'VZHLEDY';

  @override
  String get skin => 'VZHLED';

  @override
  String get soundOn => 'ZVUK: ZAP';

  @override
  String get soundOff => 'ZVUK: VYP';

  @override
  String get musicOn => 'HUDBA: ZAP';

  @override
  String get musicOff => 'HUDBA: VYP';

  @override
  String get statsOn => 'STATISTIKY: ZAP';

  @override
  String get statsOff => 'STATISTIKY: VYP';

  @override
  String get mainMenu => 'HLAVNÍ MENU';

  @override
  String get quitToDesktop => 'UKONČIT NA PLOCHU';

  @override
  String get selectSkin => 'VYBER VZHLED';

  @override
  String get difficulty => 'OBTÍŽNOST';

  @override
  String get language => 'JAZYK';

  @override
  String get languageAuto => 'AUTOMATICKY';

  @override
  String get difficultyEasy => 'LEHKÁ';

  @override
  String get difficultyNormal => 'NORMÁLNÍ';

  @override
  String get difficultyHard => 'TĚŽKÁ';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'KAMPAŇ';

  @override
  String get quit => 'KONEC';

  @override
  String get restorePurchases => 'OBNOVIT NÁKUPY';

  @override
  String get locked => 'ZAMČENO';

  @override
  String get mainMenuTooltip => 'Hlavní menu';

  @override
  String nodeLevel(int level) {
    return 'ÚROVEŇ $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'ÚROVEŇ $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint => 'Zamčeno. Nejdřív dokonči předchozí misi.';

  @override
  String get flyAgain => 'LETĚT ZNOVU';

  @override
  String get launch => 'START';

  @override
  String zoneLabel(int zone) {
    return 'ZÓNA $zone';
  }

  @override
  String get objectiveStar => 'HVĚZDA';

  @override
  String get continueButton => 'POKRAČOVAT';

  @override
  String get replayNode => 'ZOPAKOVAT MISI';

  @override
  String get retry => 'ZKUSIT ZNOVU';

  @override
  String get nodeCleared => 'MISE SPLNĚNA';

  @override
  String get nodeFailed => 'MISE SELHALA';

  @override
  String get weaponTierUnlocked => 'NOVÁ ÚROVEŇ ZBRANÍ';

  @override
  String get onSaleInComCenter => 'K mání ve Velitelském centru.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: dárek, čeká v hangáru.';
  }

  @override
  String get requiredTasksHint =>
      'O misi rozhodují povinné úkoly. Leť znovu — co jsi získal, ti zůstane.';

  @override
  String get objClear => 'Vyčisti sektor';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sestřel $count nepřátel',
      few: 'Sestřel $count nepřátele',
      one: 'Sestřel 1 nepřítele',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Neutrp žádné poškození trupu';

  @override
  String objHull(int percent) {
    return 'Dokonči s trupem nad $percent %';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znič $count nepřátel zbraní $weapon',
      few: 'Znič $count nepřátele zbraní $weapon',
      one: 'Znič 1 nepřítele zbraní $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znič $count nepřátel bočními zbraněmi',
      few: 'Znič $count nepřátele bočními zbraněmi',
      one: 'Znič 1 nepřítele bočními zbraněmi',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Odstartuj se zbraní $weapon vpředu';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Odstartuj se zbraní $weapon na boku';
  }

  @override
  String get objBuySideGun => 'Kup boční zbraň ve Velitelském centru';

  @override
  String objUpgradeGenerator(int level) {
    return 'Vylepši generátor na úroveň $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Vylepši přední zbraň na úroveň $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Vylepši boční zbraň na úroveň $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seber $count bonusů',
      few: 'Seber $count bonusy',
      one: 'Seber 1 bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znič $count celých formací',
      few: 'Znič $count celé formace',
      one: 'Znič 1 celou formaci',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Nenaraž do žádného asteroidu';

  @override
  String objUnderTime(int seconds) {
    return 'Dokonči do $seconds s';
  }

  @override
  String get objStripBoss => 'Znič všechny části bosse dřív než jádro';

  @override
  String get joinCoopTitle => 'Připojit ke co-opu';

  @override
  String get cannotSearchNetwork => 'V této síti nelze hledat';

  @override
  String get joinHintNearby =>
      'Stejná Wi-Fi funguje na každém zařízení. iPhone, iPad a Mac se navíc najdou i bez ní, pokud mají oba vypnutý osobní hotspot.';

  @override
  String get joinHintWifi =>
      'Oba hráči musí být na stejné Wi-Fi — funguje i osobní hotspot.';

  @override
  String noHostsYet(String hint) {
    return 'Zatím žádní hostitelé. $hint';
  }

  @override
  String get lookingForHosts => 'Hledám hostitele na této Wi-Fi a v okolí…';

  @override
  String get hostNearby => 'Poblíž · Bluetooth / Wi-Fi peer-to-peer';

  @override
  String hostSameWifi(String address) {
    return '$address · stejná Wi-Fi';
  }

  @override
  String get enterIpManually => 'Zadat IP ručně';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'ŠT';

  @override
  String get hudPower => 'ENG';

  @override
  String get hudGen => 'GEN';

  @override
  String bossShielded(String name) {
    return '$name — ŠTÍT';
  }

  @override
  String get bossPartTurret => 'Věž';

  @override
  String get bossPartShieldPod => 'Štítový modul';

  @override
  String get bossPartThruster => 'Motor';

  @override
  String get bossPartCannon => 'Kanón';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sektor $level — Neznámý vesmír';
  }

  @override
  String get player2Joined => 'Hráč 2 se připojil!';

  @override
  String get player2Disconnected => 'Hráč 2 se odpojil';

  @override
  String get hostDisconnected => 'Hostitel se odpojil';

  @override
  String maxLevelSold(String amount) {
    return 'Max. úroveň! Prodáno za \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Odemčena úroveň zbraní $tier';
  }

  @override
  String get cheatsEnabled => 'Cheaty zapnuty';

  @override
  String get cheatsDisabled => 'Cheaty vypnuty';

  @override
  String get cheatsMaxed =>
      'CHEAT: kredity na maximum, všechny zbraně odemčeny';

  @override
  String get cheats => 'CHEATY';

  @override
  String get maxCredits => 'MAX KREDITŮ';

  @override
  String get sectionStats => 'STATISTIKY';

  @override
  String get sectionLoadout => 'VÝZBROJ';

  @override
  String levelShort(int level) {
    return 'Úr.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'VYL';

  @override
  String get sell => 'PRODAT';

  @override
  String get buy => 'KOUPIT';

  @override
  String get commandCenter => 'VELITELSKÉ CENTRUM';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'SKÓRE';

  @override
  String get nextWeapon => 'DALŠÍ ZBRAŇ';

  @override
  String pointsValue(String points) {
    return '$points b.';
  }

  @override
  String get slotFront => 'Vpředu';

  @override
  String get slotLeft => 'Vlevo';

  @override
  String get slotRight => 'Vpravo';

  @override
  String get slotGen => 'Gen';

  @override
  String get slotShield => 'Štít';

  @override
  String get power => 'ENG';

  @override
  String get launchMission => 'SPUSTIT MISI';

  @override
  String get startMission => 'ZAHÁJIT MISI';

  @override
  String get continueMission => 'POKRAČOVAT V MISI';

  @override
  String get padControlsHint =>
      '[↑↓] Řádek   [←→] Výběr   [A] Koupit/Vylepšit/Přepnout   [X/Y] Prodat   [OPTIONS] Pokračovat';

  @override
  String get host => 'HOSTOVAT';

  @override
  String hostingAs(String name) {
    return 'HOSTUJEŠ jako $name';
  }

  @override
  String get join => 'PŘIPOJIT';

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
  String get overload => 'PŘETÍŽENÍ';

  @override
  String weaponOff(String weapon) {
    return '$weapon VYPNUT — slabý generátor';
  }

  @override
  String unlocksAt(String points) {
    return 'Odemkne se při $points b.';
  }

  @override
  String joinConnecting(String target) {
    return 'Připojuji se k $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Hostitel neodpověděl: $reason.\n\nOba hráči musí být na stejné Wi-Fi (funguje i osobní hotspot) a hostitel musí mít stisknuté HOST. Zkontrolujte adresu a zkuste to znovu.';
  }

  @override
  String get lanJoinNoAnswer => 'bez odpovědi';

  @override
  String objBossUnder(int seconds) {
    return 'Znič jádro bosse do $seconds s od jeho příletu';
  }

  @override
  String get sectionHangar => 'HANGÁR';

  @override
  String get sectionVault => 'TREZOR';

  @override
  String get rackSide => 'Boky';

  @override
  String get rackHull => 'Trup';

  @override
  String get rarityCommon => 'BĚŽNÝ';

  @override
  String get rarityRare => 'VZÁCNÝ';

  @override
  String get rarityMythic => 'MÝTICKÝ';

  @override
  String get curse => 'PROKLETÍ';

  @override
  String get modFit => 'OSADIT';

  @override
  String get modUnfit => 'SUNDAT';

  @override
  String get modForge => 'KOVÁRNA';

  @override
  String get forgeHint => 'Vyber 3 stejné rarity a ukuj 1 vyšší';

  @override
  String get vaultEmpty =>
      'Zatím žádné mody. Dokonči node na plné hvězdy, zabij bosse rychle nebo sestřel bosse v endless.';

  @override
  String modNeeds(String families) {
    return 'Funguje s $families';
  }

  @override
  String get modRackFull => 'Rack je plný';

  @override
  String get modAlreadyFitted => 'Už osazeno';

  @override
  String get modWrongRack => 'Do tohoto racku nepatří';

  @override
  String modsSpilled(int n) {
    return '$n modů zpět v trezoru';
  }

  @override
  String get hullLocked => 'Zamčeno';

  @override
  String hullUnlockBoss(int n) {
    return 'Poraz bosse kampaně $n';
  }

  @override
  String get hullUnlockFinish => 'Dokonči kampaň nebo dosáhni sektoru 30';

  @override
  String get statAgility => 'OBR';

  @override
  String get statHitbox => 'ZÁS';

  @override
  String get perkNone => 'Základní loď';

  @override
  String get perkAfterimage => 'Stůj na místě: střely ×1,5';

  @override
  String get perkBulwark => 'Poškození za štítem poloviční';

  @override
  String get perkOverclock => 'Střílí i zbraně do 130 % kapacity, pomaleji';

  @override
  String get perkBattery => 'S lodí letí dron zdarma';

  @override
  String get rewardTitle => 'ODMĚNA';

  @override
  String newHull(String name) {
    return 'Nový trup: $name';
  }

  @override
  String get socketEmpty => 'prázdné';

  @override
  String fxStreams(int n) {
    return '$n souběžné proudy';
  }

  @override
  String fxFan(int n) {
    return 'Vějíř $n střel';
  }

  @override
  String fxSalvo(int n) {
    return 'Dávka $n střel';
  }

  @override
  String fxFireRate(String x) {
    return 'Kadence ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Poškození ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Rychlost střel ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Velikost střel ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Spotřeba ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Navádění +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Proletí $n cíli';
  }

  @override
  String get fxPierceAll => 'Proletí vším';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % šance na ×$x poškození';
  }

  @override
  String fxBossCrit(String x) {
    return '×$x kritické zásahy na bosse';
  }

  @override
  String fxFork(int n) {
    return 'Zabití rozpráší $n střely';
  }

  @override
  String get fxChain => 'Rozprášené střely se rozprašují dál';

  @override
  String get fxSplit => 'Při zásahu se rozdělí na dvě';

  @override
  String get fxFrost => 'Zásah zpomalí nepřítele';

  @override
  String get fxCrossfire => 'Boční zbraně míří ke středu';

  @override
  String get fxRearguard => 'Boční zbraně střílí i dozadu';

  @override
  String get fxOrbit => 'Střely se vlní';

  @override
  String fxBounce(int n) {
    return 'Odráží se od stěn $n×';
  }

  @override
  String get fxBounceTop => '…i od horního okraje';

  @override
  String get fxOverdrive => 'Střílí i na energetický dluh';

  @override
  String get fxReactor => 'Zbraně nad kapacitu střílí, pomalu';

  @override
  String fxGenPower(String x) {
    return 'Dobíjení generátoru ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Kapacita generátoru ×$x';
  }

  @override
  String get fxSurge => 'Plný generátor: střely ×2';

  @override
  String fxSiphon(int pct) {
    return 'Zabití doplní $pct % energie';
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
    return 'Obnova štítu ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Zabití léčí $n HP';
  }

  @override
  String get fxMagnet => 'Přitahuje bonusy';

  @override
  String get fxMagnetAll => 'Přitáhne všechny bonusy';

  @override
  String fxReflect(int pct) {
    return '$pct % střel se od štítu odrazí zpět';
  }

  @override
  String get fxReflectGuided => 'Odražené střely se navádí';

  @override
  String fxGhost(String sec) {
    return 'Nezranitelnost $sec s po zásahu trupu';
  }

  @override
  String get fxNova => 'Prasklý štít: výbuch přes celou obrazovku';

  @override
  String fxAgility(String x) {
    return 'Obratnost ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Zásahová plocha ×$x';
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
  String get fxSatellite => 'S lodí letí bojový dron';

  @override
  String get fxTimewarp => 'Zásah trupu zpomalí čas';

  @override
  String get fxGambler => 'Každá střela je náhodná zbraň';

  @override
  String get vaultAll => 'VŠE';

  @override
  String get sigilMissUnknown => 'neznámý tvar';

  @override
  String get sigilMissTooSlow => 'moc pomalu';

  @override
  String get sigilMissSkippedDot => 'vynechaný bod';

  @override
  String get sigilMissLeftRimEarly => 'pustil jsi moc brzy';

  @override
  String get sigilMissWrongDirection => 'nakresleno pozpátku';

  @override
  String get sigilMissWrongLayer => 'špatné ramenní tlačítko';

  @override
  String get sigilDry => 'málo náboje';

  @override
  String get sigilBusy => 'předchozí ještě běží';

  @override
  String get arena => 'ARÉNA';

  @override
  String get arenaBossParts => 'ČÁSTI BOSSE';

  @override
  String get arenaBareCore => 'holé jádro';

  @override
  String get arenaCompanions => 'COMPANIONI';

  @override
  String get arenaCharge => 'NÁBOJ';

  @override
  String get arenaChargeNormal => 'NORMÁLNÍ';

  @override
  String get arenaSpeed => 'RYCHLOST SVĚTA';

  @override
  String get arenaDrill => 'DRIL';

  @override
  String get arenaFreePlay => 'VOLNÁ HRA';

  @override
  String get arenaFight => 'DO BOJE';

  @override
  String get arenaNewBoss => 'NOVÝ BOSS';

  @override
  String get arenaLeave => 'OPUSTIT ARÉNU';

  @override
  String get arenaHint => 'Boss se vrátí hned, jak padne. Nic se tu neukládá.';

  @override
  String get arenaColCast => 'SESLÁNO';

  @override
  String get arenaColMiss => 'MIMO';

  @override
  String get arenaColAvg => 'PRŮMĚR';

  @override
  String get arenaColBest => 'NEJLEPŠÍ';

  @override
  String get arenaColTime => 'NEJRYCHLEJI';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bossů $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILY';

  @override
  String get padSchemeClassic => 'PAD: KLASICKY';

  @override
  String get padSouthpawOn => 'LEVÁK: ZAP';

  @override
  String get padSouthpawOff => 'LEVÁK: VYP';

  @override
  String get sigilDescHop => 'Rychlý odskok tam, kam švihneš';

  @override
  String get sigilDescSidestep => 'Dlouhý úkrok napříč polem';

  @override
  String get sigilDescStrike => 'Výpad vpřed se třemi těžkými střelami a zpět';

  @override
  String get sigilDescRetreat => 'Ústup, zatímco krycí palba letí vpřed';

  @override
  String get sigilDescDash => 'Šikmý průlet palbou, v půli nezranitelný';

  @override
  String get sigilDescRoll => 'Výkrut do strany, nezranitelný';

  @override
  String get sigilDescShadow => 'Přilep se pod nejbližšího nepřítele a pal dál';

  @override
  String get sigilDescEcho =>
      'Stín zopakuje tvé poslední dvě sekundy s polovičním poškozením';

  @override
  String get sigilDescLoop => 'Přemet přes vrch: střely proletí pod tebou';

  @override
  String get sigilDescSlalom => 'Esíčko přes pole s vějířovou palbou';

  @override
  String get sigilDescCorkscrew =>
      'Vývrtka vpřed s palbou do všech stran, nezranitelný';

  @override
  String get sigilDescSnapshot => 'Jedna těžká střela tam, kam švihneš';

  @override
  String get sigilDescBroadside => 'Dávka z obou boků';

  @override
  String get sigilDescVolley => 'Pět nabitých paprsků vpřed';

  @override
  String get sigilDescCaltrop => 'Polož minu, která pohltí střely a vybuchne';

  @override
  String get sigilDescFrenzy => 'Zbraně pár sekund střílí rychleji';

  @override
  String get sigilDescStasis => 'Nepřátelé i jejich střely zpomalí na polovinu';

  @override
  String get sigilDescHalo =>
      'Štít se dobíjí čtyřikrát rychleji a nic neprojde';

  @override
  String get sigilDescRadial => 'Kruh šestnácti střel';

  @override
  String get sigilDescStorm => 'Všechny zbraně pálí naplno, zdarma';

  @override
  String get sigilDescPing => 'Companioni soustředí palbu tam, kam švihneš';

  @override
  String get sigilDescWingman =>
      'Přivolej křídelníka na bok, ke kterému jsi kreslil';

  @override
  String get sigilDescHunter =>
      'Přivolej lovce, který letí napřed a vybírá cíle';

  @override
  String get sigilDescWarden =>
      'Přivolej strážce, který chytá střely mířené na tebe';

  @override
  String get sigilDescFormation =>
      'Companioni přepínají mezi rozestupem a klínem';

  @override
  String get sigilDescWhirl => 'Companioni krouží kolem tebe a polykají střely';

  @override
  String get sigilDescSacrifice =>
      'Companioni se vrhnou a vybuchnou, vrátí ti náboj';

  @override
  String get grimoire => 'GRIMOÁR';

  @override
  String get grimoireHint =>
      'Kresli pravou páčkou. Drž LB pro ARMS, RB pro WING, obě pro MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'cena $cost';
  }

  @override
  String get sigilUntouchable => 'nezranitelný';

  @override
  String get lessonWatch => 'DÍVEJ SE';

  @override
  String get lessonTrace => 'OBKRESLI';

  @override
  String get lessonSlow => 'POMALU';

  @override
  String get lessonLive => 'NAOSTRO';

  @override
  String get lessonStreak => 'PĚTKRÁT PO SOBĚ';

  @override
  String get lessonLearned => 'NAUČENO';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Švihni pravou páčkou';

  @override
  String get hintLoop => 'Nakresli kruh: přeletíš nad střelami';

  @override
  String get hintStream => 'Stiskni LT: dva nebo tři proudy';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'ŽÁDNÁ';

  @override
  String kataNext(String sigil, String secs) {
    return 'další $sigil za $secs s';
  }

  @override
  String get arenaGauntlet => 'GAUNTLET';

  @override
  String get arenaOn => 'ZAP';

  @override
  String get arenaOff => 'VYP';

  @override
  String gauntletRating(int rating, int best) {
    return 'Hodnocení $rating · nejlepší $best';
  }

  @override
  String get duelWarning => 'VAROVÁNÍ';

  @override
  String get duelHintPad1 => 'Pravá páčka míří a střílí';

  @override
  String get duelHintPad2Rt => 'Drž RT, LB nebo RB: pravá páčka kreslí sigily';

  @override
  String get duelHintPad2Lt => 'Drž LT, LB nebo RB: pravá páčka kreslí sigily';

  @override
  String get duelHintClassic =>
      'Levá páčka letí · B, RB nebo RT střílí, kam míří čumák';

  @override
  String get duelHintKeys1 => 'Šipky míří a střílí · WASD letí';

  @override
  String get duelHintKeys2 =>
      'Mezerník střílí, kam míří čumák · numerická klávesnice kreslí sigily';

  @override
  String get arenaDuelBinding => 'POSTOJ V DUELU';

  @override
  String get duelBindingRt => 'RT + PÁČKA';

  @override
  String get duelBindingLt => 'LT + PÁČKA';

  @override
  String get arenaDuelFrame => 'VPŘED NA PADU';

  @override
  String get duelFrameNose => 'ČUMÁK';

  @override
  String get duelFrameUp => 'NAHOŘE';

  @override
  String get arenaDuelAimFires => 'MÍŘENÍ STŘÍLÍ';

  @override
  String get duelCutInFirst => 'DETAIL BOSSE: POPRVÉ';

  @override
  String get duelCutInAlways => 'DETAIL BOSSE: VŽDY';

  @override
  String get duelCutInNever => 'DETAIL BOSSE: NIKDY';

  @override
  String get arenaDuelDrill => 'DRIL DUELU';

  @override
  String get duelDrillOff => 'ŽÁDNÝ';

  @override
  String get duelDrillAim => 'MIŘ A PAL';

  @override
  String get duelDrillAimHow => 'Namiř pravou páčku na bosse a zasahuj';

  @override
  String get duelDrillHold => 'DRŽ ČUMÁK';

  @override
  String get duelDrillHoldHow => 'Drž tlačítko postoje a leť: čumák zůstane';

  @override
  String get duelDrillDraw => 'KRESLI VPŘED';

  @override
  String get duelDrillDrawHow => 'V postoji nakresli sigil směrem k bossovi';

  @override
  String get duelDrillTurn => 'OTOČ SE';

  @override
  String get duelDrillTurnHow => 'Boss je pod tebou: otoč čumák a zasahuj';

  @override
  String get duelDrillDone => 'HOTOVO';

  @override
  String get swapHint => 'Dvěma prsty střílíš druhou sadou zbraní';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: silnější střelba';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: trup opraven';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount štítu, rychleji se dobíjí';
  }

  @override
  String get pickupGenerator => 'Silnější generátor: víc energie pro zbraně';

  @override
  String pickupCredits(String amount) {
    return '+$amount kreditů na nákupy v ComCenteru';
  }

  @override
  String get tutPickupWeapon =>
      'Zbraňové power-upy zvedají úroveň zbraně: víc poškození, rychlejší palba';

  @override
  String get tutPickupHealth =>
      'Opravy spraví trup; když jsi v kondici, zvednou i maximum HP';

  @override
  String get tutPickupShield =>
      'Štít chytá zásahy dřív než trup a sám se dobíjí';

  @override
  String get tutPickupGenerator =>
      'Generátor napájí zbraně: víc energie udrží v palbě víc zbraní';

  @override
  String get tutPickupCredits =>
      'Za kredity koupíš zbraně a vylepšení v ComCenteru mezi koly';

  @override
  String get tutBoss => 'BOSS! Jeho zdraví je lišta nahoře. Hýbej se a střílej';

  @override
  String get tutLowHp => 'Trup je na dně! Spraví ho oprava nebo ComCenter';

  @override
  String get tutGenStarved =>
      'Zbraně chtějí víc energie, než dá generátor: vylepši ho';

  @override
  String get tutCanAfford =>
      'Máš na vylepšení: po tomhle kole zajdi do ComCenteru';

  @override
  String get tutFly => 'Táhni prstem a leť. Zbraně střílí, dokud držíš prst';

  @override
  String get introCollect => 'Chytej ikony, které padají z nepřátel';

  @override
  String get introShop => 'Mezi koly utrať kredity v ComCenteru';

  @override
  String get objBoss => 'Cíl: přežij vlny a poraz bosse';

  @override
  String get objSurvive => 'Cíl: přežij vlny';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits kreditů · $kills sestřelů';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Nejlepší zbraň: $weapon';
  }

  @override
  String get deathBoss => 'Střely bosse bolí: silnější štít ti koupí čas';

  @override
  String get deathShield =>
      'Vylepši štít v ComCenteru: chytá zásahy dřív než trup';

  @override
  String get deathGuns => 'Silnější zbraně smetou vlny dřív, než ti ublíží';

  @override
  String get allSkins => 'VŠECHNY SKINY';

  @override
  String allSkinsCredited(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Už máš $count skinů, odečetli jsme je',
      few: 'Už máš $count skiny, odečetli jsme je',
      one: 'Už máš 1 skin, odečetli jsme ho',
    );
    return '$_temp0';
  }

  @override
  String get keysControlsHint =>
      '[↑↓] Řádek   [←→] Výběr   [ENTER] Koupit/Vylepšit/Přepnout   [DEL] Prodat   [ESC] Pokračovat';

  @override
  String get swapHintMouse =>
      'Drž pravé tlačítko myši nebo Shift a střílíš druhou sadou zbraní';

  @override
  String get tutFlyMouse => 'Hýbej myší a leť. Drž levé tlačítko a střílíš';

  @override
  String get grimoireHintKeys =>
      'Piš tvary na numerické klávesnici nebo na U I O / J K L / M , . Drž Shift pro ARMS, Ctrl pro WING, oba pro MEGA BLAST.';

  @override
  String get hintHopKeys => 'Ťukni na jednu klávesu numpadu: skočíš tím směrem';

  @override
  String get hintLoopKeys => 'Napiš na numpadu kruh: přeletíš přes střely';

  @override
  String get hintStreamKeys => 'Stiskni E: dva nebo tři proudy. Q ubere';

  @override
  String get webDemoEndTitle => 'ÚROVEŇ 1 HOTOVÁ';

  @override
  String get webDemoEndBody =>
      'Tohle bylo webové demo. Celá hra se všemi úrovněmi, kampaní, arénou, co-opem a všemi skiny je v appce.';

  @override
  String get webDemoGetApp => 'STÁHNOUT APPKU';

  @override
  String get webDemoReplay => 'HRÁT ZNOVU';

  @override
  String get hintWeapon => 'Zbraň';

  @override
  String get hintAction => 'Akce';

  @override
  String get hintConfirm => 'Potvrdit';

  @override
  String get hintHold => 'podržet';

  @override
  String get hintArea => 'Oblast';

  @override
  String get hintScroll => 'Posun';

  @override
  String missingCredits(String amount) {
    return 'Chybí $amount kreditů';
  }

  @override
  String get newBadge => 'NOVÉ';

  @override
  String get skinOwned => 'Vlastníš';

  @override
  String get skinActive => 'Aktivní';

  @override
  String get modeEndless => 'NEKONEČNÁ';

  @override
  String get changeSkin => 'ZMĚNIT SKIN';

  @override
  String get hintApplyResume => 'Použít a pokračovat';

  @override
  String get hintBack => 'Zpět';

  @override
  String get hintMode => 'Režim';

  @override
  String objSigilRow(String name, int count) {
    return 'Použij $name $count× za sebou';
  }

  @override
  String get newSigil => 'NOVÝ SIGIL';

  @override
  String lessonStart(String name) {
    return 'VÝCVIK: $name';
  }

  @override
  String get lessonAgain => 'LEKCE ZNOVU';

  @override
  String get lessonNext => 'DÁL';

  @override
  String sigilLocked(int mission) {
    return 'ještě neumíš: až po misi $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · zdarma';
  }

  @override
  String practiceDone(String name) {
    return '$name: splněno!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Levou páčkou letíš. Drž $trigger a střílíš bez přestání';
  }

  @override
  String get guideHopJax => 'Hop! Jen švihnutí, nic víc.';

  @override
  String get guideHopMira => 'Levnější úhyb neexistuje.';

  @override
  String get guideCharge =>
      'Sigily stojí náboj. Doplňuje ho přebytek generátoru.';

  @override
  String get guideSidestepJax => 'Sidestep, čára napříč.';

  @override
  String get guideSidestepMira => 'Půl obrazovky za půl vteřiny.';

  @override
  String get guideDrawHop => 'Teď ty. Švihni pravou páčkou, kam chceš.';

  @override
  String get guideDrawHopKeys =>
      'Teď ty. Ťukni na jednu klávesu numpadu, směr je na tobě.';

  @override
  String get guideDrawAgain => 'Ještě ne. Drž se čáry a zkus to znovu.';

  @override
  String get guideRulesRow => 'Teď naostro: třikrát za sebou.';

  @override
  String get guideRulesReset =>
      'Když se ti nepovede nebo nakreslíš jiný sigil, začínáš od nuly.';

  @override
  String get guideRulesMission =>
      'Další mise chce taky tři za sebou. Bez nich tě dál nepustí.';

  @override
  String get guideRulesFree =>
      'Taková jsou pravidla. Než to splníš, nestojí tě to náboj.';

  @override
  String get guideRulesAgain => 'Pravidla znáš: tady i v další misi.';

  @override
  String get guideGo => 'Do toho!';

  @override
  String guideHit(int count) {
    return '$count. za sebou!';
  }

  @override
  String get guideSlip => 'Nepovedlo se. Zpátky na nulu.';

  @override
  String get guideOther => 'Jiný sigil mezi tím. Zpátky na nulu.';

  @override
  String get guideDoneJax => 'Tři za sebou. Je tvůj.';

  @override
  String get guideDoneMira => 'V další misi totéž. Uvidíme se v poli.';

  @override
  String get newCampaign => 'NOVÁ KAMPAŇ';

  @override
  String get newCampaignConfirm => 'POSTUP SE SMAŽE. STISKNI ZNOVU';

  @override
  String objLayerRow(String name, int count) {
    return 'Použij libovolný sigil $name $count× za sebou';
  }

  @override
  String objPing(int count) {
    return 'Přivolej companiona a použij PING $count× za sebou';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: zařaď $count× třetí stupeň';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: nech se $count× těsně minout střelou';
  }

  @override
  String objChain(int count) {
    return 'FLOW: naváž $count různé sigily';
  }

  @override
  String get objFlowS => 'Dostaň se na FLOW S';

  @override
  String get objMega => 'Vypal MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Jedním LOOPem přeleť $count střel';
  }

  @override
  String get newSkill => 'NOVÁ DOVEDNOST';

  @override
  String get campaignTeaches =>
      'Kampaň teď učí sigily po jednom. Co máš odlétané, to platí jako naučené.';

  @override
  String get guideDrawShape => 'Teď ty. Nakresli tenhle tvar pravou páčkou.';

  @override
  String get guideDrawShapeKeys =>
      'Teď ty. Vyťukej jeho body na numpadu, od kraje ke kraji.';

  @override
  String guideDrawHeld(String button) {
    return 'Teď ty. Drž $button a nakresli to.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Drž $button a kreslíš Arms.';
  }

  @override
  String get guideArmsMira => 'Stejný tvar, stejný záměr. Teď ale útočí.';

  @override
  String guideWingJax(String button) {
    return 'Drž $button a jsi ve vrstvě Wing.';
  }

  @override
  String get guideWingMira =>
      'Nikdo tu nemusí letět sólo. Wing volá companiony.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Při palbě mačkej $button.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E řadí nahoru, Q dolů.';

  @override
  String get guideOverstreamMira => 'Dva proudy, pak tři. Platí je generátor.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Drž $button.';
  }

  @override
  String get guideFocusMira =>
      'Zpomalíš a uvidíš svůj hitbox. Těsná minutí dávají náboj.';

  @override
  String get guideFlowJax => 'Flow. Nikdy dvakrát stejný sigil.';

  @override
  String get guideFlowMira => 'Každý další zvedá známku: víc bodů, víc náboje.';

  @override
  String guideBreakMira(String button) {
    return 'Rozmyšleno jinak? $button sigil utne.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Drž $button a čekej.';
  }

  @override
  String get guideMegaMira =>
      'Štít i generátor jdou do jednoho paprsku. Pusť a vypálíš.';

  @override
  String get guideThroughJax => 'Trik: Loop přímo přes stěnu střel.';

  @override
  String get guideThroughMira =>
      'Každá střela pod tebou platí náboj. Pět vrátí půlku Loopu.';

  @override
  String get guideFirstSJax => 'Poslední trik: nejlevnější cesta na S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Švih. $arms a švih. $wing a švih. Třikrát dokola.';
  }

  @override
  String get guideFinaleJax => 'To je všechno. Tvůj grimoár je úplný.';

  @override
  String get guideFinaleMira =>
      'Aréna i gauntlet jsou otevřené. Běž se předvést.';

  @override
  String get guideDuelJax => 'Boss! Tohle je duel.';

  @override
  String get guideDuelMira => 'Čumák se teď otáčí. Míříš pravou páčkou.';

  @override
  String get guideDuelMiraKeys => 'Čumák se teď otáčí. Míříš šipkami.';

  @override
  String guideDuelDraw(String button) {
    return 'Na sigil podrž $button. Vpřed je tam, kam míříš.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigily ťukáš jako dřív. Vpřed je tam, kam míříš.';

  @override
  String get guideRulesNext => 'Další mise po tobě chce totéž.';

  @override
  String get guideRulesStar => 'V další misi je to hvězda, ne povinnost.';

  @override
  String guideGoLayer(String button) {
    return 'Do toho! Tři libovolné s $button, za sebou.';
  }

  @override
  String guideGoPing(String button) {
    return 'Přivolej parťáka. Pak $button a švih, třikrát za sebou.';
  }

  @override
  String get guideGoGear => 'Až na doraz, třikrát. Mezi tím pusť.';

  @override
  String get guideGoGearKeys => 'Na třetí stupeň, třikrát. Mezi tím podřaď.';

  @override
  String get guideGoGraze => 'Drž ho a nech tři střely těsně proletět.';

  @override
  String get guideGoChain => 'Tři různé, hned po sobě!';

  @override
  String get guideGoMega => 'Stačí jeden. Pal!';

  @override
  String get guideGoThrough => 'Stěna letí. Loop!';

  @override
  String get guideGoFirstS => 'Teď ty, až na S!';

  @override
  String get guideAlone => 'Nemá tě kdo slyšet. Nejdřív přivolej companiona.';

  @override
  String get guideBroken => 'Řetěz se přetrhl. Začni znovu.';

  @override
  String get guideDoneSystem => 'To je ono. Je to tvoje.';

  @override
  String get guideStrikeJax => 'Strike, zezadu dopředu!';

  @override
  String get guideStrikeMira => 'Výpad, tři těžké střely a zase zpátky.';

  @override
  String get guideRetreatJax => 'Retreat, zepředu dozadu.';

  @override
  String get guideRetreatMira => 'Couváš a zbraně mluví dál.';

  @override
  String get guideDashJax => 'Dash, z rohu do rohu.';

  @override
  String get guideDashMira => 'Přímo skrz palbu. V půlce tě nic netrefí.';

  @override
  String get guideRollJax => 'Roll, čtvrtkruh.';

  @override
  String get guideRollMira => 'Výkrut. Střely projdou skrz.';

  @override
  String get guideShadowJax => 'Shadow, půlkruh horem.';

  @override
  String get guideShadowMira => 'Drží tě pod nejbližším nepřítelem a pálí dál.';

  @override
  String get guideEchoJax => 'Echo, půlkruh spodem.';

  @override
  String get guideEchoMira =>
      'Stín zopakuje tvé poslední dvě vteřiny. Dvojnásobná palba.';

  @override
  String get guideLoopJax => 'Loop! Jeden celý kruh.';

  @override
  String get guideLoopMira => 'Nahoru a přes ně. Střely proletí pod tebou.';

  @override
  String get guideSlalomJax => 'Slalom: nakresli Z.';

  @override
  String get guideSlalomMira => 'Esíčko přes celé pole a vějíř střel k tomu.';

  @override
  String get guideCorkscrewJax => 'A Corkscrew, dva celé kruhy!';

  @override
  String get guideCorkscrewMira =>
      'Vývrtka vpřed, palba všude kolem a nic tě netrefí.';

  @override
  String get guideSnapshotMira => 'Jedna těžká střela přesně tam, kam švihneš.';

  @override
  String get guideBroadsideMira => 'Pálí oba boky. Na roje ze stran.';

  @override
  String get guideVolleyJax => 'Volley, zezadu dopředu.';

  @override
  String get guideVolleyMira => 'Pět nabitých paprsků vpřed. Tohle taví bosse.';

  @override
  String get guideCaltropMira => 'Mina, která polyká střely a pak vybuchne.';

  @override
  String get guideFrenzyJax => 'Frenzy, čtvrtkruh.';

  @override
  String get guideFrenzyMira =>
      'Tři vteřiny rychlejší palby. Šetři si ho na novou vlnu.';

  @override
  String get guideStasisJax => 'Stasis! Půlkruh horem.';

  @override
  String get guideStasisMira =>
      'Všechno zpomalí na půl. Nadechni se, zamiř, uhni.';

  @override
  String get guideHaloJax => 'Halo, půlkruh spodem.';

  @override
  String get guideHaloMira =>
      'Nic neprojde a štít se dobíjí čtyřikrát rychleji.';

  @override
  String get guideRadialJax => 'Radial: jeden celý kruh.';

  @override
  String get guideRadialMira =>
      'Šestnáct střel dokola. Obklíčení? Ne na dlouho.';

  @override
  String get guideStormJax => 'A teď ten velký. Storm, dva celé kruhy!';

  @override
  String get guideStormMira => 'Všechny zbraně naplno a zadarmo. Koukej na to!';

  @override
  String get guideWingmanJax => 'Wingman! Čára napříč.';

  @override
  String get guideWingmanMira =>
      'Křídelník se přidá na tu stranu, kam kreslíš.';

  @override
  String get guideHunterMira => 'Letí napřed a vybírá za tebe cíle.';

  @override
  String get guideWardenMira => 'Tvůj bodyguard. Žere střely, co míří na tebe.';

  @override
  String get guidePingJax => 'Ping, jenom švih.';

  @override
  String get guidePingMira => 'Všichni companioni pálí tam, kam ukážeš.';

  @override
  String get guideFormationMira => 'Široko na celé pole, klín na průraz.';

  @override
  String get guideWhirlJax => 'Whirl, celý kruh.';

  @override
  String get guideWhirlMira => 'Companioni krouží kolem tebe a polykají palbu.';

  @override
  String get guideSacrificeJax => 'A Sacrifice, půlkruh spodem.';

  @override
  String get guideSacrificeMira =>
      'Vrhnou se vpřed, vybuchnou a vrátí ti náboj.';

  @override
  String get bossFight => 'SOUBOJ S BOSSEM';

  @override
  String get bossFightWon => 'VŠICHNI BOSSOVÉ PORAŽENI';

  @override
  String get bossFightBuild => 'V plné hře si takové lodě postavíš.';

  @override
  String get demoEndTitle => 'KONEC DEMA';

  @override
  String get demoFullGame =>
      'Plná hra má všech 20 misí, všechny vzhledy, arénu a co-op. Postup ti zůstane.';

  @override
  String get demoGetFull => 'ZÍSKAT PLNOU HRU';

  @override
  String get demoLocked => 'PLNÁ HRA';
}

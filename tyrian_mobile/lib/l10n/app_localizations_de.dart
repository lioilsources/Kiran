// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ABBRECHEN';

  @override
  String get connect => 'VERBINDEN';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Keine Verbindung zu $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'Der Host war sichtbar, aber die Verbindung kam nicht zustande.\n\nSpielen in der Nähe braucht Peer-to-Peer-WLAN, das iOS abschaltet, solange ein persönlicher Hotspot aktiv ist. Schalte den Hotspot auf beiden Geräten aus und versuche es erneut, oder verbinde beide Geräte mit demselben WLAN.';

  @override
  String get gameOverCampaign =>
      'Mission gescheitert — Ausrüstung und Credits bleiben erhalten. Versuch es erneut aus dem Kommandozentrum.';

  @override
  String get gameOverEndless =>
      'Neustart in Sektor 1 — Ausrüstung und Credits bleiben erhalten';

  @override
  String get waitingForHost => 'Warte auf Host...';

  @override
  String get waitingForHostHint =>
      'Das Spiel startet, sobald der Host bereit ist';

  @override
  String get vesselLost => 'SCHIFF VERLOREN';

  @override
  String scoreValue(String score) {
    return 'Punkte: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Credits: $credits';
  }

  @override
  String get creditsPrefix => 'Credits: ';

  @override
  String get leaderboard => 'BESTENLISTE';

  @override
  String get achievements => 'ERFOLGE';

  @override
  String get redeploy => 'ERNEUT STARTEN';

  @override
  String get resume => 'WEITER';

  @override
  String get pause => 'PAUSE';

  @override
  String get paused => 'PAUSIERT';

  @override
  String get skins => 'SKINS';

  @override
  String get skin => 'SKIN';

  @override
  String get soundOn => 'SOUND: AN';

  @override
  String get soundOff => 'SOUND: AUS';

  @override
  String get musicOn => 'MUSIK: AN';

  @override
  String get musicOff => 'MUSIK: AUS';

  @override
  String get statsOn => 'STATISTIK: AN';

  @override
  String get statsOff => 'STATISTIK: AUS';

  @override
  String get mainMenu => 'HAUPTMENÜ';

  @override
  String get quitToDesktop => 'ZUM DESKTOP';

  @override
  String get selectSkin => 'SKIN WÄHLEN';

  @override
  String get difficulty => 'SCHWIERIGKEIT';

  @override
  String get language => 'SPRACHE';

  @override
  String get languageAuto => 'AUTOMATISCH';

  @override
  String get difficultyEasy => 'LEICHT';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'SCHWER';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'KAMPAGNE';

  @override
  String get quit => 'BEENDEN';

  @override
  String get restorePurchases => 'KÄUFE WIEDERHERSTELLEN';

  @override
  String get locked => 'GESPERRT';

  @override
  String get mainMenuTooltip => 'Hauptmenü';

  @override
  String nodeLevel(int level) {
    return 'LEVEL $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'LEVEL $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint =>
      'Gesperrt. Schließe zuerst die vorherige Mission ab.';

  @override
  String get flyAgain => 'ERNEUT FLIEGEN';

  @override
  String get launch => 'STARTEN';

  @override
  String zoneLabel(int zone) {
    return 'ZONE $zone';
  }

  @override
  String get objectiveStar => 'STERN';

  @override
  String get continueButton => 'WEITER';

  @override
  String get replayNode => 'WIEDERHOLEN';

  @override
  String get retry => 'NOCHMAL';

  @override
  String get nodeCleared => 'MISSION ERFÜLLT';

  @override
  String get nodeFailed => 'MISSION GESCHEITERT';

  @override
  String get weaponTierUnlocked => 'NEUE WAFFENSTUFE';

  @override
  String get onSaleInComCenter => 'Jetzt im Kommandozentrum erhältlich.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: ein Geschenk, liegt im Hangar bereit.';
  }

  @override
  String get requiredTasksHint =>
      'Die Pflichtaufgaben entscheiden über die Mission. Flieg sie nochmal — was du verdient hast, behältst du.';

  @override
  String get objClear => 'Säubere den Sektor';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Schieße $count Gegner ab',
      one: 'Schieße 1 Gegner ab',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Nimm keinen Hüllenschaden';

  @override
  String objHull(int percent) {
    return 'Beende mit über $percent % Hülle';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erledige $count Gegner mit $weapon',
      one: 'Erledige 1 Gegner mit $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erledige $count Gegner mit den Seitenwaffen',
      one: 'Erledige 1 Gegner mit den Seitenwaffen',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Starte mit $weapon vorne';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Starte mit $weapon an einer Seite';
  }

  @override
  String get objBuySideGun => 'Kaufe eine Seitenwaffe im Kommandozentrum';

  @override
  String objUpgradeGenerator(int level) {
    return 'Rüste den Generator auf Stufe $level auf';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Rüste die Frontwaffe auf Stufe $level auf';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Rüste eine Seitenwaffe auf Stufe $level auf';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sammle $count Boni ein',
      one: 'Sammle 1 Bonus ein',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vernichte $count ganze Formationen',
      one: 'Vernichte 1 ganze Formation',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Ramme keine Asteroiden';

  @override
  String objUnderTime(int seconds) {
    return 'Beende in unter $seconds s';
  }

  @override
  String get objStripBoss => 'Zerstöre alle Bossteile vor dem Kern';

  @override
  String get joinCoopTitle => 'Koop beitreten';

  @override
  String get cannotSearchNetwork =>
      'In diesem Netzwerk kann nicht gesucht werden';

  @override
  String get joinHintNearby =>
      'Dasselbe WLAN funktioniert auf jedem Gerät. iPhone, iPad und Mac finden sich auch ohne WLAN in der Nähe — wenn auf beiden der persönliche Hotspot aus ist.';

  @override
  String get joinHintWifi =>
      'Beide Spieler müssen im selben WLAN sein — ein persönlicher Hotspot geht auch.';

  @override
  String noHostsYet(String hint) {
    return 'Noch keine Hosts. $hint';
  }

  @override
  String get lookingForHosts => 'Suche Hosts in diesem WLAN und in der Nähe…';

  @override
  String get hostNearby => 'In der Nähe · Bluetooth / Peer-to-Peer-WLAN';

  @override
  String hostSameWifi(String address) {
    return '$address · selbes WLAN';
  }

  @override
  String get enterIpManually => 'IP manuell eingeben';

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
    return '$name — GESCHÜTZT';
  }

  @override
  String get bossPartTurret => 'Geschützturm';

  @override
  String get bossPartShieldPod => 'Schildmodul';

  @override
  String get bossPartThruster => 'Triebwerk';

  @override
  String get bossPartCannon => 'Kanone';

  @override
  String sectorUnknownSpace(int level) {
    return 'Sektor $level — Unbekannter Raum';
  }

  @override
  String get player2Joined => 'Spieler 2 ist beigetreten!';

  @override
  String get player2Disconnected => 'Spieler 2 hat die Verbindung getrennt';

  @override
  String get hostDisconnected => 'Host hat die Verbindung getrennt';

  @override
  String maxLevelSold(String amount) {
    return 'Max. Stufe! Verkauft für \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Waffenstufe $tier freigeschaltet';
  }

  @override
  String get cheatsEnabled => 'Cheats aktiviert';

  @override
  String get cheatsDisabled => 'Cheats deaktiviert';

  @override
  String get cheatsMaxed =>
      'CHEAT: Credits maximiert, alle Waffen freigeschaltet';

  @override
  String get cheats => 'CHEATS';

  @override
  String get maxCredits => 'MAX CREDITS';

  @override
  String get sectionStats => 'WERTE';

  @override
  String get sectionLoadout => 'BEWAFFNUNG';

  @override
  String levelShort(int level) {
    return 'St.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'AUF';

  @override
  String get sell => 'VERKAUFEN';

  @override
  String get buy => 'KAUFEN';

  @override
  String get commandCenter => 'KOMMANDOZENTRUM';

  @override
  String get pilot => 'Pilot';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'PUNKTE';

  @override
  String get nextWeapon => 'NÄCHSTE WAFFE';

  @override
  String pointsValue(String points) {
    return '$points Pkt.';
  }

  @override
  String get slotFront => 'Front';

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
  String get launchMission => 'MISSION STARTEN';

  @override
  String get startMission => 'MISSION BEGINNEN';

  @override
  String get continueMission => 'MISSION FORTSETZEN';

  @override
  String get padControlsHint =>
      '[↑↓] Zeile   [←→] Auswahl   [A] Kaufen/Verbessern/Wechseln   [X/Y] Verkaufen   [OPTIONS] Weiter';

  @override
  String get host => 'HOSTEN';

  @override
  String hostingAs(String name) {
    return 'HOST als $name';
  }

  @override
  String get join => 'BEITRETEN';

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
  String get overload => 'ÜBERLAST';

  @override
  String weaponOff(String weapon) {
    return '$weapon AUS — Generator zu schwach';
  }

  @override
  String unlocksAt(String points) {
    return 'Freigeschaltet ab $points Pkt.';
  }

  @override
  String joinConnecting(String target) {
    return 'Verbinde mit $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'Der Host hat nicht geantwortet: $reason.\n\nBeide Spieler müssen im selben WLAN sein (ein persönlicher Hotspot geht auch) und der Host muss HOST gedrückt haben. Prüfe die Adresse und versuche es erneut.';
  }

  @override
  String get lanJoinNoAnswer => 'keine Antwort';

  @override
  String objBossUnder(int seconds) {
    return 'Zerstöre den Bosskern binnen $seconds s nach seiner Ankunft';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'TRESOR';

  @override
  String get rackSide => 'Seite';

  @override
  String get rackHull => 'Rumpf';

  @override
  String get rarityCommon => 'GEWÖHNLICH';

  @override
  String get rarityRare => 'SELTEN';

  @override
  String get rarityMythic => 'MYTHISCH';

  @override
  String get curse => 'FLUCH';

  @override
  String get modFit => 'EINBAUEN';

  @override
  String get modUnfit => 'AUSBAUEN';

  @override
  String get modForge => 'SCHMIEDE';

  @override
  String get forgeHint =>
      'Wähle 3 einer Seltenheit, um 1 der nächsten zu schmieden';

  @override
  String get vaultEmpty =>
      'Noch keine Mods. Schließe einen Knoten mit allen Sternen ab, besiege einen Boss schnell oder einen Endlos-Boss.';

  @override
  String modNeeds(String families) {
    return 'Wirkt mit $families';
  }

  @override
  String get modRackFull => 'Rack voll';

  @override
  String get modAlreadyFitted => 'Schon eingebaut';

  @override
  String get modWrongRack => 'Passt nicht in dieses Rack';

  @override
  String modsSpilled(int n) {
    return '$n Mods zurück im Tresor';
  }

  @override
  String get hullLocked => 'Gesperrt';

  @override
  String hullUnlockBoss(int n) {
    return 'Besiege Kampagnenboss $n';
  }

  @override
  String get hullUnlockFinish => 'Beende die Kampagne oder erreiche Sektor 30';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'TRF';

  @override
  String get perkNone => 'Standardschiff';

  @override
  String get perkAfterimage => 'Stillhalten: Schüsse ×1,5';

  @override
  String get perkBulwark => 'Schaden hinter dem Schild halbiert';

  @override
  String get perkOverclock => 'Feuert Waffen bis 130 % Kapazität, langsamer';

  @override
  String get perkBattery => 'Eine Gratis-Drohne fliegt mit';

  @override
  String get rewardTitle => 'BELOHNUNG';

  @override
  String newHull(String name) {
    return 'Neuer Rumpf: $name';
  }

  @override
  String get socketEmpty => 'leer';

  @override
  String fxStreams(int n) {
    return '$n parallele Ströme';
  }

  @override
  String fxFan(int n) {
    return 'Fächer aus $n Schüssen';
  }

  @override
  String fxSalvo(int n) {
    return 'Salve aus $n Schüssen';
  }

  @override
  String fxFireRate(String x) {
    return 'Feuerrate ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Schaden ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Schussgeschwindigkeit ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Schussgröße ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Energiebedarf ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Zielsuche +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Durchschlägt $n Ziele';
  }

  @override
  String get fxPierceAll => 'Durchschlägt alles';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % Chance auf ×$x Schaden';
  }

  @override
  String fxBossCrit(String x) {
    return '×$x Krits gegen Bosse';
  }

  @override
  String fxFork(int n) {
    return 'Abschüsse streuen $n Schüsse';
  }

  @override
  String get fxChain => 'Streuschüsse streuen weiter';

  @override
  String get fxSplit => 'Teilt sich bei Treffer in zwei';

  @override
  String get fxFrost => 'Treffer bremsen Gegner';

  @override
  String get fxCrossfire => 'Seitenwaffen zielen zur Mitte';

  @override
  String get fxRearguard => 'Seitenwaffen feuern auch nach hinten';

  @override
  String get fxOrbit => 'Schüsse schlängeln sich';

  @override
  String fxBounce(int n) {
    return 'Prallt $n× von den Wänden ab';
  }

  @override
  String get fxBounceTop => '…und von oben';

  @override
  String get fxOverdrive => 'Feuert auch auf Energieschuld';

  @override
  String get fxReactor => 'Überlastete Waffen feuern trotzdem, langsam';

  @override
  String fxGenPower(String x) {
    return 'Generator-Ladung ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Generator-Kapazität ×$x';
  }

  @override
  String get fxSurge => 'Voller Generator: Schüsse ×2';

  @override
  String fxSiphon(int pct) {
    return 'Abschüsse füllen $pct % Energie auf';
  }

  @override
  String fxHp(String x) {
    return 'Rumpf ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Schild ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Schildregeneration ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Abschüsse heilen $n HP';
  }

  @override
  String get fxMagnet => 'Zieht Extras an';

  @override
  String get fxMagnetAll => 'Zieht alle Extras an';

  @override
  String fxReflect(int pct) {
    return '$pct % der Schüsse prallen vom Schild zurück';
  }

  @override
  String get fxReflectGuided => 'Reflektierte Schüsse suchen ihr Ziel';

  @override
  String fxGhost(String sec) {
    return '$sec s unverwundbar nach Rumpftreffer';
  }

  @override
  String get fxNova => 'Schild bricht: Explosion über den ganzen Schirm';

  @override
  String fxAgility(String x) {
    return 'Wendigkeit ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Trefferzone ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Credits ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Punkte ×$x';
  }

  @override
  String get fxSatellite => 'Eine Kampfdrohne fliegt mit';

  @override
  String get fxTimewarp => 'Rumpftreffer verlangsamt die Zeit';

  @override
  String get fxGambler => 'Jeder Schuss ist eine Zufallswaffe';

  @override
  String get vaultAll => 'ALLE';

  @override
  String get sigilMissUnknown => 'unbekannte Form';

  @override
  String get sigilMissTooSlow => 'zu langsam';

  @override
  String get sigilMissSkippedDot => 'Punkt ausgelassen';

  @override
  String get sigilMissLeftRimEarly => 'zu früh losgelassen';

  @override
  String get sigilMissWrongDirection => 'rückwärts gezeichnet';

  @override
  String get sigilMissWrongLayer => 'falsche Schultertaste';

  @override
  String get sigilDry => 'zu wenig Ladung';

  @override
  String get sigilBusy => 'vorheriges läuft noch';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'BOSS-TEILE';

  @override
  String get arenaBareCore => 'nackter Kern';

  @override
  String get arenaCompanions => 'BEGLEITER';

  @override
  String get arenaCharge => 'LADUNG';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'WELTTEMPO';

  @override
  String get arenaDrill => 'DRILL';

  @override
  String get arenaFreePlay => 'FREIES SPIEL';

  @override
  String get arenaFight => 'KÄMPFEN';

  @override
  String get arenaNewBoss => 'NEUER BOSS';

  @override
  String get arenaLeave => 'ARENA VERLASSEN';

  @override
  String get arenaHint =>
      'Der Boss kehrt zurück, sobald er fällt. Hier wird nichts gespeichert.';

  @override
  String get arenaColCast => 'GEWIRKT';

  @override
  String get arenaColMiss => 'DANEBEN';

  @override
  String get arenaColAvg => 'SCHNITT';

  @override
  String get arenaColBest => 'BESTE';

  @override
  String get arenaColTime => 'SCHNELLSTE';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Bosse $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'PAD: SIGILLE';

  @override
  String get padSchemeClassic => 'PAD: KLASSISCH';

  @override
  String get padSouthpawOn => 'LINKSHÄNDER: AN';

  @override
  String get padSouthpawOff => 'LINKSHÄNDER: AUS';

  @override
  String get sigilDescHop => 'Ein schneller Satz in Stickrichtung';

  @override
  String get sigilDescSidestep => 'Ein langer Seitschritt quer übers Feld';

  @override
  String get sigilDescStrike =>
      'Vorstoß mit drei schweren Schüssen, dann zurück';

  @override
  String get sigilDescRetreat =>
      'Rückzug, während Deckungsfeuer nach vorn geht';

  @override
  String get sigilDescDash =>
      'Diagonaler Sprint durchs Feuer, mittendrin unverwundbar';

  @override
  String get sigilDescRoll => 'Eine Fassrolle zur Seite, unverwundbar';

  @override
  String get sigilDescShadow =>
      'Klemm dich unter den nächsten Gegner und feuere weiter';

  @override
  String get sigilDescEcho =>
      'Ein Schatten wiederholt deine letzten zwei Sekunden mit halbem Schaden';

  @override
  String get sigilDescLoop =>
      'Looping über Kopf: Schüsse fliegen unter dir durch';

  @override
  String get sigilDescSlalom => 'S-Kurve quer übers Feld mit Fächerfeuer';

  @override
  String get sigilDescCorkscrew =>
      'Korkenzieher nach vorn, Feuer rundum, unverwundbar';

  @override
  String get sigilDescSnapshot => 'Ein schwerer Schuss in Stickrichtung';

  @override
  String get sigilDescBroadside => 'Eine Salve aus beiden Flanken';

  @override
  String get sigilDescVolley => 'Fünf geladene Strahlen nach vorn';

  @override
  String get sigilDescCaltrop =>
      'Leg eine Mine, die Schüsse schluckt und explodiert';

  @override
  String get sigilDescFrenzy => 'Waffen feuern ein paar Sekunden schneller';

  @override
  String get sigilDescStasis =>
      'Gegner und ihre Schüsse werden halb so schnell';

  @override
  String get sigilDescHalo =>
      'Schild lädt viermal schneller und nichts kommt durch';

  @override
  String get sigilDescRadial => 'Ein Ring aus sechzehn Schüssen';

  @override
  String get sigilDescStorm => 'Alle Waffen feuern auf Anschlag, gratis';

  @override
  String get sigilDescPing => 'Begleiter bündeln das Feuer in Stickrichtung';

  @override
  String get sigilDescWingman =>
      'Ruf einen Flügelmann an die gezeichnete Flanke';

  @override
  String get sigilDescHunter =>
      'Ruf einen Jäger, der vorausfliegt und Ziele wählt';

  @override
  String get sigilDescWarden =>
      'Ruf einen Wächter, der die Schüsse für dich abfängt';

  @override
  String get sigilDescFormation => 'Begleiter wechseln zwischen breit und Keil';

  @override
  String get sigilDescWhirl =>
      'Begleiter kreisen um dich und schlucken Schüsse';

  @override
  String get sigilDescSacrifice =>
      'Begleiter stürzen sich hinein und explodieren, Ladung kommt zurück';

  @override
  String get grimoire => 'GRIMOIRE';

  @override
  String get grimoireHint =>
      'Zeichne mit dem rechten Stick. Halte LB für ARMS, RB für WING, beide für MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'Kosten $cost';
  }

  @override
  String get sigilUntouchable => 'unverwundbar';

  @override
  String get lessonWatch => 'ZUSCHAUEN';

  @override
  String get lessonTrace => 'NACHZEICHNEN';

  @override
  String get lessonSlow => 'LANGSAM';

  @override
  String get lessonLive => 'VOLLES TEMPO';

  @override
  String get lessonStreak => 'FÜNFMAL HINTEREINANDER';

  @override
  String get lessonLearned => 'GELERNT';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Rechten Stick antippen';

  @override
  String get hintLoop => 'Zeichne einen Kreis: du fliegst über die Schüsse';

  @override
  String get hintStream => 'LT drücken: zwei oder drei Strahlen';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'KEINE';

  @override
  String kataNext(String sigil, String secs) {
    return 'nächstes $sigil in $secs s';
  }

  @override
  String get arenaGauntlet => 'SPIESSRUTENLAUF';

  @override
  String get arenaOn => 'AN';

  @override
  String get arenaOff => 'AUS';

  @override
  String gauntletRating(int rating, int best) {
    return 'Wertung $rating · Bestwert $best';
  }

  @override
  String get duelWarning => 'WARNUNG';

  @override
  String get duelHintPad1 => 'Rechter Stick zielt und feuert';

  @override
  String get duelHintPad2Rt =>
      'Halte RT, LB oder RB: Der rechte Stick zeichnet Sigillen';

  @override
  String get duelHintPad2Lt =>
      'Halte LT, LB oder RB: Der rechte Stick zeichnet Sigillen';

  @override
  String get duelHintClassic =>
      'Linker Stick fliegt · B, RB oder RT feuern, wohin die Nase zeigt';

  @override
  String get duelHintKeys1 => 'Pfeiltasten zielen und feuern · WASD fliegt';

  @override
  String get duelHintKeys2 =>
      'Leertaste feuert, wohin die Nase zeigt · der Ziffernblock zeichnet Sigillen';

  @override
  String get arenaDuelBinding => 'DUELL-HALTUNG';

  @override
  String get duelBindingRt => 'RT + STICK';

  @override
  String get duelBindingLt => 'LT + STICK';

  @override
  String get arenaDuelFrame => 'PAD-VORNE';

  @override
  String get duelFrameNose => 'DIE NASE';

  @override
  String get duelFrameUp => 'OBEN';

  @override
  String get arenaDuelAimFires => 'ZIELEN FEUERT';

  @override
  String get duelCutInFirst => 'BOSS-NAHAUFNAHME: ERSTES MAL';

  @override
  String get duelCutInAlways => 'BOSS-NAHAUFNAHME: IMMER';

  @override
  String get duelCutInNever => 'BOSS-NAHAUFNAHME: NIE';

  @override
  String get arenaDuelDrill => 'DUELL-ÜBUNG';

  @override
  String get duelDrillOff => 'KEINE';

  @override
  String get duelDrillAim => 'ZIELEN UND FEUERN';

  @override
  String get duelDrillAimHow =>
      'Richte den rechten Stick auf den Boss und triff ihn';

  @override
  String get duelDrillHold => 'NASE HALTEN';

  @override
  String get duelDrillHoldHow =>
      'Halte eine Haltungstaste und fliege: Die Nase bleibt stehen';

  @override
  String get duelDrillDraw => 'NACH VORNE ZEICHNEN';

  @override
  String get duelDrillDrawHow =>
      'Zeichne in der Haltung ein Sigill zum Boss hin';

  @override
  String get duelDrillTurn => 'UMDREHEN';

  @override
  String get duelDrillTurnHow =>
      'Der Boss ist unter dir: Dreh die Nase und triff ihn';

  @override
  String get duelDrillDone => 'GESCHAFFT';

  @override
  String get swapHint => 'Mit zwei Fingern feuerst du dein zweites Waffenset';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: stärkere Schüsse';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: Rumpf repariert';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount Schild, lädt schneller';
  }

  @override
  String get pickupGenerator =>
      'Stärkerer Generator: mehr Energie für die Waffen';

  @override
  String pickupCredits(String amount) {
    return '+$amount Credits für das ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Waffen-Pickups erhöhen die Stufe: mehr Schaden, schnelleres Feuer';

  @override
  String get tutPickupHealth =>
      'Reparaturen flicken die Hülle; bei voller Hülle steigt max. HP';

  @override
  String get tutPickupShield =>
      'Der Schild fängt Treffer vor der Hülle ab und lädt sich selbst auf';

  @override
  String get tutPickupGenerator =>
      'Der Generator speist deine Waffen: mehr Energie, mehr Feuer';

  @override
  String get tutPickupCredits =>
      'Mit Credits kaufst du Waffen und Upgrades im ComCenter';

  @override
  String get tutBoss =>
      'BOSS! Seine Energie ist der Balken oben. Bleib in Bewegung, feuer!';

  @override
  String get tutLowHp => 'Hülle schwach! Reparaturen oder das ComCenter helfen';

  @override
  String get tutGenStarved =>
      'Deine Waffen brauchen mehr Energie als der Generator: upgrade ihn';

  @override
  String get tutCanAfford =>
      'Du kannst dir ein Upgrade leisten: ab ins ComCenter nach der Runde';

  @override
  String get tutFly =>
      'Ziehen zum Fliegen. Deine Waffen feuern, solange du berührst';

  @override
  String get introCollect =>
      'Schnapp dir die Symbole, die Gegner fallen lassen';

  @override
  String get introShop =>
      'Zwischen den Runden gibst du Credits im ComCenter aus';

  @override
  String get objBoss => 'Ziel: Überlebe die Wellen und besiege den Boss';

  @override
  String get objSurvive => 'Ziel: Überlebe die Wellen';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits Credits · $kills Abschüsse';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Beste Waffe: $weapon';
  }

  @override
  String get deathBoss =>
      'Boss-Schüsse treffen hart: ein stärkerer Schild verschafft Zeit';

  @override
  String get deathShield =>
      'Verbessere den Schild im ComCenter: er schützt die Hülle';

  @override
  String get deathGuns =>
      'Stärkere Waffen räumen Wellen ab, bevor sie dir schaden';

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
      '[↑↓] Zeile   [←→] Auswahl   [ENTER] Kaufen/Verbessern/Wechseln   [ENTF] Verkaufen   [ESC] Weiter';

  @override
  String get swapHintMouse =>
      'Halte die rechte Maustaste oder Shift, um mit deinen zweiten Waffen zu feuern';

  @override
  String get tutFlyMouse =>
      'Bewege die Maus zum Fliegen. Halte die linke Taste zum Feuern';

  @override
  String get grimoireHintKeys =>
      'Tippe die Formen auf dem Ziffernblock oder auf U I O / J K L / M , . Halte Shift für ARMS, Strg für WING, beide für MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Tippe eine Ziffernblock-Taste: du springst in diese Richtung';

  @override
  String get hintLoopKeys =>
      'Tippe einen Kreis auf dem Ziffernblock: du fliegst über die Schüsse';

  @override
  String get hintStreamKeys =>
      'Drücke E: zwei oder drei Strahlen. Q geht zurück';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'NOCHMAL SPIELEN';

  @override
  String get hintWeapon => 'Waffe';

  @override
  String get hintAction => 'Aktion';

  @override
  String get hintConfirm => 'Bestätigen';

  @override
  String get hintHold => 'halten';

  @override
  String get hintArea => 'Bereich';

  @override
  String get hintScroll => 'Scrollen';

  @override
  String missingCredits(String amount) {
    return 'Es fehlen $amount Credits';
  }

  @override
  String get newBadge => 'NEU';

  @override
  String get skinOwned => 'Im Besitz';

  @override
  String get skinActive => 'Aktiv';

  @override
  String get modeEndless => 'ENDLOS';

  @override
  String get changeSkin => 'SKIN WECHSELN';

  @override
  String get hintApplyResume => 'Nutzen und weiterfliegen';

  @override
  String get hintBack => 'Zurück';

  @override
  String get hintMode => 'Modus';

  @override
  String objSigilRow(String name, int count) {
    return 'Setze $name $count Mal in Folge ein';
  }

  @override
  String get newSigil => 'NEUE SIGILLE';

  @override
  String lessonStart(String name) {
    return 'TRAINING: $name';
  }

  @override
  String get lessonAgain => 'LEKTION WIEDERHOLEN';

  @override
  String get lessonNext => 'WEITER';

  @override
  String sigilLocked(int mission) {
    return 'noch nicht gelernt: nach Mission $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · gratis';
  }

  @override
  String practiceDone(String name) {
    return '$name: geschafft!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Linker Stick fliegt. Halte $trigger für Dauerfeuer';
  }

  @override
  String get guideHopJax => 'Hop! Kurz antippen, mehr nicht.';

  @override
  String get guideHopMira => 'Billiger kannst du nicht ausweichen.';

  @override
  String get guideCharge =>
      'Sigillen kosten Ladung. Überschuss vom Generator füllt sie auf.';

  @override
  String get guideSidestepJax => 'Sidestep, ein Strich zur Seite.';

  @override
  String get guideSidestepMira =>
      'Der halbe Bildschirm in einer halben Sekunde.';

  @override
  String get guideDrawHop =>
      'Du bist dran. Tipp den rechten Stick an, egal wohin.';

  @override
  String get guideDrawHopKeys =>
      'Du bist dran. Tipp eine Ziffernblock-Taste, Richtung egal.';

  @override
  String get guideDrawAgain =>
      'Noch nicht ganz. Folge der Linie und versuch\'s noch mal.';

  @override
  String get guideRulesRow => 'Jetzt im Ernst: dreimal in Folge.';

  @override
  String get guideRulesReset =>
      'Patzer oder andere Sigille dazwischen, und du fängst von vorn an.';

  @override
  String get guideRulesMission =>
      'Auch die nächste Mission will drei in Folge. Sonst geht\'s nicht weiter.';

  @override
  String get guideRulesFree =>
      'So sind die Regeln. Bis du es schaffst, kostet es keine Ladung.';

  @override
  String get guideRulesAgain =>
      'Gleiche Regeln: hier und dann in der nächsten Mission.';

  @override
  String get guideGo => 'Los!';

  @override
  String guideHit(int count) {
    return 'Das war Nummer $count!';
  }

  @override
  String get guideSlip => 'Daneben. Zurück auf null.';

  @override
  String get guideOther => 'Eine andere Sigille dazwischen. Zurück auf null.';

  @override
  String get guideDoneJax => 'Drei in Folge. Jetzt gehört sie dir.';

  @override
  String get guideDoneMira =>
      'Das Gleiche in der nächsten Mission. Wir sehen uns im Einsatz.';

  @override
  String get newCampaign => 'NEUE KAMPAGNE';

  @override
  String get newCampaignConfirm =>
      'GESAMTER FORTSCHRITT GEHT VERLOREN. NOCHMAL DRÜCKEN';

  @override
  String objLayerRow(String name, int count) {
    return 'Setze $count Mal in Folge eine beliebige $name-Sigille ein';
  }

  @override
  String objPing(int count) {
    return 'Ruf einen Begleiter, dann $count Mal in Folge PING';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: Schalte $count Mal in den dritten Gang';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: Lass dich von $count Schüssen streifen';
  }

  @override
  String objChain(int count) {
    return 'FLOW: Verkette $count verschiedene Sigillen';
  }

  @override
  String get objFlowS => 'Erreiche FLOW S';

  @override
  String get objMega => 'Feuere einen MEGA BLAST ab';

  @override
  String objThrough(int count) {
    return 'Flieg mit einem LOOP über $count Schüsse';
  }

  @override
  String get newSkill => 'NEUE FÄHIGKEIT';

  @override
  String get campaignTeaches =>
      'Die Kampagne bringt dir Sigillen jetzt einzeln bei. Was du schon geflogen bist, gilt als gelernt.';

  @override
  String get guideDrawShape =>
      'Du bist dran. Zeichne diese Form mit dem rechten Stick.';

  @override
  String get guideDrawShapeKeys =>
      'Du bist dran. Tipp ihre Punkte auf dem Ziffernblock, von Ende zu Ende.';

  @override
  String guideDrawHeld(String button) {
    return 'Du bist dran. Halte $button und zeichne.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Halte $button, und du zeichnest Arms.';
  }

  @override
  String get guideArmsMira =>
      'Gleiche Form, gleiche Idee. Nur greift sie jetzt an.';

  @override
  String guideWingJax(String button) {
    return 'Halte $button für die Wing-Ebene.';
  }

  @override
  String get guideWingMira =>
      'Du bist da draußen nicht allein. Wing ruft Begleiter.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Drück $button, während du feuerst.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E schaltet hoch, Q schaltet runter.';

  @override
  String get guideOverstreamMira =>
      'Zwei Strahlen, dann drei. Dein Generator zahlt dafür.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Halte $button.';
  }

  @override
  String get guideFocusMira =>
      'Du wirst langsamer und siehst deine Hitbox. Knapp vorbei bringt Ladung.';

  @override
  String get guideFlowJax => 'Flow. Nie zweimal dieselbe Sigille.';

  @override
  String get guideFlowMira =>
      'Jede neue hebt die Note: mehr Punkte, mehr Ladung.';

  @override
  String guideBreakMira(String button) {
    return 'Anders überlegt? $button bricht eine Sigille ab.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Halte $button und warte.';
  }

  @override
  String get guideMegaMira =>
      'Schild und Generator fließen in einen Strahl. Loslassen feuert.';

  @override
  String get guideThroughJax =>
      'Ein Trick: Loop, direkt über eine Wand aus Schüssen.';

  @override
  String get guideThroughMira =>
      'Jeder Schuss unter dir bringt Ladung. Fünf zahlen den halben Loop.';

  @override
  String get guideFirstSJax => 'Der letzte Trick: der billigste Weg zum S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Antippen. $arms und antippen. $wing und antippen. Drei Runden.';
  }

  @override
  String get guideFinaleJax => 'Das war alles. Dein Grimoire ist komplett.';

  @override
  String get guideFinaleMira =>
      'Arena und Spießrutenlauf sind offen. Zeig, was du kannst.';

  @override
  String get guideDuelJax => 'Ein Boss! Das hier wird ein Duell.';

  @override
  String get guideDuelMira =>
      'Dein Bug dreht sich jetzt. Der rechte Stick zielt.';

  @override
  String get guideDuelMiraKeys =>
      'Dein Bug dreht sich jetzt. Die Pfeiltasten zielen.';

  @override
  String guideDuelDraw(String button) {
    return 'Für eine Sigille halte $button. Vorn ist, wohin du zielst.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Sigillen tippst du wie bisher. Vorn ist, wohin du zielst.';

  @override
  String get guideRulesNext => 'Die nächste Mission will dasselbe von dir.';

  @override
  String get guideRulesStar =>
      'In der nächsten Mission gibt\'s dafür einen Stern. Kein Muss.';

  @override
  String guideGoLayer(String button) {
    return 'Los! Drei beliebige mit $button, in Folge.';
  }

  @override
  String guideGoPing(String button) {
    return 'Ruf einen her. Dann $button und antippen, dreimal in Folge.';
  }

  @override
  String get guideGoGear => 'Ganz durchdrücken, dreimal. Dazwischen loslassen.';

  @override
  String get guideGoGearKeys =>
      'Dreimal hoch in den dritten Gang. Dazwischen runterschalten.';

  @override
  String get guideGoGraze => 'Halten, und drei Schüsse knapp vorbeilassen.';

  @override
  String get guideGoChain => 'Drei verschiedene, direkt nacheinander!';

  @override
  String get guideGoMega => 'Einer reicht. Lass ihn raus!';

  @override
  String get guideGoThrough => 'Da kommt die Wand. Loop!';

  @override
  String get guideGoFirstS => 'Du bist dran, bis ganz rauf zum S!';

  @override
  String get guideAlone =>
      'Niemand da, der dich hört. Ruf erst einen Begleiter.';

  @override
  String get guideBroken => 'Die Kette ist gerissen. Fang neu an.';

  @override
  String get guideDoneSystem => 'Genau so. Das gehört jetzt dir.';

  @override
  String get guideStrikeJax => 'Strike, von hinten nach vorn!';

  @override
  String get guideStrikeMira =>
      'Vorstoß, drei schwere Schüsse und wieder zurück.';

  @override
  String get guideRetreatJax => 'Retreat, von vorn nach hinten.';

  @override
  String get guideRetreatMira => 'Zurückfallen, und die Waffen reden weiter.';

  @override
  String get guideDashJax => 'Dash, von Ecke zu Ecke.';

  @override
  String get guideDashMira =>
      'Mitten durch ihr Feuer. Auf halbem Weg unverwundbar.';

  @override
  String get guideRollJax => 'Roll, ein Viertelkreis.';

  @override
  String get guideRollMira =>
      'Eine Fassrolle. Die Schüsse gehen einfach durch.';

  @override
  String get guideShadowJax => 'Shadow, Halbkreis oben rüber.';

  @override
  String get guideShadowMira =>
      'Hält dich unter dem nächsten Gegner, und du feuerst weiter.';

  @override
  String get guideEchoJax => 'Echo, Halbkreis unten durch.';

  @override
  String get guideEchoMira =>
      'Ein Schatten wiederholt deine letzten zwei Sekunden. Doppelt Feuer.';

  @override
  String get guideLoopJax => 'Loop! Ein ganzer Kreis.';

  @override
  String get guideLoopMira =>
      'Hoch und drüber. Ihre Schüsse fliegen unter dir durch.';

  @override
  String get guideSlalomJax => 'Slalom: Zeichne ein Z.';

  @override
  String get guideSlalomMira =>
      'Eine S-Kurve quer übers Feld, mit Fächerfeuer.';

  @override
  String get guideCorkscrewJax => 'Und Corkscrew, zwei ganze Kreise!';

  @override
  String get guideCorkscrewMira =>
      'Kreiselnd nach vorn, Feuer rundum, und nichts kann dich treffen.';

  @override
  String get guideSnapshotMira =>
      'Ein schwerer Schuss, genau in Stickrichtung.';

  @override
  String get guideBroadsideMira =>
      'Beide Flanken feuern. Ideal gegen Schwärme von der Seite.';

  @override
  String get guideVolleyJax => 'Volley, von hinten nach vorn.';

  @override
  String get guideVolleyMira =>
      'Fünf geladene Strahlen nach vorn. Da schmilzt jeder Boss.';

  @override
  String get guideCaltropMira =>
      'Eine Mine, die Schüsse schluckt und dann hochgeht.';

  @override
  String get guideFrenzyJax => 'Frenzy, ein Viertelkreis.';

  @override
  String get guideFrenzyMira =>
      'Drei Sekunden schnelleres Feuer. Heb\'s dir für eine frische Welle auf.';

  @override
  String get guideStasisJax => 'Stasis! Halbkreis oben rüber.';

  @override
  String get guideStasisMira =>
      'Alles läuft halb so schnell. Durchatmen, zielen, ausweichen.';

  @override
  String get guideHaloJax => 'Halo, Halbkreis unten durch.';

  @override
  String get guideHaloMira =>
      'Nichts kommt durch, und der Schild lädt viermal schneller.';

  @override
  String get guideRadialJax => 'Radial: ein ganzer Kreis.';

  @override
  String get guideRadialMira =>
      'Sechzehn Schüsse im Ring. Umzingelt? Nicht mehr lange.';

  @override
  String get guideStormJax => 'Und jetzt die Große. Storm, zwei ganze Kreise!';

  @override
  String get guideStormMira =>
      'Alle Waffen auf Anschlag, und das gratis. Schau dir das an!';

  @override
  String get guideWingmanJax => 'Wingman! Ein Strich zur Seite.';

  @override
  String get guideWingmanMira =>
      'Ein Flügelmann kommt auf die Seite, zu der du zeichnest.';

  @override
  String get guideHunterMira =>
      'Fliegt voraus und holt die Ziele für dich runter.';

  @override
  String get guideWardenMira =>
      'Dein Bodyguard. Schluckt die Schüsse, die dir gelten.';

  @override
  String get guidePingJax => 'Ping, nur kurz antippen.';

  @override
  String get guidePingMira =>
      'Alle Begleiter bündeln ihr Feuer, wo du hinzeigst.';

  @override
  String get guideFormationMira =>
      'Breit deckt das Feld ab, der Keil bricht durch.';

  @override
  String get guideWhirlJax => 'Whirl, ein ganzer Kreis.';

  @override
  String get guideWhirlMira =>
      'Begleiter kreisen um dich und schlucken das Feuer.';

  @override
  String get guideSacrificeJax => 'Und Sacrifice, Halbkreis unten durch.';

  @override
  String get guideSacrificeMira =>
      'Sie stürzen sich rein, explodieren, und du kriegst Ladung zurück.';

  @override
  String get bossFight => 'BOSSKAMPF';

  @override
  String get bossFightWon => 'ALLE BOSSE BESIEGT';

  @override
  String get bossFightBuild =>
      'Im vollständigen Spiel baust du solche Schiffe selbst.';

  @override
  String get demoEndTitle => 'ENDE DER DEMO';

  @override
  String get demoFullGame =>
      'Das vollständige Spiel bietet alle 20 Missionen, alle Skins, die Arena und Koop. Dein Fortschritt bleibt erhalten.';

  @override
  String get demoGetFull => 'VOLLVERSION HOLEN';

  @override
  String get demoLocked => 'VOLLVERSION';
}

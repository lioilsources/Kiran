// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'ANNULER';

  @override
  String get connect => 'CONNEXION';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Connexion à $hostName impossible';
  }

  @override
  String get nearbyJoinFailedBody =>
      'L\'hôte était visible, mais la liaison ne s\'est pas établie.\n\nLe jeu à proximité nécessite le Wi-Fi pair à pair, qu\'iOS coupe tant qu\'un partage de connexion est actif. Désactivez le partage de connexion sur les deux appareils et réessayez, ou connectez-les au même Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Mission échouée — équipement et crédits conservés. Réessayez depuis le Centre de commandement.';

  @override
  String get gameOverEndless =>
      'Reconstruction au secteur 1 — équipement et crédits conservés';

  @override
  String get waitingForHost => 'En attente de l\'hôte...';

  @override
  String get waitingForHostHint =>
      'La partie commencera quand l\'hôte sera prêt';

  @override
  String get vesselLost => 'VAISSEAU PERDU';

  @override
  String scoreValue(String score) {
    return 'Score : $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Crédits : $credits';
  }

  @override
  String get creditsPrefix => 'Crédits : ';

  @override
  String get leaderboard => 'CLASSEMENT';

  @override
  String get achievements => 'SUCCÈS';

  @override
  String get redeploy => 'REDÉPLOYER';

  @override
  String get resume => 'REPRENDRE';

  @override
  String get pause => 'PAUSE';

  @override
  String get paused => 'EN PAUSE';

  @override
  String get skins => 'APPARENCES';

  @override
  String get skin => 'APPARENCE';

  @override
  String get soundOn => 'SON : OUI';

  @override
  String get soundOff => 'SON : NON';

  @override
  String get musicOn => 'MUSIQUE : OUI';

  @override
  String get musicOff => 'MUSIQUE : NON';

  @override
  String get statsOn => 'STATS : OUI';

  @override
  String get statsOff => 'STATS : NON';

  @override
  String get mainMenu => 'MENU PRINCIPAL';

  @override
  String get quitToDesktop => 'QUITTER LE JEU';

  @override
  String get selectSkin => 'CHOISIR UNE APPARENCE';

  @override
  String get difficulty => 'DIFFICULTÉ';

  @override
  String get language => 'LANGUE';

  @override
  String get languageAuto => 'AUTO';

  @override
  String get difficultyEasy => 'FACILE';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'DIFFICILE';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'CAMPAGNE';

  @override
  String get quit => 'QUITTER';

  @override
  String get restorePurchases => 'RESTAURER LES ACHATS';

  @override
  String get locked => 'VERROUILLÉ';

  @override
  String get mainMenuTooltip => 'Menu principal';

  @override
  String nodeLevel(int level) {
    return 'NIVEAU $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NIVEAU $level · BOSS $ordinal';
  }

  @override
  String get nodeLockedHint =>
      'Verrouillé. Terminez d\'abord la mission précédente.';

  @override
  String get flyAgain => 'REJOUER';

  @override
  String get launch => 'DÉCOLLER';

  @override
  String zoneLabel(int zone) {
    return 'ZONE $zone';
  }

  @override
  String get objectiveStar => 'ÉTOILE';

  @override
  String get continueButton => 'CONTINUER';

  @override
  String get replayNode => 'REJOUER LA MISSION';

  @override
  String get retry => 'RÉESSAYER';

  @override
  String get nodeCleared => 'MISSION RÉUSSIE';

  @override
  String get nodeFailed => 'MISSION ÉCHOUÉE';

  @override
  String get weaponTierUnlocked => 'NOUVEAU PALIER D\'ARMES';

  @override
  String get onSaleInComCenter => 'En vente au Centre de commandement.';

  @override
  String weaponGift(String weapon) {
    return '$weapon : un cadeau, il t\'attend dans le hangar.';
  }

  @override
  String get requiredTasksHint =>
      'Les tâches obligatoires décident de la mission. Rejouez-la : ce que vous avez gagné reste acquis.';

  @override
  String get objClear => 'Nettoyer le secteur';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abattre $count ennemis',
      one: 'Abattre 1 ennemi',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Ne subir aucun dégât à la coque';

  @override
  String objHull(int percent) {
    return 'Finir avec plus de $percent % de coque';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Éliminer $count ennemis avec $weapon',
      one: 'Éliminer 1 ennemi avec $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Éliminer $count ennemis avec les armes latérales',
      one: 'Éliminer 1 ennemi avec les armes latérales',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Décoller avec $weapon à l\'avant';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Décoller avec $weapon sur un flanc';
  }

  @override
  String get objBuySideGun =>
      'Acheter une arme latérale au Centre de commandement';

  @override
  String objUpgradeGenerator(int level) {
    return 'Améliorer le générateur au niveau $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Améliorer l\'arme avant au niveau $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Améliorer une arme latérale au niveau $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ramasser $count bonus',
      one: 'Ramasser 1 bonus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Détruire $count formations entières',
      one: 'Détruire 1 formation entière',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Ne percuter aucun astéroïde';

  @override
  String objUnderTime(int seconds) {
    return 'Finir en moins de $seconds s';
  }

  @override
  String get objStripBoss => 'Détruire chaque pièce du boss avant le noyau';

  @override
  String get joinCoopTitle => 'Rejoindre en coop';

  @override
  String get cannotSearchNetwork => 'Impossible de chercher sur ce réseau';

  @override
  String get joinHintNearby =>
      'Le même Wi-Fi fonctionne sur tous les appareils. iPhone, iPad et Mac se trouvent aussi à proximité sans Wi-Fi, si le partage de connexion est coupé sur les deux.';

  @override
  String get joinHintWifi =>
      'Les deux joueurs doivent être sur le même Wi-Fi ; un partage de connexion fonctionne aussi.';

  @override
  String noHostsYet(String hint) {
    return 'Aucun hôte pour l\'instant. $hint';
  }

  @override
  String get lookingForHosts =>
      'Recherche d\'hôtes sur ce Wi-Fi et à proximité…';

  @override
  String get hostNearby => 'À proximité · Bluetooth / Wi-Fi pair à pair';

  @override
  String hostSameWifi(String address) {
    return '$address · même Wi-Fi';
  }

  @override
  String get enterIpManually => 'Saisir l\'IP manuellement';

  @override
  String get hudHp => 'PV';

  @override
  String get hudShield => 'BOU';

  @override
  String get hudPower => 'ÉNE';

  @override
  String get hudGen => 'GÉN';

  @override
  String bossShielded(String name) {
    return '$name — PROTÉGÉ';
  }

  @override
  String get bossPartTurret => 'Tourelle';

  @override
  String get bossPartShieldPod => 'Module bouclier';

  @override
  String get bossPartThruster => 'Propulseur';

  @override
  String get bossPartCannon => 'Canon';

  @override
  String sectorUnknownSpace(int level) {
    return 'Secteur $level — Espace inconnu';
  }

  @override
  String get player2Joined => 'Le joueur 2 a rejoint la partie !';

  @override
  String get player2Disconnected => 'Le joueur 2 s\'est déconnecté';

  @override
  String get hostDisconnected => 'L\'hôte s\'est déconnecté';

  @override
  String maxLevelSold(String amount) {
    return 'Niveau max ! Vendu pour \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Niveau d\'armes $tier débloqué';
  }

  @override
  String get cheatsEnabled => 'Triches activées';

  @override
  String get cheatsDisabled => 'Triches désactivées';

  @override
  String get cheatsMaxed =>
      'TRICHE : crédits au maximum, toutes les armes débloquées';

  @override
  String get cheats => 'TRICHES';

  @override
  String get maxCredits => 'CRÉDITS MAX';

  @override
  String get sectionStats => 'STATS';

  @override
  String get sectionLoadout => 'ARMEMENT';

  @override
  String levelShort(int level) {
    return 'Nv.$level';
  }

  @override
  String get max => 'MAX';

  @override
  String get upgradeShort => 'AMÉL';

  @override
  String get sell => 'VENDRE';

  @override
  String get buy => 'ACHETER';

  @override
  String get commandCenter => 'CENTRE DE COMMANDEMENT';

  @override
  String get pilot => 'Pilote';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'SCORE';

  @override
  String get nextWeapon => 'ARME SUIVANTE';

  @override
  String pointsValue(String points) {
    return '$points pts';
  }

  @override
  String get slotFront => 'Avant';

  @override
  String get slotLeft => 'Gauche';

  @override
  String get slotRight => 'Droite';

  @override
  String get slotGen => 'Gén';

  @override
  String get slotShield => 'Bouclier';

  @override
  String get power => 'ÉNE';

  @override
  String get launchMission => 'LANCER LA MISSION';

  @override
  String get startMission => 'COMMENCER LA MISSION';

  @override
  String get continueMission => 'CONTINUER LA MISSION';

  @override
  String get padControlsHint =>
      '[↑↓] Ligne   [←→] Choisir   [A] Acheter/Améliorer/Changer   [X/Y] Vendre   [OPTIONS] Continuer';

  @override
  String get host => 'HÉBERGER';

  @override
  String hostingAs(String name) {
    return 'HÔTE : $name';
  }

  @override
  String get join => 'REJOINDRE';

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
  String get overload => 'SURCHARGE';

  @override
  String weaponOff(String weapon) {
    return '$weapon HORS SERVICE — générateur trop faible';
  }

  @override
  String unlocksAt(String points) {
    return 'Débloqué à $points pts';
  }

  @override
  String joinConnecting(String target) {
    return 'Connexion à $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'L\'hôte n\'a pas répondu : $reason.\n\nLes deux joueurs doivent être sur le même Wi-Fi (un partage de connexion fonctionne aussi) et l\'hôte doit avoir appuyé sur HOST. Vérifiez l\'adresse et réessayez.';
  }

  @override
  String get lanJoinNoAnswer => 'aucune réponse';

  @override
  String objBossUnder(int seconds) {
    return 'Détruis le noyau du boss dans les $seconds s suivant son arrivée';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'COFFRE';

  @override
  String get rackSide => 'Côté';

  @override
  String get rackHull => 'Coque';

  @override
  String get rarityCommon => 'COMMUN';

  @override
  String get rarityRare => 'RARE';

  @override
  String get rarityMythic => 'MYTHIQUE';

  @override
  String get curse => 'MALÉDICTION';

  @override
  String get modFit => 'MONTER';

  @override
  String get modUnfit => 'RETIRER';

  @override
  String get modForge => 'FORGE';

  @override
  String get forgeHint =>
      'Choisis 3 d\'une rareté pour en forger 1 de la suivante';

  @override
  String get vaultEmpty =>
      'Pas encore de mods. Termine un nœud avec toutes les étoiles, bats un boss vite ou abats un boss en mode infini.';

  @override
  String modNeeds(String families) {
    return 'Fonctionne avec $families';
  }

  @override
  String get modRackFull => 'Rack plein';

  @override
  String get modAlreadyFitted => 'Déjà monté';

  @override
  String get modWrongRack => 'Ne va pas dans ce rack';

  @override
  String modsSpilled(int n) {
    return '$n mods de retour au coffre';
  }

  @override
  String get hullLocked => 'Verrouillé';

  @override
  String hullUnlockBoss(int n) {
    return 'Bats le boss de campagne $n';
  }

  @override
  String get hullUnlockFinish => 'Termine la campagne ou atteins le secteur 30';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'IMP';

  @override
  String get perkNone => 'Vaisseau de série';

  @override
  String get perkAfterimage => 'Immobile : tirs ×1,5';

  @override
  String get perkBulwark => 'Dégâts après le bouclier divisés par deux';

  @override
  String get perkOverclock =>
      'Tire avec des armes jusqu\'à 130 % de capacité, plus lentement';

  @override
  String get perkBattery => 'Un drone gratuit t\'accompagne';

  @override
  String get rewardTitle => 'RÉCOMPENSE';

  @override
  String newHull(String name) {
    return 'Nouvelle coque : $name';
  }

  @override
  String get socketEmpty => 'vide';

  @override
  String fxStreams(int n) {
    return '$n flux parallèles';
  }

  @override
  String fxFan(int n) {
    return 'Éventail de $n tirs';
  }

  @override
  String fxSalvo(int n) {
    return 'Salve de $n tirs';
  }

  @override
  String fxFireRate(String x) {
    return 'Cadence ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Dégâts ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Vitesse des tirs ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Taille des tirs ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Consommation ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Guidage +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Traverse $n cibles';
  }

  @override
  String get fxPierceAll => 'Traverse tout';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % de chances de dégâts ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Critiques ×$x sur les boss';
  }

  @override
  String fxFork(int n) {
    return 'Les éliminations projettent $n tirs';
  }

  @override
  String get fxChain => 'Les tirs projetés se projettent encore';

  @override
  String get fxSplit => 'Se divise en deux à l\'impact';

  @override
  String get fxFrost => 'Les impacts ralentissent l\'ennemi';

  @override
  String get fxCrossfire => 'Les armes latérales visent le centre';

  @override
  String get fxRearguard => 'Les armes latérales tirent aussi vers l\'arrière';

  @override
  String get fxOrbit => 'Les tirs ondulent';

  @override
  String fxBounce(int n) {
    return 'Rebondit sur les murs $n×';
  }

  @override
  String get fxBounceTop => '…et sur le haut';

  @override
  String get fxOverdrive => 'Tire même à crédit d\'énergie';

  @override
  String get fxReactor =>
      'Les armes hors capacité tirent quand même, lentement';

  @override
  String fxGenPower(String x) {
    return 'Recharge du générateur ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Capacité du générateur ×$x';
  }

  @override
  String get fxSurge => 'Générateur plein : tirs ×2';

  @override
  String fxSiphon(int pct) {
    return 'Les éliminations rechargent $pct % d\'énergie';
  }

  @override
  String fxHp(String x) {
    return 'Coque ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Bouclier ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Régénération du bouclier ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Les éliminations soignent $n PV';
  }

  @override
  String get fxMagnet => 'Attire les bonus';

  @override
  String get fxMagnetAll => 'Attire tous les bonus';

  @override
  String fxReflect(int pct) {
    return '$pct % des tirs rebondissent sur le bouclier';
  }

  @override
  String get fxReflectGuided => 'Les tirs renvoyés sont guidés';

  @override
  String fxGhost(String sec) {
    return 'Invulnérable $sec s après un coup à la coque';
  }

  @override
  String get fxNova => 'Bouclier brisé : explosion sur tout l\'écran';

  @override
  String fxAgility(String x) {
    return 'Agilité ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Zone d\'impact ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Crédits ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Score ×$x';
  }

  @override
  String get fxSatellite => 'Un drone de combat t\'accompagne';

  @override
  String get fxTimewarp => 'Un coup à la coque ralentit le temps';

  @override
  String get fxGambler => 'Chaque tir est une arme au hasard';

  @override
  String get vaultAll => 'TOUT';

  @override
  String get sigilMissUnknown => 'forme inconnue';

  @override
  String get sigilMissTooSlow => 'trop lent';

  @override
  String get sigilMissSkippedDot => 'point sauté';

  @override
  String get sigilMissLeftRimEarly => 'relâché trop tôt';

  @override
  String get sigilMissWrongDirection => 'tracé à l\'envers';

  @override
  String get sigilMissWrongLayer => 'mauvais bouton d\'épaule';

  @override
  String get sigilDry => 'pas assez de charge';

  @override
  String get sigilBusy => 'le précédent est en cours';

  @override
  String get arena => 'ARÈNE';

  @override
  String get arenaBossParts => 'PIÈCES DU BOSS';

  @override
  String get arenaBareCore => 'noyau nu';

  @override
  String get arenaCompanions => 'COMPAGNONS';

  @override
  String get arenaCharge => 'CHARGE';

  @override
  String get arenaChargeNormal => 'NORMALE';

  @override
  String get arenaSpeed => 'VITESSE DU MONDE';

  @override
  String get arenaDrill => 'EXERCICE';

  @override
  String get arenaFreePlay => 'JEU LIBRE';

  @override
  String get arenaFight => 'COMBATTRE';

  @override
  String get arenaNewBoss => 'NOUVEAU BOSS';

  @override
  String get arenaLeave => 'QUITTER L\'ARÈNE';

  @override
  String get arenaHint =>
      'Le boss revient dès qu\'il tombe. Rien n\'est sauvegardé ici.';

  @override
  String get arenaColCast => 'LANCÉS';

  @override
  String get arenaColMiss => 'RATÉS';

  @override
  String get arenaColAvg => 'MOY.';

  @override
  String get arenaColBest => 'MEILLEUR';

  @override
  String get arenaColTime => 'PLUS RAPIDE';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Boss $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'MANETTE : SIGILS';

  @override
  String get padSchemeClassic => 'MANETTE : CLASSIQUE';

  @override
  String get padSouthpawOn => 'GAUCHER : OUI';

  @override
  String get padSouthpawOff => 'GAUCHER : NON';

  @override
  String get sigilDescHop => 'Un bond rapide dans le sens du stick';

  @override
  String get sigilDescSidestep => 'Un long pas de côté à travers le terrain';

  @override
  String get sigilDescStrike =>
      'Fente en avant avec trois tirs lourds, puis retour';

  @override
  String get sigilDescRetreat =>
      'Recule pendant que le tir de couverture part devant';

  @override
  String get sigilDescDash =>
      'Ruée en diagonale à travers le feu, invulnérable à mi-course';

  @override
  String get sigilDescRoll => 'Un tonneau sur le côté, invulnérable';

  @override
  String get sigilDescShadow =>
      'Colle-toi sous l\'ennemi le plus proche et continue de tirer';

  @override
  String get sigilDescEcho =>
      'Une ombre rejoue tes deux dernières secondes à demi-dégâts';

  @override
  String get sigilDescLoop =>
      'Un looping par-dessus : les tirs passent sous toi';

  @override
  String get sigilDescSlalom =>
      'Une courbe en S à travers le terrain avec tir en éventail';

  @override
  String get sigilDescCorkscrew =>
      'Vrille en avant en tirant tout autour, invulnérable';

  @override
  String get sigilDescSnapshot => 'Un tir lourd dans le sens du stick';

  @override
  String get sigilDescBroadside => 'Une salve par les deux flancs';

  @override
  String get sigilDescVolley => 'Cinq rayons chargés vers l\'avant';

  @override
  String get sigilDescCaltrop => 'Pose une mine qui avale les tirs et explose';

  @override
  String get sigilDescFrenzy => 'Les armes tirent plus vite quelques secondes';

  @override
  String get sigilDescStasis =>
      'Les ennemis et leurs tirs ralentissent de moitié';

  @override
  String get sigilDescHalo =>
      'Le bouclier se recharge quatre fois plus vite et rien ne passe';

  @override
  String get sigilDescRadial => 'Un anneau de seize tirs';

  @override
  String get sigilDescStorm => 'Toutes les armes tirent à fond, gratuitement';

  @override
  String get sigilDescPing =>
      'Les compagnons concentrent le tir dans le sens du stick';

  @override
  String get sigilDescWingman =>
      'Appelle un ailier sur le flanc que tu as tracé';

  @override
  String get sigilDescHunter =>
      'Appelle un chasseur qui file devant et choisit ses cibles';

  @override
  String get sigilDescWarden =>
      'Appelle un gardien qui encaisse les tirs qui te visent';

  @override
  String get sigilDescFormation =>
      'Les compagnons alternent formation large et en coin';

  @override
  String get sigilDescWhirl =>
      'Les compagnons tournent autour de toi et absorbent les tirs';

  @override
  String get sigilDescSacrifice =>
      'Les compagnons plongent et explosent, et te rendent de la charge';

  @override
  String get grimoire => 'GRIMOIRE';

  @override
  String get grimoireHint =>
      'Dessine avec le stick droit. Maintiens LB pour ARMS, RB pour WING, les deux pour MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'coût $cost';
  }

  @override
  String get sigilUntouchable => 'invulnérable';

  @override
  String get lessonWatch => 'REGARDE';

  @override
  String get lessonTrace => 'DÉCALQUE';

  @override
  String get lessonSlow => 'LENTEMENT';

  @override
  String get lessonLive => 'PLEINE VITESSE';

  @override
  String get lessonStreak => 'CINQ D\'AFFILÉE';

  @override
  String get lessonLearned => 'APPRIS';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Donne un coup de stick droit';

  @override
  String get hintLoop => 'Trace un cercle : tu passes au-dessus des tirs';

  @override
  String get hintStream => 'Presse LT : deux ou trois flux';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'AUCUN';

  @override
  String kataNext(String sigil, String secs) {
    return 'suivant $sigil dans $secs s';
  }

  @override
  String get arenaGauntlet => 'ÉPREUVE';

  @override
  String get arenaOn => 'OUI';

  @override
  String get arenaOff => 'NON';

  @override
  String gauntletRating(int rating, int best) {
    return 'Note $rating · record $best';
  }

  @override
  String get duelWarning => 'ALERTE';

  @override
  String get duelHintPad1 => 'Le stick droit vise et tire';

  @override
  String get duelHintPad2Rt =>
      'Maintiens RT, LB ou RB : le stick droit trace des sigils';

  @override
  String get duelHintPad2Lt =>
      'Maintiens LT, LB ou RB : le stick droit trace des sigils';

  @override
  String get duelHintClassic =>
      'Le stick gauche pilote · B, RB ou RT tirent là où pointe le nez';

  @override
  String get duelHintKeys1 => 'Les flèches visent et tirent · ZQSD pilote';

  @override
  String get duelHintKeys2 =>
      'Espace tire là où pointe le nez · le pavé numérique trace des sigils';

  @override
  String get arenaDuelBinding => 'POSTURE DE DUEL';

  @override
  String get duelBindingRt => 'RT + STICK';

  @override
  String get duelBindingLt => 'LT + STICK';

  @override
  String get arenaDuelFrame => 'AVANT DU PAD';

  @override
  String get duelFrameNose => 'LE NEZ';

  @override
  String get duelFrameUp => 'EN HAUT';

  @override
  String get arenaDuelAimFires => 'VISER TIRE';

  @override
  String get duelCutInFirst => 'GROS PLAN DU BOSS : LA PREMIÈRE FOIS';

  @override
  String get duelCutInAlways => 'GROS PLAN DU BOSS : TOUJOURS';

  @override
  String get duelCutInNever => 'GROS PLAN DU BOSS : JAMAIS';

  @override
  String get arenaDuelDrill => 'EXERCICE DE DUEL';

  @override
  String get duelDrillOff => 'AUCUN';

  @override
  String get duelDrillAim => 'VISE ET TIRE';

  @override
  String get duelDrillAimHow =>
      'Pointe le stick droit vers le boss et touche-le';

  @override
  String get duelDrillHold => 'GARDE LE NEZ';

  @override
  String get duelDrillHoldHow =>
      'Maintiens un bouton de posture et vole : le nez reste en place';

  @override
  String get duelDrillDraw => 'TRACE VERS L\'AVANT';

  @override
  String get duelDrillDrawHow => 'En posture, trace un sigil vers le boss';

  @override
  String get duelDrillTurn => 'DEMI-TOUR';

  @override
  String get duelDrillTurnHow =>
      'Le boss est sous toi : tourne le nez et touche-le';

  @override
  String get duelDrillDone => 'RÉUSSI';

  @override
  String get swapHint => 'À deux doigts, tu tires avec ton second jeu d\'armes';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv : tirs plus puissants';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP : coque réparée';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount de bouclier, recharge plus rapide';
  }

  @override
  String get pickupGenerator =>
      'Générateur amélioré : plus d\'énergie pour tes armes';

  @override
  String pickupCredits(String amount) {
    return '+$amount crédits à dépenser au ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Les bonus d\'arme montent son niveau : plus de dégâts, tir plus rapide';

  @override
  String get tutPickupHealth =>
      'Les réparations soignent la coque ; en forme, elles montent les HP max';

  @override
  String get tutPickupShield =>
      'Le bouclier encaisse avant la coque et se recharge tout seul';

  @override
  String get tutPickupGenerator =>
      'Le générateur alimente tes armes : plus d\'énergie, plus de tirs';

  @override
  String get tutPickupCredits =>
      'Les crédits achètent armes et améliorations au ComCenter';

  @override
  String get tutBoss =>
      'BOSS ! Sa vie est la barre en haut. Bouge et tire sans arrêt';

  @override
  String get tutLowHp =>
      'Coque faible ! Une réparation ou le ComCenter la soigne';

  @override
  String get tutGenStarved =>
      'Tes armes veulent plus d\'énergie que le générateur : améliore-le';

  @override
  String get tutCanAfford =>
      'Tu peux t\'offrir une amélioration : file au ComCenter après';

  @override
  String get tutFly =>
      'Glisse pour voler. Tes armes tirent tant que ton doigt touche';

  @override
  String get introCollect => 'Attrape les icônes lâchées par les ennemis';

  @override
  String get introShop => 'Entre les manches, dépense tes crédits au ComCenter';

  @override
  String get objBoss => 'Objectif : survis aux vagues et bats le boss';

  @override
  String get objSurvive => 'Objectif : survis aux vagues';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits crédits · $kills abattus';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Meilleure arme : $weapon';
  }

  @override
  String get deathBoss =>
      'Les tirs du boss font mal : un meilleur bouclier te fait gagner du temps';

  @override
  String get deathShield =>
      'Améliore le bouclier au ComCenter : il encaisse avant la coque';

  @override
  String get deathGuns =>
      'Des armes plus fortes nettoient les vagues avant qu\'elles te blessent';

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
      '[↑↓] Ligne   [←→] Choix   [ENTRÉE] Acheter/Améliorer/Changer   [SUPPR] Vendre   [ÉCHAP] Continuer';

  @override
  String get swapHintMouse =>
      'Maintiens le bouton droit de la souris ou Maj pour tirer avec tes armes secondaires';

  @override
  String get tutFlyMouse =>
      'Bouge la souris pour voler. Maintiens le bouton gauche pour tirer';

  @override
  String get grimoireHintKeys =>
      'Tape les formes sur le pavé numérique ou sur U I O / J K L / M , . Maintiens Maj pour ARMS, Ctrl pour WING, les deux pour MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Appuie sur une touche du pavé numérique : tu bondis dans cette direction';

  @override
  String get hintLoopKeys =>
      'Tape un cercle sur le pavé numérique : tu passes au-dessus des tirs';

  @override
  String get hintStreamKeys =>
      'Appuie sur E : deux ou trois flux. Q pour revenir';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'REJOUER';

  @override
  String get hintWeapon => 'Arme';

  @override
  String get hintAction => 'Action';

  @override
  String get hintConfirm => 'Valider';

  @override
  String get hintHold => 'maintenir';

  @override
  String get hintArea => 'Section';

  @override
  String get hintScroll => 'Défiler';

  @override
  String missingCredits(String amount) {
    return 'Il manque $amount crédits';
  }

  @override
  String get newBadge => 'NOUV';

  @override
  String get skinOwned => 'Possédé';

  @override
  String get skinActive => 'Actif';

  @override
  String get modeEndless => 'SANS FIN';

  @override
  String get changeSkin => 'CHANGER DE SKIN';

  @override
  String get hintApplyResume => 'Utiliser et continuer';

  @override
  String get hintBack => 'Retour';

  @override
  String get hintMode => 'Mode';

  @override
  String objSigilRow(String name, int count) {
    return 'Utiliser $name $count fois de suite';
  }

  @override
  String get newSigil => 'NOUVEAU SIGIL';

  @override
  String lessonStart(String name) {
    return 'LEÇON : $name';
  }

  @override
  String get lessonAgain => 'REFAIRE LA LEÇON';

  @override
  String get lessonNext => 'SUITE';

  @override
  String sigilLocked(int mission) {
    return 'pas encore appris : après la mission $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · gratuit';
  }

  @override
  String practiceDone(String name) {
    return '$name : réussi !';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'Le stick gauche pilote. Maintiens $trigger pour tirer en continu';
  }

  @override
  String get guideHopJax => 'Hop ! Une pichenette, rien de plus.';

  @override
  String get guideHopMira => 'L\'esquive la moins chère du jeu.';

  @override
  String get guideCharge =>
      'Les sigils coûtent de la charge. Le surplus du générateur la recharge.';

  @override
  String get guideSidestepJax => 'Sidestep, une ligne en travers.';

  @override
  String get guideSidestepMira => 'La moitié de l\'écran en une demi-seconde.';

  @override
  String get guideDrawHop =>
      'À toi. Un coup de stick droit, dans le sens que tu veux.';

  @override
  String get guideDrawHopKeys =>
      'À toi. Une touche du pavé numérique, celle que tu veux.';

  @override
  String get guideDrawAgain => 'Pas tout à fait. Suis la ligne et réessaie.';

  @override
  String get guideRulesRow => 'Maintenant, pour de vrai : trois fois de suite.';

  @override
  String get guideRulesReset =>
      'Un raté ou un autre sigil entre-temps, et tu repars de zéro.';

  @override
  String get guideRulesMission =>
      'La prochaine mission en veut trois de suite aussi. Sinon, ça bloque.';

  @override
  String get guideRulesFree =>
      'Voilà les règles. Tant que ce n\'est pas réussi, c\'est sans charge.';

  @override
  String get guideRulesAgain =>
      'Mêmes règles : ici, puis dans la prochaine mission.';

  @override
  String get guideGo => 'C\'est parti !';

  @override
  String guideHit(int count) {
    return 'Et de $count !';
  }

  @override
  String get guideSlip => 'Raté. On repart de zéro.';

  @override
  String get guideOther => 'Un autre sigil entre-temps. On repart de zéro.';

  @override
  String get guideDoneJax => 'Trois de suite. Il est à toi.';

  @override
  String get guideDoneMira =>
      'Pareil dans la prochaine mission. On se retrouve là-haut.';

  @override
  String get newCampaign => 'NOUVELLE CAMPAGNE';

  @override
  String get newCampaignConfirm =>
      'TOUTE LA PROGRESSION SERA PERDUE. APPUIE ENCORE';

  @override
  String objLayerRow(String name, int count) {
    return 'Utiliser un sigil $name, au choix, $count fois de suite';
  }

  @override
  String objPing(int count) {
    return 'Appeler un compagnon, puis PING $count fois de suite';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM : passer la troisième $count fois';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS : se laisser frôler par $count tirs';
  }

  @override
  String objChain(int count) {
    return 'FLOW : enchaîner $count sigils différents';
  }

  @override
  String get objFlowS => 'Atteindre FLOW S';

  @override
  String get objMega => 'Tirer un MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Passer au-dessus de $count tirs en un seul LOOP';
  }

  @override
  String get newSkill => 'NOUVELLE TECHNIQUE';

  @override
  String get campaignTeaches =>
      'La campagne enseigne désormais les sigils un par un. Ce que tu as déjà joué compte comme appris.';

  @override
  String get guideDrawShape => 'À toi. Trace cette forme avec le stick droit.';

  @override
  String get guideDrawShapeKeys =>
      'À toi. Tape ses points sur le pavé numérique, d\'un bout à l\'autre.';

  @override
  String guideDrawHeld(String button) {
    return 'À toi. Maintiens $button et trace-le.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Maintiens $button, et tu traces en Arms.';
  }

  @override
  String get guideArmsMira => 'Même forme, même idée. Mais là, ça attaque.';

  @override
  String guideWingJax(String button) {
    return 'Maintiens $button pour la couche Wing.';
  }

  @override
  String get guideWingMira =>
      'Tu ne voles pas en solo. Wing appelle des compagnons.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Presse $button pendant que tu tires.';
  }

  @override
  String get guideOverstreamJaxKeys =>
      'Overstream. E monte un rapport, Q rétrograde.';

  @override
  String get guideOverstreamMira =>
      'Deux flux, puis trois. C\'est ton générateur qui paie.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Maintiens $button.';
  }

  @override
  String get guideFocusMira =>
      'Tu ralentis et tu vois ta hitbox. Chaque tir frôlé donne de la charge.';

  @override
  String get guideFlowJax => 'Flow. Jamais deux fois le même sigil.';

  @override
  String get guideFlowMira =>
      'Chaque nouveau sigil hausse la note : plus de points, plus de charge.';

  @override
  String guideBreakMira(String button) {
    return 'Tu changes d\'avis ? $button coupe le sigil.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Maintiens $button et attends.';
  }

  @override
  String get guideMegaMira =>
      'Bouclier et générateur passent dans un seul rayon. Relâche pour tirer.';

  @override
  String get guideThroughJax =>
      'Une astuce : un Loop par-dessus un mur de tirs.';

  @override
  String get guideThroughMira =>
      'Chaque tir sous toi rend de la charge. Cinq, et la moitié du Loop est payée.';

  @override
  String get guideFirstSJax =>
      'Dernière astuce : le chemin le moins cher vers le S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Un coup de stick. $arms et un coup. $wing et un coup. Trois tours.';
  }

  @override
  String get guideFinaleJax => 'Tu sais tout. Ton grimoire est complet.';

  @override
  String get guideFinaleMira =>
      'L\'arène et l\'épreuve sont ouvertes. Va montrer ce que tu vaux.';

  @override
  String get guideDuelJax => 'Un boss ! Cette fois, c\'est un duel.';

  @override
  String get guideDuelMira =>
      'Le nez du vaisseau pivote, maintenant. Tu vises avec le stick droit.';

  @override
  String get guideDuelMiraKeys =>
      'Le nez du vaisseau pivote, maintenant. Tu vises avec les flèches.';

  @override
  String guideDuelDraw(String button) {
    return 'Pour tracer un sigil, maintiens $button. Devant, c\'est là où tu vises.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Les sigils se tapent comme avant. Devant, c\'est là où tu vises.';

  @override
  String get guideRulesNext => 'La prochaine mission te demande la même chose.';

  @override
  String get guideRulesStar =>
      'Dans la prochaine mission, c\'est une étoile, pas une obligation.';

  @override
  String guideGoLayer(String button) {
    return 'C\'est parti ! Trois au choix avec $button, de suite.';
  }

  @override
  String guideGoPing(String button) {
    return 'Appelle un compagnon. Puis $button et un coup de stick, trois fois de suite.';
  }

  @override
  String get guideGoGear => 'À fond, trois fois. Relâche entre deux.';

  @override
  String get guideGoGearKeys =>
      'Jusqu\'en troisième, trois fois. Rétrograde entre deux.';

  @override
  String get guideGoGraze => 'Tiens-le, et laisse trois tirs te frôler.';

  @override
  String get guideGoChain => 'Trois différents, coup sur coup !';

  @override
  String get guideGoMega => 'Un seul suffit. Lâche tout !';

  @override
  String get guideGoThrough => 'Voilà le mur. Loop !';

  @override
  String get guideGoFirstS => 'À toi, jusqu\'au S !';

  @override
  String get guideAlone =>
      'Personne pour t\'entendre. Appelle d\'abord un compagnon.';

  @override
  String get guideBroken => 'La chaîne s\'est brisée. Recommence.';

  @override
  String get guideDoneSystem => 'C\'est ça. C\'est à toi, maintenant.';

  @override
  String get guideStrikeJax => 'Strike, de l\'arrière vers l\'avant !';

  @override
  String get guideStrikeMira => 'Tu fonces, trois tirs lourds, et tu ressors.';

  @override
  String get guideRetreatJax => 'Retreat, de l\'avant vers l\'arrière.';

  @override
  String get guideRetreatMira =>
      'Tu recules, et les canons continuent de parler.';

  @override
  String get guideDashJax => 'Dash, d\'un coin à l\'autre.';

  @override
  String get guideDashMira =>
      'Droit à travers leurs tirs. Intouchable à mi-chemin.';

  @override
  String get guideRollJax => 'Roll, un quart de tour.';

  @override
  String get guideRollMira => 'Un tonneau. Les balles passent à travers.';

  @override
  String get guideShadowJax => 'Shadow, demi-cercle par-dessus.';

  @override
  String get guideShadowMira =>
      'Il te colle sous l\'ennemi le plus proche, et tu continues de tirer.';

  @override
  String get guideEchoJax => 'Echo, demi-cercle par-dessous.';

  @override
  String get guideEchoMira =>
      'Un vaisseau fantôme rejoue tes deux dernières secondes. Deux fois plus de canons.';

  @override
  String get guideLoopJax => 'Loop ! Un cercle complet.';

  @override
  String get guideLoopMira => 'Hop, par-dessus. Leurs tirs passent en dessous.';

  @override
  String get guideSlalomJax => 'Slalom : dessine un Z.';

  @override
  String get guideSlalomMira =>
      'Une courbe en S à travers l\'écran, en arrosant en éventail.';

  @override
  String get guideCorkscrewJax => 'Et Corkscrew, deux cercles complets !';

  @override
  String get guideCorkscrewMira =>
      'Tu vrilles en avant, tu tires partout, et rien ne te touche.';

  @override
  String get guideSnapshotMira => 'Un tir lourd, pile là où tu vises.';

  @override
  String get guideBroadsideMira =>
      'Les deux flancs ouvrent le feu. Parfait contre les nuées latérales.';

  @override
  String get guideVolleyJax => 'Volley, de l\'arrière vers l\'avant.';

  @override
  String get guideVolleyMira =>
      'Cinq rayons chargés droit devant. Ça fait fondre les boss.';

  @override
  String get guideCaltropMira =>
      'Une mine qui mange les balles, puis qui explose.';

  @override
  String get guideFrenzyJax => 'Frenzy, un quart de tour.';

  @override
  String get guideFrenzyMira =>
      'Des canons plus rapides pendant trois secondes. Garde-le pour une nouvelle vague.';

  @override
  String get guideStasisJax => 'Stasis ! Demi-cercle par-dessus.';

  @override
  String get guideStasisMira =>
      'Tout tourne à moitié moins vite. Respire, vise, esquive.';

  @override
  String get guideHaloJax => 'Halo, demi-cercle par-dessous.';

  @override
  String get guideHaloMira =>
      'Rien ne passe, et le bouclier se recharge quatre fois plus vite.';

  @override
  String get guideRadialJax => 'Radial : un cercle complet.';

  @override
  String get guideRadialMira =>
      'Seize tirs en anneau. Encerclé ? Plus pour longtemps.';

  @override
  String get guideStormJax =>
      'Et le gros morceau. Storm, deux cercles complets !';

  @override
  String get guideStormMira =>
      'Tous les canons à fond, gratuitement. Regarde-moi ça !';

  @override
  String get guideWingmanJax => 'Wingman ! Une ligne en travers.';

  @override
  String get guideWingmanMira => 'Un ailier arrive du côté où tu as dessiné.';

  @override
  String get guideHunterMira =>
      'Il part devant et dégomme des cibles pour toi.';

  @override
  String get guideWardenMira =>
      'Ton garde du corps. Il encaisse les tirs à ta place.';

  @override
  String get guidePingJax => 'Ping, une simple pichenette.';

  @override
  String get guidePingMira =>
      'Tous tes alliés concentrent le feu là où tu pointes.';

  @override
  String get guideFormationMira =>
      'Large pour couvrir l\'écran, en pointe pour percer.';

  @override
  String get guideWhirlJax => 'Whirl, un cercle complet.';

  @override
  String get guideWhirlMira =>
      'Tes alliés tournent autour de toi et avalent les tirs.';

  @override
  String get guideSacrificeJax => 'Et Sacrifice, demi-cercle par-dessous.';

  @override
  String get guideSacrificeMira =>
      'Ils plongent, ils explosent, et tu récupères ta charge.';

  @override
  String get bossFight => 'COMBAT DE BOSS';

  @override
  String get bossFightWon => 'TOUS LES BOSS VAINCUS';

  @override
  String get bossFightBuild =>
      'Dans le jeu complet, tu construis toi-même des vaisseaux comme celui-ci.';

  @override
  String get demoEndTitle => 'FIN DE LA DÉMO';

  @override
  String get demoFullGame =>
      'Le jeu complet contient les 20 missions, toutes les apparences, l\'arène et la coop. Ta progression est conservée.';

  @override
  String get demoGetFull => 'OBTENIR LE JEU COMPLET';

  @override
  String get demoLocked => 'JEU COMPLET';
}

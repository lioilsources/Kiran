// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get connect => 'CONECTAR';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Não foi possível conectar a $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'O anfitrião estava visível, mas a conexão não foi estabelecida.\n\nO jogo por proximidade precisa de Wi-Fi ponto a ponto, que o iOS desliga enquanto o Acesso Pessoal está ativo. Desligue o Acesso Pessoal nos dois aparelhos e tente de novo, ou conecte ambos à mesma rede Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Missão fracassada — equipamento e créditos mantidos. Tente de novo pelo Centro de Comando.';

  @override
  String get gameOverEndless =>
      'Reconstruindo no Setor 1 — equipamento e créditos mantidos';

  @override
  String get waitingForHost => 'Aguardando o anfitrião...';

  @override
  String get waitingForHostHint =>
      'O jogo começa quando o anfitrião estiver pronto';

  @override
  String get vesselLost => 'NAVE PERDIDA';

  @override
  String scoreValue(String score) {
    return 'Pontos: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Créditos: $credits';
  }

  @override
  String get creditsPrefix => 'Créditos: ';

  @override
  String get leaderboard => 'PLACAR';

  @override
  String get achievements => 'CONQUISTAS';

  @override
  String get redeploy => 'VOLTAR À AÇÃO';

  @override
  String get resume => 'CONTINUAR';

  @override
  String get pause => 'PAUSAR';

  @override
  String get paused => 'PAUSADO';

  @override
  String get skins => 'VISUAIS';

  @override
  String get skin => 'VISUAL';

  @override
  String get soundOn => 'SOM: LIGADO';

  @override
  String get soundOff => 'SOM: DESLIGADO';

  @override
  String get musicOn => 'MÚSICA: LIGADA';

  @override
  String get musicOff => 'MÚSICA: DESLIGADA';

  @override
  String get statsOn => 'ESTATÍSTICAS: LIGADAS';

  @override
  String get statsOff => 'ESTATÍSTICAS: DESLIGADAS';

  @override
  String get mainMenu => 'MENU PRINCIPAL';

  @override
  String get quitToDesktop => 'SAIR PARA A ÁREA DE TRABALHO';

  @override
  String get selectSkin => 'ESCOLHA O VISUAL';

  @override
  String get difficulty => 'DIFICULDADE';

  @override
  String get language => 'IDIOMA';

  @override
  String get languageAuto => 'AUTOMÁTICO';

  @override
  String get difficultyEasy => 'FÁCIL';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'DIFÍCIL';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'CAMPANHA';

  @override
  String get quit => 'SAIR';

  @override
  String get restorePurchases => 'RESTAURAR COMPRAS';

  @override
  String get locked => 'BLOQUEADO';

  @override
  String get mainMenuTooltip => 'Menu principal';

  @override
  String nodeLevel(int level) {
    return 'NÍVEL $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NÍVEL $level · CHEFE $ordinal';
  }

  @override
  String get nodeLockedHint => 'Bloqueado. Conclua antes a missão anterior.';

  @override
  String get flyAgain => 'VOAR DE NOVO';

  @override
  String get launch => 'DECOLAR';

  @override
  String zoneLabel(int zone) {
    return 'ZONA $zone';
  }

  @override
  String get objectiveStar => 'ESTRELA';

  @override
  String get continueButton => 'CONTINUAR';

  @override
  String get replayNode => 'REPETIR MISSÃO';

  @override
  String get retry => 'TENTAR DE NOVO';

  @override
  String get nodeCleared => 'MISSÃO CUMPRIDA';

  @override
  String get nodeFailed => 'MISSÃO FRACASSADA';

  @override
  String get weaponTierUnlocked => 'NOVO NÍVEL DE ARMAS';

  @override
  String get onSaleInComCenter => 'À venda no Centro de Comando.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: um presente, à sua espera no hangar.';
  }

  @override
  String get requiredTasksHint =>
      'As tarefas obrigatórias decidem a missão. Voe de novo: o que você ganhou fica com você.';

  @override
  String get objClear => 'Limpe o setor';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abata $count inimigos',
      one: 'Abata 1 inimigo',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Não sofra dano no casco';

  @override
  String objHull(int percent) {
    return 'Termine com mais de $percent% de casco';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimine $count com $weapon',
      one: 'Elimine 1 com $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimine $count com as armas laterais',
      one: 'Elimine 1 com as armas laterais',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Decole com $weapon na frente';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Decole com $weapon na lateral';
  }

  @override
  String get objBuySideGun => 'Compre uma arma lateral no Centro de Comando';

  @override
  String objUpgradeGenerator(int level) {
    return 'Melhore o gerador até o nível $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Melhore a arma frontal até o nível $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Melhore uma arma lateral até o nível $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pegue $count itens',
      one: 'Pegue 1 item',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Destrua $count formações inteiras',
      one: 'Destrua 1 formação inteira',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Não bata em asteroides';

  @override
  String objUnderTime(int seconds) {
    return 'Termine em até $seconds s';
  }

  @override
  String get objStripBoss => 'Destrua todas as partes do chefe antes do núcleo';

  @override
  String get joinCoopTitle => 'Entrar no co-op';

  @override
  String get cannotSearchNetwork => 'Não é possível buscar nesta rede';

  @override
  String get joinHintNearby =>
      'A mesma rede Wi-Fi funciona em qualquer aparelho. iPhone, iPad e Mac também se encontram por proximidade sem ela, com o Acesso Pessoal desligado nos dois.';

  @override
  String get joinHintWifi =>
      'Os dois jogadores precisam estar na mesma rede Wi-Fi; o Acesso Pessoal também funciona.';

  @override
  String noHostsYet(String hint) {
    return 'Nenhum anfitrião ainda. $hint';
  }

  @override
  String get lookingForHosts =>
      'Procurando anfitriões nesta Wi-Fi e por perto…';

  @override
  String get hostNearby => 'Por perto · Bluetooth / Wi-Fi ponto a ponto';

  @override
  String hostSameWifi(String address) {
    return '$address · mesma Wi-Fi';
  }

  @override
  String get enterIpManually => 'Digitar IP manualmente';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'ESC';

  @override
  String get hudPower => 'ENE';

  @override
  String get hudGen => 'GER';

  @override
  String bossShielded(String name) {
    return '$name — BLINDADO';
  }

  @override
  String get bossPartTurret => 'Torreta';

  @override
  String get bossPartShieldPod => 'Módulo de escudo';

  @override
  String get bossPartThruster => 'Propulsor';

  @override
  String get bossPartCannon => 'Canhão';

  @override
  String sectorUnknownSpace(int level) {
    return 'Setor $level — Espaço desconhecido';
  }

  @override
  String get player2Joined => 'O jogador 2 entrou!';

  @override
  String get player2Disconnected => 'O jogador 2 se desconectou';

  @override
  String get hostDisconnected => 'O anfitrião se desconectou';

  @override
  String maxLevelSold(String amount) {
    return 'Nível máx.! Vendido por \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Nível de armas $tier desbloqueado';
  }

  @override
  String get cheatsEnabled => 'Trapaças ativadas';

  @override
  String get cheatsDisabled => 'Trapaças desativadas';

  @override
  String get cheatsMaxed =>
      'TRAPAÇA: créditos no máximo, todas as armas desbloqueadas';

  @override
  String get cheats => 'TRAPAÇAS';

  @override
  String get maxCredits => 'CRÉDITOS MÁX.';

  @override
  String get sectionStats => 'ATRIBUTOS';

  @override
  String get sectionLoadout => 'ARMAMENTO';

  @override
  String levelShort(int level) {
    return 'Nv.$level';
  }

  @override
  String get max => 'MÁX';

  @override
  String get upgradeShort => 'MELH';

  @override
  String get sell => 'VENDER';

  @override
  String get buy => 'COMPRAR';

  @override
  String get commandCenter => 'CENTRO DE COMANDO';

  @override
  String get pilot => 'Piloto';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'PONTOS';

  @override
  String get nextWeapon => 'PRÓXIMA ARMA';

  @override
  String pointsValue(String points) {
    return '$points pts';
  }

  @override
  String get slotFront => 'Frente';

  @override
  String get slotLeft => 'Esq.';

  @override
  String get slotRight => 'Dir.';

  @override
  String get slotGen => 'Ger';

  @override
  String get slotShield => 'Escudo';

  @override
  String get power => 'ENE';

  @override
  String get launchMission => 'LANÇAR MISSÃO';

  @override
  String get startMission => 'INICIAR MISSÃO';

  @override
  String get continueMission => 'CONTINUAR MISSÃO';

  @override
  String get padControlsHint =>
      '[↑↓] Linha   [←→] Escolher   [A] Comprar/Melhorar/Trocar   [X/Y] Vender   [OPTIONS] Continuar';

  @override
  String get host => 'HOSPEDAR';

  @override
  String hostingAs(String name) {
    return 'ANFITRIÃO: $name';
  }

  @override
  String get join => 'ENTRAR';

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
  String get overload => 'SOBRECARGA';

  @override
  String weaponOff(String weapon) {
    return '$weapon DESLIGADO — gerador fraco demais';
  }

  @override
  String unlocksAt(String points) {
    return 'Desbloqueia com $points pts';
  }

  @override
  String joinConnecting(String target) {
    return 'Conectando a $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'O anfitrião não respondeu: $reason.\n\nOs dois jogadores precisam estar na mesma Wi-Fi (um Acesso Pessoal também serve) e o anfitrião precisa ter tocado em HOST. Verifique o endereço e tente de novo.';
  }

  @override
  String get lanJoinNoAnswer => 'sem resposta';

  @override
  String objBossUnder(int seconds) {
    return 'Destrói o núcleo do chefe em $seconds s após sua chegada';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'COFRE';

  @override
  String get rackSide => 'Lateral';

  @override
  String get rackHull => 'Casco';

  @override
  String get rarityCommon => 'COMUM';

  @override
  String get rarityRare => 'RARO';

  @override
  String get rarityMythic => 'MÍTICO';

  @override
  String get curse => 'MALDIÇÃO';

  @override
  String get modFit => 'EQUIPAR';

  @override
  String get modUnfit => 'REMOVER';

  @override
  String get modForge => 'FORJA';

  @override
  String get forgeHint => 'Escolha 3 de uma raridade para forjar 1 da seguinte';

  @override
  String get vaultEmpty =>
      'Nenhum mod ainda. Conclua um nó com todas as estrelas, vença um chefe rápido ou derrube um chefe no modo infinito.';

  @override
  String modNeeds(String families) {
    return 'Funciona com $families';
  }

  @override
  String get modRackFull => 'Rack cheio';

  @override
  String get modAlreadyFitted => 'Já equipado';

  @override
  String get modWrongRack => 'Não cabe neste rack';

  @override
  String modsSpilled(int n) {
    return '$n mods de volta ao cofre';
  }

  @override
  String get hullLocked => 'Bloqueado';

  @override
  String hullUnlockBoss(int n) {
    return 'Vença o chefe da campanha $n';
  }

  @override
  String get hullUnlockFinish => 'Termine a campanha ou chegue ao setor 30';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'ALV';

  @override
  String get perkNone => 'Nave padrão';

  @override
  String get perkAfterimage => 'Parado: tiros ×1,5';

  @override
  String get perkBulwark => 'Dano além do escudo cai pela metade';

  @override
  String get perkOverclock =>
      'Dispara armas até 130 % da capacidade, mais devagar';

  @override
  String get perkBattery => 'Um drone grátis acompanha você';

  @override
  String get rewardTitle => 'RECOMPENSA';

  @override
  String newHull(String name) {
    return 'Novo casco: $name';
  }

  @override
  String get socketEmpty => 'vazio';

  @override
  String fxStreams(int n) {
    return '$n fluxos paralelos';
  }

  @override
  String fxFan(int n) {
    return 'Leque de $n tiros';
  }

  @override
  String fxSalvo(int n) {
    return 'Rajada de $n tiros';
  }

  @override
  String fxFireRate(String x) {
    return 'Cadência ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Dano ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Velocidade do tiro ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Tamanho do tiro ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Consumo ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Teleguiado +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Atravessa $n alvos';
  }

  @override
  String get fxPierceAll => 'Atravessa tudo';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % de chance de dano ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Críticos ×$x em chefes';
  }

  @override
  String fxFork(int n) {
    return 'Abates espalham $n tiros';
  }

  @override
  String get fxChain => 'Tiros espalhados espalham de novo';

  @override
  String get fxSplit => 'Divide-se em dois ao acertar';

  @override
  String get fxFrost => 'Acertos desaceleram o inimigo';

  @override
  String get fxCrossfire => 'Armas laterais miram o centro';

  @override
  String get fxRearguard => 'Armas laterais também atiram para trás';

  @override
  String get fxOrbit => 'Os tiros ondulam';

  @override
  String fxBounce(int n) {
    return 'Ricocheteia nas paredes $n×';
  }

  @override
  String get fxBounceTop => '…e no topo';

  @override
  String get fxOverdrive => 'Dispara mesmo com dívida de energia';

  @override
  String get fxReactor => 'Armas acima da capacidade disparam, devagar';

  @override
  String fxGenPower(String x) {
    return 'Recarga do gerador ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Capacidade do gerador ×$x';
  }

  @override
  String get fxSurge => 'Gerador cheio: tiros ×2';

  @override
  String fxSiphon(int pct) {
    return 'Abates recarregam $pct % de energia';
  }

  @override
  String fxHp(String x) {
    return 'Casco ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Escudo ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Regeneração do escudo ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Abates curam $n PV';
  }

  @override
  String get fxMagnet => 'Atrai os itens';

  @override
  String get fxMagnetAll => 'Atrai todos os itens';

  @override
  String fxReflect(int pct) {
    return '$pct % dos tiros voltam do escudo';
  }

  @override
  String get fxReflectGuided => 'Tiros refletidos são teleguiados';

  @override
  String fxGhost(String sec) {
    return 'Invulnerável $sec s após um golpe no casco';
  }

  @override
  String get fxNova => 'Escudo quebrado: explosão na tela inteira';

  @override
  String fxAgility(String x) {
    return 'Agilidade ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Área de acerto ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Créditos ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Pontos ×$x';
  }

  @override
  String get fxSatellite => 'Um drone de combate acompanha você';

  @override
  String get fxTimewarp => 'Golpe no casco desacelera o tempo';

  @override
  String get fxGambler => 'Cada tiro é uma arma aleatória';

  @override
  String get vaultAll => 'TODOS';

  @override
  String get sigilMissUnknown => 'forma desconhecida';

  @override
  String get sigilMissTooSlow => 'lento demais';

  @override
  String get sigilMissSkippedDot => 'ponto pulado';

  @override
  String get sigilMissLeftRimEarly => 'soltou cedo demais';

  @override
  String get sigilMissWrongDirection => 'desenhado ao contrário';

  @override
  String get sigilMissWrongLayer => 'botão de ombro errado';

  @override
  String get sigilDry => 'carga insuficiente';

  @override
  String get sigilBusy => 'o anterior ainda está ativo';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'PARTES DO CHEFE';

  @override
  String get arenaBareCore => 'só o núcleo';

  @override
  String get arenaCompanions => 'COMPANHEIROS';

  @override
  String get arenaCharge => 'CARGA';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'VELOCIDADE';

  @override
  String get arenaDrill => 'TREINO';

  @override
  String get arenaFreePlay => 'LIVRE';

  @override
  String get arenaFight => 'LUTAR';

  @override
  String get arenaNewBoss => 'NOVO CHEFE';

  @override
  String get arenaLeave => 'SAIR DA ARENA';

  @override
  String get arenaHint => 'O chefe volta assim que cai. Nada aqui é salvo.';

  @override
  String get arenaColCast => 'LANÇADOS';

  @override
  String get arenaColMiss => 'FALHAS';

  @override
  String get arenaColAvg => 'MÉDIA';

  @override
  String get arenaColBest => 'MELHOR';

  @override
  String get arenaColTime => 'MAIS RÁPIDO';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Chefes $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'CONTROLE: SIGILOS';

  @override
  String get padSchemeClassic => 'CONTROLE: CLÁSSICO';

  @override
  String get padSouthpawOn => 'CANHOTO: SIM';

  @override
  String get padSouthpawOff => 'CANHOTO: NÃO';

  @override
  String get sigilDescHop => 'Um salto rápido na direção do analógico';

  @override
  String get sigilDescSidestep => 'Um longo passo lateral pelo campo';

  @override
  String get sigilDescStrike =>
      'Investida à frente com três tiros pesados, e volta';

  @override
  String get sigilDescRetreat =>
      'Recue enquanto o fogo de cobertura vai à frente';

  @override
  String get sigilDescDash =>
      'Arrancada diagonal pelo fogo, invulnerável no meio';

  @override
  String get sigilDescRoll => 'Um tonneau para o lado, invulnerável';

  @override
  String get sigilDescShadow =>
      'Grude sob o inimigo mais próximo e continue atirando';

  @override
  String get sigilDescEcho =>
      'Uma sombra repete seus últimos dois segundos com metade do dano';

  @override
  String get sigilDescLoop =>
      'Um looping por cima: os tiros passam por baixo de você';

  @override
  String get sigilDescSlalom => 'Uma curva em S pelo campo com tiros em leque';

  @override
  String get sigilDescCorkscrew =>
      'Saca-rolhas à frente atirando para todo lado, invulnerável';

  @override
  String get sigilDescSnapshot => 'Um tiro pesado na direção do analógico';

  @override
  String get sigilDescBroadside => 'Uma rajada pelos dois flancos';

  @override
  String get sigilDescVolley => 'Cinco raios carregados à frente';

  @override
  String get sigilDescCaltrop => 'Solte uma mina que engole tiros e explode';

  @override
  String get sigilDescFrenzy =>
      'As armas atiram mais rápido por alguns segundos';

  @override
  String get sigilDescStasis =>
      'Inimigos e seus tiros caem para metade da velocidade';

  @override
  String get sigilDescHalo =>
      'O escudo recarrega quatro vezes mais rápido e nada passa';

  @override
  String get sigilDescRadial => 'Um anel de dezesseis tiros';

  @override
  String get sigilDescStorm => 'Todas as armas atiram no máximo, de graça';

  @override
  String get sigilDescPing =>
      'Os companheiros concentram fogo na direção do analógico';

  @override
  String get sigilDescWingman => 'Chame um ala para o flanco que você desenhou';

  @override
  String get sigilDescHunter =>
      'Chame um caçador que voa à frente e escolhe alvos';

  @override
  String get sigilDescWarden =>
      'Chame um guardião que leva os tiros mirados em você';

  @override
  String get sigilDescFormation =>
      'Os companheiros alternam formação aberta e em cunha';

  @override
  String get sigilDescWhirl => 'Os companheiros circulam você e absorvem tiros';

  @override
  String get sigilDescSacrifice =>
      'Os companheiros mergulham e explodem, devolvendo carga';

  @override
  String get grimoire => 'GRIMÓRIO';

  @override
  String get grimoireHint =>
      'Desenhe com o analógico direito. Segure LB para ARMS, RB para WING, ambos para MEGA BLAST.';

  @override
  String sigilCost(int cost) {
    return 'custo $cost';
  }

  @override
  String get sigilUntouchable => 'invulnerável';

  @override
  String get lessonWatch => 'OBSERVE';

  @override
  String get lessonTrace => 'DECALQUE';

  @override
  String get lessonSlow => 'DEVAGAR';

  @override
  String get lessonLive => 'VELOCIDADE TOTAL';

  @override
  String get lessonStreak => 'CINCO SEGUIDAS';

  @override
  String get lessonLearned => 'APRENDIDO';

  @override
  String lessonTempo(int pct) {
    return 'TEMPO $pct %';
  }

  @override
  String get hintHop => 'Dê um toque no analógico direito';

  @override
  String get hintLoop => 'Desenhe um círculo: você passa por cima dos tiros';

  @override
  String get hintStream => 'Aperte LT: duas ou três rajadas';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'NENHUMA';

  @override
  String kataNext(String sigil, String secs) {
    return 'próximo $sigil em $secs s';
  }

  @override
  String get arenaGauntlet => 'DESAFIO';

  @override
  String get arenaOn => 'SIM';

  @override
  String get arenaOff => 'NÃO';

  @override
  String gauntletRating(int rating, int best) {
    return 'Nota $rating · melhor $best';
  }

  @override
  String get duelWarning => 'ALERTA';

  @override
  String get duelHintPad1 => 'O analógico direito mira e dispara';

  @override
  String get duelHintPad2Rt =>
      'Segure RT, LB ou RB: o analógico direito desenha sigilos';

  @override
  String get duelHintPad2Lt =>
      'Segure LT, LB ou RB: o analógico direito desenha sigilos';

  @override
  String get duelHintClassic =>
      'O analógico esquerdo voa · B, RB ou RT disparam para onde o nariz aponta';

  @override
  String get duelHintKeys1 => 'As setas miram e disparam · WASD voa';

  @override
  String get duelHintKeys2 =>
      'Espaço dispara para onde o nariz aponta · o teclado numérico desenha sigilos';

  @override
  String get arenaDuelBinding => 'POSTURA DE DUELO';

  @override
  String get duelBindingRt => 'RT + ANALÓGICO';

  @override
  String get duelBindingLt => 'LT + ANALÓGICO';

  @override
  String get arenaDuelFrame => 'FRENTE NO CONTROLE';

  @override
  String get duelFrameNose => 'O NARIZ';

  @override
  String get duelFrameUp => 'CIMA';

  @override
  String get arenaDuelAimFires => 'MIRAR DISPARA';

  @override
  String get duelCutInFirst => 'CLOSE DO CHEFE: PRIMEIRA VEZ';

  @override
  String get duelCutInAlways => 'CLOSE DO CHEFE: SEMPRE';

  @override
  String get duelCutInNever => 'CLOSE DO CHEFE: NUNCA';

  @override
  String get arenaDuelDrill => 'TREINO DE DUELO';

  @override
  String get duelDrillOff => 'NENHUM';

  @override
  String get duelDrillAim => 'MIRE E DISPARE';

  @override
  String get duelDrillAimHow =>
      'Aponte o analógico direito para o chefe e acerte';

  @override
  String get duelDrillHold => 'SEGURE O NARIZ';

  @override
  String get duelDrillHoldHow =>
      'Segure um botão de postura e voe: o nariz fica parado';

  @override
  String get duelDrillDraw => 'DESENHE PARA A FRENTE';

  @override
  String get duelDrillDrawHow =>
      'Na postura, desenhe um sigilo na direção do chefe';

  @override
  String get duelDrillTurn => 'VIRE-SE';

  @override
  String get duelDrillTurnHow =>
      'O chefe está abaixo de você: vire o nariz e acerte';

  @override
  String get duelDrillDone => 'FEITO';

  @override
  String get swapHint =>
      'Com dois dedos você atira com o segundo conjunto de armas';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: tiros mais fortes';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: casco reparado';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount de escudo, recarrega mais rápido';
  }

  @override
  String get pickupGenerator => 'Gerador melhorado: mais energia para as armas';

  @override
  String pickupCredits(String amount) {
    return '+$amount créditos para gastar no ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Power-ups de arma sobem o nível: mais dano, tiro mais rápido';

  @override
  String get tutPickupHealth =>
      'Reparos consertam o casco; com o casco cheio, aumentam o HP máximo';

  @override
  String get tutPickupShield =>
      'O escudo aguenta os tiros antes do casco e recarrega sozinho';

  @override
  String get tutPickupGenerator =>
      'O gerador alimenta as armas: mais energia mantém mais armas atirando';

  @override
  String get tutPickupCredits =>
      'Créditos compram armas e melhorias no ComCenter entre as rodadas';

  @override
  String get tutBoss =>
      'CHEFE! A vida dele é a barra no topo. Continue se mexendo e atirando';

  @override
  String get tutLowHp => 'Casco no limite! Um reparo ou o ComCenter resolve';

  @override
  String get tutGenStarved =>
      'Suas armas pedem mais energia do que o gerador dá: melhore-o';

  @override
  String get tutCanAfford =>
      'Você pode comprar uma melhoria: passe no ComCenter após a rodada';

  @override
  String get tutFly =>
      'Arraste para voar. As armas atiram enquanto seu dedo estiver na tela';

  @override
  String get introCollect => 'Pegue os ícones que os inimigos soltam';

  @override
  String get introShop => 'Entre as rodadas, gaste seus créditos no ComCenter';

  @override
  String get objBoss => 'Objetivo: sobreviva às ondas e derrote o chefe';

  @override
  String get objSurvive => 'Objetivo: sobreviva às ondas';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits créditos · $kills abates';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Melhor arma: $weapon';
  }

  @override
  String get deathBoss =>
      'Os tiros do chefe são fortes: um escudo melhor te dá tempo';

  @override
  String get deathShield =>
      'Melhore o escudo no ComCenter: ele aguenta os tiros antes do casco';

  @override
  String get deathGuns =>
      'Armas mais fortes limpam as ondas antes que te machuquem';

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
      '[↑↓] Linha   [←→] Escolher   [ENTER] Comprar/Melhorar/Trocar   [DEL] Vender   [ESC] Continuar';

  @override
  String get swapHintMouse =>
      'Segure o botão direito do mouse ou Shift para atirar com suas armas secundárias';

  @override
  String get tutFlyMouse =>
      'Mova o mouse para voar. Segure o botão esquerdo para atirar';

  @override
  String get grimoireHintKeys =>
      'Digite as formas no teclado numérico ou em U I O / J K L / M , . Segure Shift para ARMS, Ctrl para WING, ambos para MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Toque uma tecla do teclado numérico: você salta nessa direção';

  @override
  String get hintLoopKeys =>
      'Digite um círculo no teclado numérico: você voa por cima dos tiros';

  @override
  String get hintStreamKeys => 'Aperte E: dois ou três fluxos. Q volta um';

  @override
  String get webDemoEndTitle => 'LEVEL 1 CLEARED';

  @override
  String get webDemoEndBody =>
      'That was the web demo. The full game, with every level, the campaign, the arena, co-op and all the skins, is in the app.';

  @override
  String get webDemoGetApp => 'GET THE APP';

  @override
  String get webDemoReplay => 'JOGAR DE NOVO';

  @override
  String get hintWeapon => 'Arma';

  @override
  String get hintAction => 'Ação';

  @override
  String get hintConfirm => 'Confirmar';

  @override
  String get hintHold => 'segurar';

  @override
  String get hintArea => 'Seção';

  @override
  String get hintScroll => 'Rolar';

  @override
  String missingCredits(String amount) {
    return 'Faltam $amount créditos';
  }

  @override
  String get newBadge => 'NOVO';

  @override
  String get skinOwned => 'Adquirido';

  @override
  String get skinActive => 'Ativo';

  @override
  String get modeEndless => 'INFINITO';

  @override
  String get changeSkin => 'TROCAR SKIN';

  @override
  String get hintApplyResume => 'Usar e continuar';

  @override
  String get hintBack => 'Voltar';

  @override
  String get hintMode => 'Modo';

  @override
  String objSigilRow(String name, int count) {
    return 'Use $name $count vezes seguidas';
  }

  @override
  String get newSigil => 'NOVO SIGILO';

  @override
  String lessonStart(String name) {
    return 'TREINO: $name';
  }

  @override
  String get lessonAgain => 'REPETIR LIÇÃO';

  @override
  String get lessonNext => 'AVANÇAR';

  @override
  String sigilLocked(int mission) {
    return 'ainda não aprendido: após a missão $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · grátis';
  }

  @override
  String practiceDone(String name) {
    return '$name: feito!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'O analógico esquerdo voa. Segure $trigger para atirar sem parar';
  }

  @override
  String get guideHopJax => 'Hop! Um peteleco, só isso.';

  @override
  String get guideHopMira => 'A esquiva mais barata que existe.';

  @override
  String get guideCharge =>
      'Sigilos gastam carga. A energia que sobra do gerador repõe.';

  @override
  String get guideSidestepJax => 'Sidestep, uma linha atravessada.';

  @override
  String get guideSidestepMira => 'Meia tela em meio segundo.';

  @override
  String get guideDrawHop =>
      'Sua vez. Dê um toque no analógico direito, para onde quiser.';

  @override
  String get guideDrawHopKeys =>
      'Sua vez. Toque uma tecla do teclado numérico, qualquer direção.';

  @override
  String get guideDrawAgain => 'Quase. Siga a linha e tente de novo.';

  @override
  String get guideRulesRow => 'Agora é pra valer: três seguidas.';

  @override
  String get guideRulesReset =>
      'Se errar ou desenhar outro sigilo no meio, começa do zero.';

  @override
  String get guideRulesMission =>
      'A próxima missão também quer três seguidas. Sem elas, você não passa.';

  @override
  String get guideRulesFree =>
      'Essas são as regras. Até conseguir, não gasta carga.';

  @override
  String get guideRulesAgain =>
      'As mesmas regras: aqui e de novo na próxima missão.';

  @override
  String get guideGo => 'Vai!';

  @override
  String guideHit(int count) {
    return '$count na conta!';
  }

  @override
  String get guideSlip => 'Errou. De volta ao zero.';

  @override
  String get guideOther => 'Outro sigilo no meio. De volta ao zero.';

  @override
  String get guideDoneJax => 'Três seguidas. Agora é seu.';

  @override
  String get guideDoneMira =>
      'Na próxima missão, a mesma coisa. A gente se vê lá em cima.';

  @override
  String get newCampaign => 'NOVA CAMPANHA';

  @override
  String get newCampaignConfirm =>
      'TODO O PROGRESSO SERÁ PERDIDO. APERTE DE NOVO';

  @override
  String objLayerRow(String name, int count) {
    return 'Use qualquer sigilo $name $count vezes seguidas';
  }

  @override
  String objPing(int count) {
    return 'Chame um companheiro e use PING $count vezes seguidas';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: engate a terceira marcha $count vezes';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: deixe $count tiros passarem raspando';
  }

  @override
  String objChain(int count) {
    return 'FLOW: encadeie $count sigilos diferentes';
  }

  @override
  String get objFlowS => 'Chegue ao FLOW S';

  @override
  String get objMega => 'Dispare um MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Passe por cima de $count tiros com um só LOOP';
  }

  @override
  String get newSkill => 'NOVA HABILIDADE';

  @override
  String get campaignTeaches =>
      'Agora a campanha ensina os sigilos um a um. O que você já jogou conta como aprendido.';

  @override
  String get guideDrawShape =>
      'Sua vez. Desenhe esta forma com o analógico direito.';

  @override
  String get guideDrawShapeKeys =>
      'Sua vez. Toque os pontos no teclado numérico, de ponta a ponta.';

  @override
  String guideDrawHeld(String button) {
    return 'Sua vez. Segure $button e desenhe.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Segure $button e você já desenha em Arms.';
  }

  @override
  String get guideArmsMira => 'Mesma forma, mesma ideia. Só que agora ataca.';

  @override
  String guideWingJax(String button) {
    return 'Segure $button para a camada Wing.';
  }

  @override
  String get guideWingMira =>
      'Ninguém precisa voar sem ajuda. Wing chama companheiros.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Aperte $button enquanto atira.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E sobe a marcha, Q reduz.';

  @override
  String get guideOverstreamMira =>
      'Dois fluxos, depois três. Quem paga é o seu gerador.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Segure $button.';
  }

  @override
  String get guideFocusMira =>
      'Você desacelera e vê sua hitbox. Tiro que passa raspando dá carga.';

  @override
  String get guideFlowJax => 'Flow. Nunca o mesmo sigilo duas vezes.';

  @override
  String get guideFlowMira =>
      'Cada sigilo novo sobe a nota: mais pontos, mais carga.';

  @override
  String guideBreakMira(String button) {
    return 'Mudou de ideia? $button interrompe o sigilo.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Segure $button e espere.';
  }

  @override
  String get guideMegaMira =>
      'Escudo e gerador viram um raio só. Solte para disparar.';

  @override
  String get guideThroughJax =>
      'Um truque: Loop por cima de uma parede de tiros.';

  @override
  String get guideThroughMira =>
      'Cada tiro que passa embaixo dá carga. Cinco devolvem meio Loop.';

  @override
  String get guideFirstSJax => 'Último truque: o caminho mais barato até o S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Um toque. $arms e toque. $wing e toque. Três rodadas assim.';
  }

  @override
  String get guideFinaleJax => 'É isso, acabou. Seu grimório está completo.';

  @override
  String get guideFinaleMira =>
      'A arena e o desafio estão abertos. Vai lá dar show.';

  @override
  String get guideDuelJax => 'Um chefe! Desta vez é um duelo.';

  @override
  String get guideDuelMira =>
      'Agora o bico da nave gira. Você mira com o analógico direito.';

  @override
  String get guideDuelMiraKeys =>
      'Agora o bico da nave gira. Você mira com as setas.';

  @override
  String guideDuelDraw(String button) {
    return 'Para desenhar um sigilo, segure $button. A frente é para onde você mira.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Os sigilos se digitam como antes. A frente é para onde você mira.';

  @override
  String get guideRulesNext => 'A próxima missão quer o mesmo de você.';

  @override
  String get guideRulesStar =>
      'Na próxima missão vale uma estrela, não é obrigatório.';

  @override
  String guideGoLayer(String button) {
    return 'Vai! Três quaisquer com $button, seguidos.';
  }

  @override
  String guideGoPing(String button) {
    return 'Chame um companheiro. Depois $button e um toque, três vezes seguidas.';
  }

  @override
  String get guideGoGear => 'Até o fundo, três vezes. Solte entre uma e outra.';

  @override
  String get guideGoGearKeys =>
      'Até a terceira marcha, três vezes. Reduza entre uma e outra.';

  @override
  String get guideGoGraze => 'Segure, e deixe três tiros passarem raspando.';

  @override
  String get guideGoChain => 'Três diferentes, um atrás do outro!';

  @override
  String get guideGoMega => 'Um já basta. Solta!';

  @override
  String get guideGoThrough => 'Lá vem a parede. Loop!';

  @override
  String get guideGoFirstS => 'Sua vez, até o S!';

  @override
  String get guideAlone =>
      'Não tem ninguém para ouvir. Chame um companheiro primeiro.';

  @override
  String get guideBroken => 'A corrente quebrou. Comece de novo.';

  @override
  String get guideDoneSystem => 'É isso aí. Agora é seu.';

  @override
  String get guideStrikeJax => 'Strike, de trás pra frente!';

  @override
  String get guideStrikeMira => 'Avança, três tiros pesados, e volta.';

  @override
  String get guideRetreatJax => 'Retreat, da frente pra trás.';

  @override
  String get guideRetreatMira => 'Recua, com as armas ainda falando.';

  @override
  String get guideDashJax => 'Dash, de canto a canto.';

  @override
  String get guideDashMira => 'Direto pelo fogo deles. Intocável no meio.';

  @override
  String get guideRollJax => 'Roll, um quarto de volta.';

  @override
  String get guideRollMira => 'Um giro de barril. As balas passam direto.';

  @override
  String get guideShadowJax => 'Shadow, meio círculo por cima.';

  @override
  String get guideShadowMira =>
      'Te gruda embaixo do inimigo mais perto e você segue atirando.';

  @override
  String get guideEchoJax => 'Echo, meio círculo por baixo.';

  @override
  String get guideEchoMira =>
      'Uma nave fantasma repete seus últimos dois segundos. Arma em dobro.';

  @override
  String get guideLoopJax => 'Loop! Um círculo completo.';

  @override
  String get guideLoopMira =>
      'Sobe e passa por cima. Os tiros deles passam por baixo.';

  @override
  String get guideSlalomJax => 'Slalom: desenha um Z.';

  @override
  String get guideSlalomMira =>
      'Uma curva em S pela tela, espalhando um leque.';

  @override
  String get guideCorkscrewJax => 'E Corkscrew, dois círculos completos!';

  @override
  String get guideCorkscrewMira =>
      'Girando pra frente, atirando pra todo lado, e nada te encosta.';

  @override
  String get guideSnapshotMira =>
      'Um tiro pesado, exatamente pra onde você apontou.';

  @override
  String get guideBroadsideMira =>
      'Os dois flancos abrem fogo. Feito pra enxames dos lados.';

  @override
  String get guideVolleyJax => 'Volley, de trás pra frente.';

  @override
  String get guideVolleyMira =>
      'Cinco raios carregados pra frente. É o seu derrete-chefe.';

  @override
  String get guideCaltropMira => 'Uma mina que come balas e depois explode.';

  @override
  String get guideFrenzyJax => 'Frenzy, um quarto de volta.';

  @override
  String get guideFrenzyMira =>
      'Armas mais rápidas por três segundos. Usa numa onda nova.';

  @override
  String get guideStasisJax => 'Stasis! Meio círculo por cima.';

  @override
  String get guideStasisMira =>
      'Tudo cai pra metade da velocidade. Respira, mira, desvia.';

  @override
  String get guideHaloJax => 'Halo, meio círculo por baixo.';

  @override
  String get guideHaloMira =>
      'Nada passa, e o escudo recarrega quatro vezes mais rápido.';

  @override
  String get guideRadialJax => 'Radial: um círculo completo.';

  @override
  String get guideRadialMira =>
      'Dezesseis tiros num anel. Cercado? Não por muito tempo.';

  @override
  String get guideStormJax => 'E o grandão. Storm, dois círculos completos!';

  @override
  String get guideStormMira => 'Todas as armas no máximo, de graça. Olha isso!';

  @override
  String get guideWingmanJax => 'Wingman! Uma linha atravessada.';

  @override
  String get guideWingmanMira => 'Um ala entra do lado pra onde você desenhou.';

  @override
  String get guideHunterMira => 'Ele voa na frente e derruba alvos pra você.';

  @override
  String get guideWardenMira =>
      'Seu guarda-costas. Ele engole os tiros que eram pra você.';

  @override
  String get guidePingJax => 'Ping, só um peteleco.';

  @override
  String get guidePingMira =>
      'Todos os aliados concentram fogo onde você aponta.';

  @override
  String get guideFormationMira =>
      'Aberta pra cobrir a tela, em cunha pra furar.';

  @override
  String get guideWhirlJax => 'Whirl, um círculo completo.';

  @override
  String get guideWhirlMira =>
      'Os aliados orbitam você e engolem o fogo inimigo.';

  @override
  String get guideSacrificeJax => 'E Sacrifice, meio círculo por baixo.';

  @override
  String get guideSacrificeMira =>
      'Eles mergulham e explodem, e você recebe sua carga de volta.';

  @override
  String get bossFight => 'LUTA CONTRA CHEFES';

  @override
  String get bossFightWon => 'TODOS OS CHEFES DERROTADOS';

  @override
  String get bossFightBuild =>
      'No jogo completo você constrói naves como esta.';

  @override
  String get demoEndTitle => 'FIM DA DEMO';

  @override
  String get demoFullGame =>
      'O jogo completo tem todas as 20 missões, todos os visuais, a arena e o modo cooperativo. Seu progresso é mantido.';

  @override
  String get demoGetFull => 'OBTER O JOGO COMPLETO';

  @override
  String get demoLocked => 'JOGO COMPLETO';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get connect => 'LIGAR';

  @override
  String nearbyJoinFailedTitle(String hostName) {
    return 'Não foi possível ligar a $hostName';
  }

  @override
  String get nearbyJoinFailedBody =>
      'O anfitrião estava visível, mas a ligação não foi estabelecida.\n\nO jogo por proximidade precisa de Wi-Fi ponto a ponto, que o iOS desliga enquanto a Zona Wi-Fi pessoal está ativa — desative-a nos dois dispositivos e tente novamente, ou ligue ambos à mesma rede Wi-Fi.';

  @override
  String get gameOverCampaign =>
      'Missão falhada — equipamento e créditos mantidos. Tente novamente a partir do Centro de Comando.';

  @override
  String get gameOverEndless =>
      'A reconstruir no Setor 1 — equipamento e créditos mantidos';

  @override
  String get waitingForHost => 'À espera do anfitrião...';

  @override
  String get waitingForHostHint =>
      'O jogo começa quando o anfitrião estiver pronto';

  @override
  String get vesselLost => 'NAVE PERDIDA';

  @override
  String scoreValue(String score) {
    return 'Pontuação: $score';
  }

  @override
  String creditsValue(String credits) {
    return 'Créditos: $credits';
  }

  @override
  String get creditsPrefix => 'Créditos: ';

  @override
  String get leaderboard => 'CLASSIFICAÇÃO';

  @override
  String get achievements => 'CONQUISTAS';

  @override
  String get redeploy => 'VOLTAR AO COMBATE';

  @override
  String get resume => 'RETOMAR';

  @override
  String get pause => 'PAUSA';

  @override
  String get paused => 'EM PAUSA';

  @override
  String get skins => 'ASPETOS';

  @override
  String get skin => 'ASPETO';

  @override
  String get soundOn => 'SOM: LIGADO';

  @override
  String get soundOff => 'SOM: DESLIGADO';

  @override
  String get musicOn => 'MÚSICA: LIGADA';

  @override
  String get musicOff => 'MÚSICA: DESLIGADA';

  @override
  String get statsOn => 'ESTATÍSTICAS: LIGADAS';

  @override
  String get statsOff => 'ESTATÍSTICAS: DESLIGADAS';

  @override
  String get mainMenu => 'MENU PRINCIPAL';

  @override
  String get quitToDesktop => 'SAIR PARA O AMBIENTE DE TRABALHO';

  @override
  String get selectSkin => 'ESCOLHER ASPETO';

  @override
  String get difficulty => 'DIFICULDADE';

  @override
  String get language => 'IDIOMA';

  @override
  String get languageAuto => 'AUTOMÁTICO';

  @override
  String get difficultyEasy => 'FÁCIL';

  @override
  String get difficultyNormal => 'NORMAL';

  @override
  String get difficultyHard => 'DIFÍCIL';

  @override
  String get difficultyLord => 'LORD';

  @override
  String get campaign => 'CAMPANHA';

  @override
  String get quit => 'SAIR';

  @override
  String get restorePurchases => 'RESTAURAR COMPRAS';

  @override
  String get locked => 'BLOQUEADO';

  @override
  String get mainMenuTooltip => 'Menu principal';

  @override
  String nodeLevel(int level) {
    return 'NÍVEL $level';
  }

  @override
  String nodeLevelBoss(int level, String ordinal) {
    return 'NÍVEL $level · CHEFE $ordinal';
  }

  @override
  String get nodeLockedHint => 'Bloqueado. Conclua primeiro o nó anterior.';

  @override
  String get flyAgain => 'VOAR DE NOVO';

  @override
  String get launch => 'DESCOLAR';

  @override
  String zoneLabel(int zone) {
    return 'ZONA $zone';
  }

  @override
  String get objectiveStar => 'ESTRELA';

  @override
  String get continueButton => 'CONTINUAR';

  @override
  String get replayNode => 'REPETIR NÓ';

  @override
  String get retry => 'TENTAR DE NOVO';

  @override
  String get nodeCleared => 'NÓ CONCLUÍDO';

  @override
  String get nodeFailed => 'NÓ FALHADO';

  @override
  String get weaponTierUnlocked => 'NÍVEL DE ARMAS DESBLOQUEADO';

  @override
  String get onSaleInComCenter => 'À venda no Centro de Comando.';

  @override
  String weaponGift(String weapon) {
    return '$weapon: um presente, à sua espera no hangar.';
  }

  @override
  String get requiredTasksHint =>
      'As tarefas obrigatórias decidem o nó. Volte a voá-lo — o que ganhou fica consigo.';

  @override
  String get objClear => 'Limpe o setor';

  @override
  String objKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abata $count inimigos',
      one: 'Abata 1 inimigo',
    );
    return '$_temp0';
  }

  @override
  String get objUntouched => 'Não sofra danos no casco';

  @override
  String objHull(int percent) {
    return 'Termine com mais de $percent% de casco';
  }

  @override
  String objWeaponKills(int count, String weapon) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimine $count com a $weapon',
      one: 'Elimine 1 com a $weapon',
    );
    return '$_temp0';
  }

  @override
  String objSideGunKills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimine $count com os canhões laterais',
      one: 'Elimine 1 com os canhões laterais',
    );
    return '$_temp0';
  }

  @override
  String objFlyWithFront(String weapon) {
    return 'Descole com a $weapon à frente';
  }

  @override
  String objFlyWithSide(String weapon) {
    return 'Descole com a $weapon num suporte lateral';
  }

  @override
  String get objBuySideGun => 'Compre um canhão lateral no Centro de Comando';

  @override
  String objUpgradeGenerator(int level) {
    return 'Melhore o gerador até ao nível $level';
  }

  @override
  String objUpgradeFrontGun(int level) {
    return 'Melhore o canhão frontal até ao nível $level';
  }

  @override
  String objUpgradeSideGun(int level) {
    return 'Melhore um canhão lateral até ao nível $level';
  }

  @override
  String objPickups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apanhe $count bónus',
      one: 'Apanhe 1 bónus',
    );
    return '$_temp0';
  }

  @override
  String objFleets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elimine $count formações inteiras',
      one: 'Elimine 1 formação inteira',
    );
    return '$_temp0';
  }

  @override
  String get objNoRam => 'Não embata em nenhum asteroide';

  @override
  String objUnderTime(int seconds) {
    return 'Termine em $seconds s';
  }

  @override
  String get objStripBoss => 'Destrua todas as partes do chefe antes do núcleo';

  @override
  String get joinCoopTitle => 'Entrar em cooperativo';

  @override
  String get cannotSearchNetwork => 'Não é possível pesquisar nesta rede';

  @override
  String get joinHintNearby =>
      'A mesma rede Wi-Fi funciona em qualquer dispositivo. iPhone, iPad e Mac também se encontram por proximidade sem ela — com a Zona Wi-Fi pessoal desativada em ambos.';

  @override
  String get joinHintWifi =>
      'Os dois jogadores têm de estar na mesma rede Wi-Fi — uma Zona Wi-Fi pessoal também serve.';

  @override
  String noHostsYet(String hint) {
    return 'Ainda sem anfitriões. $hint';
  }

  @override
  String get lookingForHosts =>
      'À procura de anfitriões nesta rede Wi-Fi e por perto…';

  @override
  String get hostNearby => 'Por perto · Bluetooth / Wi-Fi ponto a ponto';

  @override
  String hostSameWifi(String address) {
    return '$address · mesma rede Wi-Fi';
  }

  @override
  String get enterIpManually => 'Introduzir IP manualmente';

  @override
  String get hudHp => 'HP';

  @override
  String get hudShield => 'ESC';

  @override
  String get hudPower => 'EN';

  @override
  String get hudGen => 'GER';

  @override
  String bossShielded(String name) {
    return '$name — COM ESCUDO';
  }

  @override
  String get bossPartTurret => 'Torre';

  @override
  String get bossPartShieldPod => 'Módulo de escudo';

  @override
  String get bossPartThruster => 'Propulsor';

  @override
  String get bossPartCannon => 'Canhão';

  @override
  String sectorUnknownSpace(int level) {
    return 'Setor $level — Espaço desconhecido';
  }

  @override
  String get player2Joined => 'O jogador 2 entrou!';

  @override
  String get player2Disconnected => 'O jogador 2 desligou-se';

  @override
  String get hostDisconnected => 'O anfitrião desligou-se';

  @override
  String maxLevelSold(String amount) {
    return 'Nível máx.! Vendido por \$$amount';
  }

  @override
  String weaponLevelUnlocked(String tier) {
    return 'Nível de armas $tier desbloqueado';
  }

  @override
  String get cheatsEnabled => 'Batotas ativadas';

  @override
  String get cheatsDisabled => 'Batotas desativadas';

  @override
  String get cheatsMaxed =>
      'BATOTA: créditos no máximo, todas as armas desbloqueadas';

  @override
  String get cheats => 'BATOTAS';

  @override
  String get maxCredits => 'CRÉDITOS MÁX.';

  @override
  String get sectionStats => 'ESTATÍSTICAS';

  @override
  String get sectionLoadout => 'EQUIPAMENTO';

  @override
  String levelShort(int level) {
    return 'Nv.$level';
  }

  @override
  String get max => 'MÁX';

  @override
  String get upgradeShort => 'MELH';

  @override
  String get sell => 'VENDER';

  @override
  String get buy => 'COMPRAR';

  @override
  String get commandCenter => 'CENTRO DE COMANDO';

  @override
  String get pilot => 'Piloto';

  @override
  String get dps => 'DPS';

  @override
  String get score => 'PONTUAÇÃO';

  @override
  String get nextWeapon => 'PRÓXIMA ARMA';

  @override
  String pointsValue(String points) {
    return '$points pts';
  }

  @override
  String get slotFront => 'Frente';

  @override
  String get slotLeft => 'Esq.';

  @override
  String get slotRight => 'Dir.';

  @override
  String get slotGen => 'Ger';

  @override
  String get slotShield => 'Escudo';

  @override
  String get power => 'EN';

  @override
  String get launchMission => 'LANÇAR MISSÃO';

  @override
  String get startMission => 'INICIAR MISSÃO';

  @override
  String get continueMission => 'CONTINUAR MISSÃO';

  @override
  String get padControlsHint =>
      '[↑↓] Linha   [←→] Escolher   [A] Comprar/Melhorar/Trocar   [X/Y] Vender   [OPTIONS] Continuar missão';

  @override
  String get host => 'ALOJAR';

  @override
  String hostingAs(String name) {
    return 'A ALOJAR como $name';
  }

  @override
  String get join => 'ENTRAR';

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
  String get overload => 'SOBRECARGA';

  @override
  String weaponOff(String weapon) {
    return '$weapon DESLIGADA — gerador demasiado fraco';
  }

  @override
  String unlocksAt(String points) {
    return 'Desbloqueia aos $points pts';
  }

  @override
  String joinConnecting(String target) {
    return 'A ligar a $target…';
  }

  @override
  String lanJoinFailedBody(String reason) {
    return 'O anfitrião não respondeu: $reason.\n\nOs dois jogadores têm de estar na mesma rede Wi-Fi (uma Zona Wi-Fi pessoal também serve) e o anfitrião tem de ter premido ALOJAR. Verifique o endereço e tente novamente.';
  }

  @override
  String get lanJoinNoAnswer => 'sem resposta';

  @override
  String objBossUnder(int seconds) {
    return 'Destrua o núcleo do chefe em $seconds s após a sua chegada';
  }

  @override
  String get sectionHangar => 'HANGAR';

  @override
  String get sectionVault => 'COFRE';

  @override
  String get rackSide => 'Lateral';

  @override
  String get rackHull => 'Casco';

  @override
  String get rarityCommon => 'COMUM';

  @override
  String get rarityRare => 'RARO';

  @override
  String get rarityMythic => 'MÍTICO';

  @override
  String get curse => 'MALDIÇÃO';

  @override
  String get modFit => 'MONTAR';

  @override
  String get modUnfit => 'DESMONTAR';

  @override
  String get modForge => 'FORJA';

  @override
  String get forgeHint =>
      'Escolha 3 da mesma raridade para forjar 1 da seguinte';

  @override
  String get vaultEmpty =>
      'Ainda sem mods. Conclua um nó com todas as estrelas, derrote um chefe depressa ou abata um chefe no modo infinito.';

  @override
  String modNeeds(String families) {
    return 'Funciona com $families';
  }

  @override
  String get modRackFull => 'Suporte cheio';

  @override
  String get modAlreadyFitted => 'Já montado';

  @override
  String get modWrongRack => 'Não encaixa neste suporte';

  @override
  String modsSpilled(int n) {
    return '$n mods de volta ao cofre';
  }

  @override
  String get hullLocked => 'Bloqueado';

  @override
  String hullUnlockBoss(int n) {
    return 'Derrote o chefe de campanha $n';
  }

  @override
  String get hullUnlockFinish => 'Conclua a campanha ou chegue ao setor 30';

  @override
  String get statAgility => 'AGI';

  @override
  String get statHitbox => 'ALVO';

  @override
  String get perkNone => 'Nave de série';

  @override
  String get perkAfterimage => 'Fique parado: disparos ×1,5';

  @override
  String get perkBulwark => 'O dano que passa o escudo é reduzido a metade';

  @override
  String get perkOverclock => 'Dispara até 130 % da capacidade, mais devagar';

  @override
  String get perkBattery => 'Um drone de combate gratuito acompanha-o';

  @override
  String get rewardTitle => 'RECOMPENSA';

  @override
  String newHull(String name) {
    return 'Novo casco: $name';
  }

  @override
  String get socketEmpty => 'vazio';

  @override
  String fxStreams(int n) {
    return '$n feixes paralelos';
  }

  @override
  String fxFan(int n) {
    return 'Leque de $n disparos';
  }

  @override
  String fxSalvo(int n) {
    return 'Salva de $n disparos';
  }

  @override
  String fxFireRate(String x) {
    return 'Cadência ×$x';
  }

  @override
  String fxDamage(String x) {
    return 'Dano ×$x';
  }

  @override
  String fxShotSpeed(String x) {
    return 'Velocidade dos disparos ×$x';
  }

  @override
  String fxShotSize(String x) {
    return 'Tamanho dos disparos ×$x';
  }

  @override
  String fxPower(String x) {
    return 'Consumo de energia ×$x';
  }

  @override
  String fxHoming(int n) {
    return 'Teleguiado +$n';
  }

  @override
  String fxPierce(int n) {
    return 'Atravessa $n alvos';
  }

  @override
  String get fxPierceAll => 'Atravessa tudo';

  @override
  String fxCrit(int pct, String x) {
    return '$pct % de hipótese de dano ×$x';
  }

  @override
  String fxBossCrit(String x) {
    return 'Críticos ×$x em chefes';
  }

  @override
  String fxFork(int n) {
    return 'Abates espalham $n disparos';
  }

  @override
  String get fxChain => 'Disparos espalhados voltam a espalhar-se';

  @override
  String get fxSplit => 'Divide-se em dois ao acertar';

  @override
  String get fxFrost => 'Os impactos abrandam os inimigos';

  @override
  String get fxCrossfire => 'Os canhões laterais apontam para dentro';

  @override
  String get fxRearguard => 'Os canhões laterais também disparam para trás';

  @override
  String get fxOrbit => 'Os disparos serpenteiam';

  @override
  String fxBounce(int n) {
    return 'Ressalta nas paredes $n×';
  }

  @override
  String get fxBounceTop => '…e no topo';

  @override
  String get fxOverdrive => 'Dispara a crédito de energia';

  @override
  String get fxReactor =>
      'Armas acima da capacidade disparam na mesma, devagar';

  @override
  String fxGenPower(String x) {
    return 'Recarga do gerador ×$x';
  }

  @override
  String fxGenMax(String x) {
    return 'Capacidade do gerador ×$x';
  }

  @override
  String get fxSurge => 'Gerador cheio: disparos ×2';

  @override
  String fxSiphon(int pct) {
    return 'Abates repõem $pct % de energia';
  }

  @override
  String fxHp(String x) {
    return 'Casco ×$x';
  }

  @override
  String fxShield(String x) {
    return 'Escudo ×$x';
  }

  @override
  String fxRegen(String x) {
    return 'Regeneração do escudo ×$x';
  }

  @override
  String fxLeech(int n) {
    return 'Abates curam $n HP';
  }

  @override
  String get fxMagnet => 'Atrai os bónus';

  @override
  String get fxMagnetAll => 'Atrai todos os bónus';

  @override
  String fxReflect(int pct) {
    return '$pct % dos disparos ressaltam no escudo';
  }

  @override
  String get fxReflectGuided => 'Disparos refletidos são teleguiados';

  @override
  String fxGhost(String sec) {
    return 'Intocável $sec s após um impacto no casco';
  }

  @override
  String get fxNova => 'O escudo parte-se: explosão em todo o ecrã';

  @override
  String fxAgility(String x) {
    return 'Agilidade ×$x';
  }

  @override
  String fxHitbox(String x) {
    return 'Área de impacto ×$x';
  }

  @override
  String fxCredits(String x) {
    return 'Créditos ×$x';
  }

  @override
  String fxScore(String x) {
    return 'Pontuação ×$x';
  }

  @override
  String get fxSatellite => 'Um drone de combate acompanha-o';

  @override
  String get fxTimewarp => 'Um impacto no casco abranda o tempo';

  @override
  String get fxGambler => 'Cada disparo é uma arma aleatória';

  @override
  String get vaultAll => 'TODOS';

  @override
  String get sigilMissUnknown => 'forma desconhecida';

  @override
  String get sigilMissTooSlow => 'demasiado lento';

  @override
  String get sigilMissSkippedDot => 'saltou um ponto';

  @override
  String get sigilMissLeftRimEarly => 'largou cedo demais';

  @override
  String get sigilMissWrongDirection => 'desenhado ao contrário';

  @override
  String get sigilMissWrongLayer => 'botão de ombro errado';

  @override
  String get sigilDry => 'carga insuficiente';

  @override
  String get sigilBusy => 'o anterior ainda está ativo';

  @override
  String get arena => 'ARENA';

  @override
  String get arenaBossParts => 'PARTES DO CHEFE';

  @override
  String get arenaBareCore => 'núcleo exposto';

  @override
  String get arenaCompanions => 'COMPANHEIROS';

  @override
  String get arenaCharge => 'CARGA';

  @override
  String get arenaChargeNormal => 'NORMAL';

  @override
  String get arenaSpeed => 'VELOCIDADE DO MUNDO';

  @override
  String get arenaDrill => 'TREINO';

  @override
  String get arenaFreePlay => 'JOGO LIVRE';

  @override
  String get arenaFight => 'COMBATER';

  @override
  String get arenaNewBoss => 'NOVO CHEFE';

  @override
  String get arenaLeave => 'SAIR DA ARENA';

  @override
  String get arenaHint =>
      'O chefe volta assim que morre. Nada aqui é guardado.';

  @override
  String get arenaColCast => 'USOS';

  @override
  String get arenaColMiss => 'FALHAS';

  @override
  String get arenaColAvg => 'MÉDIA';

  @override
  String get arenaColBest => 'MELHOR';

  @override
  String get arenaColTime => 'MAIS RÁPIDO';

  @override
  String arenaSummary(int bosses, int knockouts) {
    return 'Chefes $bosses · K.O. $knockouts';
  }

  @override
  String get padSchemeSigil => 'COMANDO: SIGILOS';

  @override
  String get padSchemeClassic => 'COMANDO: CLÁSSICO';

  @override
  String get padSouthpawOn => 'CANHOTO: SIM';

  @override
  String get padSouthpawOff => 'CANHOTO: NÃO';

  @override
  String get sigilDescHop => 'Um salto rápido na direção do gesto';

  @override
  String get sigilDescSidestep => 'Um longo passo lateral pelo campo';

  @override
  String get sigilDescStrike => 'Investida com três tiros pesados e regresso';

  @override
  String get sigilDescRetreat => 'Recua enquanto o fogo de cobertura avança';

  @override
  String get sigilDescDash => 'Arranque diagonal pelo fogo, intocável a meio';

  @override
  String get sigilDescRoll => 'Um tonneau para o lado, intocável';

  @override
  String get sigilDescShadow => 'Fixa-se sob o inimigo mais próximo e dispara';

  @override
  String get sigilDescEcho =>
      'Uma sombra repete os teus últimos dois segundos com metade do dano';

  @override
  String get sigilDescLoop => 'Looping por cima: os tiros passam por baixo';

  @override
  String get sigilDescSlalom => 'Uma curva em S pelo campo com fogo em leque';

  @override
  String get sigilDescCorkscrew =>
      'Saca-rolhas em frente a disparar em redor, intocável';

  @override
  String get sigilDescSnapshot => 'Um tiro pesado na direção do gesto';

  @override
  String get sigilDescBroadside => 'Uma salva pelos dois flancos';

  @override
  String get sigilDescVolley => 'Cinco raios carregados em frente';

  @override
  String get sigilDescCaltrop => 'Larga uma mina que engole tiros e explode';

  @override
  String get sigilDescFrenzy =>
      'As armas disparam mais depressa por uns segundos';

  @override
  String get sigilDescStasis =>
      'Inimigos e os seus tiros a metade da velocidade';

  @override
  String get sigilDescHalo =>
      'O escudo recarrega quatro vezes mais rápido e nada passa';

  @override
  String get sigilDescRadial => 'Um anel de dezasseis tiros';

  @override
  String get sigilDescStorm => 'Todas as armas a fundo, de graça';

  @override
  String get sigilDescPing =>
      'Os companheiros concentram fogo na direção do gesto';

  @override
  String get sigilDescWingman => 'Chama um ala para o flanco desenhado';

  @override
  String get sigilDescHunter =>
      'Chama um caçador que voa à frente e escolhe alvos';

  @override
  String get sigilDescWarden => 'Chama um guardião que leva os tiros por ti';

  @override
  String get sigilDescFormation =>
      'Os companheiros alternam entre aberta e cunha';

  @override
  String get sigilDescWhirl =>
      'Os companheiros giram à tua volta e absorvem tiros';

  @override
  String get sigilDescSacrifice =>
      'Os companheiros mergulham e explodem, devolvendo carga';

  @override
  String get grimoire => 'GRIMÓRIO';

  @override
  String get grimoireHint =>
      'Desenha com o stick direito. LB para ARMAS, RB para ALAS, ambos para MEGA RAJADA.';

  @override
  String sigilCost(int cost) {
    return 'custo $cost';
  }

  @override
  String get sigilUntouchable => 'intocável';

  @override
  String get lessonWatch => 'OBSERVA';

  @override
  String get lessonTrace => 'DESENHA';

  @override
  String get lessonSlow => 'LENTO';

  @override
  String get lessonLive => 'VELOCIDADE TOTAL';

  @override
  String get lessonStreak => 'CINCO SEGUIDOS';

  @override
  String get lessonLearned => 'APRENDIDO';

  @override
  String lessonTempo(int pct) {
    return 'RITMO $pct %';
  }

  @override
  String get hintHop => 'Move rápido o stick direito';

  @override
  String get hintLoop => 'Desenha um círculo: voas por cima dos tiros';

  @override
  String get hintStream => 'Prime LT: dois ou três feixes';

  @override
  String get arenaKata => 'KATA';

  @override
  String get arenaKataOff => 'NENHUM';

  @override
  String kataNext(String sigil, String secs) {
    return 'próximo $sigil em $secs s';
  }

  @override
  String get arenaGauntlet => 'DESAFIO';

  @override
  String get arenaOn => 'SIM';

  @override
  String get arenaOff => 'NÃO';

  @override
  String gauntletRating(int rating, int best) {
    return 'Nota $rating · melhor $best';
  }

  @override
  String get duelWarning => 'AVISO';

  @override
  String get duelHintPad1 => 'O stick direito aponta e dispara';

  @override
  String get duelHintPad2Rt =>
      'Mantém RT, LB ou RB: o stick direito desenha sigilos';

  @override
  String get duelHintPad2Lt =>
      'Mantém LT, LB ou RB: o stick direito desenha sigilos';

  @override
  String get duelHintClassic =>
      'Stick esquerdo voa · B, RB ou RT disparam para onde aponta o nariz';

  @override
  String get duelHintKeys1 => 'Setas apontam e disparam · WASD voa';

  @override
  String get duelHintKeys2 =>
      'Espaço dispara para onde aponta o nariz · o teclado numérico desenha sigilos';

  @override
  String get arenaDuelBinding => 'POSTURA DE DUELO';

  @override
  String get duelBindingRt => 'RT + STICK';

  @override
  String get duelBindingLt => 'LT + STICK';

  @override
  String get arenaDuelFrame => 'FRENTE DO COMANDO';

  @override
  String get duelFrameNose => 'O NARIZ';

  @override
  String get duelFrameUp => 'CIMA';

  @override
  String get arenaDuelAimFires => 'APONTAR DISPARA';

  @override
  String get duelCutInFirst => 'CLOSE-UP DO CHEFE: 1.ª VEZ';

  @override
  String get duelCutInAlways => 'CLOSE-UP DO CHEFE: SEMPRE';

  @override
  String get duelCutInNever => 'CLOSE-UP DO CHEFE: NUNCA';

  @override
  String get arenaDuelDrill => 'TREINO DE DUELO';

  @override
  String get duelDrillOff => 'NENHUM';

  @override
  String get duelDrillAim => 'APONTAR E DISPARAR';

  @override
  String get duelDrillAimHow => 'Aponta o stick direito ao chefe e acerta-lhe';

  @override
  String get duelDrillHold => 'MANTER O NARIZ';

  @override
  String get duelDrillHoldHow =>
      'Mantém um botão de postura e voa: o nariz não se move';

  @override
  String get duelDrillDraw => 'DESENHAR EM FRENTE';

  @override
  String get duelDrillDrawHow =>
      'Na postura, desenha um sigilo em direção ao chefe';

  @override
  String get duelDrillTurn => 'DAR A VOLTA';

  @override
  String get duelDrillTurnHow =>
      'O chefe está abaixo de ti: vira o nariz e acerta-lhe';

  @override
  String get duelDrillDone => 'FEITO';

  @override
  String get swapHint =>
      'Com dois dedos disparas com o segundo conjunto de armas';

  @override
  String pickupWeapon(String slot, String lv) {
    return '$slot $lv: disparos mais fortes';
  }

  @override
  String pickupRepair(int amount) {
    return '+$amount HP: casco reparado';
  }

  @override
  String pickupShield(int amount) {
    return '+$amount de escudo, recarrega mais depressa';
  }

  @override
  String get pickupGenerator => 'Gerador melhorado: mais energia para as armas';

  @override
  String pickupCredits(String amount) {
    return '+$amount créditos para gastar no ComCenter';
  }

  @override
  String get tutPickupWeapon =>
      'Itens de arma sobem o nível: mais dano, disparo mais rápido';

  @override
  String get tutPickupHealth =>
      'Reparações curam o casco; com saúde total sobem o HP máximo';

  @override
  String get tutPickupShield =>
      'O escudo leva os tiros antes do casco e recarrega sozinho';

  @override
  String get tutPickupGenerator =>
      'O gerador alimenta as armas: mais energia, mais armas a disparar';

  @override
  String get tutPickupCredits =>
      'Créditos compram armas e melhorias no ComCenter entre rondas';

  @override
  String get tutBoss =>
      'BOSS! A vida dele é a barra no topo. Mexe-te e dispara';

  @override
  String get tutLowHp => 'Casco fraco! Repara com itens ou no ComCenter';

  @override
  String get tutGenStarved =>
      'As armas pedem mais energia do que o gerador dá: melhora-o';

  @override
  String get tutCanAfford =>
      'Já tens para uma melhoria: vai ao ComCenter após esta ronda';

  @override
  String get tutFly =>
      'Arrasta para voar. As armas disparam enquanto tocas no ecrã';

  @override
  String get introCollect => 'Apanha os ícones que os inimigos largam';

  @override
  String get introShop => 'Entre rondas, gasta os créditos no ComCenter';

  @override
  String get objBoss => 'Objetivo: sobrevive às vagas e derrota o boss';

  @override
  String get objSurvive => 'Objetivo: sobrevive às vagas';

  @override
  String roundSummary(String credits, int kills) {
    return '+$credits créditos · $kills abates';
  }

  @override
  String roundBestWeapon(String weapon) {
    return 'Melhor arma: $weapon';
  }

  @override
  String get deathBoss =>
      'Os tiros do boss doem: um escudo mais forte dá-te tempo';

  @override
  String get deathShield =>
      'Melhora o escudo no ComCenter: leva os tiros antes do casco';

  @override
  String get deathGuns =>
      'Armas mais fortes limpam as vagas antes de te ferirem';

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
      '[↑↓] Linha   [←→] Escolher   [ENTER] Comprar/Melhorar/Trocar   [DEL] Vender   [ESC] Continuar';

  @override
  String get swapHintMouse =>
      'Mantém o botão direito do rato ou Shift para disparar com as armas secundárias';

  @override
  String get tutFlyMouse =>
      'Move o rato para voar. Mantém o botão esquerdo para disparar';

  @override
  String get grimoireHintKeys =>
      'Escreve as formas no teclado numérico ou em U I O / J K L / M , . Mantém Shift para ARMS, Ctrl para WING, ambos para MEGA BLAST.';

  @override
  String get hintHopKeys =>
      'Prime uma tecla do teclado numérico: saltas nessa direção';

  @override
  String get hintLoopKeys =>
      'Escreve um círculo no teclado numérico: voas por cima dos tiros';

  @override
  String get hintStreamKeys => 'Prime E: dois ou três fluxos. Q recua um';

  @override
  String get webDemoReplay => 'JOGAR NOVAMENTE';

  @override
  String get hintWeapon => 'Arma';

  @override
  String get hintAction => 'Ação';

  @override
  String get hintConfirm => 'Confirmar';

  @override
  String get hintHold => 'manter';

  @override
  String get hintArea => 'Secção';

  @override
  String get hintScroll => 'Deslocar';

  @override
  String missingCredits(String amount) {
    return 'Faltam $amount créditos';
  }

  @override
  String get newBadge => 'NOVO';

  @override
  String get skinOwned => 'Adquirido';

  @override
  String get skinActive => 'Ativo';

  @override
  String get modeEndless => 'INFINITO';

  @override
  String get changeSkin => 'MUDAR SKIN';

  @override
  String get hintApplyResume => 'Usar e continuar';

  @override
  String get hintBack => 'Voltar';

  @override
  String get hintMode => 'Modo';

  @override
  String objSigilRow(String name, int count) {
    return 'Use $name $count vezes seguidas';
  }

  @override
  String get newSigil => 'NOVO SIGILO';

  @override
  String lessonStart(String name) {
    return 'TREINO: $name';
  }

  @override
  String get lessonAgain => 'REPETIR LIÇÃO';

  @override
  String get lessonNext => 'SEGUINTE';

  @override
  String sigilLocked(int mission) {
    return 'ainda por aprender: após a missão $mission';
  }

  @override
  String practiceCount(String name, int count, int needed) {
    return '$name $count/$needed · grátis';
  }

  @override
  String practiceDone(String name) {
    return '$name: feito!';
  }

  @override
  String tutFlyPad(String trigger) {
    return 'O stick esquerdo voa. Mantém $trigger para disparar sem parar';
  }

  @override
  String get guideHopJax => 'Hop! Um toque, mais nada.';

  @override
  String get guideHopMira => 'Não há esquiva mais barata.';

  @override
  String get guideCharge =>
      'Os sigilos gastam carga. A energia que sobra do gerador repõe-na.';

  @override
  String get guideSidestepJax => 'Sidestep, um traço de lado a lado.';

  @override
  String get guideSidestepMira => 'Meio ecrã em meio segundo.';

  @override
  String get guideDrawHop =>
      'É a tua vez. Um toque no stick direito, para onde quiseres.';

  @override
  String get guideDrawHopKeys =>
      'É a tua vez. Prime uma tecla do teclado numérico, à escolha.';

  @override
  String get guideDrawAgain => 'Ainda não. Segue a linha e tenta outra vez.';

  @override
  String get guideRulesRow => 'Agora a sério: três seguidas.';

  @override
  String get guideRulesReset =>
      'Se falhares ou desenhares outro sigilo pelo meio, voltas ao início.';

  @override
  String get guideRulesMission =>
      'A próxima missão também quer três seguidas. Sem elas, não passas.';

  @override
  String get guideRulesFree =>
      'São estas as regras. Até conseguires, não gastas carga.';

  @override
  String get guideRulesAgain =>
      'As mesmas regras: aqui e outra vez na próxima missão.';

  @override
  String get guideGo => 'Força!';

  @override
  String guideHit(int count) {
    return 'E vão $count!';
  }

  @override
  String get guideSlip => 'Falhou. De volta ao zero.';

  @override
  String get guideOther => 'Outro sigilo pelo meio. De volta ao zero.';

  @override
  String get guideDoneJax => 'Três seguidas. Já é teu.';

  @override
  String get guideDoneMira => 'O mesmo na próxima missão. Vemo-nos lá em cima.';

  @override
  String get newCampaign => 'NOVA CAMPANHA';

  @override
  String get newCampaignConfirm =>
      'VAIS PERDER TODO O PROGRESSO. PRIME OUTRA VEZ';

  @override
  String objLayerRow(String name, int count) {
    return 'Use qualquer sigilo $name $count vezes seguidas';
  }

  @override
  String objPing(int count) {
    return 'Chame um companheiro e use PING $count vezes seguidas';
  }

  @override
  String objGear(int count) {
    return 'OVERSTREAM: meta a terceira $count vezes';
  }

  @override
  String objGraze(int count) {
    return 'FOCUS: deixe $count tiros passarem de raspão';
  }

  @override
  String objChain(int count) {
    return 'FLOW: encadeie $count sigilos diferentes';
  }

  @override
  String get objFlowS => 'Chegue a FLOW S';

  @override
  String get objMega => 'Dispare um MEGA BLAST';

  @override
  String objThrough(int count) {
    return 'Passe por cima de $count tiros com um só LOOP';
  }

  @override
  String get newSkill => 'NOVA TÉCNICA';

  @override
  String get campaignTeaches =>
      'A campanha ensina agora os sigilos um a um. O que já jogaste conta como aprendido.';

  @override
  String get guideDrawShape =>
      'É a tua vez. Desenha esta forma com o stick direito.';

  @override
  String get guideDrawShapeKeys =>
      'É a tua vez. Marca os pontos no teclado numérico, de ponta a ponta.';

  @override
  String guideDrawHeld(String button) {
    return 'É a tua vez. Mantém $button e desenha.';
  }

  @override
  String guideArmsJax(String button) {
    return 'Mantém $button e já desenhas em Arms.';
  }

  @override
  String get guideArmsMira =>
      'A mesma forma, a mesma ideia. Só que agora ataca.';

  @override
  String guideWingJax(String button) {
    return 'Mantém $button para a camada Wing.';
  }

  @override
  String get guideWingMira =>
      'Lá fora tens companhia. Wing chama os companheiros.';

  @override
  String guideOverstreamJax(String button) {
    return 'Overstream. Aperta $button enquanto disparas.';
  }

  @override
  String get guideOverstreamJaxKeys => 'Overstream. E sobe a mudança, Q reduz.';

  @override
  String get guideOverstreamMira =>
      'Dois fluxos, depois três. Quem paga é o teu gerador.';

  @override
  String guideFocusJax(String button) {
    return 'Focus. Mantém $button.';
  }

  @override
  String get guideFocusMira =>
      'Abrandas e vês a tua hitbox. Cada tiro de raspão dá carga.';

  @override
  String get guideFlowJax => 'Flow. Nunca o mesmo sigilo duas vezes.';

  @override
  String get guideFlowMira =>
      'Cada sigilo novo sobe a nota: mais pontos, mais carga.';

  @override
  String guideBreakMira(String button) {
    return 'Mudaste de ideias? $button interrompe o sigilo.';
  }

  @override
  String guideMegaJax(String button) {
    return 'Mega Blast. Mantém $button e espera.';
  }

  @override
  String get guideMegaMira =>
      'Escudo e gerador juntam-se num só raio. Larga para disparar.';

  @override
  String get guideThroughJax =>
      'Um truque: Loop por cima de uma parede de tiros.';

  @override
  String get guideThroughMira =>
      'Cada tiro que passa por baixo dá carga. Cinco devolvem meio Loop.';

  @override
  String get guideFirstSJax => 'Último truque: o caminho mais barato até ao S.';

  @override
  String guideFirstSMira(String arms, String wing) {
    return 'Um toque. $arms e toque. $wing e toque. Três voltas disto.';
  }

  @override
  String get guideFinaleJax => 'E é tudo. O teu grimório está completo.';

  @override
  String get guideFinaleMira =>
      'A arena e o desafio estão abertos. Vai lá dar espetáculo.';

  @override
  String get guideDuelJax => 'Um chefe! Desta vez é um duelo.';

  @override
  String get guideDuelMira =>
      'Agora o nariz da nave roda. Apontas com o stick direito.';

  @override
  String get guideDuelMiraKeys =>
      'Agora o nariz da nave roda. Apontas com as setas.';

  @override
  String guideDuelDraw(String button) {
    return 'Para desenhar um sigilo, mantém $button. A frente é para onde apontas.';
  }

  @override
  String get guideDuelDrawKeys =>
      'Os sigilos escrevem-se como antes. A frente é para onde apontas.';

  @override
  String get guideRulesNext => 'A próxima missão quer o mesmo de ti.';

  @override
  String get guideRulesStar =>
      'Na próxima missão vale uma estrela, não é obrigatório.';

  @override
  String guideGoLayer(String button) {
    return 'Força! Três à escolha com $button, seguidos.';
  }

  @override
  String guideGoPing(String button) {
    return 'Chama um companheiro. Depois $button e um toque, três vezes seguidas.';
  }

  @override
  String get guideGoGear =>
      'Até ao fundo, três vezes. Larga entre uma e outra.';

  @override
  String get guideGoGearKeys =>
      'Até à terceira, três vezes. Reduz entre uma e outra.';

  @override
  String get guideGoGraze => 'Mantém, e deixa três tiros passarem de raspão.';

  @override
  String get guideGoChain => 'Três diferentes, uns a seguir aos outros!';

  @override
  String get guideGoMega => 'Um chega. Larga-o!';

  @override
  String get guideGoThrough => 'Aí vem a parede. Loop!';

  @override
  String get guideGoFirstS => 'É a tua vez, até ao S!';

  @override
  String get guideAlone =>
      'Não há ninguém para ouvir. Chama primeiro um companheiro.';

  @override
  String get guideBroken => 'A cadeia quebrou-se. Começa outra vez.';

  @override
  String get guideDoneSystem => 'É isso mesmo. Já é teu.';

  @override
  String get guideStrikeJax => 'Strike, de trás para a frente!';

  @override
  String get guideStrikeMira => 'Investida, três tiros pesados, e de volta.';

  @override
  String get guideRetreatJax => 'Retreat, da frente para trás.';

  @override
  String get guideRetreatMira => 'Recuas, e as armas não se calam.';

  @override
  String get guideDashJax => 'Dash, de canto a canto.';

  @override
  String get guideDashMira =>
      'A direito pelo meio do fogo. A meio caminho, nada te toca.';

  @override
  String get guideRollJax => 'Roll, um quarto de volta.';

  @override
  String get guideRollMira => 'Um tonneau. Os tiros atravessam-te.';

  @override
  String get guideShadowJax => 'Shadow, meio círculo por cima.';

  @override
  String get guideShadowMira =>
      'Prende-te sob o inimigo mais próximo e continua a disparar.';

  @override
  String get guideEchoJax => 'Echo, meio círculo por baixo.';

  @override
  String get guideEchoMira =>
      'Uma sombra repete os teus últimos dois segundos. Fogo a dobrar.';

  @override
  String get guideLoopJax => 'Loop! Um círculo completo.';

  @override
  String get guideLoopMira =>
      'Para cima e por cima deles. Os tiros passam-te por baixo.';

  @override
  String get guideSlalomJax => 'Slalom: desenha um Z.';

  @override
  String get guideSlalomMira =>
      'Uma curva em S pelo campo, com tiros em leque.';

  @override
  String get guideCorkscrewJax => 'E Corkscrew, dois círculos completos!';

  @override
  String get guideCorkscrewMira =>
      'Em espiral para a frente, fogo para todo o lado, e nada te toca.';

  @override
  String get guideSnapshotMira =>
      'Um tiro pesado, exatamente para onde dás o toque.';

  @override
  String get guideBroadsideMira =>
      'Os dois flancos abrem fogo. Ideal contra enxames laterais.';

  @override
  String get guideVolleyJax => 'Volley, de trás para a frente.';

  @override
  String get guideVolleyMira =>
      'Cinco raios carregados em frente. Isto derrete chefes.';

  @override
  String get guideCaltropMira => 'Uma mina que engole tiros e depois rebenta.';

  @override
  String get guideFrenzyJax => 'Frenzy, um quarto de volta.';

  @override
  String get guideFrenzyMira =>
      'Três segundos de armas mais rápidas. Guarda-o para uma nova vaga.';

  @override
  String get guideStasisJax => 'Stasis! Meio círculo por cima.';

  @override
  String get guideStasisMira =>
      'Tudo abranda para metade. Respira, aponta, esquiva-te.';

  @override
  String get guideHaloJax => 'Halo, meio círculo por baixo.';

  @override
  String get guideHaloMira =>
      'Nada passa, e o escudo recarrega quatro vezes mais rápido.';

  @override
  String get guideRadialJax => 'Radial: um círculo completo.';

  @override
  String get guideRadialMira =>
      'Dezasseis tiros em anel. Um cerco? Não por muito tempo.';

  @override
  String get guideStormJax =>
      'E agora o grande. Storm, dois círculos completos!';

  @override
  String get guideStormMira =>
      'Todas as armas a fundo, de graça. Olha para isto!';

  @override
  String get guideWingmanJax => 'Wingman! Um traço de lado a lado.';

  @override
  String get guideWingmanMira =>
      'Junta-se um ala do lado para onde desenhaste.';

  @override
  String get guideHunterMira => 'Voa à frente e vai abatendo alvos por ti.';

  @override
  String get guideWardenMira =>
      'O teu guarda-costas. Engole os tiros que eram para ti.';

  @override
  String get guidePingJax => 'Ping, só um toque.';

  @override
  String get guidePingMira =>
      'Todos os companheiros concentram fogo para onde apontas.';

  @override
  String get guideFormationMira =>
      'Aberta para cobrir o campo, em cunha para furar.';

  @override
  String get guideWhirlJax => 'Whirl, um círculo completo.';

  @override
  String get guideWhirlMira =>
      'Os companheiros giram à tua volta e engolem os tiros.';

  @override
  String get guideSacrificeJax => 'E Sacrifice, meio círculo por baixo.';

  @override
  String get guideSacrificeMira =>
      'Mergulham e explodem, e tu recuperas carga.';

  @override
  String get bossFight => 'LUTA CONTRA CHEFES';

  @override
  String get bossFightWon => 'TODOS OS CHEFES DERROTADOS';

  @override
  String get bossFightBuild => 'No jogo completo constróis tu naves como esta.';

  @override
  String get demoEndTitle => 'FIM DA DEMO';

  @override
  String get demoFullGame =>
      'O jogo completo tem todas as 20 missões, todos os aspetos, a arena e o modo cooperativo. O teu progresso mantém-se.';

  @override
  String get demoGetFull => 'OBTER O JOGO COMPLETO';

  @override
  String get demoLocked => 'JOGO COMPLETO';
}

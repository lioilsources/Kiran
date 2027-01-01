import 'dart:async';
import 'dart:io';
import 'dart:ui' show AppExitResponse;

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:window_manager/window_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio_media_kit/just_audio_media_kit.dart';

import 'l10n/l10n.dart';
import 'l10n/language_choice.dart';

import 'game/platform_config.dart' as platform;
import 'game/challenge.dart';
import 'game/demo.dart';
import 'ui/demo_end.dart';
import 'game/tyrian_game.dart';
import 'systems/training/boss_rush.dart';
import 'ui/arena_panel.dart';
import 'game/capture_director.dart';
import 'systems/sigils/sigil_catalog.dart';
import 'ui/grimoire.dart';
import 'input/pad_scheme.dart';
import 'input/gamepad_input.dart';
import 'input/last_input.dart';
import 'input/mouse_input.dart';
import 'systems/campaign.dart';
import 'systems/campaign_curriculum.dart';
import 'systems/duel_director.dart';
import 'systems/sector.dart';
import 'ui/campaign_map.dart';
import 'ui/campaign_result.dart';
import 'ui/com_center.dart';
import 'ui/format.dart';
import 'ui/join_dialog.dart';
import 'ui/osd_panel.dart';
import 'ui/lesson_overlay.dart';
import 'ui/main_menu.dart';
import 'ui/rush_picker.dart';
import 'ui/skin_selector.dart';
import 'services/achievement_service.dart';
import 'services/asset_library.dart';
import 'services/audio_log.dart';
import 'services/comcenter_gate.dart';
import 'services/leaderboard_service.dart';
import 'services/skin_store_service.dart';
import 'services/sound_service.dart';
import 'services/music_service.dart';
import 'services/telemetry_service.dart';
import 'game/telemetry_probe.dart';
import 'package:multipeer_coop/multipeer_coop.dart';

import 'net/channel.dart';
import 'input/pad_orientation.dart';
import 'net/coop_host.dart';
import 'net/coop_client.dart';
import 'net/discovery.dart';
import 'net/protocol.dart';

/// libmpv files to try on Linux, best first; empty elsewhere (media_kit's own
/// lookup is right on Windows: media_kit_libs_windows_audio drops its DLLs
/// beside the .exe, where the loader finds them without help).
///
/// Nothing on Linux bundles libmpv for us: `media_kit_libs_linux` only wires up
/// mimalloc, so a plain `flutter build linux` produces a bundle that needs a
/// distro-provided libmpv. The Steam depot and the AppImage therefore carry
/// their own copy in `lib/` (see tool/bundle_linux_libmpv.sh), but it is the
/// fallback, not the first choice: it comes with the build host's FFmpeg,
/// ncurses & co., and once the process already holds the host's copy of one of
/// those sonames the loader reuses it and the bundled libmpv fails on symbol
/// versions (seen on openSUSE: Ubuntu's libcaca vs the host's libtinfo). A
/// distro libmpv was built against the libraries the process already has.
///
/// Every candidate is an absolute path. A bare 'libmpv.so.2' would not mean the
/// system copy: dlopen searches the RUNPATH of the object that calls it, and the
/// Dart VM lives in libflutter_linux_gtk.so, whose RUNPATH is the bundle's lib/.
List<String> _libmpvCandidates() {
  if (!Platform.isLinux) return const [];
  const names = ['libmpv.so.2', 'libmpv.so.1'];
  const systemDirs = [
    '/usr/lib/x86_64-linux-gnu', '/usr/lib/aarch64-linux-gnu', // Debian family
    '/usr/lib64', '/lib64', '/usr/lib', '/usr/local/lib', // the rest
  ];
  final bundled = '${File(Platform.resolvedExecutable).parent.path}/lib';
  final seen = <String>{};
  return [
    for (final dir in [...systemDirs, bundled])
      for (final name in names)
        if (File('$dir/$name').existsSync() &&
            seen.add(File('$dir/$name').resolveSymbolicLinksSync()))
          '$dir/$name',
  ];
}

/// True on iOS releases older than 18.4 — the first version whose CoreAudio
/// opens Ogg containers. Parses "Version 17.5 (Build 21F90)"; on any parse
/// surprise we claim the decoder exists and stay on the native backend.
bool _iosLacksOggDecoder() {
  final m = RegExp(r'(\d+)\.(\d+)').firstMatch(Platform.operatingSystemVersion);
  if (m == null) return false;
  final major = int.parse(m.group(1)!);
  final minor = int.parse(m.group(2)!);
  return major < 18 || (major == 18 && minor < 4);
}

void main() async {
  final launchedAt = DateTime.now();
  WidgetsFlutterBinding.ensureInitialized();
  // Anonymous statistics (Prompts/33). Not awaited: the game never waits on
  // it, and a build without TELEMETRY_KEY does nothing at all.
  unawaited(TelemetryService.instance.init(launchedAt: launchedAt));

  if (platform.isDesktop) {
    // Route just_audio through media_kit (libmpv) on Linux and Windows.
    // Linux has no other backend at all — without this the game is silent on
    // Steam Deck. Windows nominally has just_audio_windows, but that decodes
    // through Media Foundation, which only handles our .ogg assets when the
    // removable "Web Media Extensions" store pack happens to be installed.
    // One backend removes the codec lottery. macOS/Android keep their
    // native just_audio implementations.
    //
    // Guarded for the same reason as the iOS branch below, and with more cause:
    // media_kit throws from ensureInitialized when it cannot dlopen libmpv, and
    // on Linux that is a live possibility (no distro guarantee, and the Steam
    // Deck runtime is not ours to control). Unguarded, that exception lands
    // before runApp and the game never draws a frame — a store build that dies
    // on launch is far worse than one that runs silent.
    String? libmpv;
    try {
      // media_kit marks itself initialised only on success, so a failed
      // candidate leaves it free to try the next one.
      final candidates = _libmpvCandidates();
      for (final (i, path) in candidates.indexed) {
        try {
          JustAudioMediaKit.ensureInitialized(
              linux: true, windows: true, libmpv: path);
          libmpv = path;
          break;
        } catch (e) {
          if (i == candidates.length - 1) rethrow;
          audioLog('libmpv $path failed (${e.runtimeType}: $e), trying next');
        }
      }
      // No candidate (Windows, or Linux without libmpv anywhere we look):
      // media_kit's own lookup, which throws on Linux if it finds nothing.
      if (candidates.isEmpty) {
        JustAudioMediaKit.ensureInitialized(linux: true, windows: true);
      }
      MusicService.manualLoop = true; // libmpv has no working loop — see field
      SoundService.leanPools = true; // one audio device per player on this one
      audioLog('${Platform.operatingSystem} '
          '${Platform.operatingSystemVersion} — backend: media_kit (libmpv'
          '${libmpv == null ? ', default lookup' : ': $libmpv'})');
    } catch (e) {
      // Linux has no second backend to fall back to, so this is silence, not
      // recovery. Windows keeps just_audio_windows in pubspec as a manual
      // rollback, but media_kit already registered itself as the just_audio
      // platform by the time this throws, so we do not switch here.
      // Which is also why no player may be created from here on: each one
      // would throw. The services read this flag and stay silent.
      audioBackendAvailable = false;
      audioLog('${Platform.operatingSystem} '
          '${Platform.operatingSystemVersion} — media_kit init FAILED '
          '(${e.runtimeType}: $e), continuing without audio');
    }
    await windowManager.ensureInitialized();
    await windowManager.setTitle('Kirian');
    // Fullscreen by default, but honour a windowed preference saved by the
    // F11/Alt+Enter toggle — before this there was no way out of fullscreen.
    final prefs = await SharedPreferences.getInstance();
    // WINDOWED: capture runs (Prompts/29) must not take over the screen.
    const windowed = bool.fromEnvironment('WINDOWED');
    // A filmed lesson needs a known frame. The arena is a duel, filmed
    // upright and square (Prompts/30 §10): the top 1080×1080 of a vertical
    // video. Small enough for a laptop's screen not to clip it.
    if (CaptureDirector.requested) {
      await windowManager.setSize(const Size(900, 900));
    }
    // TapFun streams the window: always fullscreen, whatever a pref says.
    if (!windowed && (platform.tapfunBuild || (prefs.getBool('fullscreen') ?? true))) {
      await windowManager.setFullScreen(true);
    }
  } else {
    if (platform.isIOS && _iosLacksOggDecoder()) {
      // Apple's CoreAudio only learned to open Ogg containers in iOS 18.4;
      // every asset here is Ogg Opus, so on older iOS all of them fail to
      // load and SoundService trips its failure breaker into total silence
      // (first seen on an iPad stuck on 17.x). Route those devices through
      // the same libmpv backend the desktop builds use; 18.4+ stays native.
      try {
        JustAudioMediaKit.ensureInitialized(iOS: true);
        MusicService.manualLoop = true; // libmpv has no working loop
        SoundService.leanPools = true; // one audio device per player here
        audioLog('iOS ${Platform.operatingSystemVersion} — no CoreAudio Ogg '
            'demuxer, backend: media_kit (libmpv)');
      } catch (e) {
        // If libmpv cannot come up, the game still has to start: the native
        // backend leaves the device silent, which is exactly where it was
        // before this fix — a crash on the splash screen would be worse.
        audioLog('iOS ${Platform.operatingSystemVersion} — media_kit init '
            'FAILED (${e.runtimeType}: $e), falling back to native');
      }
    } else {
      audioLog('${platform.osName} ${platform.osVersion} — backend: native');
    }
    // Portrait until a controller is connected.
    await PadOrientation.init();
  }
  // One audio session for the whole game, configured and activated once.
  // Every AudioPlayer is built with handleAudioSessionActivation:false, so
  // this is the only place that touches it — thirty-six players each calling
  // setActive() on their own play() thrashed the session hard enough that iOS
  // interrupted playback and left the music paused (iPad, iOS 17).
  try {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());
    await session.setActive(true);
    audioLog('audio session configured (music) and active');
  } catch (e) {
    // A session we cannot configure is not a reason to refuse to start; the
    // platform default is what the game used to run on anyway.
    audioLog('audio session setup FAILED (${e.runtimeType}: $e)');
  }

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  await LanguageChoice.load();
  // TapFun: the bundled fonts (assets/google_fonts/) or nothing. A download
  // would reach the network and leave a cache file beside the save.
  if (platform.tapfunBuild) GoogleFonts.config.allowRuntimeFetching = false;
  runApp(const TyrianApp());
}

class TyrianApp extends StatelessWidget {
  const TyrianApp({super.key});

  @override
  Widget build(BuildContext context) {
    // The in-game language choice (main menu) overrides the system locale.
    return ValueListenableBuilder<Locale?>(
      valueListenable: LanguageChoice.current,
      builder: (context, locale, _) => MaterialApp(
        title: 'Kirian',
        debugShowCheckedModeBanner: false,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        // Keep the context-free accessor (Flame world, data classes) on the
        // locale the app resolved to.
        builder: (context, child) {
          L10n.current = AppLocalizations.of(context);
          return child!;
        },
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
        ),
        home: const GameScreen(),
      ),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _ScreenState { mainMenu, game }

class _GameScreenState extends State<GameScreen> with WidgetsBindingObserver {
  late TyrianGame _game;
  _ScreenState _screen = _ScreenState.mainMenu;

  /// True once a run exists that must not be wiped by pressing PLAY — either
  /// resumed from disk at startup or started in this session. The roguelike
  /// loop keeps weapons, credits and cumulative score across deaths, so the
  /// only thing that may reset them is an explicit fresh start.
  bool _runInProgress = false;
  bool _showComCenter = false;
  bool _showCampaignMap = false;
  bool _showCampaignResult = false;

  // Pause skin selector
  bool _showPauseSkinSelector = false;

  // Auto-host state (active from ComCenter through gameplay)
  CoopHost? _autoHost;

  /// The end of the demo (lib/game/demo.dart) is on screen.
  bool _showDemoEnd = false;

  /// How the boss fight went, for the demo's end screen; null at any other
  /// end.
  (String, String)? _rushResult;
  CoopDiscovery? _autoDiscovery;
  // Nearby (Multipeer) players who accepted the host's advertisement
  StreamSubscription<MultipeerEvent>? _nearbySub;

  // Client waiting overlay (P2 waiting for host to start)
  bool _clientWaiting = false;

  /// The arena's dials, opened from the main menu.
  bool _showArenaSetup = false;

  /// The boss fight's ships, opened from the main menu (the Steam demo).
  bool _showRushPicker = false;
  RushShip _rushShip = RushShip.dynamo;
  Map<RushShip, double> _rushBest = const {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (platform.isDesktop) {
      HardwareKeyboard.instance.addHandler(_handleGlobalKey);
    }
    _game = TyrianGame();
    TelemetryProbe.bind(_game);
    TelemetryService.instance.track('app_open', {'start': 'cold'});
    _setupGameCallbacks();
    // Achievements piggyback on the leaderboard's sign-in, so init them after
    // it settles — the first flush then pushes any progress accumulated
    // while signed out.
    LeaderboardService.instance
        .init()
        .then((_) => AchievementService.instance.init());
    SoundService.instance.init();
    SoundService.instance.loadSkin('default');
    MusicService.instance.init();
    MusicService.instance.loadSkin('default');
    SkinStoreService.instance.init();
  }

  void _setupGameCallbacks() {
    _game.onLoaded = () async {
      // Resume saved progress if present; otherwise start a fresh run, which
      // assigns a generated Ubuntu-style codename (player can rename later).
      final resumed = await _game.loadProgress();
      if (!resumed) {
        _game.vessel.newGame();
      }
      _runInProgress = resumed;
      await ComCenterGate.load(hasSave: resumed);
      if (mounted) setState(() {});
      TelemetryService.instance.menuReady();
      // ARENA_AUTOSTART: straight into the arena (demo and video capture).
      if (const bool.fromEnvironment('ARENA_AUTOSTART') && _game.sigilsAvailable) {
        await _enterArena();
      }
      // DUEL_PREVIEW: an endless run straight to the first boss's doors.
      if (const bool.fromEnvironment('DUEL_PREVIEW')) {
        if (!_runInProgress) _game.resetForNewGame();
        _runInProgress = true;
        _game.currentSectorIndex = Sector.firstIndexForLevel(10);
        await AssetLibrary.instance
            .loadZoneBackgrounds(_game.zoneForIndex(_game.currentSectorIndex));
        if (!mounted) return;
        setState(() {
          _screen = _ScreenState.game;
          _showComCenter = false;
        });
        _game.startGame();
        _game.previewBoss();
      }
      // LESSON_CAPTURE=<sigil>: film it for the tutorial videos and quit.
      final kind = SigilCatalog.byId(CaptureDirector.sigilId)?.kind;
      if (kind != null) {
        _game.arena
          ..bossParts = 1
          ..infiniteCharge = true;
        if (_game.mode != GameMode.training) await _enterArena();
        _game.capture = CaptureDirector.standard(_game, kind)..start();
      }
    };

    _game.onShowComCenter = () {
      setState(() => _showComCenter = true);
    };

    _game.onPauseToggle = () {
      if (mounted) setState(() {});
    };

    _game.onGrimoireRequested = () {
      if (mounted) setState(() {});
    };

    _game.onSkinRequested = () {
      if (mounted) {
        _game.skinSelectorOpen = true;
        setState(() => _showPauseSkinSelector = true);
      }
    };

    _game.onGameOver = () async {
      // Rebuild so _GameOverOverlay actually appears. Nothing else will do it:
      // the only thing driving setState during a run is onOsdUpdate, and that
      // fires from inside update() *after* the `state != playing` early-return
      // — which triggerGameOver has just armed. Without this the run freezes
      // mid-frame with no overlay, which is exactly what it looks like: a hang.
      // Must come before the await; the submit below can take seconds.
      if (mounted) setState(() {});

      // Submit to both native leaderboards (Game Center / Play Games). No-op
      // on Windows/Linux or when not signed in — there is no local table
      // anymore. The overlay stays up; the player opens the board from its
      // button if one is available.
      AchievementService.instance.onGameOver();
      // The boards rank endless runs; a campaign score is a different game.
      if (_game.mode == GameMode.endless) {
        await LeaderboardService.instance.submitScore(_game.vessel.score);
        await LeaderboardService.instance
            .submitDepth(AchievementService.instance.maxSectorLevel);
      }

      if (_game.coopRole == CoopRole.host && _game.coopHost != null) {
        _game.coopHost!.sendEvent(EventType.gameOver);
      }
    };

    _game.onSectorComplete = () {
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        if (_game.mode == GameMode.campaign) {
          final result = _game.lastNodeResult;
          if (result != null) _game.finishCampaignNode(result);
          _game.saveProgress();
          setState(() => _showCampaignResult = true);
          return;
        }
        if (demo case final d?
            when _game.currentSectorIndex + 1 >= d.sectors) {
          // Saved past the demo's last sector, where the full game goes on.
          _game.currentSectorIndex++;
          _game.saveProgress();
          _game.abandonMission();
          setState(() => _showDemoEnd = true);
          return;
        }
        if (_game.coopRole != CoopRole.client) {
          _game.advanceToNextSector();
          _game.openComCenter();
          _game.saveProgress(); // persist advanced sector + current loadout
          // Post progress now too: the run has no end, and both boards keep
          // the player's best, so a session killed mid-run still counts.
          LeaderboardService.instance.submitScore(_game.vessel.score);
          LeaderboardService.instance
              .submitDepth(AchievementService.instance.maxSectorLevel);
        } else {
          // P2: show waiting overlay while host shops
          setState(() => _clientWaiting = true);
        }
      });
    };

    _game.onRushDone = _rushDone;

    _game.onOsdUpdate = () {
      if (mounted) setState(() {});
    };

    // Co-op client: when host signals game start
    _game.onRemoteStart = () {
      if (mounted) {
        setState(() {
          _showComCenter = false;
          _clientWaiting = false;
        });
      }
    };

    // Co-op: remote peer disconnected
    _game.onDisconnected = () {
      if (mounted) {
        // Client in waiting state → return to menu
        if (_clientWaiting || _game.state == GameState.comCenter) {
          _returnToMainMenu();
        }
        // If playing, just show message (already done in setupCoopClient)
      }
    };
  }

  /// F11 toggles fullscreen anywhere — menu, shop, mid-game. Alt+Enter too,
  /// except in flight, where Alt is FOCUS (Prompts/36 §3.5).
  /// Registered on HardwareKeyboard so it works regardless of widget focus.
  bool _handleGlobalKey(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    LastInput.use(InputDevice.keyboardMouse);
    final isToggle = event.logicalKey == LogicalKeyboardKey.f11 ||
        (HardwareKeyboard.instance.isAltPressed &&
            event.logicalKey == LogicalKeyboardKey.enter &&
            _game.state != GameState.playing);
    if (!isToggle || platform.tapfunBuild) return false;
    () async {
      final fs = await windowManager.isFullScreen();
      await windowManager.setFullScreen(!fs);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('fullscreen', !fs);
    }();
    return true;
  }

  /// What the player was looking at, for the statistics' session_pause.
  String _telemetryScreen() {
    if (_screen == _ScreenState.mainMenu) return 'menu';
    if (_showComCenter) return 'comcenter';
    if (_showCampaignResult) return 'result';
    if (_showCampaignMap) return 'map';
    return switch (_game.state) {
      GameState.playing => 'game',
      GameState.paused => 'pause',
      GameState.gameOver => 'game_over',
      _ => 'comcenter',
    };
  }

  /// Screen as it was before `inactive` paused the game under it.
  String? _telemetryScreenBefore;

  @override
  Future<AppExitResponse> didRequestAppExit() async {
    await TelemetryProbe.quit(_telemetryScreen());
    return AppExitResponse.exit;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive:
        _telemetryScreenBefore ??= _telemetryScreen();
      case AppLifecycleState.hidden || AppLifecycleState.paused:
        TelemetryProbe.paused(_telemetryScreenBefore ?? _telemetryScreen());
      case AppLifecycleState.resumed:
        _telemetryScreenBefore = null;
        TelemetryService.instance.appResumed();
      case AppLifecycleState.detached:
        break;
    }
    // A film runs off the wall clock and nobody is playing it: another
    // window taking focus must not pause it halfway through a take.
    if (_game.capture != null || const bool.fromEnvironment('FRAME_STEP')) return;
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      // Keys and buttons held as the window lost focus never report their
      // release: drop them, or the ship flies on after Alt+Tab.
      _game.keyboardInput.clear();
      _game.mouseInput.releaseAll();
      AchievementService.instance.flush();
      if (_game.state == GameState.playing) {
        _game.togglePause(); // co-op events handled inside togglePause()
        if (mounted) setState(() {});
      }
    }
  }

  @override
  void dispose() {
    if (platform.isDesktop) {
      HardwareKeyboard.instance.removeHandler(_handleGlobalKey);
    }
    WidgetsBinding.instance.removeObserver(this);
    _disposeAutoHost();
    _game.disposeCoop();
    super.dispose();
  }

  /// Get the device's WiFi IP for display
  Future<String> _getLocalIp() async {
    try {
      final interfaces = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLinkLocal: false,
      );
      for (final iface in interfaces) {
        // Prefer WiFi interface (en0 on iOS, wlan0 on Android)
        if (iface.name.startsWith('en') || iface.name.startsWith('wlan')) {
          for (final addr in iface.addresses) {
            if (!addr.isLoopback) return addr.address;
          }
        }
      }
      // Fallback: any non-loopback address
      for (final iface in interfaces) {
        for (final addr in iface.addresses) {
          if (!addr.isLoopback) return addr.address;
        }
      }
    } catch (_) {}
    return '?';
  }

  /// JOIN: one list of the hosts found on this Wi-Fi (Bonjour) and nearby
  /// (Multipeer, Apple devices with no network in common); tap to connect.
  /// Typing an IP is still there underneath for networks where mDNS does
  /// not get through.
  void _showJoinDialog() {
    final discovery = CoopDiscovery();
    Future<void>? joining;
    showDialog<void>(
      context: context,
      builder: (ctx) => JoinDialog(
        discovery: discovery,
        pilotName: _game.vessel.pilotName,
        onJoin: (host) {
          Navigator.pop(ctx);
          joining = _joinHost(host, discovery);
        },
      ),
    ).whenComplete(() async {
      // A nearby join must keep browsing until the session is up — Multipeer
      // drops an invitation whose browser is gone — so dispose after it.
      await joining;
      await discovery.dispose();
    });
  }

  void _showNearbyJoinFailed(String hostName) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text(ctx.l10n.nearbyJoinFailedTitle(hostName),
            style: const TextStyle(color: Colors.cyanAccent)),
        content: Text(
          ctx.l10n.nearbyJoinFailedBody,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(ctx.l10n.ok, style: const TextStyle(color: Colors.cyanAccent)),
          ),
        ],
      ),
    );
  }

  Future<void> _joinHost(CoopHostInfo host, CoopDiscovery discovery) async {
    if (!host.isNearby) return _joinAsClient(host.address, host.port);
    // We are the one inviting: the host-side seat listener must not grab
    // this peer as if it were our client.
    _nearbySub?.cancel();
    _nearbySub = null;
    print('Joining nearby ${host.name}');
    final channel = await discovery.connectNearby(host.peerId!);
    if (channel == null) {
      // Not the TCP path's silent auto-host fallback: a nearby host that was
      // visible but would not connect almost always means peer-to-peer Wi-Fi
      // is off — iOS disables it while a Personal Hotspot is on — and the
      // player needs to hear that, not find themselves hosting.
      if (mounted) _showNearbyJoinFailed(host.name);
      return;
    }
    _game.resetForNewGame();
    final client = CoopClient()..attach(channel, _game.vessel.pilotName);
    await _game.setupCoopClient(client);
    if (mounted) {
      setState(() {
        _screen = _ScreenState.game;
        _clientWaiting = true;
      });
    }
  }

  /// PLAY: single-player, no sockets. Hosting used to start unconditionally
  /// here, which meant every solo launch bound a TCP listener and broadcast on
  /// the LAN — and on Windows popped a firewall prompt hidden behind the
  /// fullscreen window (Steam plan, Fix 7). Hosting is opt-in via the HOST
  /// button in ComCenter, which calls [_startHosting].
  Future<void> _startAsAutoHost() async {
    // Coming back from the campaign the vessel holds campaign state, so the
    // endless run is reloaded from its own save first.
    if (_game.mode == GameMode.campaign) {
      _runInProgress = await _game.enterEndless();
    }
    // Only a pilot with nothing to lose gets a clean slate. Resetting a run
    // that already exists would wipe the weapons, credits and cumulative
    // score the roguelike loop is built on — and cumulative score is what
    // unlocks the higher weapon tiers.
    if (!_runInProgress) _game.resetForNewGame();
    _runInProgress = true;

    // The run has already flown out of the demo.
    if (demo case final d? when _game.currentSectorIndex >= d.sectors) {
      if (mounted) {
        setState(() {
          _screen = _ScreenState.game;
          _showDemoEnd = true;
        });
      }
      return;
    }

    // Plan 32 Q1: until the ComCenter has been seen once there is nothing to
    // buy in it, so the tap on a skin is the START press.
    if (ComCenterGate.skipComCenter) {
      if (mounted) setState(() => _screen = _ScreenState.game);
      await _onComCenterStart();
      return;
    }

    TelemetryService.instance.comCenterReason = 'first';
    if (mounted) {
      setState(() {
        _screen = _ScreenState.game;
        _showComCenter = true;
      });
    }
  }

  /// Start hosting a co-op game on demand (ComCenter HOST button).
  Future<void> _startHosting() async {
    if (_autoHost != null || _game.coopHost != null) return; // already hosting

    _autoHost = CoopHost();
    final port = await _autoHost!.start(_game.vessel.pilotName);

    _game.setupAutoHost(_autoHost!);
    _game.hostIp = await _getLocalIp();
    print('Host: local IP = ${_game.hostIp}, TCP port = $port');

    // Advertise over Bonjour while the seat is free. The host takes one
    // client, so the service is withdrawn the moment one connects and comes
    // back if it drops — a joiner never picks a full game from the list.
    final discovery = _autoDiscovery = CoopDiscovery();
    final pilotName = _game.vessel.pilotName;
    Future<void> advertise() async {
      try {
        await discovery.advertise(port, pilotName);
      } catch (e) {
        // Bonjour refused — local-network permission denied, no Avahi on
        // Linux. Hosting still works; the IP in ComCenter is the fallback.
        print('Host: Bonjour advertise failed: $e');
      }
    }

    _game.onClientJoined = () {
      discovery.stopAdvertising();
      if (mounted) setState(() {});
    };
    _game.onClientLeft = () {
      if (_autoDiscovery == discovery) advertise();
      if (mounted) setState(() {});
    };

    // A nearby player who took the advertisement shows up as a connected
    // Multipeer peer; seat them exactly like a TCP client.
    if (MultipeerCoop.isSupported) {
      final host = _autoHost!;
      _nearbySub?.cancel();
      _nearbySub = MultipeerCoop.instance.events.listen((e) {
        if (e is MultipeerPeerStateChanged &&
            e.state == MultipeerPeerState.connected) {
          host.attach(MultipeerChannel(MultipeerCoop.instance, e.id, e.name));
        }
      });
    }
    await advertise();

    if (mounted) setState(() {});
  }

  /// Connects over the LAN to a host from the JOIN list or a typed address.
  /// A failed CONNECT used to fall back to hosting silently: from the
  /// ComCenter, where the device was already hosting, that looked like
  /// nothing happened, and it reset the run on the way. Now the attempt shows
  /// its progress, a failure says why and leaves everything as it was, and
  /// the run is only reset and our own hosting stopped once the host answers.
  Future<void> _joinAsClient(String ip, int port) async {
    print('Joining $ip:$port');
    final client = CoopClient();
    final target = port == CoopHost.defaultPort ? ip : '$ip:$port';
    final navigator = Navigator.of(context, rootNavigator: true);
    unawaited(showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _ConnectingDialog(target: target),
    ));
    final ok = await client.connect(ip, port, _game.vessel.pilotName);
    navigator.pop();
    if (!ok) {
      if (mounted) _showLanJoinFailed(target, client.lastError);
      return;
    }

    // A pilot who was hosting stops advertising before becoming a client.
    _disposeAutoHost();
    await _game.disposeCoop();
    _game.resetForNewGame();
    await _game.setupCoopClient(client);

    if (mounted) {
      setState(() {
        _screen = _ScreenState.game;
        _clientWaiting = true;
      });
    }
  }

  void _showLanJoinFailed(String target, String? reason) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text(ctx.l10n.nearbyJoinFailedTitle(target),
            style: const TextStyle(color: Colors.cyanAccent)),
        content: Text(
          ctx.l10n.lanJoinFailedBody(reason ?? ctx.l10n.lanJoinNoAnswer),
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(ctx.l10n.ok, style: const TextStyle(color: Colors.cyanAccent)),
          ),
        ],
      ),
    );
  }

  void _disposeAutoHost() {
    _nearbySub?.cancel();
    _nearbySub = null;
    _autoDiscovery?.dispose();
    _autoDiscovery = null;
    // Leaving co-op altogether: drop the Multipeer session on either side.
    if (MultipeerCoop.isSupported) {
      MultipeerCoop.instance.disconnect().catchError((Object _) {});
    }
    // Don't dispose _autoHost here — it's owned by _game.coopHost after setupAutoHost
    _autoHost = null;
  }

  /// Solo death is not the end of the game. The pilot keeps weapons, credits
  /// and cumulative score and is rewound to sector 1, landing in the shop so
  /// the losses can be spent before the next attempt.
  void _respawnAtFirstSector() {
    _game.restartRun();
    _game.state = GameState.comCenter;
    _game.saveProgress();
    TelemetryService.instance.comCenterReason = 'death';
    if (mounted) {
      setState(() {
        _showComCenter = true;
      });
    }
  }

  /// ARENA from the main menu: the dials first.
  void _openArena() => setState(() => _showArenaSetup = true);

  /// FIGHT on the dials: the endless ship goes in, borrowed.
  Future<void> _enterArena() async {
    // The arena borrows the endless ship; coming from the campaign, load it.
    if (_game.mode == GameMode.campaign) {
      _runInProgress = await _game.enterEndless();
    }
    if (!_runInProgress) _game.resetForNewGame();
    _runInProgress = true;
    _game.refreshSprites();
    await AssetLibrary.instance.loadZoneBackgrounds(_game.zoneForIndex(0));
    if (!mounted) return;
    _game.suppressStartEdge();
    _game.enterArena();
    setState(() {
      _showArenaSetup = false;
      _screen = _ScreenState.game;
      _showComCenter = false;
    });
  }

  /// Each ship on each difficulty is its own race.
  String _rushKey(RushShip s) =>
      'boss_fight_best_${Challenge.selected.id}_${s.name}';

  /// BOSS FIGHT from the demo's main menu, or once more from its end: which
  /// ship, first.
  Future<void> _openRush() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _rushBest = {
        for (final s in RushShip.values) s: ?prefs.getDouble(_rushKey(s)),
      };
      _rushResult = null;
      _showDemoEnd = false;
      _showRushPicker = true;
      _screen = _ScreenState.mainMenu;
    });
  }

  /// A ship picked: into the fight.
  Future<void> _enterRush(RushShip ship) async {
    _rushShip = ship;
    if (_game.mode == GameMode.campaign) {
      _runInProgress = await _game.enterEndless();
    }
    if (!_runInProgress) _game.resetForNewGame();
    _runInProgress = true;
    _game.refreshSprites();
    if (!mounted) return;
    _game.suppressStartEdge();
    _game.enterRush(demo!.bosses, ship);
    setState(() {
      _showRushPicker = false;
      _showDemoEnd = false;
      _rushResult = null;
      _screen = _ScreenState.game;
      _showComCenter = false;
    });
  }

  /// All down: the time, the best one, and the way to the full game.
  Future<void> _rushDone() async {
    final run = _game.rush!;
    _game.leaveArena();
    final prefs = await SharedPreferences.getInstance();
    final key = _rushKey(run.ship);
    final old = prefs.getDouble(key);
    final best = old == null || run.time < old ? run.time : old;
    await prefs.setDouble(key, best);
    if (!mounted) return;
    final l = context.l10n;
    setState(() {
      _rushResult = (
        l.bossFightWon,
        '${run.ship.hull.name}  ·  ${BossRush.clock(run.time)}  ·  '
            '${l.arenaColTime} ${BossRush.clock(best)}  ·  '
            'K.O. ${run.knockouts}\n'
            '${l.bossFightBuild}',
      );
      _showDemoEnd = true;
    });
  }

  /// LEAVE ARENA: the endless ship as it went in, back at the main menu.
  void _leaveArena() {
    _game.leaveArena();
    setState(() {
      _screen = _ScreenState.mainMenu;
      _showComCenter = false;
    });
  }

  /// CAMPAIGN from the main menu: the campaign's own vessel and save, then
  /// the node map.
  Future<void> _startCampaign() async {
    await _game.enterCampaign();
    if (!mounted) return;
    setState(() {
      _screen = _ScreenState.game;
      _showComCenter = false;
      _showCampaignMap = true;
    });
  }

  /// The way back into the demo from its end.
  (String, VoidCallback)? get _demoAgain {
    if (_rushResult != null) return (context.l10n.webDemoReplay, _openRush);
    if (_game.mode == GameMode.campaign) {
      return (context.l10n.campaign, () {
        setState(() {
          _showDemoEnd = false;
          _showCampaignMap = true;
        });
      });
    }
    // A run from deep in the full game is not the demo's to rewind.
    if (_game.currentSectorIndex > demo!.sectors) return null;
    return (context.l10n.webDemoReplay, () {
      // Back to the first sector with the loadout earned so far, through the
      // ComCenter like any sector change.
      setState(() => _showDemoEnd = false);
      _game.currentSectorIndex = -1;
      _game.advanceToNextSector();
      _game.openComCenter();
      _game.saveProgress();
    });
  }

  /// The lesson behind the sigil task the last node failed on, or null.
  CurriculumStep? get _missedSigil {
    final r = _game.lastNodeResult;
    if (r == null || r.requiredMet) return null;
    final missed = r.objectives
        .any((o) => o.spec.kind == ObjectiveKind.castSigil && !o.met);
    return missed ? _game.practiceFor(r.nodeIndex) : null;
  }

  /// A sigil lesson (Prompts/40), from the result card or the map.
  void _startLesson(CurriculumStep step) {
    _game.suppressStartEdge();
    _game.enterLesson(step);
    setState(() {
      _showCampaignResult = false;
      _showCampaignMap = false;
      _showComCenter = false;
    });
  }

  /// Learned: written into the campaign, back on the map.
  void _finishLesson() {
    _game.leaveLesson();
    _game.saveProgress();
    setState(() => _showCampaignMap = true);
  }

  void _launchCampaignNode(int index) {
    TelemetryService.instance.comCenterReason = 'first';
    _game.launchCampaignNode(index);
    setState(() {
      _showCampaignMap = false;
      _showCampaignResult = false;
      _showComCenter = true;
    });
  }

  /// Campaign death: the same node again, via the shop.
  void _retryCampaignNode() {
    _game.retryNode();
    _game.saveProgress();
    TelemetryService.instance.comCenterReason = 'death';
    if (mounted) setState(() => _showComCenter = true);
  }

  /// MAIN MENU from the pause menu or the campaign map. Drops the current
  /// mission (progress since the last save, as a death would) and returns to
  /// the skin grid, from where either mode can be entered.
  Future<void> _quitToMainMenu() async {
    TelemetryService.instance.comCenterExit = 'menu';
    _disposeAutoHost();
    await _game.disposeCoop();
    // A lesson left half way waits on the map; the ship goes back first.
    _game.leaveLesson();
    if (_game.rush != null) _game.leaveArena();
    _game.abandonMission();
    if (!mounted) return;
    setState(() {
      _screen = _ScreenState.mainMenu;
      _showComCenter = false;
      _showCampaignMap = false;
      _showCampaignResult = false;
      _showPauseSkinSelector = false;
      _showDemoEnd = false;
      _rushResult = null;
      _clientWaiting = false;
    });
  }

  void _returnToMainMenu() async {
    TelemetryService.instance.comCenterExit = 'menu';
    _disposeAutoHost();
    await _game.disposeCoop();
    // A run now survives death and app restarts, so this path — reachable only
    // when a co-op peer drops — must not discard it. Reload the pilot's own
    // save over whatever co-op mirrored into the vessel; only a pilot with no
    // save at all gets a fresh codename and a stock loadout.
    _runInProgress = await _game.loadProgress();
    if (!_runInProgress) {
      _game.vessel.newGame();
      _game.currentSectorIndex = 0;
      _game.requestZoneBackgrounds(0);
      _game.parallaxBg.setLevel(1);
    }
    _game.state = GameState.comCenter;
    if (mounted) {
      setState(() {
        _screen = _ScreenState.mainMenu;
        _showComCenter = false;
        _clientWaiting = false;
      });
    }
  }

  /// After game over with co-op: revive vessels, return to ComCenter
  void _returnToCoopComCenter() {
    _game.vessel.resetVessel();
    _game.vessel.resetPosition();
    _game.vessel2?.resetVessel();
    _game.vessel2?.resetPosition();
    _game.state = GameState.comCenter;
    TelemetryService.instance.comCenterReason = 'death';
    if (mounted) {
      setState(() {
        _showComCenter = true;
      });
    }
  }

  /// ComCenter START button handler (host/solo)
  Future<void> _onComCenterStart() async {
    _game.saveProgress(); // persist final loadout before the mission
    // Prevent the same Start press that closed ComCenter from also
    // triggering the skin selector in TyrianGame's _processDesktopInput.
    // Must stay ahead of the first await, or the edge leaks through the yield.
    _game.suppressStartEdge();
    setState(() => _showComCenter = false);
    // ComCenter is an unbounded UI screen, so the zone load kicked off by
    // advanceToNextSector has almost certainly finished — this is the backstop
    // for when it has not. Costs a single microtask when already loaded.
    await AssetLibrary.instance
        .loadZoneBackgrounds(_game.zoneForIndex(_game.currentSectorIndex));
    if (!mounted) return;
    if (_game.currentSector == null) {
      _game.startGame();
    } else {
      _game.vessel.resetVessel();
      _game.vessel2?.resetVessel();
      _game.resumeFromComCenter(); // handles P2 clone + gameStart event
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MouseFeed(
        game: _game,
        mouse: _game.mouseInput,
        child: Stack(
        children: [
          // Game canvas (always renders — starfield visible behind menus)
          GameWidget(game: _game),

          // Main menu with skin selector
          if (_game.isLoaded &&
              _screen == _ScreenState.mainMenu &&
              !_showArenaSetup &&
              !_showRushPicker)
            Builder(builder: (context) {
              // A controller turns a phone, and the menu with it.
              MediaQuery.sizeOf(context);
              final campaign = demo?.missions == 0 ? null : _startCampaign;
              final arena =
                  demo == null && _game.sigilsAvailable ? _openArena : null;
              final bossFight =
                  (demo?.bosses ?? 0) > 0 && _game.sigilsAvailable
                      ? _openRush
                      : null;
              void play() {
                _game.refreshSprites();
                _startAsAutoHost();
              }

              return platform.fullControls
                  ? MainMenu(
                      onEndless: play,
                      onCampaign: campaign,
                      onArena: arena,
                      onBossFight: bossFight,
                      onSkinChanged: _game.refreshSprites,
                    )
                  : SkinSelector(
                      showQuit: true,
                      onPlay: play,
                      onCampaign: campaign,
                      onArena: arena,
                    );
            }),

          // Game screen overlays
          if (_game.isLoaded && _screen == _ScreenState.game) ...[
            // The grimoire, over a paused game (View button).
            if (_game.grimoireOpen && _game.state == GameState.paused)
              GrimoireOverlay(access: _game.sigilAccess, onClose: () {
                _game.closeGrimoire();
                setState(() {});
              }),

            // The arena's own pause: its dials and scoreboard.
            if (_game.mode == GameMode.training &&
                _game.lessonRun == null &&
                _game.rush == null &&
                _game.state == GameState.paused &&
                !_game.grimoireOpen &&
                !_showPauseSkinSelector)
              ArenaPanel(
                game: _game,
                inArena: true,
                onFight: () {},
                onResume: () {
                  if (_game.state == GameState.paused) _game.togglePause();
                  setState(() {});
                },
                onLeave: _leaveArena,
              ),

            // Dimming overlay when paused
            if ((_game.mode != GameMode.training ||
                    _game.lessonRun != null ||
                    _game.rush != null) &&
                _game.state == GameState.paused &&
                !_game.grimoireOpen &&
                !_showPauseSkinSelector)
              _PauseMenu(
                onResume: () {
                  if (_game.state == GameState.paused) _game.togglePause();
                  setState(() {});
                },
                onSkins: () {
                  _game.skinSelectorOpen = true;
                  setState(() => _showPauseSkinSelector = true);
                },
                onMainMenu: _quitToMainMenu,
                onQuit: platform.canQuit
                    ? () async {
                        await TelemetryProbe.quit('pause');
                        await windowManager.destroy();
                        exit(0);
                      }
                    : null,
              ),

            if (_game.lessonRun != null && _game.state == GameState.playing)
              LessonOverlay(game: _game, onFinished: _finishLesson)
            // The campaign's first duel: the guides at its door.
            else if (_game.duelTalk != null && _game.state == GameState.playing)
              LessonOverlay(
                  key: const ValueKey('duel-talk'),
                  game: _game,
                  onFinished: () {
                    _game.endDuelTalk();
                    _game.saveProgress();
                    setState(() {});
                  })
            else if (_game.rush != null && _game.state == GameState.playing)
              RushStrip(rush: _game.rush!)
            else if (_game.mode == GameMode.training &&
                _game.state == GameState.playing)
              ArenaStrip(game: _game),

            // Boss HP bar (visible while a phased boss is on the field)
            if (!_showComCenter && !_showCampaignMap && !_showCampaignResult &&
                !_showDemoEnd &&
                !_clientWaiting && _game.state != GameState.gameOver)
              BossHealthBar(game: _game),

            // OSD HUD
            if (!_showComCenter && !_showCampaignMap && !_showCampaignResult &&
                !_showDemoEnd &&
                !_clientWaiting && _game.state != GameState.gameOver)
              OsdPanel(
                game: _game,
                onMuteToggle: () => setState(() {}),
                onSkinSelect: () {
                  _game.skinSelectorOpen = true;
                  if (_game.state == GameState.playing) _game.togglePause();
                  setState(() => _showPauseSkinSelector = true);
                },
              ),

            // Skin selector during pause
            if (_game.state == GameState.paused && _showPauseSkinSelector)
              SkinSelector(
                onPlay: () {
                  _game.refreshSprites();
                  _game.skinSelectorOpen = false;
                  if (_game.state == GameState.paused) _game.togglePause();
                  setState(() => _showPauseSkinSelector = false);
                },
                onDiscard: () {
                  _game.skinSelectorOpen = false;
                  if (_game.state == GameState.paused) _game.togglePause();
                  setState(() => _showPauseSkinSelector = false);
                },
              ),

            // ComCenter (host/solo only — P2 never sees this). The campaign is
            // single-player: co-op mirrors hostiles by type only, which a
            // composite boss cannot survive, so JOIN/HOST are withheld there.
            if (_showComCenter)
              ComCenterScreen(
                game: _game,
                onStart: _onComCenterStart,
                // No LAN in a browser: the web demo is single-player.
                // TapFun runs on a server: no LAN to find anyone on.
                onJoin: demo != null || platform.tapfunBuild || _game.mode == GameMode.campaign
                    ? null
                    : _showJoinDialog,
                onHost: demo != null || platform.tapfunBuild || _game.mode == GameMode.campaign
                    ? null
                    : _startHosting,
              ),

            // Campaign node map (between missions)
            if (_showCampaignMap && !_showCampaignResult)
              CampaignMapScreen(
                game: _game,
                onLaunch: _launchCampaignNode,
                onBack: _quitToMainMenu,
                onLesson: _startLesson,
                onRestart: _game.restartCampaign,
              ),

            // Campaign end-of-node score sheet
            if (_showCampaignResult && _game.lastNodeResult != null)
              CampaignResultCard(
                node: kCampaignNodes[_game.lastNodeResult!.nodeIndex],
                result: _game.lastNodeResult!,
                creditsEarned: _game.vessel.credit -
                    (_game.campaignTracker?.creditsAtStart ?? 0),
                unlocked: _game.lastNodeUnlock,
                gift: _game.lastNodeGift,
                reward: _game.lastNodeReward,
                newLesson: _game.lastNodeResult!.requiredMet
                    ? _game.pendingLesson
                    : null,
                onLessonAgain: _missedSigil == null
                    ? null
                    : () => _startLesson(_missedSigil!),
                onContinue: () {
                  if (demo?.isLastMission(_game.lastNodeResult!.nodeIndex) ??
                      false) {
                    return setState(() {
                      _showCampaignResult = false;
                      _showDemoEnd = true;
                    });
                  }
                  final next = _game.pendingLesson;
                  if (next != null) return _startLesson(next);
                  setState(() {
                    _showCampaignResult = false;
                    _showCampaignMap = true;
                  });
                },
                onRetry: () =>
                    _launchCampaignNode(_game.lastNodeResult!.nodeIndex),
              ),

            // Client waiting overlay (P2)
            if (_clientWaiting)
              _buildWaitingOverlay(),

            if (_showDemoEnd)
              DemoEnd(
                result: _rushResult,
                again: _demoAgain,
                onMainMenu: _quitToMainMenu,
              ),

            // Game Over
            if (_game.state == GameState.gameOver)
              _GameOverOverlay(
                credit: _game.vessel.credit,
                score: _game.vessel.score,
                credit2: _game.isCoop && _game.vessel2 != null ? _game.vessel2!.credit : null,
                subtitle: _game.mode == GameMode.campaign
                    ? context.l10n.gameOverCampaign
                    : context.l10n.gameOverEndless,
                tip: _game.deathTip,
                onClose: _game.mode == GameMode.campaign
                    ? _retryCampaignNode
                    : (_game.isCoop ? _returnToCoopComCenter : _respawnAtFirstSector),
              ),
          ],

          // The arena's dials before the first fight, over the main menu.
          if (_game.isLoaded && _showArenaSetup)
            ArenaPanel(
              game: _game,
              inArena: false,
              onFight: _enterArena,
              onResume: () {},
              onLeave: () => setState(() => _showArenaSetup = false),
            ),

          if (_game.isLoaded && _showRushPicker)
            RushPicker(
              initial: _rushShip,
              best: _rushBest,
              onPick: _enterRush,
              onBack: () => setState(() => _showRushPicker = false),
            ),

          // FPS overlay (visible during gameplay)
          if (showFpsOverlay &&
              _game.isLoaded &&
              _screen == _ScreenState.game)
            _FpsOverlay(game: _game),
        ],
      ),
      ),
    );
  }

  Widget _buildWaitingOverlay() {
    return Container(
      color: Colors.black87,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: Colors.cyanAccent),
            const SizedBox(height: 16),
            Text(
              context.l10n.waitingForHost,
              style: const TextStyle(
                color: Colors.cyanAccent,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.waitingForHostHint,
              style: const TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

/// Off only for store screenshots (test_driver/store_app.dart).
bool showFpsOverlay = true;

/// Lightweight FPS + entity count overlay (Flutter widget, outside game render).
class _FpsOverlay extends StatefulWidget {
  final TyrianGame game;
  const _FpsOverlay({required this.game});
  @override
  State<_FpsOverlay> createState() => _FpsOverlayState();
}

class _FpsOverlayState extends State<_FpsOverlay> {
  Timer? _timer;
  int _lastFrameCount = 0;
  String _text = '';

  @override
  void initState() {
    super.initState();
    _lastFrameCount = widget.game.frameCount;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final current = widget.game.frameCount;
      final fps = current - _lastFrameCount;
      _lastFrameCount = current;
      final g = widget.game;
      setState(() {
        _text = '${fps}fps | H:${g.hostileCount} P:${g.projectileCount} E:${g.explosionCount}';
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 4,
      bottom: 4,
      child: IgnorePointer(
        child: Text(
          _text,
          style: const TextStyle(
            color: Color(0x99FFFFFF),
            fontSize: 10,
            fontFamily: 'monospace',
          ),
        ),
      ),
    );
  }
}

/// Game over panel with gamepad/keyboard navigation.
class _GameOverOverlay extends StatefulWidget {
  final int credit;
  final int score;
  final int? credit2;

  /// What happens next — the endless rewind or the campaign retry.
  final String subtitle;

  /// The tutor's word on what to change before the next try.
  final String? tip;

  /// Leave the death screen — back to sector 1 via the shop (solo), the
  /// co-op ComCenter, or the same campaign node.
  final VoidCallback onClose;

  const _GameOverOverlay({
    required this.credit,
    required this.score,
    this.credit2,
    required this.subtitle,
    this.tip,
    required this.onClose,
  });

  @override
  State<_GameOverOverlay> createState() => _GameOverOverlayState();
}

class _GameOverOverlayState extends State<_GameOverOverlay> {
  final _focusNode = FocusNode();
  final GamepadInput _gamepad = GamepadInput();
  Timer? _pollTimer;
  // True until the first poll: a button still held from the flight is no press.
  bool _prevConfirm = true, _prevBack = true;

  @override
  void initState() {
    super.initState();
    if (platform.padCapable) {
      _pollTimer = Timer.periodic(
        const Duration(milliseconds: 16),
        (_) => _pollGamepad(),
      );
    }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;

    final confirm = gp.menuConfirm || gp.buttonX;
    final back = gp.menuBack;

    if ((confirm && !_prevConfirm) || (back && !_prevBack)) {
      widget.onClose();
    }

    _prevConfirm = confirm;
    _prevBack = back;
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.space ||
        key == LogicalKeyboardKey.escape) {
      widget.onClose();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.red.withAlpha(150)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.vesselLost,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              if (widget.tip != null) ...[
                const SizedBox(height: 8),
                Text(
                  widget.tip!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.amberAccent, fontSize: 13),
                ),
              ],
              const SizedBox(height: 10),
              Text(
                context.l10n.scoreValue(fmtNum(widget.score)),
                style: const TextStyle(color: Colors.cyanAccent, fontSize: 18),
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.creditsValue(fmtNum(widget.credit)),
                style: const TextStyle(color: Colors.greenAccent, fontSize: 18),
              ),
              if (widget.credit2 != null) ...[
                const SizedBox(height: 4),
                Text(
                  'P2: ${fmtNum(widget.credit2!)}',
                  style: const TextStyle(color: Color(0xFF00FF80), fontSize: 16),
                ),
              ],
              const SizedBox(height: 16),
              // Native leaderboard button — only on a platform with Game Center
              // / Play Games and a signed-in player (hidden on Windows/Linux
              // and when sign-in failed). There is no local score table.
              if (LeaderboardService.instance.available) ...[
                ElevatedButton(
                  onPressed: LeaderboardService.instance.showLeaderboard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyanAccent,
                    foregroundColor: Colors.black,
                  ),
                  child: Text(context.l10n.leaderboard),
                ),
                const SizedBox(height: 8),
              ],
              if (AchievementService.instance.available) ...[
                ElevatedButton(
                  onPressed: AchievementService.instance.showAchievements,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amberAccent,
                    foregroundColor: Colors.black,
                  ),
                  child: Text(context.l10n.achievements),
                ),
                const SizedBox(height: 8),
              ],
              ElevatedButton(
                onPressed: widget.onClose,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white24,
                  foregroundColor: Colors.white,
                ),
                child: Text(context.l10n.redeploy),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pause overlay: Resume / Skins / sound toggles / Quit, navigable by pad and
/// keyboard, tappable on touch. Replaces the bare dim Container — a pad-only
/// player previously had nothing to interact with while paused (Steam Fix 6);
/// the OSD strip stays for touch muscle memory.
class _PauseMenu extends StatefulWidget {
  final VoidCallback onResume;
  final VoidCallback onSkins;
  final VoidCallback? onMainMenu;
  final Future<void> Function()? onQuit;

  const _PauseMenu(
      {required this.onResume,
      required this.onSkins,
      this.onMainMenu,
      this.onQuit});

  @override
  State<_PauseMenu> createState() => _PauseMenuState();
}

class _PauseMenuState extends State<_PauseMenu> {
  final _focusNode = FocusNode();
  final GamepadInput _gamepad = GamepadInput();
  Timer? _pollTimer;
  int _index = 0;
  bool _prevUp = false, _prevDown = false;
  // True until the first poll: a button still held from the flight is no press.
  bool _prevConfirm = true, _prevBack = true;

  List<(String, VoidCallback)> get _items => [
        (context.l10n.resume, widget.onResume),
        (context.l10n.skins, widget.onSkins),
        (SoundService.instance.muted ? context.l10n.soundOff : context.l10n.soundOn,
            () => setState(SoundService.instance.toggleMute)),
        (MusicService.instance.muted ? context.l10n.musicOff : context.l10n.musicOn,
            () => setState(MusicService.instance.toggleMute)),
        // Anonymous statistics (Prompts/33): off takes effect at once. Only
        // a build that can send anything (key and host set) shows it.
        if (TelemetryService.instance.active)
          (TelemetryService.instance.enabled ? context.l10n.statsOn : context.l10n.statsOff,
              () => setState(() => TelemetryService.instance
                  .setEnabled(!TelemetryService.instance.enabled))),
        if (platform.fullControls)
          (
            PadSettings.scheme == PadScheme.sigil
                ? context.l10n.padSchemeSigil
                : context.l10n.padSchemeClassic,
            () => setState(() => PadSettings.setScheme(
                PadSettings.scheme == PadScheme.sigil
                    ? PadScheme.classic
                    : PadScheme.sigil)),
          ),
        if (platform.fullControls && PadSettings.scheme == PadScheme.sigil)
          (
            PadSettings.southpaw
                ? context.l10n.padSouthpawOn
                : context.l10n.padSouthpawOff,
            () => setState(() => PadSettings.setSouthpaw(!PadSettings.southpaw)),
          ),
        // The boss duel's close-up (Prompts/30 §8.5): first time, always, never.
        if (platform.fullControls)
          (
            switch (DuelDirector.cutInMode) {
              CutInMode.firstTime => context.l10n.duelCutInFirst,
              CutInMode.always => context.l10n.duelCutInAlways,
              CutInMode.never => context.l10n.duelCutInNever,
            },
            () => setState(() => DuelDirector.setCutInMode(CutInMode.values[
                (DuelDirector.cutInMode.index + 1) % CutInMode.values.length])),
          ),
        if (widget.onMainMenu != null) (context.l10n.mainMenu, () => widget.onMainMenu!()),
        if (widget.onQuit != null) (context.l10n.quitToDesktop, () => widget.onQuit!()),
      ];

  @override
  void initState() {
    super.initState();
    if (platform.padCapable) {
      _pollTimer = Timer.periodic(
          const Duration(milliseconds: 16), (_) => _pollGamepad());
    }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;
    final up = gp.dpadUp || GamepadInput.deadzone(gp.leftStickY) < -0.5;
    final down = gp.dpadDown || GamepadInput.deadzone(gp.leftStickY) > 0.5;
    final confirm = gp.menuConfirm;
    final back = gp.menuBack;
    if (up && !_prevUp) setState(() => _index = (_index - 1).clamp(0, _items.length - 1));
    if (down && !_prevDown) setState(() => _index = (_index + 1).clamp(0, _items.length - 1));
    if (confirm && !_prevConfirm) _items[_index].$2();
    if (back && !_prevBack) widget.onResume();
    _prevUp = up;
    _prevDown = down;
    _prevConfirm = confirm;
    _prevBack = back;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final k = event.logicalKey;
    if (k == LogicalKeyboardKey.arrowUp) {
      setState(() => _index = (_index - 1).clamp(0, _items.length - 1));
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowDown) {
      setState(() => _index = (_index + 1).clamp(0, _items.length - 1));
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.space) {
      _items[_index].$2();
      return KeyEventResult.handled;
    }
    // Escape reaches TyrianGame's own handler, which resumes — don't eat it.
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    return Positioned.fill(
      child: Focus(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: _onKey,
        child: Container(
          color: Colors.black54,
          alignment: Alignment.center,
          child: Container(
            padding: EdgeInsets.symmetric(
                horizontal: 48,
                vertical: MediaQuery.sizeOf(context).height < 500 ? 12 : 32),
            decoration: BoxDecoration(
              color: const Color(0xEE0a0a1e),
              border: Border.all(color: Colors.cyanAccent.withAlpha(120)),
              borderRadius: BorderRadius.circular(8),
            ),
            // A phone held sideways is shorter than the list.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(context.l10n.paused,
                      style: const TextStyle(
                        color: Colors.cyanAccent,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 6,
                      )),
                  const SizedBox(height: 24),
                  for (int i = 0; i < items.length; i++)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: InkWell(
                        onTap: items[i].$2,
                        child: Text(
                          items[i].$1,
                          style: TextStyle(
                            color: i == _index ? Colors.cyanAccent : Colors.white70,
                            fontSize: 18,
                            fontWeight:
                                i == _index ? FontWeight.bold : FontWeight.normal,
                            letterSpacing: 3,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown while a LAN connect is in flight (up to the 5 s socket timeout).
class _ConnectingDialog extends StatelessWidget {
  final String target;
  const _ConnectingDialog({required this.target});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.grey[900],
      content: Row(
        children: [
          const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.cyanAccent),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(context.l10n.joinConnecting(target),
                style: const TextStyle(color: Colors.white70, fontSize: 14)),
          ),
        ],
      ),
    );
  }
}

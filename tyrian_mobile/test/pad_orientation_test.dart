import 'package:flame/components.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/gamepad_input.dart';
import 'package:tyrian_mobile/input/pad_orientation.dart';
import 'package:tyrian_mobile/input/pad_scheme.dart';
import 'package:tyrian_mobile/systems/duel_director.dart';

/// On a phone a connected controller turns the game to landscape, and its
/// leaving turns it back.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const pad = MethodChannel('com.tyrian/gamepad');
  final fieldHeight = config.gameHeight;
  var pads = <Map<String, Object>>[];
  var locks = <List<Object?>>[];

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    platform.mobileOverride = true;
    platform.mobileLandscape = false;
    pads = [];
    locks = [];
    messenger.setMockMethodCallHandler(pad, (_) async => pads);
    messenger.setMockMethodCallHandler(SystemChannels.platform, (c) async {
      if (c.method == 'SystemChrome.setPreferredOrientations') {
        locks.add(c.arguments as List<Object?>);
      }
      return null;
    });
  });
  tearDown(() {
    platform.mobileOverride = null;
    platform.mobileLandscape = false;
    PadOrientation.onTurn = null;
    PadOrientation.holds = null;
    config.gameHeight = fieldHeight;
    messenger.setMockMethodCallHandler(pad, null);
    messenger.setMockMethodCallHandler(SystemChannels.platform, null);
  });

  test('the screen follows the controller, once per change', () async {
    await PadOrientation.init();
    expect(locks.single.first, 'DeviceOrientation.portraitUp');

    final input = GamepadInput();
    await input.poll();
    expect(platform.isLandscape, isFalse);

    pads = [{'lx': 0.0}];
    await input.poll();
    await input.poll();
    expect(platform.isLandscape, isTrue);
    expect(locks, hasLength(2));
    expect(locks.last.first, 'DeviceOrientation.landscapeLeft');

    pads = [];
    await input.poll();
    expect(platform.isLandscape, isFalse);
    expect(locks, hasLength(3));
  });

  test('desktop stays landscape with or without a controller', () {
    platform.mobileOverride = null;
    PadOrientation.note(true);
    PadOrientation.note(false);
    expect(platform.isLandscape, isTrue);
    expect(locks, isEmpty);
  });

  test('mid-flight the game pauses and only the camera turns', () {
    final game = TyrianGame()..vessel = Vessel();
    game.onGameResize(Vector2(390, 844));
    game.isLoaded = true;
    PadOrientation.onTurn = game.onPadTurn;
    game.state = GameState.comCenter;
    game.onGameResize(Vector2(390, 844));
    final field = config.gameHeight;
    final zoom = game.camera.viewfinder.zoom;
    expect(field, closeTo(600 * 844 / 390, 0.01));
    game.state = GameState.playing;
    game.vessel.visible = true;
    final at = game.vessel.position.clone();

    PadOrientation.note(true);
    game.onGameResize(Vector2(844, 390));
    expect(game.state, GameState.paused);
    expect(game.camera.viewfinder.angle, platform.landscapeCameraAngle);
    expect(game.camera.viewfinder.zoom, 1);
    expect(config.gameHeight, field);
    expect(game.vessel.position, at);

    PadOrientation.note(false);
    game.onGameResize(Vector2(390, 844));
    expect(game.state, GameState.paused);
    expect(game.camera.viewfinder.angle, 0);
    expect(game.camera.viewfinder.zoom, zoom);
    expect(config.gameHeight, field);
  });

  test('turned in a menu, the field keeps its long side', () {
    final game = TyrianGame()..vessel = Vessel();
    game.onGameResize(Vector2(390, 844));
    game.isLoaded = true;
    game.state = GameState.comCenter;
    PadOrientation.onTurn = game.onPadTurn;
    PadOrientation.note(true); // the window has not turned yet
    expect(config.gameHeight, closeTo(600 * 844 / 390, 0.01));
    game.onGameResize(Vector2(844, 390));
    expect(config.gameHeight, closeTo(600 * 844 / 390, 0.01));
  });

  test('sigils, the duel and the arena come with the controller', () {
    PadSettings.scheme = PadScheme.sigil;
    final game = TyrianGame()..vessel = Vessel();
    expect(game.sigilsEnabled, isFalse);
    expect(game.duelEnabled, isFalse);
    PadOrientation.note(true);
    expect(game.sigilsEnabled, isTrue);
    expect(game.sigilsAvailable, isTrue);
    expect(game.duelEnabled, isTrue);
  });

  test('a controller lost mid-duel pauses once and turns after the duel', () {
    final game = TyrianGame()..vessel = Vessel();
    PadOrientation.note(true);
    game.onGameResize(Vector2(844, 390));
    game.isLoaded = true;
    PadOrientation.onTurn = game.onPadTurn;
    PadOrientation.holds = game.holdsPadTurn;
    game.state = GameState.playing;
    game.duel.phase = DuelPhase.fight;

    PadOrientation.note(false);
    expect(game.state, GameState.paused);
    expect(platform.isLandscape, isTrue);

    game.togglePause();
    PadOrientation.note(false);
    expect(game.state, GameState.playing, reason: 'resumed by touch');
    expect(platform.isLandscape, isTrue);
    expect(game.touchFlies, isTrue, reason: 'the finger is all there is');

    game.duel.phase = DuelPhase.none;
    PadOrientation.note(false);
    expect(platform.isLandscape, isFalse);
    expect(game.camera.viewfinder.angle, 0);
  });
}

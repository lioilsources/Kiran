import 'dart:async';

import 'package:just_audio/just_audio.dart';

import 'audio_log.dart';
import 'music_service.dart';
import 'sound_service.dart';

/// JAX and MIRA out loud (Prompts/40 §3.11): one line at a time, from
/// `assets/voice/<language>/`, made by bin/guide_game_voice.py. Everything
/// that goes wrong leaves the lesson as it is: a text to read.
class GuideVoice {
  static final instance = GuideVoice._();
  GuideVoice._();

  /// Languages with a recording; the others only read. `pt` is Brazilian
  /// and does not stand in for `pt_PT`, whose lines say something else.
  static const languages = {'en', 'ja', 'es', 'fr', 'it', 'pt'};

  static String asset(String language, String stem) =>
      'assets/voice/$language/$stem.ogg';

  /// Told of every line asked for, for the tests.
  static void Function(String asset)? onSpeak;

  AudioPlayer? _player;

  /// Which call is the last: loading takes a moment and lines overtake it.
  int _turn = 0;

  /// Says [stem] and cuts whatever was being said. Follows the SOUND switch.
  Future<void> speak(String language, String stem) async {
    final turn = ++_turn;
    _hush();
    if (!languages.contains(language)) return;
    final path = asset(language, stem);
    onSpeak?.call(path);
    if (SoundService.instance.muted || !audioBackendAvailable) return;
    try {
      // The session belongs to main(), as for the effects.
      final p = _player ??= AudioPlayer(
        handleInterruptions: false,
        handleAudioSessionActivation: false,
      );
      await p.setAsset(path);
      if (turn != _turn) return;
      MusicService.instance.voiceOver = true;
      await p.play(); // until the end, or until paused
      if (turn == _turn) _hush();
    } catch (e) {
      if (turn == _turn) MusicService.instance.voiceOver = false;
      audioLogFailure('guide voice', path, e);
    }
  }

  void _hush() {
    MusicService.instance.voiceOver = false;
    final p = _player;
    if (p != null && p.playing) unawaited(p.pause().catchError((_) {}));
  }

  /// Silence, and the audio device goes back: lessons are rare.
  void stop() {
    _turn++;
    _hush();
    final p = _player;
    _player = null;
    if (p != null) unawaited(p.dispose().catchError((_) {}));
  }
}

import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:logger/logger.dart';

class PlayerController with ChangeNotifier {
  final FlutterSoundPlayer _player = FlutterSoundPlayer(logLevel: Level.off);

  String? playingPath;
  Duration duration = Duration.zero;

  Future<void> toggle(File recording) async {
    final wasPlaying = playingPath == recording.path;
    await stop();
    if (wasPlaying) return;
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    await _player.openPlayer();
    final length = await _player.startPlayer(
      fromURI: recording.path,
      whenFinished: _finish,
    );
    duration = length ?? Duration.zero;
    playingPath = recording.path;
    notifyListeners();
  }

  Future<void> stop() async {
    if (playingPath == null) return;
    await _player.stopPlayer();
    _finish();
  }

  void _finish() {
    playingPath = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _player.closePlayer();
    super.dispose();
  }
}

import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

class PlayerController with ChangeNotifier {
  AudioPlayer? _player;
  String? playingPath;
  Duration duration = Duration.zero;

  Future<void> toggle(File recording) async {
    final wasPlaying = playingPath == recording.path;
    await stop();
    if (wasPlaying) return;
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());
    final player = AudioPlayer();
    _player = player;
    try {
      duration = await player.setFilePath(recording.path) ?? Duration.zero;
    } catch (_) {
      if (_player != player) return;
      await stop();
      rethrow;
    }
    if (_player != player) return;
    playingPath = recording.path;
    notifyListeners();
    await player.play();
    if (_player == player) await stop();
  }

  Future<void> stop() async {
    final player = _player;
    if (player == null) return;
    _player = null;
    playingPath = null;
    notifyListeners();
    await player.dispose();
  }

  @override
  void dispose() {
    _player?.dispose();
    _player = null;
    super.dispose();
  }
}

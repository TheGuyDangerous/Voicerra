import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:voicerra/utils/prepare_playing.dart';

class PlayerController with ChangeNotifier {
  AudioPlayer? _player;
  String? playingPath;
  Duration duration = Duration.zero;

  Future<void> toggle(File recording) async {
    final wasPlaying = playingPath == recording.path;
    await stop();
    if (wasPlaying) return;
    await preparePlaying();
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

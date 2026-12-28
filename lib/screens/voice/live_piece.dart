import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:voicerra/utils/prepare_playing.dart';

class LivePiece {
  final ValueChanged<bool> onPaused;
  final VoidCallback onEnd;
  final AudioPlayer _player = AudioPlayer();
  StreamSubscription<PlayerState>? _changes;
  bool _isClosed = false;

  LivePiece({required this.onPaused, required this.onEnd});

  Duration get position => _player.position;

  Future<void> open(Future<File> cut) async {
    final file = await cut;
    await preparePlaying();
    if (!_isClosed) await _player.setFilePath(file.path);
  }

  void play() {
    _player.play().catchError((_) => onPaused(true)).ignore();
    _changes ??= _player.playerStateStream.listen(_follow);
  }

  void pause() => _player.pause().ignore();

  void close() {
    _isClosed = true;
    _changes?.cancel();
    _player.dispose().ignore();
  }

  void _follow(PlayerState state) {
    if (state.processingState == ProcessingState.completed) return onEnd();
    onPaused(!_player.playing);
  }
}

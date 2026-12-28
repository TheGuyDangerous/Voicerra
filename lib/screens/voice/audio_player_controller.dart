import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:voicerra/services/voice/sound_levels.dart';
import 'package:voicerra/utils/prepare_playing.dart';

class AudioPlayerController with ChangeNotifier {
  static const List<double> _speeds = [1, 1.25, 1.5, 2, 0.75];

  final Duration length;
  final AudioPlayer _player = AudioPlayer();
  final List<StreamSubscription<Object?>> _changes = [];
  List<double> levels = List.filled(90, 0.05);
  Duration position = Duration.zero;
  bool isPlaying = false;
  double speed = _speeds.first;

  AudioPlayerController(this.length);

  double get progress => placeOf(position);

  double placeOf(Duration time) => length == Duration.zero
      ? 0
      : (time.inMilliseconds / length.inMilliseconds).clamp(0, 1);

  Future<void> load(String path, {Duration start = Duration.zero}) async {
    _changes.add(_player.positionStream.listen(_showPosition));
    _changes.add(_player.playerStateStream.listen(_showState));
    levelsOfFile(path).then(_showLevels).ignore();
    await _player.setFilePath(path, initialPosition: start);
  }

  Future<void> toggle() async {
    if (isPlaying) return _player.pause();
    await preparePlaying();
    if (_player.processingState == ProcessingState.completed) {
      await _player.seek(Duration.zero);
    }
    await _player.play();
  }

  Future<void> pause() => _player.pause();

  Future<void> moveBy(int seconds) =>
      jumpTo(position + Duration(seconds: seconds));

  Future<void> moveTo(double progress) => jumpTo(length * progress.clamp(0, 1));

  Future<void> jumpTo(Duration time) {
    if (time.isNegative) return _player.seek(Duration.zero);
    return _player.seek(time > length ? length : time);
  }

  Future<void> changeSpeed() {
    speed = _speeds[(_speeds.indexOf(speed) + 1) % _speeds.length];
    notifyListeners();
    return _player.setSpeed(speed);
  }

  void _showPosition(Duration next) {
    position = next;
    notifyListeners();
  }

  void _showState(PlayerState state) {
    final isDone = state.processingState == ProcessingState.completed;
    isPlaying = state.playing && !isDone;
    if (isDone && state.playing) _player.pause().ignore();
    notifyListeners();
  }

  void _showLevels(List<double> next) {
    levels = next;
    if (_changes.isNotEmpty) notifyListeners();
  }

  @override
  void dispose() {
    for (final change in _changes) {
      change.cancel();
    }
    _changes.clear();
    _player.dispose().ignore();
    super.dispose();
  }
}

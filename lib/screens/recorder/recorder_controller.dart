import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:record/record.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class RecorderController with ChangeNotifier {
  static const RecordingsService _recordings = RecordingsService();
  static const RecordConfig _config = RecordConfig(
    encoder: AudioEncoder.wav,
    sampleRate: 48000,
    numChannels: 1,
  );

  final StopWatchTimer stopWatch = StopWatchTimer();
  AudioRecorder? _recorder;
  RecordState _state = RecordState.stop;

  bool get isRecording => _state == RecordState.record;
  bool get isPaused => _state == RecordState.pause;
  bool get isIdle => _state == RecordState.stop;

  Future<void> start() async {
    if (_recorder != null) return;
    final recorder = AudioRecorder();
    _recorder = recorder;
    recorder.onStateChanged().listen(_showState);
    final draft = await _recordings.draft();
    try {
      await recorder.start(_config, path: draft.path);
    } catch (_) {
      await _close();
      rethrow;
    }
  }

  Future<void> pause() async {
    if (isRecording) await _recorder?.pause();
  }

  Future<void> resume() async => _recorder?.resume();

  Future<File> save(String title) async {
    await _recorder?.stop();
    await _close();
    return _recordings.save(await _recordings.draft(), title);
  }

  Future<void> cancel() async {
    await _recorder?.cancel();
    await _close();
  }

  Future<void> _close() async {
    final recorder = _recorder;
    _recorder = null;
    await recorder?.dispose();
    _showState(RecordState.stop);
  }

  void _showState(RecordState state) {
    if (state == _state) return;
    _state = state;
    if (isRecording) stopWatch.onStartTimer();
    if (isPaused) stopWatch.onStopTimer();
    if (isIdle) stopWatch.onResetTimer();
    HapticFeedback.mediumImpact();
    WakelockPlus.toggle(enable: isRecording);
    notifyListeners();
  }

  @override
  void dispose() {
    _recorder?.dispose();
    stopWatch.dispose();
    super.dispose();
  }
}

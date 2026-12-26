import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:logger/logger.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class RecorderController with ChangeNotifier {
  static const RecordingsService _recordings = RecordingsService();

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder(
    logLevel: Level.off,
  );
  final StopWatchTimer stopWatch = StopWatchTimer();

  bool get isRecording => _recorder.isRecording;
  bool get isPaused => _recorder.isPaused;

  Future<void> start() async {
    final draft = await _recordings.draft();
    await _recorder.openRecorder();
    await _recorder.startRecorder(toFile: draft.path, codec: Codec.pcm16WAV);
    stopWatch.onStartTimer();
    await _update(isAwake: true);
  }

  Future<void> pause() async {
    if (!isRecording) return;
    await _recorder.pauseRecorder();
    stopWatch.onStopTimer();
    await _update(isAwake: false);
  }

  Future<void> resume() async {
    await _recorder.resumeRecorder();
    stopWatch.onStartTimer();
    await _update(isAwake: true);
  }

  Future<File> save(String title) async {
    await _release();
    return _recordings.save(await _recordings.draft(), title);
  }

  Future<void> cancel() async {
    await _release();
    final draft = await _recordings.draft();
    await draft.delete();
  }

  Future<void> _release() async {
    await _recorder.stopRecorder();
    await _recorder.closeRecorder();
    stopWatch.onResetTimer();
    await _update(isAwake: false);
  }

  Future<void> _update({required bool isAwake}) async {
    notifyListeners();
    await HapticFeedback.mediumImpact();
    await WakelockPlus.toggle(enable: isAwake);
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    stopWatch.dispose();
    super.dispose();
  }
}

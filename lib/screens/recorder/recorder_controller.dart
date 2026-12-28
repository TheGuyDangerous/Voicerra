import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:record/record.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/screen_awake.dart';

class RecorderController with ChangeNotifier {
  static const RecordingsService _recordings = RecordingsService();
  static const RecordConfig _config = RecordConfig(
    encoder: AudioEncoder.wav,
    sampleRate: RecordingsService.sampleRate,
    numChannels: 1,
  );

  final VoidCallback onEndedBySystem;
  final StopWatchTimer stopWatch = StopWatchTimer();
  AudioRecorder? _recorder;
  RecordState _state = RecordState.stop;

  RecorderController({required this.onEndedBySystem});

  bool get isRecording => _state == RecordState.record;
  bool get isPaused => _state == RecordState.pause;
  bool get isIdle => _state == RecordState.stop;

  Future<bool> recoverDraft() async =>
      _recorder == null && await _recordings.recoverDraft();

  Future<void> start() async {
    if (_recorder != null) return;
    ListeningController.instance.stop().ignore();
    final recorder = AudioRecorder();
    _recorder = recorder;
    recorder.onStateChanged().listen(_showState, onError: (_) {});
    recorder.onStopped().listen(_handleStop);
    try {
      await _recordings.recoverDraft();
      final draft = await _recordings.draft();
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

  Future<void> save(String title) async {
    if (_recorder == null) return;
    try {
      await _recorder?.stop();
    } finally {
      await _close();
    }
    await _recordings.save(title);
  }

  Future<void> cancel() async {
    try {
      await _recorder?.cancel();
    } finally {
      await _close();
    }
  }

  Future<void> _handleStop(RecordStop stop) async {
    if (stop.reason == RecordStopReason.stop) return;
    await _close();
    onEndedBySystem();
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
    keepScreenOn(this, isNeeded: isRecording);
    notifyListeners();
  }

  @override
  void dispose() {
    _recorder?.dispose();
    stopWatch.dispose();
    super.dispose();
  }
}

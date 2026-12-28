import 'package:flutter/foundation.dart';
import 'package:record/record.dart';
import 'package:voicerra/services/recordings/background_recording.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';

class RecordingDevice {
  static const BackgroundRecording _background = BackgroundRecording();
  static const Duration _levelTime = Duration(milliseconds: 100);
  static RecordConfig get _config => RecordConfig(
    encoder: AudioEncoder.wav,
    sampleRate: RecordingsService.sampleRate,
    numChannels: 1,
    audioInterruption: defaultTargetPlatform == TargetPlatform.android
        ? AudioInterruptionMode.none
        : AudioInterruptionMode.pauseResume,
    audioRouteChange: AudioRouteChangeMode.follow,
  );

  final ValueChanged<RecordState> onState;
  final ValueChanged<double> onPeak;
  final VoidCallback onEndedBySystem;
  AudioRecorder? _recorder;

  RecordingDevice({
    required this.onState,
    required this.onPeak,
    required this.onEndedBySystem,
  });

  bool get isOpen => _recorder != null;

  Future<bool> canHide() => _background.isAllowed();

  Future<void> start(Future<String> Function() openFile) async {
    final recorder = _recorder = AudioRecorder();
    recorder.onStateChanged().listen(onState, onError: (_) {});
    recorder.onStopped().listen(_handleStop);
    try {
      await MicrophoneTurn.instance.record();
      final path = await openFile();
      await _background.start();
      await recorder.start(_config, path: path);
      recorder
          .onAmplitudeChanged(_levelTime)
          .listen((level) => onPeak(level.current), onError: (_) {});
    } catch (_) {
      await _close();
      rethrow;
    }
  }

  Future<void> pause() async => _recorder?.pause();

  Future<void> resume() async => _recorder?.resume();

  Future<void> stop() async {
    try {
      await _recorder?.stop();
    } finally {
      await _close();
    }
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
    final recorder = _release();
    try {
      await recorder?.dispose();
    } finally {
      onState(RecordState.stop);
    }
  }

  AudioRecorder? _release() {
    final recorder = _recorder;
    _recorder = null;
    if (recorder == null) return null;
    MicrophoneTurn.instance.isRecording = false;
    _background.stop().ignore();
    return recorder;
  }

  void dispose() => _release()?.dispose().ignore();
}

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:record/record.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:voicerra/models/recording.dart';
import 'package:voicerra/screens/recorder/recording_device.dart';
import 'package:voicerra/services/recordings/recording_drafts.dart';
import 'package:voicerra/utils/level_meter.dart';
import 'package:voicerra/utils/screen_awake.dart';

class RecorderController with ChangeNotifier {
  final RecordingDrafts drafts;
  final VoidCallback onEndedBySystem;
  final StopWatchTimer stopWatch = StopWatchTimer();
  final LevelMeter meter = LevelMeter();
  late final RecordingDevice _device = RecordingDevice(
    onState: _showState,
    onPeak: meter.hearPeak,
    onEndedBySystem: onEndedBySystem,
  );
  List<Duration> marks = [];
  RecordState _state = RecordState.stop;
  bool _isPausedByUser = false;

  RecorderController({required this.drafts, required this.onEndedBySystem});

  bool get isRecording => _state == RecordState.record;
  bool get isPaused => _state == RecordState.pause;
  bool get isIdle => _state == RecordState.stop;
  bool get isInterrupted => isPaused && !_isPausedByUser;
  Duration get time => Duration(milliseconds: stopWatch.rawTime.value);

  Future<Recording?> recoverDraft() async =>
      _device.isOpen ? null : drafts.recover();

  Future<void> start() async {
    if (_device.isOpen) return;
    marks = [];
    await _device.start(() async {
      await drafts.recover();
      return (await drafts.file()).path;
    });
  }

  Future<void> pause() async {
    if (!isRecording) return;
    _isPausedByUser = true;
    await _device.pause();
  }

  Future<void> resume() => _device.resume();

  Future<void> hide() async {
    if (isRecording && !await _device.canHide()) await pause();
  }

  Future<void> mark() async {
    if (isIdle) return;
    marks = [...marks, time];
    notifyListeners();
    await drafts.keepMarks(marks);
  }

  Future<Recording?> save(String title) async {
    if (!_device.isOpen) return null;
    await _device.stop();
    return drafts.save(title);
  }

  Future<void> cancel() async {
    await _device.cancel();
    await drafts.forgetMarks();
  }

  void _showState(RecordState state) {
    if (state == _state) return;
    _state = state;
    if (isRecording) {
      _isPausedByUser = false;
      stopWatch.onStartTimer();
    }
    if (isPaused) stopWatch.onStopTimer();
    if (isIdle) {
      stopWatch.onResetTimer();
      meter.reset();
    }
    HapticFeedback.mediumImpact();
    keepScreenOn(this, isNeeded: isRecording);
    notifyListeners();
  }

  @override
  void dispose() {
    _device.dispose();
    stopWatch.dispose();
    meter.dispose();
    super.dispose();
  }
}

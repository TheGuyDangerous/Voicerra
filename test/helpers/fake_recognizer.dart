import 'dart:typed_data';

import 'package:voicerra/services/speech/live_recognizer.dart';
import 'package:voicerra/services/speech/voice_detector.dart';

class FakeRecognizer implements LiveRecognizer {
  int windows = 0;
  int _loudWindows = 0;
  bool writesInSilence = false;
  int resets = 0;

  @override
  bool isAtEnd = false;

  @override
  String get text => _loudWindows == 0 ? '' : 'heard $_loudWindows';

  @override
  void hear(Float32List samples) {
    windows++;
    if (writesInSilence || samples.any((s) => s > 0.5)) _loudWindows++;
  }

  @override
  void finish() {}

  @override
  void reset() {
    windows = 0;
    _loudWindows = 0;
    resets++;
    isAtEnd = false;
  }

  @override
  void close() {}
}

class LoudnessDetector implements VoiceDetector {
  @override
  bool hearsVoice(Float32List samples) => samples.first > 0.5;

  @override
  void close() {}
}

import 'dart:typed_data';

import 'package:sherpa_onnx/sherpa_onnx.dart';

class VoiceDetector {
  final VoiceActivityDetector _detector;

  VoiceDetector(String folder)
    : _detector = VoiceActivityDetector(
        config: VadModelConfig(
          sileroVad: SileroVadModelConfig(
            model: '$folder/silero_vad.onnx',
            threshold: 0.3,
            maxSpeechDuration: 20,
          ),
          debug: false,
        ),
        bufferSizeInSeconds: 30,
      );

  bool hearsVoice(Float32List samples) {
    _detector.acceptWaveform(samples);
    while (!_detector.isEmpty()) {
      _detector.pop();
    }
    return _detector.isDetected();
  }

  void close() => _detector.free();
}

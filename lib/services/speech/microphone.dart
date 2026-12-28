import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:record/record.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/utils/level_meter.dart';

class Microphone {
  final int rate;
  late final LevelMeter meter = LevelMeter(rate: rate);
  AudioRecorder? _recorder;
  Future<void> _closing = Future.value();

  Microphone({this.rate = speechRate});

  Future<void> start({
    required ValueChanged<Uint8List> onAudio,
    required ValueChanged<ListeningStep> onStep,
    required VoidCallback onEnded,
  }) async {
    final closing = stop();
    final recorder = AudioRecorder();
    _recorder = recorder;
    recorder.onStateChanged().listen((state) {
      if (_recorder != recorder || state == RecordState.stop) return;
      onStep(
        state == RecordState.pause
            ? ListeningStep.paused
            : ListeningStep.listening,
      );
    }, onError: (_) {});
    recorder.onStopped().listen((stop) {
      if (_recorder == recorder) onEnded();
    });
    await closing;
    if (_recorder != recorder) return;
    final audio = await recorder.startStream(
      RecordConfig(
        encoder: AudioEncoder.pcm16bits,
        sampleRate: rate,
        numChannels: 1,
        audioInterruption: AudioInterruptionMode.pauseResume,
      ),
    );
    audio.listen((bytes) {
      if (_recorder == recorder) meter.hear(bytes);
      onAudio(bytes);
    }, onError: (_) => onEnded());
  }

  Future<void> stop() {
    final recorder = _recorder;
    _recorder = null;
    meter.reset();
    if (recorder != null) _closing = _close(recorder);
    return _closing;
  }

  Future<void> _close(AudioRecorder recorder) async {
    try {
      await recorder.stop();
    } catch (_) {
    } finally {
      await recorder.dispose().catchError((_) {});
    }
  }
}

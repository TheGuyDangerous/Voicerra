import 'package:flutter/foundation.dart';
import 'package:voicerra/models/listening_step.dart';
import 'package:voicerra/services/speech/microphone.dart';

class FakeMicrophone extends Microphone {
  bool isOpen = false;
  late ValueChanged<Uint8List> onAudio;
  late ValueChanged<ListeningStep> onStep;
  late VoidCallback onEnded;

  void send(Uint8List audio) {
    meter.hear(audio);
    onAudio(audio);
  }

  @override
  Future<void> start({
    required ValueChanged<Uint8List> onAudio,
    required ValueChanged<ListeningStep> onStep,
    required VoidCallback onEnded,
  }) async {
    isOpen = true;
    this.onAudio = onAudio;
    this.onStep = onStep;
    this.onEnded = onEnded;
  }

  @override
  Future<void> stop() async {
    isOpen = false;
    meter.reset();
  }
}

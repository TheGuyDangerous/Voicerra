import 'package:flutter/foundation.dart';
import 'package:voicerra/services/speech/microphone.dart';

class FakeMicrophone extends Microphone {
  bool isOpen = false;
  late ValueChanged<Uint8List> onAudio;
  late ValueChanged<bool> onPaused;
  late VoidCallback onEnded;

  @override
  Future<void> start({
    required ValueChanged<Uint8List> onAudio,
    required ValueChanged<bool> onPaused,
    required VoidCallback onEnded,
  }) async {
    isOpen = true;
    this.onAudio = onAudio;
    this.onPaused = onPaused;
    this.onEnded = onEnded;
  }

  @override
  Future<void> stop() async => isOpen = false;
}

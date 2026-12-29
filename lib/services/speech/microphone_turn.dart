class MicrophoneTurn {
  static final MicrophoneTurn instance = MicrophoneTurn();

  bool isRecording = false;
  Future<void> Function()? _stopListening;

  void use(Future<void> Function() stop) {
    final last = _stopListening;
    _stopListening = stop;
    if (last != null && last != stop) last().ignore();
  }

  Future<void> record() async {
    isRecording = true;
    await stopListening();
  }

  Future<void> stopListening() async {
    final stop = _stopListening;
    _stopListening = null;
    await stop?.call();
  }
}

class MicrophoneTaken implements Exception {
  static const String message = 'A recording is running. Save it first.';

  const MicrophoneTaken();
}

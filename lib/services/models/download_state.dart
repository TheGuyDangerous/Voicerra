enum DownloadStep { running, paused, checking }

class DownloadState {
  final int receivedBytes;
  final DownloadStep step;
  final bool requiresWifi;

  const DownloadState({
    this.receivedBytes = 0,
    this.step = DownloadStep.running,
    this.requiresWifi = false,
  });

  bool get isPaused => step == DownloadStep.paused;
  bool get isChecking => step == DownloadStep.checking;

  DownloadState copyWith({
    int? receivedBytes,
    DownloadStep? step,
    bool? requiresWifi,
  }) {
    return DownloadState(
      receivedBytes: receivedBytes ?? this.receivedBytes,
      step: step ?? this.step,
      requiresWifi: requiresWifi ?? this.requiresWifi,
    );
  }
}

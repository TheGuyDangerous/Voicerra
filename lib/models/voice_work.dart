class VoiceWork {
  final String label;
  final double progress;

  final bool isReading;
  final bool isPaused;

  const VoiceWork(
    this.label,
    this.progress, {
    this.isReading = false,
    this.isPaused = false,
  });

  String get text => progress < 1
      ? '$label, ${(progress * 100).clamp(0, 100).round()}%'
      : label;
}

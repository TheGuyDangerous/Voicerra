class VoiceWork {
  final String label;
  final double progress;

  const VoiceWork(this.label, this.progress);

  String get percent => '${(progress * 100).clamp(0, 100).round()}%';
}

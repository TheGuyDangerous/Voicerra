enum ListeningStep {
  off('Tap to listen'),
  listening('Tap to stop'),
  paused('Paused by the device'),
  finishing('Writing the last words');

  final String label;

  const ListeningStep(this.label);

  bool get isOn => this == listening || this == paused;
}

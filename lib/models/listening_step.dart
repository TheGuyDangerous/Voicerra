enum ListeningStep {
  off,
  listening,
  paused,
  finishing;

  bool get isOn => this == listening || this == paused;
}

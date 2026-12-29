enum AppIcon {
  ring('Ring'),
  voice('Voice'),
  line('Line'),
  mic('Mic'),
  talk('Talk'),
  text('Text'),
  whale('Whale'),
  leaves('Leaves'),
  quote('Quote'),
  dawn('Dawn');

  static const AppIcon main = ring;

  final String label;

  const AppIcon(this.label);

  String get picture => 'assets/icons/$name.png';
}

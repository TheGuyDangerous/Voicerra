String speedLabel(double speed) {
  final isWhole = speed == speed.roundToDouble();
  return '${isWhole ? speed.round() : speed}×';
}

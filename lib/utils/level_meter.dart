import 'dart:math';

class LevelMeter {
  static const int _count = 60;

  double? _lowest;
  double? _highest;
  List<double> levels = List.filled(_count, 0);

  void add(double level) {
    final lowest = min(_lowest ?? level, level);
    final highest = max(_highest ?? level, level);
    _lowest = lowest;
    _highest = highest;
    final range = highest - lowest;
    levels = [...levels.skip(1), range == 0 ? 0 : (level - lowest) / range];
  }
}

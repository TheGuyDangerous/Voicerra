import 'dart:math';
import 'dart:typed_data';

class SampleQuality {
  static const double _loudVoice = -42;
  static const double _voiceAboveRoom = 18;

  final int _window;
  final List<double> _decibels = [];
  double _power = 0;
  int _count = 0;

  SampleQuality(int rate) : _window = rate ~/ 20;

  bool get isKnown => _decibels.length >= 20;
  bool get isLoud => isKnown && _part(0.8) > _loudVoice;
  bool get isQuietRoom => isKnown && _part(0.8) - _part(0.05) > _voiceAboveRoom;

  void hear(Float32List samples) {
    for (final sample in samples) {
      _power += sample * sample;
      if (++_count < _window) continue;
      _decibels.add(10 * log(_power / _count + 1e-9) / ln10);
      _power = 0;
      _count = 0;
    }
  }

  Float32List withoutSilence(Float32List samples) {
    final quietest = _part(0.8) - 25;
    final first = _decibels.indexWhere((level) => level > quietest);
    final last = _decibels.lastIndexWhere((level) => level > quietest);
    if (first < 0) return samples;
    final start = max(0, first - 2) * _window;
    return samples.sublist(start, min((last + 3) * _window, samples.length));
  }

  double _part(double share) {
    final sorted = [..._decibels]..sort();
    return sorted[(sorted.length * share).floor()];
  }
}

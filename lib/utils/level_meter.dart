import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:voicerra/services/speech/speech_audio.dart';

class LevelMeter extends ValueNotifier<List<double>> {
  static const int _count = 60;
  static const double _quietest = -55;
  static const double _loudest = -15;
  static const double _peakOverMean = 10;

  final int rate;
  int _heard = 0;

  LevelMeter({this.rate = speechRate}) : super(List.filled(_count, 0));

  Duration get time => Duration(milliseconds: _heard * 1000 ~/ rate);

  void hear(Uint8List pcm) {
    final samples = samplesOf(pcm);
    if (samples.isEmpty) return;
    _heard += samples.length;
    final power = samples.fold(0.0, (sum, sample) => sum + sample * sample);
    _show(10 * log(power / samples.length + 1e-9) / ln10);
  }

  void hearPeak(double decibels) => _show(decibels - _peakOverMean);

  void _show(double decibels) {
    final level = (decibels - _quietest) / (_loudest - _quietest);
    value = [...value.skip(1), level.clamp(0, 1).toDouble()];
  }

  void reset() {
    _heard = 0;
    value = List.filled(_count, 0);
  }
}

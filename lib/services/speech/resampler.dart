import 'dart:math';
import 'dart:typed_data';

import 'package:voicerra/services/speech/speech_audio.dart';

class Resampler {
  static const int _crossings = 8;

  final int _up;
  final int _down;
  late final int _reach;
  late final List<Float32List> _filters;
  Float32List _buffer;
  int _position = 0;

  Resampler(int rate)
    : _up = speechRate ~/ rate.gcd(speechRate),
      _down = rate ~/ rate.gcd(speechRate),
      _buffer = Float32List(0) {
    final cutoff = min(1.0, _up / _down) * 0.95;
    _reach = (_crossings / cutoff).ceil();
    _filters = List.generate(_up, (phase) => _filter(phase / _up, cutoff));
    _buffer = Float32List(_reach);
  }

  Float32List convert(Float32List samples) {
    if (_up == _down) return samples;
    final audio = Float32List(_buffer.length + samples.length)
      ..setAll(0, _buffer)
      ..setAll(_buffer.length, samples);
    final converted = <double>[];
    while (_position ~/ _up + 2 * _reach < audio.length) {
      final start = _position ~/ _up;
      final filter = _filters[_position % _up];
      double sum = 0;
      for (int i = 0; i < filter.length; i++) {
        sum += audio[start + i] * filter[i];
      }
      converted.add(sum);
      _position += _down;
    }
    final used = min(_position ~/ _up, audio.length);
    _buffer = audio.sublist(used);
    _position -= used * _up;
    return Float32List.fromList(converted);
  }

  Float32List _filter(double offset, double cutoff) {
    final filter = Float32List(2 * _reach + 1);
    double sum = 0;
    for (int i = 0; i < filter.length; i++) {
      final x = i - _reach - offset;
      final angle = pi * x * cutoff;
      final sinc = angle == 0 ? 1.0 : sin(angle) / angle;
      filter[i] = sinc * (0.5 + 0.5 * cos(pi * x / (_reach + 1)));
      sum += filter[i];
    }
    for (int i = 0; i < filter.length; i++) {
      filter[i] /= sum;
    }
    return filter;
  }
}

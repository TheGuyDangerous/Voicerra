import 'dart:typed_data';

class AudioWindows {
  static const int size = 512;

  Float32List rest = Float32List(0);

  List<Float32List> cut(Float32List samples) {
    final audio = Float32List(rest.length + samples.length)
      ..setAll(0, rest)
      ..setAll(rest.length, samples);
    final count = audio.length ~/ size;
    rest = audio.sublist(count * size);
    return [
      for (int i = 0; i < count; i++) audio.sublist(i * size, (i + 1) * size),
    ];
  }
}

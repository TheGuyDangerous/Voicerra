import 'dart:typed_data';

class Sound {
  final Float32List samples;
  final int rate;

  const Sound(this.samples, this.rate);

  Duration get length =>
      Duration(microseconds: samples.length * 1000000 ~/ rate);

  Sound first(Duration length) {
    final count = length.inMilliseconds * rate ~/ 1000;
    if (count >= samples.length) return this;
    return Sound(samples.sublist(0, count), rate);
  }
}

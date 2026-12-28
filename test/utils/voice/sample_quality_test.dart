import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/utils/voice/sample_quality.dart';

void main() {
  Float32List tone(double level, int count) => Float32List.fromList([
    for (int i = 0; i < count; i++) i.isEven ? level : -level,
  ]);

  SampleQuality hear(double voice, double room) {
    final quality = SampleQuality(24000);
    for (int word = 0; word < 6; word++) {
      quality.hear(tone(room, 2400));
      quality.hear(tone(voice, 9600));
    }
    return quality;
  }

  test('knows a good sample from a quiet and a noisy one', () {
    expect(hear(0.1, 0.001).isLoud, isTrue);
    expect(hear(0.1, 0.001).isQuietRoom, isTrue);
    expect(hear(0.002, 0.0001).isLoud, isFalse);
    expect(hear(0.1, 0.05).isQuietRoom, isFalse);
  });

  test('takes away the silence at both ends', () {
    final samples = Float32List.fromList([
      ...tone(0.0001, 48000),
      ...tone(0.1, 48000),
      ...tone(0.0001, 48000),
    ]);
    final quality = SampleQuality(24000)..hear(samples);

    final voice = quality.withoutSilence(samples);
    expect(voice.length, inInclusiveRange(48000, 55000));
  });
}

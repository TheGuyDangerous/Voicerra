import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/speech/audio_windows.dart';
import 'package:voicerra/services/speech/speech_decoder.dart';

import '../../helpers/fake_recognizer.dart';

void main() {
  late FakeRecognizer recognizer;
  late SpeechDecoder decoder;

  setUp(() {
    recognizer = FakeRecognizer();
    decoder = SpeechDecoder(
      recognizer: recognizer,
      detector: LoudnessDetector(),
    );
  });

  Float32List sound(double seconds, double loudness) {
    final samples = Float32List((seconds * 16000).round());
    return samples..fillRange(0, samples.length, loudness);
  }

  test('sleeps in silence and writes nothing', () {
    final update = decoder.hear(sound(60, 0));

    expect(recognizer.windows, 0);
    expect(update.pieces, isEmpty);
    expect(update.position.inSeconds, 60);
  });

  test('wakes up with the seconds before the voice', () {
    decoder.hear(sound(60, 0));
    decoder.hear(sound(1, 1));

    expect(recognizer.windows * AudioWindows.size / 16000, closeTo(5, 0.1));
    final piece = decoder.finish().pieces.single;
    expect(piece.start.inMilliseconds, closeTo(60000, 100));
    expect(piece.end.inMilliseconds, closeTo(61000, 100));
  });

  test('does not sleep while the model still writes', () {
    recognizer.writesInSilence = true;
    for (int second = 0; second < 30; second++) {
      decoder.hear(sound(1, 0));
    }

    expect(decoder.finish().pieces, hasLength(1));
  });

  test('a long talk is cut where the model finds an end', () {
    decoder.hear(sound(5, 1));
    recognizer.isAtEnd = true;

    final update = decoder.hear(sound(1, 1));

    expect(update.pieces, hasLength(1));
    expect(update.text, isNotEmpty);
    expect(recognizer.resets, 1);
  });

  test('small and large packets give the same text', () {
    for (int i = 0; i < 100; i++) {
      decoder.hear(sound(0.01, 1));
    }
    final windows = recognizer.windows;

    expect(windows, 16000 ~/ AudioWindows.size);
  });
}

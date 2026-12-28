import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/wav_header.dart';
import 'package:voicerra/services/speech/recording_reader.dart';

void main() {
  late File file;

  setUp(() {
    final folder = Directory.systemTemp.createTempSync('voicerra');
    addTearDown(() => folder.deleteSync(recursive: true));
    file = File('${folder.path}/tone.wav');
  });

  void writeTone(int rate, double pitch) {
    final audio = ByteData(rate * 2 * 2);
    for (int i = 0; i < rate * 2; i++) {
      final value = sin(2 * pi * pitch * i / rate) * 16000;
      audio.setInt16(i * 2, value.round(), Endian.little);
    }
    file.writeAsBytesSync([
      ...WavHeader.build(WavHeader.pcmFormat(rate), audio.lengthInBytes),
      ...audio.buffer.asUint8List(),
    ]);
  }

  Future<List<double>> read() async {
    final reader = await RecordingReader.open(file.path);
    expect(reader.length, const Duration(seconds: 2));
    final samples = <double>[];
    for (var part = await reader.next(); part != null;) {
      samples.addAll(part);
      part = await reader.next();
    }
    await reader.close();
    return samples;
  }

  double loudness(List<double> samples) {
    final middle = samples.sublist(1000, samples.length - 1000);
    return sqrt(middle.fold(0.0, (sum, s) => sum + s * s) / middle.length);
  }

  for (final rate in [8000, 16000, 44100, 48000]) {
    test('a recording with $rate Hz becomes 16000 Hz', () async {
      writeTone(rate, 440);
      final samples = await read();

      expect(samples.length, closeTo(32000, 60));
      expect(loudness(samples), closeTo(0.345, 0.01));
      final wave = [for (int i = 8000; i < 8400; i++) samples[i]];
      const step = 2 * pi * 440 / 16000;
      for (int i = 1; i < wave.length - 1; i++) {
        final next = 2 * cos(step) * wave[i] - wave[i - 1];
        expect(wave[i + 1], closeTo(next, 0.005));
      }
    });
  }

  test('a tone that 16000 Hz cannot hold does not fold back', () async {
    writeTone(48000, 12000);

    expect(loudness(await read()), lessThan(0.01));
  });

  test('other files are refused', () {
    file.writeAsStringSync('ID3 and the rest of a song');

    expect(RecordingReader.open(file.path), throwsFormatException);
  });
}

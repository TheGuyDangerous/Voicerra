import 'dart:io';
import 'dart:isolate';
import 'dart:math';

import 'package:voicerra/models/wav_header.dart';
import 'package:voicerra/services/speech/wav_samples.dart';
import 'package:voicerra/utils/voice/loudness.dart';

const int _count = 90;
const int _mostFrames = 4096;

Future<List<double>> levelsOfFile(String path) =>
    Isolate.run(() => _levels(path));

Future<List<double>> _levels(String path) async {
  final file = await File(path).open();
  try {
    final header = await WavHeader.read(file);
    final frames = header.audioLength ~/ header.frameSize;
    final step = max(frames ~/ _count, 1);
    final levels = <double>[];
    for (int frame = 0; frame + step <= frames; frame += step) {
      await file.setPosition(header.audioStart + frame * header.frameSize);
      final audio = await file.read(min(step, _mostFrames) * header.frameSize);
      levels.add(loudnessOf(monoSamples(audio, header)));
    }
    final loudest = levels.fold(1e-6, max);
    return [for (final level in levels) level / loudest];
  } finally {
    await file.close();
  }
}

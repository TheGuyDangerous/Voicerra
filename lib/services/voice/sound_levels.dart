import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:voicerra/services/voice/sound_file.dart';

Future<List<double>> levelsOfFile(String path) =>
    Isolate.run(() async => levelsOf((await readSound(path)).samples));

List<double> levelsOf(Float32List samples, {int count = 90}) {
  final size = max(samples.length ~/ count, 1);
  final levels = <double>[];
  for (int start = 0; start + size <= samples.length; start += size) {
    double power = 0;
    for (int i = start; i < start + size; i++) {
      power += samples[i] * samples[i];
    }
    levels.add(sqrt(power / size));
  }
  final loudest = levels.fold(1e-6, max);
  return [for (final level in levels) level / loudest];
}

import 'dart:math';
import 'dart:typed_data';

const double _wanted = 0.1;
const double _loudest = 0.95;

double loudnessOf(Iterable<double> samples) {
  if (samples.isEmpty) return 0;
  final power = samples.fold(0.0, (sum, sample) => sum + sample * sample);
  return sqrt(power / samples.length);
}

Float32List evenLoudness(Float32List samples) {
  double power = 0;
  double peak = 0;
  int loud = 0;
  for (final sample in samples) {
    final level = sample.abs();
    if (level > 0.01) {
      power += sample * sample;
      loud++;
    }
    if (level > peak) peak = level;
  }
  if (loud == 0) return samples;
  final factor = min(_wanted / sqrt(power / loud), _loudest / peak);
  final even = Float32List(samples.length);
  for (int index = 0; index < samples.length; index++) {
    even[index] = samples[index] * factor;
  }
  return even;
}

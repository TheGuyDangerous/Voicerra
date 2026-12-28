import 'dart:math';
import 'dart:typed_data';

const double _wanted = 0.1;
const double _loudest = 0.95;

Float32List evenLoudness(Float32List samples) {
  final loud = samples.where((sample) => sample.abs() > 0.01);
  if (loud.isEmpty) return samples;
  final power = loud.fold(0.0, (sum, sample) => sum + sample * sample);
  final peak = samples.fold(0.0, (most, sample) => max(most, sample.abs()));
  final factor = min(_wanted / sqrt(power / loud.length), _loudest / peak);
  return Float32List.fromList([for (final s in samples) s * factor]);
}

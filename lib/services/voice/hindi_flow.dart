import 'dart:math';
import 'dart:typed_data';

import 'package:voicerra/services/voice/onnx/onnx_session.dart';
import 'package:voicerra/services/voice/onnx/onnx_tensor.dart';

class HindiFlow {
  static const int frameSize = 32;
  static const int _steps = 2;
  static const double _temperature = 0.3;

  final OnnxSession _session;

  const HindiFlow(this._session);

  List<double> shape(Float32List condition, Random random) {
    final onnx = _session.onnx;
    final spread = sqrt(_temperature);
    var frame = List.generate(frameSize, (_) => _normal(random) * spread);
    for (int step = 0; step < _steps; step++) {
      final inputs = [
        OnnxTensor.floats(onnx, [condition.length], condition),
        OnnxTensor.floats(onnx, [1, 1], [step / _steps]),
        OnnxTensor.floats(onnx, [1, 1], [(step + 1) / _steps]),
        OnnxTensor.floats(onnx, [1, frameSize], frame),
      ];
      final way = _session.run(inputs).single;
      final floats = way.floats;
      frame = [
        for (int i = 0; i < frameSize; i++) frame[i] + floats[i] / _steps,
      ];
      for (final tensor in [...inputs, way]) {
        tensor.close();
      }
    }
    return frame;
  }

  double _normal(Random random) {
    final radius = sqrt(-2 * log(1 - random.nextDouble()));
    return radius * cos(2 * pi * random.nextDouble());
  }

  void close() => _session.close();
}

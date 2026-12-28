import 'package:voicerra/services/voice/onnx/onnx_session.dart';
import 'package:voicerra/services/voice/onnx/onnx_state.dart';
import 'package:voicerra/services/voice/onnx/onnx_tensor.dart';

class StatefulSession {
  final OnnxSession _session;
  final int _inputs;
  List<OnnxTensor> _state = [];
  List<OnnxTensor> _start = [];

  StatefulSession(this._session, {required this._inputs});

  void clear() {
    _forget(_state);
    if (!identical(_start, _state)) _forget(_start);
    _start = _state = emptyState(_session, firstInput: _inputs);
  }

  void keepStart() {
    if (!identical(_start, _state)) _forget(_start);
    _start = _state;
  }

  void goToStart() {
    if (!identical(_start, _state)) _forget(_state);
    _state = _start;
  }

  List<OnnxTensor> run(List<OnnxTensor> inputs) {
    final results = _session.run([...inputs, ..._state]);
    final split = results.length - _state.length;
    if (!identical(_start, _state)) _forget(_state);
    _state = results.sublist(split);
    _forget(inputs);
    return results.sublist(0, split);
  }

  void close() {
    if (!identical(_start, _state)) _forget(_state);
    _forget(_start);
    _session.close();
  }

  void _forget(List<OnnxTensor> tensors) {
    for (final tensor in tensors) {
      tensor.close();
    }
  }
}

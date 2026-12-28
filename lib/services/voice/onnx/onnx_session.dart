import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:voicerra/services/voice/onnx/onnx.dart';
import 'package:voicerra/services/voice/onnx/onnx_calls.dart';
import 'package:voicerra/services/voice/onnx/onnx_tensor.dart';
import 'package:voicerra/services/voice/onnx/onnx_types.dart';
import 'package:voicerra/services/voice/onnx/session_loader.dart';

typedef _Run = Handle Function(
  Handle,
  Handle,
  HandleOut,
  HandleOut,
  int,
  HandleOut,
  int,
  HandleOut,
);

class OnnxSession {
  final Onnx onnx;
  final Handle handle;
  final HandleOut _inputs;
  final HandleOut _outputs;
  final int outputCount;
  final _Run _run;

  OnnxSession(Onnx onnx, String path)
    : this._(onnx, SessionLoader(onnx).load(path));

  OnnxSession._(this.onnx, this.handle)
    : outputCount = onnx.numberOf(OnnxCalls.outputCount, handle),
      _inputs = SessionLoader(onnx)
          .names(handle, OnnxCalls.inputCount, OnnxCalls.inputName),
      _outputs = SessionLoader(onnx)
          .names(handle, OnnxCalls.outputCount, OnnxCalls.outputName),
      _run = onnx
          .call(OnnxCalls.run)
          .cast<
            NativeFunction<
              Handle Function(
                Handle,
                Handle,
                HandleOut,
                HandleOut,
                Size,
                HandleOut,
                Size,
                HandleOut,
              )
            >
          >()
          .asFunction();

  List<OnnxTensor> run(List<OnnxTensor> inputs) {
    return using((arena) {
      final given = arena<Handle>(inputs.length);
      for (final (index, tensor) in inputs.indexed) {
        given[index] = tensor.handle;
      }
      final made = arena<Handle>(outputCount);
      for (int index = 0; index < outputCount; index++) {
        made[index] = nullptr;
      }
      onnx.check(
        _run(
          handle,
          nullptr,
          _inputs,
          given,
          inputs.length,
          _outputs,
          outputCount,
          made,
        ),
      );
      return [
        for (int index = 0; index < outputCount; index++)
          OnnxTensor(onnx, made[index]),
      ];
    });
  }

  void close() {
    onnx.release(OnnxCalls.releaseSession, handle);
    calloc.free(_inputs);
    calloc.free(_outputs);
  }
}

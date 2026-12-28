import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:voicerra/services/voice/onnx/onnx_calls.dart';
import 'package:voicerra/services/voice/onnx/onnx_session.dart';
import 'package:voicerra/services/voice/onnx/onnx_tensor.dart';
import 'package:voicerra/services/voice/onnx/onnx_types.dart';

List<OnnxTensor> emptyState(OnnxSession session, {required int firstInput}) {
  final count = session.onnx.numberOf(OnnxCalls.inputCount, session.handle);
  return [
    for (int index = firstInput; index < count; index++)
      _emptyInput(session, index),
  ];
}

OnnxTensor _emptyInput(OnnxSession session, int index) {
  final onnx = session.onnx;
  final readType = onnx
      .call(OnnxCalls.inputType)
      .cast<NativeFunction<Handle Function(Handle, Size, HandleOut)>>()
      .asFunction<Handle Function(Handle, int, HandleOut)>();
  final readShape = onnx
      .call(OnnxCalls.dimensions)
      .cast<NativeFunction<Handle Function(Handle, Pointer<Int64>, Size)>>()
      .asFunction<Handle Function(Handle, Pointer<Int64>, int)>();
  final info = onnx.make((out) => readType(session.handle, index, out));
  final tensor = onnx.handleOf(OnnxCalls.tensorTypeOf, info);
  final type = OnnxType.of(onnx.numberOf(OnnxCalls.elementType, tensor));
  final sides = onnx.numberOf(OnnxCalls.dimensionCount, tensor);
  final shape = using((arena) {
    final out = arena<Int64>(sides);
    onnx.check(readShape(tensor, out, sides));
    return out.asTypedList(sides).toList();
  });
  onnx.release(OnnxCalls.releaseType, info);
  return OnnxTensor.empty(onnx, type, shape);
}

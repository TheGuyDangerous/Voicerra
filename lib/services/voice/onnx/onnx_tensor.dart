import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:voicerra/services/voice/onnx/onnx.dart';
import 'package:voicerra/services/voice/onnx/onnx_calls.dart';
import 'package:voicerra/services/voice/onnx/onnx_types.dart';

class OnnxTensor {
  final Onnx _onnx;
  final Handle handle;

  const OnnxTensor(this._onnx, this.handle);

  factory OnnxTensor.empty(Onnx onnx, OnnxType type, List<int> shape) {
    final create = onnx
        .call(OnnxCalls.createTensor)
        .cast<
          NativeFunction<
            Handle Function(Handle, Pointer<Int64>, Size, Int32, HandleOut)
          >
        >()
        .asFunction<
          Handle Function(Handle, Pointer<Int64>, int, int, HandleOut)
        >();
    final handle = using((arena) {
      final sizes = arena<Int64>(shape.length);
      sizes.asTypedList(shape.length).setAll(0, shape);
      return onnx.make(
        (out) => create(onnx.allocator, sizes, shape.length, type.id, out),
      );
    });
    final tensor = OnnxTensor(onnx, handle);
    final bytes = shape.fold(type.bytes, (size, side) => size * side);
    if (bytes > 0) {
      tensor._data.cast<Uint8>().asTypedList(bytes).fillRange(0, bytes, 0);
    }
    return tensor;
  }

  factory OnnxTensor.floats(Onnx onnx, List<int> shape, List<double> values) {
    final tensor = OnnxTensor.empty(onnx, OnnxType.float32, shape);
    if (values.isNotEmpty) tensor.floats.setAll(0, values);
    return tensor;
  }

  factory OnnxTensor.numbers(Onnx onnx, List<int> values) {
    final shape = [1, values.length];
    final tensor = OnnxTensor.empty(onnx, OnnxType.int64, shape);
    tensor._data.cast<Int64>().asTypedList(values.length).setAll(0, values);
    return tensor;
  }

  Float32List get floats => _data.cast<Float>().asTypedList(_length);

  void close() => _onnx.release(OnnxCalls.releaseTensor, handle);

  Handle get _data => _onnx.handleOf(OnnxCalls.tensorData, handle);

  int get _length {
    final info = _onnx.handleOf(OnnxCalls.tensorInfo, handle);
    final length = _onnx.numberOf(OnnxCalls.elementCount, info);
    _onnx.release(OnnxCalls.releaseTensorInfo, info);
    return length;
  }
}

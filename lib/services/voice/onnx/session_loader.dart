import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:voicerra/services/voice/onnx/onnx.dart';
import 'package:voicerra/services/voice/onnx/onnx_calls.dart';
import 'package:voicerra/services/voice/onnx/onnx_types.dart';

class SessionLoader {
  static const int _threads = 4;

  final Onnx onnx;

  const SessionLoader(this.onnx);

  Handle load(String path) {
    final create = onnx
        .call(OnnxCalls.createSession)
        .cast<
          NativeFunction<
            Handle Function(Handle, Pointer<Utf8>, Handle, HandleOut)
          >
        >()
        .asFunction<
          Handle Function(Handle, Pointer<Utf8>, Handle, HandleOut)
        >();
    final options = _options();
    return using((arena) {
      final file = path.toNativeUtf8(allocator: arena);
      return onnx.make((out) => create(onnx.environment, file, options, out));
    });
  }

  HandleOut names(Handle session, int countCall, int nameCall) {
    final count = onnx.numberOf(countCall, session);
    final read = onnx
        .call(nameCall)
        .cast<
          NativeFunction<Handle Function(Handle, Size, Handle, HandleOut)>
        >()
        .asFunction<Handle Function(Handle, int, Handle, HandleOut)>();
    final names = calloc<Handle>(count);
    for (int index = 0; index < count; index++) {
      onnx.check(read(session, index, onnx.allocator, names + index));
    }
    return names;
  }

  Handle _options() {
    final options = onnx.make(
      onnx
          .call(OnnxCalls.createOptions)
          .cast<NativeFunction<Handle Function(HandleOut)>>()
          .asFunction<Handle Function(HandleOut)>(),
    );
    final setThreads = onnx
        .call(OnnxCalls.setThreads)
        .cast<NativeFunction<Handle Function(Handle, Int32)>>()
        .asFunction<Handle Function(Handle, int)>();
    onnx.check(setThreads(options, _threads));
    return options;
  }
}

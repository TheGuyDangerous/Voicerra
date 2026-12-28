import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:voicerra/services/voice/onnx/onnx_calls.dart';
import 'package:voicerra/services/voice/onnx/onnx_types.dart';

class Onnx {
  final HandleOut _api;
  final Pointer<Utf8> _name = 'voicerra'.toNativeUtf8();
  late final Handle environment = make(
    (out) =>
        call(OnnxCalls.createEnvironment)
            .cast<
              NativeFunction<Handle Function(Int32, Pointer<Utf8>, HandleOut)>
            >()
            .asFunction<Handle Function(int, Pointer<Utf8>, HandleOut)>()(
          3,
          _name,
          out,
        ),
  );
  late final Handle allocator = make(
    call(OnnxCalls.allocator)
        .cast<NativeFunction<Handle Function(HandleOut)>>()
        .asFunction<Handle Function(HandleOut)>(),
  );

  Onnx(String library)
    : _api = DynamicLibrary.open(library)
          .lookupFunction<
            Pointer<OnnxApiBase> Function(),
            Pointer<OnnxApiBase> Function()
          >('OrtGetApiBase')()
          .ref
          .getApi
          .asFunction<HandleOut Function(int)>()(OnnxCalls.apiVersion);

  Handle call(int index) => _api[index];

  Handle make(Handle Function(HandleOut out) create) {
    return using((arena) {
      final out = arena<Handle>();
      check(create(out));
      return out.value;
    });
  }

  Handle handleOf(int index, Handle owner) {
    final read = call(index)
        .cast<NativeFunction<Handle Function(Handle, HandleOut)>>()
        .asFunction<Handle Function(Handle, HandleOut)>();
    return make((out) => read(owner, out));
  }

  int numberOf(int index, Handle owner) {
    final read = call(index)
        .cast<NativeFunction<Handle Function(Handle, Pointer<Size>)>>()
        .asFunction<Handle Function(Handle, Pointer<Size>)>();
    return using((arena) {
      final out = arena<Size>()..value = 0;
      check(read(owner, out));
      return out.value;
    });
  }

  void release(int index, Handle owner) =>
      call(index)
          .cast<NativeFunction<Void Function(Handle)>>()
          .asFunction<void Function(Handle)>()(owner);

  void check(Handle status) {
    if (status == nullptr) return;
    final message = call(OnnxCalls.errorMessage)
        .cast<NativeFunction<Pointer<Utf8> Function(Handle)>>()
        .asFunction<Pointer<Utf8> Function(Handle)>()(status)
        .toDartString();
    release(OnnxCalls.releaseStatus, status);
    throw StateError(message);
  }

  void close() {
    release(OnnxCalls.releaseEnvironment, environment);
    malloc.free(_name);
  }
}

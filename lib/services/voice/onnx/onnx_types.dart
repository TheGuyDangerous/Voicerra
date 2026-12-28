import 'dart:ffi';

typedef Handle = Pointer<Void>;
typedef HandleOut = Pointer<Pointer<Void>>;

final class OnnxApiBase extends Struct {
  external Pointer<NativeFunction<HandleOut Function(Uint32)>> getApi;
}

enum OnnxType {
  float32(1, 4),
  int64(7, 8),
  bool8(9, 1),
  float16(10, 2);

  final int id;
  final int bytes;

  const OnnxType(this.id, this.bytes);

  static OnnxType of(int id) => values.firstWhere((type) => type.id == id);
}

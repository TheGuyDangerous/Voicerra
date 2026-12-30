import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:voicerra/models/tiny_word.dart';

typedef TinyResult = ({List<TinyWord> done, List<TinyWord> open});

abstract interface class TinyStream {
  TinyResult hear(Float32List samples);
  TinyResult finish();
  void close();
}

T withSamples<T>(Float32List samples, T Function(Pointer<Float> data) use) {
  return using((memory) {
    final data = memory<Float>(samples.length);
    data.asTypedList(samples.length).setAll(0, samples);
    return use(data);
  });
}

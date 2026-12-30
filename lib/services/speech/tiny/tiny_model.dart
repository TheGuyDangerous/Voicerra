import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:voicerra/services/models/tiny_pack.dart';
import 'package:voicerra/services/speech/tiny/tiny_bindings.dart';

class TinyModel {
  static const int _threads = 2;
  static const int _errorBytes = 512;

  final TinyHandle handle;

  TinyModel._(this.handle);

  static TinyModel load(String folder) {
    final speech = _unpack('$folder/$tinyModelFile');
    final voice = _unpack('$folder/$tinyVoiceFile');
    final handle = using((memory) {
      return open(
        (error, bytes) => tinyLoad(
          _copy(speech, memory),
          speech.length,
          _copy(voice, memory),
          voice.length,
          error,
          bytes,
        ),
      );
    });
    tinySetThreads(handle, _threads);
    return TinyModel._(handle);
  }

  static TinyHandle open(TinyHandle Function(TinyText error, int bytes) make) {
    return using((memory) {
      final error = memory<Uint8>(_errorBytes).cast<Utf8>();
      final handle = make(error, _errorBytes);
      if (handle == nullptr) throw StateError(error.toDartString());
      return handle;
    });
  }

  void close() => tinyFree(handle);

  static Uint8List _unpack(String path) =>
      Uint8List.fromList(gzip.decode(File(path).readAsBytesSync()));

  static Pointer<Uint8> _copy(Uint8List bytes, Allocator memory) =>
      memory<Uint8>(bytes.length)..asTypedList(bytes.length).setAll(0, bytes);
}

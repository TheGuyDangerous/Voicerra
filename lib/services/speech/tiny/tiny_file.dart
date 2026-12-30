import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:voicerra/models/tiny_word.dart';
import 'package:voicerra/services/speech/tiny/tiny_bindings.dart';
import 'package:voicerra/services/speech/tiny/tiny_file_bindings.dart';
import 'package:voicerra/services/speech/tiny/tiny_model.dart';
import 'package:voicerra/services/speech/tiny/tiny_stream.dart';

class TinyFile implements TinyStream {
  final TinyHandle _file;

  TinyFile(TinyModel model, String language)
    : _file = using((memory) {
        final code = language.toNativeUtf8(allocator: memory);
        return TinyModel.open(
          (error, bytes) => tinyFileNew(model.handle, code, 0, error, bytes),
        );
      });

  @override
  TinyResult hear(Float32List samples) {
    withSamples(samples, (data) => tinyFilePush(_file, data, samples.length));
    return _read();
  }

  @override
  TinyResult finish() {
    tinyFileFinish(_file);
    return _read();
  }

  @override
  void close() => tinyFileFree(_file);

  TinyResult _read() {
    final done = <TinyWord>[];
    while (true) {
      final words = tinyFileNext(_file);
      if (words == nullptr) return (done: done, open: const []);
      done.addAll(tinyWordsOf(jsonDecode(words.toDartString())));
    }
  }
}

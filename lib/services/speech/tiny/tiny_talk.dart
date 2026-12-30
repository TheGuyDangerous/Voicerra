import 'dart:convert';
import 'dart:ffi';
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:voicerra/models/tiny_word.dart';
import 'package:voicerra/services/speech/tiny/tiny_bindings.dart';
import 'package:voicerra/services/speech/tiny/tiny_model.dart';
import 'package:voicerra/services/speech/tiny/tiny_stream.dart';

class TinyTalk implements TinyStream {
  final TinyHandle _session;
  List<TinyWord> _open = [];

  TinyTalk(TinyModel model, String language)
    : _session = using((memory) {
        final code = language.toNativeUtf8(allocator: memory);
        return TinyModel.open(
          (error, bytes) =>
              tinySessionNew(model.handle, code, nullptr, 0, 1, error, bytes),
        );
      });

  @override
  TinyResult hear(Float32List samples) => _read(
    withSamples(
      samples,
      (data) => tinySessionPush(_session, data, samples.length),
    ),
  );

  @override
  TinyResult finish() => _read(tinySessionFinish(_session));

  @override
  void close() => tinySessionFree(_session);

  TinyResult _read(TinyText answer) {
    final done = <TinyWord>[];
    for (final event in jsonDecode(answer.toDartString()) as List) {
      final {'type': type as String} = event as Map;
      if (type == 'commit') done.addAll(tinyWordsOf(event['words']));
      if (type == 'commit') _open = [];
      if (type != 'partial') continue;
      _open = [...tinyWordsOf(event['open']), ...tinyWordsOf(event['tail'])];
    }
    return (done: done, open: _open);
  }
}

@DefaultAsset('package:voicerra/tinyasr')
library;

import 'dart:ffi';

import 'package:voicerra/services/speech/tiny/tiny_bindings.dart';

@Native<TinyHandle Function(TinyHandle, TinyText, Uint32, TinyText, Size)>(
  symbol: 'tinyasr_file_new',
)
external TinyHandle tinyFileNew(
  TinyHandle model,
  TinyText language,
  int beam,
  TinyText error,
  int errorBytes,
);

@Native<Void Function(TinyHandle, Pointer<Float>, Size)>(
  symbol: 'tinyasr_file_push',
)
external void tinyFilePush(TinyHandle file, Pointer<Float> samples, int count);

@Native<Void Function(TinyHandle)>(symbol: 'tinyasr_file_finish')
external void tinyFileFinish(TinyHandle file);

@Native<TinyText Function(TinyHandle)>(symbol: 'tinyasr_file_next')
external TinyText tinyFileNext(TinyHandle file);

@Native<Void Function(TinyHandle)>(symbol: 'tinyasr_file_free')
external void tinyFileFree(TinyHandle file);

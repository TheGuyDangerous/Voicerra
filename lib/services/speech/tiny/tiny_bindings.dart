@DefaultAsset('package:voicerra/tinyasr')
library;

import 'dart:ffi';

import 'package:ffi/ffi.dart';

typedef TinyHandle = Pointer<Void>;
typedef TinyText = Pointer<Utf8>;

@Native<
  TinyHandle Function(
    Pointer<Uint8>,
    Size,
    Pointer<Uint8>,
    Size,
    TinyText,
    Size,
  )
>(symbol: 'tinyasr_load')
external TinyHandle tinyLoad(
  Pointer<Uint8> speech,
  int speechBytes,
  Pointer<Uint8> voice,
  int voiceBytes,
  TinyText error,
  int errorBytes,
);

@Native<Void Function(TinyHandle)>(symbol: 'tinyasr_free')
external void tinyFree(TinyHandle model);

@Native<Void Function(TinyHandle, Uint32)>(symbol: 'tinyasr_set_threads')
external void tinySetThreads(TinyHandle model, int threads);

@Native<
  TinyHandle Function(
    TinyHandle,
    TinyText,
    Pointer<Void>,
    Uint32,
    Int,
    TinyText,
    Size,
  )
>(symbol: 'tinyasr_session_new')
external TinyHandle tinySessionNew(
  TinyHandle model,
  TinyText language,
  Pointer<Void> clock,
  int beam,
  int savesPower,
  TinyText error,
  int errorBytes,
);

@Native<TinyText Function(TinyHandle, Pointer<Float>, Size)>(
  symbol: 'tinyasr_session_push',
)
external TinyText tinySessionPush(
  TinyHandle session,
  Pointer<Float> samples,
  int count,
);

@Native<TinyText Function(TinyHandle)>(symbol: 'tinyasr_session_finish')
external TinyText tinySessionFinish(TinyHandle session);

@Native<Void Function(TinyHandle)>(symbol: 'tinyasr_session_free')
external void tinySessionFree(TinyHandle session);

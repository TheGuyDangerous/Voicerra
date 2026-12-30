import 'dart:typed_data';

import 'package:voicerra/models/speech_update.dart';

abstract interface class SoundDecoder {
  SpeechUpdate hear(Float32List samples);
  SpeechUpdate finish();
  void close();
}

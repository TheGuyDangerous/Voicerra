import 'dart:math';
import 'dart:typed_data';

import 'package:voicerra/models/sound.dart';
import 'package:voicerra/models/voice_line.dart';
import 'package:voicerra/services/voice/hindi_flow.dart';
import 'package:voicerra/services/voice/hindi_model.dart';
import 'package:voicerra/services/voice/hindi_text.dart';
import 'package:voicerra/services/voice/sound_file.dart';
import 'package:voicerra/services/voice/voice_reader.dart';

class HindiReader implements VoiceReader {
  static const int rate = 24000;
  static const int _mostFrames = 400;
  static const int _framesAtOnce = 8;
  static const int _framesAfterEnd = 3;
  static const double _end = -1;

  final HindiModel _model;
  String _sample = '';

  HindiReader(String folder, {required String library})
    : _model = HindiModel(folder, library: library);

  @override
  Future<Sound> read(VoiceLine line) async {
    final sample = line.voice.samplePath;
    if (sample != _sample) {
      _model.hearVoice((await readVoiceSample(sample, seconds: 10)).samples);
      _sample = sample;
    }
    _model.takeText(plainHindi(line.text));
    return Sound(_speak(Random(7)), rate);
  }

  Float32List _speak(Random random) {
    final audio = <double>[];
    final waiting = <double>[];
    var frame = List.filled(HindiFlow.frameSize, double.nan);
    int? end;
    for (int index = 0; index < _mostFrames; index++) {
      final (condition, ending) = _model.next(frame);
      if (ending > _end) end ??= index;
      if (end != null && index >= end + _framesAfterEnd) break;
      frame = _model.flow.shape(condition, random);
      waiting.addAll(frame);
      if (waiting.length < _framesAtOnce * HindiFlow.frameSize) continue;
      audio.addAll(_model.soundOf(waiting));
      waiting.clear();
    }
    if (waiting.isNotEmpty) audio.addAll(_model.soundOf(waiting));
    return Float32List.fromList(audio);
  }

  @override
  void close() => _model.close();
}

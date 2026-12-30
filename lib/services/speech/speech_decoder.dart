import 'dart:typed_data';

import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/audio_windows.dart';
import 'package:voicerra/services/speech/decoded_text.dart';
import 'package:voicerra/services/speech/live_recognizer.dart';
import 'package:voicerra/services/speech/sound_decoder.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/voice_detector.dart';

class SpeechDecoder implements SoundDecoder {
  static const int _sleepAfter = speechRate * 8;
  static const int _leadWindows = speechRate * 4 ~/ AudioWindows.size;

  final LiveRecognizer recognizer;
  final VoiceDetector detector;
  final DecodedText _text;
  final AudioWindows _windows = AudioWindows();
  final List<Float32List> _lead = [];
  bool _isAsleep = false;
  int _heard = 0;

  SpeechDecoder({
    required this.recognizer,
    required this.detector,
    String language = '',
  }) : _text = DecodedText(language);

  @override
  SpeechUpdate hear(Float32List samples) {
    _windows.cut(samples).forEach(_hearWindow);
    if (!_isAsleep) _text.read(recognizer.text, _heard);
    return _text.update(_heard);
  }

  @override
  SpeechUpdate finish() {
    if (!_isAsleep) {
      recognizer.hear(_windows.rest);
      recognizer.finish();
      _endPiece();
    }
    return _text.update(_heard);
  }

  @override
  void close() {
    recognizer.close();
    detector.close();
  }

  void _hearWindow(Float32List samples) {
    final hasVoice = detector.hearsVoice(samples);
    _heard += samples.length;
    if (hasVoice) _text.hearVoice(from: _heard - samples.length, to: _heard);
    if (_isAsleep) {
      _lead.add(samples);
      if (_lead.length > _leadWindows) _lead.removeAt(0);
      if (!hasVoice) return;
      _isAsleep = false;
      _lead.forEach(recognizer.hear);
      _lead.clear();
      return;
    }
    recognizer.hear(samples);
    if (recognizer.isAtEnd) _endPiece();
    if (_heard - _text.lastVoice < _sleepAfter) return;
    _endPiece();
    _isAsleep = true;
  }

  void _endPiece() {
    _text.read(recognizer.text, _heard);
    _text.endPiece(_heard);
    recognizer.reset();
  }
}

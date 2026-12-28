import 'dart:math';
import 'dart:typed_data';

import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/audio_windows.dart';
import 'package:voicerra/services/speech/live_recognizer.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/voice_detector.dart';

class SpeechDecoder {
  static const int _sleepAfter = speechRate * 8;
  static const int _leadWindows = speechRate * 4 ~/ AudioWindows.size;

  final LiveRecognizer recognizer;
  final VoiceDetector detector;
  final AudioWindows _windows = AudioWindows();
  final List<Float32List> _lead = [];
  final List<SpeechPiece> _pieces = [];
  String _text = '';
  bool _isAsleep = false;
  int _heard = 0;
  int _lastVoice = 0;
  int? _start;

  SpeechDecoder({required this.recognizer, required this.detector});

  SpeechUpdate hear(Float32List samples) {
    _windows.cut(samples).forEach(_hearWindow);
    if (!_isAsleep) _readText();
    return _update();
  }

  SpeechUpdate finish() {
    if (!_isAsleep) {
      recognizer.hear(_windows.rest);
      recognizer.finish();
      _endPiece();
    }
    return _update();
  }

  void close() {
    recognizer.close();
    detector.close();
  }

  void _hearWindow(Float32List samples) {
    final hasVoice = detector.hearsVoice(samples);
    _heard += samples.length;
    if (hasVoice) {
      _lastVoice = _heard;
      _start ??= _heard - samples.length;
    }
    if (_isAsleep) {
      _lead.add(samples);
      if (_lead.length > _leadWindows) _lead.removeAt(0);
      if (hasVoice) _wakeUp();
      return;
    }
    recognizer.hear(samples);
    if (recognizer.isAtEnd) _endPiece();
    if (_heard - _lastVoice < _sleepAfter) return;
    _endPiece();
    _isAsleep = true;
  }

  void _wakeUp() {
    _isAsleep = false;
    _lead.forEach(recognizer.hear);
    _lead.clear();
  }

  void _readText() {
    final text = recognizer.text;
    if (text == _text) return;
    _text = text;
    _lastVoice = _heard;
    if (text.isNotEmpty) {
      _start = min(_start ?? _heard, max(0, _heard - speechRate));
    }
  }

  void _endPiece() {
    _readText();
    if (_text.isNotEmpty) {
      final start = speechTime(_start ?? _heard);
      final end = speechTime(_lastVoice);
      _pieces.add(SpeechPiece(text: _text, start: start, end: end));
    }
    recognizer.reset();
    _text = '';
    _start = null;
  }

  SpeechUpdate _update() {
    final update = SpeechUpdate(
      position: speechTime(_heard),
      text: _text,
      pieces: List.of(_pieces),
    );
    _pieces.clear();
    return update;
  }
}

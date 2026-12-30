import 'dart:math';

import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/language_tags.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/spoken_part.dart';
import 'package:voicerra/services/speech/spoken_parts.dart';

class DecodedText {
  final String language;
  List<SpeechPiece> _pieces = [];
  List<SpokenPart> _parts = [];
  String _text = '';
  int? _start;
  int lastVoice = 0;

  DecodedText(this.language);

  void hearVoice({required int from, required int to}) {
    lastVoice = to;
    _start ??= from;
  }

  void read(String text, int heard) {
    if (text == _text) return;
    _text = text;
    _parts = language.isEmpty
        ? spokenParts(text)
        : [SpokenPart(withoutTags(text), language)];
    lastVoice = heard;
    _start = min(_start ?? heard, max(0, heard - speechRate));
  }

  void endPiece(int heard) {
    final start = _start ?? heard;
    final letters = _parts.fold(0, (sum, part) => sum + part.text.length);
    int before = 0;
    for (final part in _parts) {
      if (part.text.isEmpty) continue;
      final from = start + (lastVoice - start) * before ~/ letters;
      before += part.text.length;
      final to = start + (lastVoice - start) * before ~/ letters;
      _pieces.add(
        SpeechPiece(
          text: part.text,
          start: speechTime(from),
          end: speechTime(to),
          language: part.language,
        ),
      );
    }
    _text = '';
    _parts = [];
    _start = null;
  }

  SpeechUpdate update(int heard) {
    final pieces = _pieces;
    _pieces = [];
    return SpeechUpdate(
      position: speechTime(heard),
      text: withoutTags(_text),
      language: _parts.isEmpty ? language : _parts.last.language,
      pieces: pieces,
    );
  }
}

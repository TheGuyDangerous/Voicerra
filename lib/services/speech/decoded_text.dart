import 'dart:math';

import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/language_tags.dart';
import 'package:voicerra/services/speech/speech_audio.dart';

class DecodedText {
  final String language;
  List<SpeechPiece> _pieces = [];
  String _text = '';
  int? _start;
  int lastVoice = 0;

  DecodedText(this.language);

  String get _language => language.isEmpty ? foundLanguage(_text) : language;

  void hearVoice({required int from, required int to}) {
    lastVoice = to;
    _start ??= from;
  }

  void read(String text, int heard) {
    if (text == _text) return;
    _text = text;
    lastVoice = heard;
    _start = min(_start ?? heard, max(0, heard - speechRate));
  }

  void endPiece(int heard) {
    final text = withoutTags(_text);
    if (text.isNotEmpty) {
      _pieces.add(
        SpeechPiece(
          text: text,
          start: speechTime(_start ?? heard),
          end: speechTime(lastVoice),
          language: _language,
        ),
      );
    }
    _text = '';
    _start = null;
  }

  SpeechUpdate update(int heard) {
    final pieces = _pieces;
    _pieces = [];
    return SpeechUpdate(
      position: speechTime(heard),
      text: withoutTags(_text),
      language: _language,
      pieces: pieces,
    );
  }
}

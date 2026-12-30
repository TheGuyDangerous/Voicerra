import 'dart:typed_data';

import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/sound_decoder.dart';
import 'package:voicerra/services/speech/speech_audio.dart';
import 'package:voicerra/services/speech/tiny/tiny_sentences.dart';
import 'package:voicerra/services/speech/tiny/tiny_stream.dart';
import 'package:voicerra/utils/hinglish/hinglish.dart';

class TinyDecoder implements SoundDecoder {
  final TinyStream _stream;
  final TinySentences _sentences;
  int _heard = 0;

  TinyDecoder(this._stream, String language)
    : _sentences = TinySentences(
        language,
        language == hinglishLanguage.code ? hinglish : (text) => text,
      );

  @override
  SpeechUpdate hear(Float32List samples) {
    _heard += samples.length;
    final (:done, :open) = _stream.hear(samples);
    return _update(_sentences.add(done), _sentences.textWith(open));
  }

  @override
  SpeechUpdate finish() {
    final (:done, open: _) = _stream.finish();
    return _update([..._sentences.add(done), ..._sentences.end()], '');
  }

  @override
  void close() => _stream.close();

  SpeechUpdate _update(List<SpeechPiece> pieces, String text) {
    return SpeechUpdate(
      position: speechTime(_heard),
      text: text,
      language: _sentences.language,
      pieces: pieces,
    );
  }
}

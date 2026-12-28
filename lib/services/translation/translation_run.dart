import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_stop.dart';
import 'package:voicerra/services/texts/translations.dart';
import 'package:voicerra/services/translation/gpu_rest.dart';
import 'package:voicerra/services/translation/translate_piece.dart';
import 'package:voicerra/services/translation/translation_engine.dart';
import 'package:voicerra/utils/screen_awake.dart';

class TranslationRun {
  final TranslationEngine engine;
  final Translations store;
  final int text;
  final List<SpeechPiece> pieces;
  final SpokenLanguage language;
  final void Function(Map<int, String> words) onWords;
  TranslationStop _piece = TranslationStop();
  bool _isStopped = false;

  TranslationRun({
    required this.engine,
    required this.store,
    required this.text,
    required this.pieces,
    required this.language,
    required this.onWords,
  });

  Future<void> start() async {
    final done = await store.read(text, language.code);
    if (_isStopped) return;
    onWords(done);
    keepScreenOn(this, isNeeded: true);
    final rest = GpuRest(onStart: () => _piece.stop());
    try {
      for (final (number, piece) in pieces.indexed) {
        if (done.containsKey(number)) continue;
        final words = await _translate(piece.text, rest);
        if (words == null) return;
        await store.save(
          text,
          language.code,
          number,
          original: piece.text,
          words: words,
        );
        if (_isStopped) return;
        onWords({number: words});
      }
    } finally {
      rest.dispose();
      keepScreenOn(this, isNeeded: false);
    }
  }

  void stop() {
    _isStopped = true;
    _piece.stop();
    keepScreenOn(this, isNeeded: false);
  }

  Future<String?> _translate(String words, GpuRest rest) async {
    while (true) {
      await rest.over;
      if (_isStopped) return null;
      final stop = _piece = TranslationStop();
      final done = await translatePiece(
        engine,
        words,
        to: language,
        stop: stop,
      );
      if (done != null || _isStopped) return done;
    }
  }
}

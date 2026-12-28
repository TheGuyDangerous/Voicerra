import 'package:flutter/foundation.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/services/texts/translations.dart';
import 'package:voicerra/services/translation/translated_pieces.dart';
import 'package:voicerra/services/translation/translation_engine.dart';
import 'package:voicerra/services/translation/translation_run.dart';

class TextTranslation with ChangeNotifier {
  static const String failed = 'The translation stopped. Please try again.';

  final int text;
  final List<SpeechPiece> original;
  final Translations store;
  final TranslationEngine engine;
  final Map<int, String> _words = {};
  List<SpokenLanguage> started = [];
  SpokenLanguage? language;
  bool isShown = false;
  String? error;
  TranslationRun? _run;
  bool _isDisposed = false;

  TextTranslation({
    required this.text,
    required this.original,
    required this.store,
    required this.engine,
  });

  int get done => _words.length;
  int get total => original.length;
  bool get isWorking => _run != null;
  bool get isComplete => language != null && done == total;
  List<SpeechPiece> get pieces => isShown
      ? translatedPieces(original, _words, language: language!.code)
      : original;

  Future<void> load() async {
    final codes = await store.languagesOf(text);
    if (_isDisposed) return;
    started = [
      for (final language in translationLanguages)
        if (codes.contains(language.code)) language,
    ];
    notifyListeners();
  }

  Future<void> choose(SpokenLanguage next) async {
    if (next.code == language?.code && (isWorking || isComplete)) {
      return show(isTranslated: true);
    }
    _run?.stop();
    final run = _run = TranslationRun(
      engine: engine,
      store: store,
      text: text,
      pieces: original,
      language: next,
      onWords: _add,
    );
    _words.clear();
    language = next;
    error = null;
    show(isTranslated: true);
    try {
      await run.start();
    } catch (problem) {
      if (_run == run) {
        error = problem is FormatException ? problem.message : failed;
      }
    }
    if (_run == run) cancel();
  }

  void show({required bool isTranslated}) {
    isShown = isTranslated && language != null;
    notifyListeners();
  }

  void cancel() {
    _run?.stop();
    _run = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _run?.stop();
    _run = null;
    super.dispose();
  }

  void _add(Map<int, String> words) {
    _words.addAll(words);
    notifyListeners();
  }
}

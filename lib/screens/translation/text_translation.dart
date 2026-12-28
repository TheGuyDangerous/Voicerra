import 'package:flutter/foundation.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_language.dart';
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
  final Map<int, String> _words;
  final List<SpokenLanguage> started;
  SpokenLanguage? language;
  bool isShown;
  String? error;
  TranslationRun? _run;

  TextTranslation({
    required this.text,
    required this.original,
    required this.store,
    required this.engine,
    List<SpokenLanguage>? started,
    this.language,
    this.isShown = false,
    Map<int, String>? words,
  }) : started = started ?? [],
       _words = words ?? {} {
    engine.isWaiting.addListener(notifyListeners);
  }

  int get done => _words.length;
  int get total => original.length;
  bool get isWorking => _run != null;
  bool get isWaiting => isWorking && engine.isWaiting.value;
  bool get isComplete => language != null && done == total;
  bool get needsWork => !isComplete && (isShown || error != null);
  List<SpeechPiece> get pieces => isShown
      ? translatedPieces(original, _words, language: language!.code)
      : original;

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
    if (!started.contains(next)) started.insert(0, next);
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
    if (_words.isEmpty) isShown = false;
    notifyListeners();
  }

  @override
  void dispose() {
    engine.isWaiting.removeListener(notifyListeners);
    _run?.stop();
    _run = null;
    super.dispose();
  }

  void _add(Map<int, String> words) {
    _words.addAll(words);
    notifyListeners();
  }
}

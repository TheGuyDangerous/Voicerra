import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/translation/phone_translation.dart';
import 'package:voicerra/services/translation/translation_engine.dart';
import 'package:voicerra/services/translation/translation_support.dart';

class LiveTranslation with ChangeNotifier {
  static const String _languageKey = 'live_translation_language';
  static final LiveTranslation instance = LiveTranslation(
    library: TextLibrary.instance,
    engine: phoneTranslation,
  );

  final TextLibrary library;
  final TranslationEngine engine;
  final ModelDownloads? downloads;
  SpokenLanguage? language;

  LiveTranslation({
    required this.library,
    required this.engine,
    this.downloads,
  });

  String? get promise =>
      language == null ? null : '${language!.name} follows when you stop.';

  Future<void> load() async {
    if (!TranslationSupport.isAvailable) return;
    final prefs = await SharedPreferences.getInstance();
    language = translationLanguageOf(prefs.getString(_languageKey) ?? '');
    notifyListeners();
  }

  Future<void> choose(SpokenLanguage? next) async {
    language = next;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, next?.code ?? '');
  }

  Future<TextTranslation> open(SavedText text) async {
    final store = library.translations;
    final original = await library.piecesOf(text);
    final codes = await store.languagesOf(text.id);
    final started = translationLanguages
        .where((language) => codes.contains(language.code))
        .toList();
    final chosen = language;
    final isStarted = started.contains(chosen);
    final ready = isStarted ? chosen : started.firstOrNull;
    final translation = TextTranslation(
      text: text.id,
      original: original,
      store: store,
      engine: engine,
      started: started,
      language: ready,
      isShown: isStarted,
      words: ready == null ? {} : await store.read(text.id, ready.code),
    );
    if (!isStarted && chosen != null && !_isIn(chosen, original)) {
      translation.choose(chosen).ignore();
    }
    return translation;
  }

  bool _isIn(SpokenLanguage language, List<SpeechPiece> pieces) =>
      pieces.every((piece) => piece.language.split('-').first == language.code);
}

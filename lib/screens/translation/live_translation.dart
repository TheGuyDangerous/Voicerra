import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

class LiveTranslation with ChangeNotifier {
  static const String _languageKey = 'live_translation_language';

  final TextLibrary library;
  final TranslationEngine engine;
  SpokenLanguage? language;

  LiveTranslation({required this.library, required this.engine});

  Future<void> load() async {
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
    final translation = TextTranslation(
      text: text.id,
      original: await library.piecesOf(text),
      store: library.translations,
      engine: engine,
    );
    final chosen = language;
    if (chosen != null) translation.choose(chosen).ignore();
    return translation;
  }
}

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';

class SpeechSettings extends ValueNotifier<SpokenLanguage> {
  static const String _languageKey = 'spoken_language';
  static final SpeechSettings instance = SpeechSettings();

  SpeechSettings() : super(anyLanguage);

  Future<SpokenLanguage> load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_languageKey);
    return value = spokenLanguages.firstWhere(
      (language) => language.code == code,
      orElse: () => anyLanguage,
    );
  }

  Future<void> choose(SpokenLanguage language) async {
    value = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language.code);
  }
}

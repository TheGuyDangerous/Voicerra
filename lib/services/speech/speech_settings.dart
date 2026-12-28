import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/spoken_languages.dart';

class SpeechSettings {
  static const String _languageKey = 'spoken_language';

  const SpeechSettings();

  Future<String> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final language = prefs.getString(_languageKey) ?? '';
    return spokenLanguages.containsKey(language) ? language : '';
  }

  Future<void> saveLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language);
  }
}

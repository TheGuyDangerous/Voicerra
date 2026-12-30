import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/models/tiny_languages.dart';

class SpeechSettings extends ValueNotifier<SpokenLanguage> {
  static const String _oldKey = 'spoken_language';
  static const String _tinyKey = 'tiny_asr_language';
  static final SpeechSettings instance = SpeechSettings();

  bool needsLanguage = false;

  SpeechSettings() : super(canUseTinyAsr ? languageOf('en-US') : anyLanguage);

  SpeechChoice get choice =>
      canUseTinyAsr ? SpeechChoice.tiny : SpeechChoice.nemotron;

  List<SpokenLanguage> get languages =>
      canUseTinyAsr ? tinyLanguages : [anyLanguage, ...spokenLanguages];

  String codeFor(String? wanted) {
    final language = languageOf(wanted ?? value.code);
    if (languages.contains(language)) return language.code;
    return canUseTinyAsr ? value.code : '';
  }

  PhoneModel modelFor([String? wanted]) =>
      canUseTinyAsr ? tinyPackOf(codeFor(wanted)).model : speechModel;

  Future<PhoneModel> loadModel([String? wanted]) async {
    await load();
    return modelFor(wanted);
  }

  Future<SpokenLanguage> load() async {
    final prefs = await SharedPreferences.getInstance();
    final old = prefs.getString(_oldKey);
    final code = canUseTinyAsr ? prefs.getString(_tinyKey) ?? old : old;
    final saved = languageOf(code ?? '');
    needsLanguage = !languages.contains(saved);
    return value = needsLanguage ? _languageOfPhone() : saved;
  }

  Future<void> choose(SpokenLanguage language) async {
    value = language;
    needsLanguage = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(canUseTinyAsr ? _tinyKey : _oldKey, language.code);
  }

  SpokenLanguage _languageOfPhone() {
    final code = PlatformDispatcher.instance.locale.languageCode;
    return languages.firstWhere(
      (language) => language.code.split('-').first == code,
      orElse: () => languageOf('en-US'),
    );
  }
}

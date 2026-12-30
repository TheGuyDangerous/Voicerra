import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/models/tiny_languages.dart';

class SpeechSettings extends ValueNotifier<SpokenLanguage> {
  static const String _choiceKey = 'speech_model';
  static final SpeechSettings instance = SpeechSettings();

  SpeechChoice choice = SpeechChoice.nemotron;
  bool needsLanguage = false;

  SpeechSettings() : super(anyLanguage);

  String get _languageKey => _isTiny ? 'tiny_asr_language' : 'spoken_language';
  bool get _isTiny => choice == SpeechChoice.tiny;

  List<SpokenLanguage> get languages =>
      _isTiny ? tinyLanguages : [anyLanguage, ...spokenLanguages];

  String codeFor(String? wanted) {
    final language = languageOf(wanted ?? value.code);
    if (languages.contains(language)) return language.code;
    return _isTiny ? value.code : '';
  }

  PhoneModel modelFor([String? wanted]) =>
      _isTiny ? tinyPackOf(codeFor(wanted)).model : speechModel;

  Future<PhoneModel> loadModel([String? wanted]) async {
    await load();
    return modelFor(wanted);
  }

  Future<SpokenLanguage> load() async {
    final prefs = await SharedPreferences.getInstance();
    final isTiny = prefs.getString(_choiceKey) == SpeechChoice.tiny.name;
    choice = isTiny && canUseTinyAsr
        ? SpeechChoice.tiny
        : SpeechChoice.nemotron;
    final saved = languageOf(prefs.getString(_languageKey) ?? '');
    needsLanguage = !languages.contains(saved);
    return value = needsLanguage ? languageOf('en-US') : saved;
  }

  Future<void> choose(SpokenLanguage language) async {
    value = language;
    needsLanguage = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language.code);
  }

  Future<void> chooseModel(SpeechChoice next) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_choiceKey, next.name);
    await load();
    notifyListeners();
  }
}

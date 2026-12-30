import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/services/translation/passing_translations.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

class TranslateController with ChangeNotifier {
  static const String _languageKey = 'translate_language';

  final TranslationEngine engine;
  final TextEditingController field = TextEditingController();
  SpokenLanguage language = translationLanguageOf('en')!;
  TextTranslation? translation;

  TranslateController(this.engine) {
    field.addListener(_follow);
  }

  bool get isEmpty => field.text.trim().isEmpty;
  bool get isWorking => translation?.isWorking ?? false;

  String get translated {
    final translation = this.translation;
    if (translation == null || !translation.isShown) return '';
    final ready = translation.pieces.take(translation.done);
    return ready.map((piece) => piece.text).join('\n').trim();
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = translationLanguageOf(prefs.getString(_languageKey) ?? '');
    language = saved ?? language;
    notifyListeners();
  }

  Future<void> chooseLanguage(SpokenLanguage next) async {
    _forget();
    language = next;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, next.code);
  }

  Future<void> paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    field.text = data?.text ?? field.text;
  }

  Future<void> translate() async {
    _forget();
    final translation = this.translation = TextTranslation(
      text: 0,
      original: [
        for (final line in field.text.trim().split('\n'))
          SpeechPiece(text: line, start: Duration.zero, end: Duration.zero),
      ],
      store: PassingTranslations(),
      engine: engine,
    )..addListener(notifyListeners);
    await translation.choose(language);
  }

  void _follow() {
    if (isEmpty) _forget();
    notifyListeners();
  }

  void _forget() {
    translation?.dispose();
    translation = null;
  }

  @override
  void dispose() {
    _forget();
    field.dispose();
    super.dispose();
  }
}

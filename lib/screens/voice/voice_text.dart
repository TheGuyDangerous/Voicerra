import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/voice/text_language.dart';
import 'package:voicerra/utils/voice/text_title.dart';

class VoiceText with ChangeNotifier {
  static final RegExp _letters = RegExp(r'[\p{L}\p{N}]', unicode: true);
  static const int _lettersPerSecond = 14;

  final TextEditingController field = TextEditingController();
  String _title = '';
  String? _language;

  VoiceText() {
    field.addListener(_follow);
  }

  String get text => field.text.trim();
  bool get isEmpty => !text.contains(_letters);
  String get title => _title.isEmpty ? titleOf(text) : _title;
  int get words => RegExp(r'\S+').allMatches(text).length;
  Duration get length =>
      Duration(seconds: (text.length / _lettersPerSecond).ceil());

  String get language =>
      _language ??
      languageOf(text, spoken: SpeechSettings.instance.value.shortCode);

  Future<void> paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    field.text = data?.text ?? '';
  }

  void take(SourceText source) {
    _language = null;
    field.text = source.text;
    _title = source.title;
    notifyListeners();
  }

  void chooseLanguage(String code) {
    _language = code;
    notifyListeners();
  }

  void _follow() {
    if (isEmpty) {
      _title = '';
      _language = null;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    field.dispose();
    super.dispose();
  }
}

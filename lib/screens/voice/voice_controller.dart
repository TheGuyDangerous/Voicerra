import 'package:flutter/widgets.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/models/voice_order.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';
import 'package:voicerra/services/voice/voice_choice.dart';
import 'package:voicerra/utils/voice/text_language.dart';
import 'package:voicerra/utils/voice/text_title.dart';

class VoiceController with ChangeNotifier {
  static final RegExp _letters = RegExp(r'[\p{L}\p{N}]', unicode: true);
  static const int _lettersPerSecond = 14;

  final TextEditingController text = TextEditingController();
  final VoiceChoice choice = VoiceChoice();
  List<MadeAudio> made = [];
  String _title = '';
  String? _language;
  bool _isDisposed = false;

  VoiceController() {
    text.addListener(_followText);
    choice.addListener(notifyListeners);
  }

  bool get isEmpty => !text.text.contains(_letters);

  String get language =>
      _language ??
      languageOf(text.text, spoken: SpeechSettings.instance.value.shortCode);

  int get words => RegExp(r'\S+').allMatches(text.text).length;

  Duration get length =>
      Duration(seconds: (text.text.trim().length / _lettersPerSecond).ceil());

  VoiceOrder get order => VoiceOrder(
    title: _title.isEmpty ? titleOf(text.text) : _title,
    text: text.text.trim(),
    language: language,
    voice: choice.value,
  );

  Future<void> load() async {
    await choice.load();
    await loadMade();
  }

  Future<void> loadMade() async {
    made = await const MadeAudioStore().list();
    if (!_isDisposed) notifyListeners();
  }

  void take(SourceText source) {
    _language = null;
    text.text = source.text;
    _title = source.title;
    notifyListeners();
  }

  void chooseLanguage(String code) {
    _language = code;
    notifyListeners();
  }

  void _followText() {
    if (isEmpty) {
      _title = '';
      _language = null;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    text.dispose();
    choice.dispose();
    super.dispose();
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

void main() {
  late SpeechSettings settings;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    settings = SpeechSettings();
  });

  test('starts with Tiny ASR and the language of the phone', () async {
    expect((await settings.load()).name, 'English');
    expect(settings.needsLanguage, isTrue);
    expect(settings.modelFor().id, 'tiny-asr-en-ru-uk');
  });

  test('keeps the language that is chosen', () async {
    await settings.choose(hinglishLanguage);

    expect(settings.needsLanguage, isFalse);
    expect(await SpeechSettings().load(), hinglishLanguage);
    expect(settings.modelFor().id, 'tiny-asr-hi-mr-ur');
  });

  test('takes the language that was chosen before Tiny ASR', () async {
    SharedPreferences.setMockInitialValues({'spoken_language': 'fr-FR'});

    expect((await settings.load()).name, 'French');
    expect(settings.needsLanguage, isFalse);
  });

  test('an unknown language becomes the chosen one', () async {
    await settings.choose(languageOf('ta'));

    expect(settings.codeFor(''), 'ta');
    expect(settings.codeFor(null), 'ta');
    expect(settings.codeFor('en-US'), 'en-US');
  });
}

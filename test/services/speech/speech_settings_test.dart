import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/speech_choice.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

void main() {
  late SpeechSettings settings;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    settings = SpeechSettings();
  });

  test('starts with Nemotron and any language', () async {
    expect(await settings.load(), anyLanguage);
    expect(settings.modelFor(), speechModel);
    expect(settings.needsLanguage, isFalse);
  });

  test('each model keeps its own language', () async {
    await settings.choose(languageOf('fr-FR'));
    await settings.chooseModel(SpeechChoice.tiny);
    expect(settings.needsLanguage, isTrue);
    await settings.choose(hinglishLanguage);

    expect((await SpeechSettings().load()), hinglishLanguage);
    expect(settings.modelFor().id, 'tiny-asr-hi-mr-ur');
    await settings.chooseModel(SpeechChoice.nemotron);
    expect(settings.value.name, 'French');
  });

  test('a language the model does not know is not sent to it', () async {
    await settings.load();
    expect(settings.codeFor('ta'), '');
    await settings.chooseModel(SpeechChoice.tiny);
    expect(settings.codeFor('ta'), 'ta');
    expect(settings.codeFor(''), 'en-US');
    expect(settings.codeFor(null), 'en-US');
  });
}

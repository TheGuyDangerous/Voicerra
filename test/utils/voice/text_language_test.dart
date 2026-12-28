import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/reading_languages.dart';
import 'package:voicerra/utils/voice/text_language.dart';

void main() {
  test('finds the language by its letters', () {
    expect(languageOf('कल मेरी train आठ बजे है'), 'hi');
    expect(languageOf('明日は雨です'), 'ja');
    expect(languageOf('明天下雨'), 'zh');
    expect(languageOf('Завтра будет дождь'), 'ru');
    expect(languageOf('Їжак їсть яблуко біля її хати'), 'uk');
    expect(languageOf('Ngày mai trời sẽ mưa'), 'vi');
  });

  test('takes the spoken language for Latin letters', () {
    expect(languageOf('Mañana llueve', spoken: 'ES'), 'es');
    expect(languageOf('It rains', spoken: 'HI'), 'en');
    expect(languageOf('It rains'), 'en');
  });

  test('knows 31 languages, but no Chinese', () {
    expect(readingLanguages, hasLength(31));
    expect(readingLanguage('zh'), isNull);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/services/speech/spoken_parts.dart';

void main() {
  List<String> languagesIn(String text) => [
    for (final part in spokenParts(text)) part.language,
  ];

  const english = 'However, the slow channels in the West could lag behind';
  const hindi = 'कुछ अणुओं में अस्थिर केंद्रक होता है';
  const spanish = 'Se recomienda a los viajeros que se informen del clima';

  test('each language is known without a tag of the model', () {
    expect(languagesIn(english), ['en-US']);
    expect(languagesIn(hindi), ['hi-IN']);
    expect(languagesIn(spanish), ['es-US']);
    expect(languagesIn('Nous avons besoin de plus de temps'), ['fr-FR']);
    expect(languagesIn('Мы не знаем, что будет завтра утром'), ['ru-RU']);
    expect(languagesIn('Hm'), ['']);
  });

  test('a change of the letters starts a new part', () {
    final parts = spokenParts('$english $hindi');

    expect([for (final part in parts) part.text], [english, hindi]);
    expect(languagesIn('$english 今天天气很好'), ['en-US', 'zh-CN']);
  });

  test('a single foreign word stays in its sentence', () {
    expect(
      spokenParts('मैंने नया laptop खरीदा है आज').single.language,
      'hi-IN',
    );
  });

  test('a tag ends the sentence of its language', () {
    final parts = spokenParts('Hola a todos.<es_ES> $english');

    expect(parts.first.text, 'Hola a todos.');
    expect(languagesIn('Hola a todos.<es_ES> $english'), ['es-US', 'en-US']);
  });
}

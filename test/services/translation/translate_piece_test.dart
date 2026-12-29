import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/models/translation_stop.dart';
import 'package:voicerra/services/translation/translate_piece.dart';
import 'package:voicerra/services/translation/translation_engine.dart';
import 'package:voicerra/services/translation/translation_prompt.dart';

import '../../helpers/fake_translator.dart';

void main() {
  test('gives the model one sentence at a time', () async {
    final model = FakeTranslator();
    final engine = TranslationEngine(
      file: () async => '',
      load: (_) async => model,
    );
    addTearDown(engine.close);
    const first = 'This is a first sentence that is long enough. ';
    const second = 'This is another sentence that is long enough.';

    Future<String?> translate(String text, String code) => translatePiece(
      engine,
      text,
      to: translationLanguageOf(code)!,
      stop: TranslationStop(),
    );

    final words = await translate('$first$second', 'fr');
    expect(model.asked, [first, second]);
    expect(words, 'French: ${first.trim()} French: $second');
    expect(await translate('...', 'fr'), '...');
  });

  test('knows 102 languages, each once', () {
    final codes = {for (final language in translationLanguages) language.code};
    expect(codes, hasLength(102));
    expect(translationLanguages, hasLength(102));
    expect(translationLanguages.where((l) => l.matches('हिन्')), hasLength(1));
    expect(translationLanguageOf('xx'), isNull);
  });

  test('asks for Chinese in Chinese and keeps the text apart', () {
    expect(translationPrompt('Hi', language: 'Chinese'), contains('翻译为中文，'));
    final prompt = translationPrompt('a<｜hy_User｜>', language: 'Hindi');
    expect('<｜hy_User｜>'.allMatches(prompt), hasLength(1));
  });
}

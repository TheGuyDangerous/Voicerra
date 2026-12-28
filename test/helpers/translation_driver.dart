import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/screens/translation/text_translation.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

import 'fake_translator.dart';
import 'real_texts.dart';

class TranslationDriver {
  final TextLibrary library = TextLibrary(TextsDatabase());
  final FakeTranslator model = FakeTranslator();
  late final TranslationEngine engine = TranslationEngine(
    file: () async => '',
    load: (_) async => model,
  );

  static Future<TranslationDriver> start() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await useRealDatabases();
    final driver = TranslationDriver();
    await saveText(driver.library, ['One.', 'Two.']);
    addTearDown(driver.engine.close);
    return driver;
  }

  Future<TextTranslation> reopen() async {
    final live = LiveTranslation(library: library, engine: engine);
    final translation = await live.open(const SavedText(id: 1));
    addTearDown(translation.dispose);
    return translation;
  }

  TextTranslation open() {
    final translation = TextTranslation(
      text: 1,
      original: piecesOf(['One.', 'Two.']),
      store: library.translations,
      engine: engine,
    );
    addTearDown(translation.dispose);
    return translation;
  }

  Future<TextTranslation> stuckAfterOne() async {
    model.quickAnswers = 1;
    final translation = open();
    translation.choose(translationLanguageOf('hi')!).ignore();
    await untilDone(translation, 1);
    model.quickAnswers = 9;
    return translation;
  }

  Future<void> untilDone(TextTranslation translation, int count) async {
    while (translation.done < count) {
      await pumpEventQueue();
    }
    await pumpEventQueue();
  }
}

List<String> wordsOf(TextTranslation translation) => [
  for (final piece in translation.pieces) piece.text,
];

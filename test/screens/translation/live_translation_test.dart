import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/translation_languages.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

import '../../helpers/fake_translator.dart';
import '../../helpers/real_texts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('translates a finished talk into the chosen language', () async {
    SharedPreferences.setMockInitialValues({});
    await useRealDatabases();
    final library = TextLibrary(TextsDatabase());
    final model = FakeTranslator();
    final engine = TranslationEngine(
      file: () async => '',
      load: (_) async => model,
    );
    addTearDown(engine.close);
    final text = await saveText(library, ['One.']);

    final live = LiveTranslation(library: library, engine: engine);
    final plain = await live.open(text);
    expect((plain.isWorking, plain.isShown), (false, false));

    await live.choose(translationLanguageOf('hi'));
    final again = LiveTranslation(library: library, engine: engine);
    await again.load();
    final translation = await again.open(text);
    while (!translation.isComplete) {
      await pumpEventQueue();
    }
    expect(translation.pieces.single.text, 'Hindi: One.');

    await again.choose(null);
    final spoken = await again.open(text);
    expect((spoken.isShown, spoken.isWorking), (false, false));

    await again.choose(translationLanguageOf('fr'));
    final french = await again.open(text);
    expect((french.language?.code, french.isShown), ('fr', true));
    while (!french.isComplete) {
      await pumpEventQueue();
    }
    expect(french.pieces.single.text, 'French: One.');
  });
}

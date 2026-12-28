import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/recording_page.dart';

void main() {
  testWidgets('the language of Home does not bind a recording', (tester) async {
    final page = RecordingPage();
    await page.open(tester, hasText: false);
    await SpeechSettings.instance.choose(languageOf('hi-IN'));
    addTearDown(() => SpeechSettings.instance.value = anyLanguage);

    await tester.tap(find.text('Write the text'));
    await pumpFiles(tester);

    expect(page.recordings.engine.languages, ['']);
    await tester.tap(find.text('Stop'));
    await pumpFiles(tester);
  });

  for (final look in Look.values) {
    testWidgets('${look.label} writes a text again in a chosen language', (
      tester,
    ) async {
      final page = RecordingPage();
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await page.open(tester, look: look, size: const Size(360, 640));
      final again = find.text('Wrong language ? Write it again');
      await tester.scrollUntilVisible(
        again,
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      tester.platformDispatcher.clearTextScaleFactorTestValue();
      await tester.pumpAndSettle();

      await tester.tap(again);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText), 'Hindi');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hindi').last);
      await tester.pumpAndSettle();
      await pumpFiles(tester);
      expect(page.recordings.engine.languages, ['hi-IN']);

      page.recordings.engine.finishPiece('Namaste.', second: 9);
      page.recordings.engine.end();
      await pumpFiles(tester);
      final (text, pieces) = page.recordings.savedTexts.saved.values.single;
      expect((text.id, pieces.single.text), (7, 'Namaste.'));
    });
  }
}

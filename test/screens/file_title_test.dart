import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';

void main() {
  const name = 'Interview with Dr Mehta about the monsoon in 2026';
  const text = SavedText(id: 5, title: '$name.m4a', opening: 'Hello.');

  for (final look in Look.values) {
    testWidgets('${look.label} shows a long file name whole', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final phone = HomeDriver(texts: FakeTexts()..put(text));
      await pumpScreen(
        tester,
        TextScreen(text: text, live: phone.translation),
        look: look,
        size: const Size(360, 640),
      );
      await tester.pumpAndSettle();

      final title = find.text(name);
      expect(tester.widget<Text>(title).maxLines, isNull);
      expect(tester.getSize(title).width, lessThanOrEqualTo(320));
      expect(tester.takeException(), isNull);
    });
  }
}

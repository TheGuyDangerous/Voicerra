import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/services/models/model_turn.dart';
import 'package:voicerra/services/translation/translation_engine.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_translator.dart';
import '../helpers/installed_model.dart';

void main() {
  Future<void> open(WidgetTester tester, Look look, {bool isReady = true}) {
    ModelTurn.instance = ModelTurn();
    final engine = TranslationEngine(
      file: () async => '',
      load: (_) async => FakeTranslator(),
    );
    final downloads = fakeModels(isReady: isReady);
    final screen = TranslateScreen(engine: engine, downloads: downloads);
    return pumpScreen(tester, screen, look: look);
  }

  Future<void> translate(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump();
    await tester.ensureVisible(find.byType(FilledButton));
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  for (final look in Look.values) {
    testWidgets('${look.label} translates a text line by line', (tester) async {
      await open(tester, look);
      await translate(tester, 'Mera naam Asha hai.\n\nKaise ho?');
      expect(
        find.text('English: Mera naam Asha hai.\n\nEnglish: Kaise ho?'),
        findsOneWidget,
      );

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bengali'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Bengali: Kaise ho?'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '');
      await tester.pumpAndSettle();
      expect(find.textContaining('Bengali: '), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(seconds: 11));
    });
  }

  testWidgets('asks for the translation model first', (tester) async {
    await open(tester, Look.calm, isReady: false);
    await translate(tester, 'Kaise ho?');
    await tester.pumpAndSettle();
    expect(find.text('One download first'), findsOneWidget);
  });
}

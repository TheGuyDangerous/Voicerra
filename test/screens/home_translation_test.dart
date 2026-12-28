import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/services/translation/translation_support.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/home_driver.dart';

void main() {
  Future<void> chooseHindi(WidgetTester tester) async {
    await tester.tap(find.text('As spoken'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'hindi');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hindi').last);
    await tester.pumpAndSettle();
  }

  for (final look in Look.values) {
    testWidgets('${look.label} opens a talk in the chosen language', (
      tester,
    ) async {
      final home = HomeDriver();
      await pumpScreen(tester, home.screen, look: look);
      await chooseHindi(tester);
      expect(find.text('Hindi'), findsOneWidget);

      await home.tapMic(tester);
      home.engine.finishPiece('Good morning.');
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Hindi follows when you stop'),
        findsOneWidget,
      );
      home.controller.stop().ignore();
      home.engine.end();
      await tester.pumpAndSettle();

      expect(find.text('Hindi: Good morning.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 11));
    });

    testWidgets('${look.label} asks for the model first', (tester) async {
      final home = HomeDriver(hasModel: false);
      await pumpScreen(tester, home.screen, look: look);
      await chooseHindi(tester);
      expect(find.textContaining('needs one more model'), findsOneWidget);
      expect(home.translation.language, isNull);
    });

    testWidgets('${look.label} offers nothing it cannot do', (tester) async {
      TranslationSupport.isAvailable = false;
      addTearDown(() => TranslationSupport.isAvailable = true);
      await pumpScreen(tester, HomeDriver().screen, look: look);
      expect(find.text('As spoken'), findsNothing);
    });
  }
}

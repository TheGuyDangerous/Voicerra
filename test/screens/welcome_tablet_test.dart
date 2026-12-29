import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/welcome/welcome_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/split_driver.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} stands in the middle of a tablet', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final screen = WelcomeScreen(onDone: () {});
      for (final size in [sideways, upright, const Size(1024, 600)]) {
        await pumpScreen(tester, screen, size: size, look: look);
        for (int page = 0; page < 2; page++) {
          final skip = tester.getRect(find.text('Skip'));
          final next = tester.getRect(find.byType(FilledButton));
          expect(skip.left, closeTo(size.width - next.right, 1));
          expect(next.right - skip.left, lessThanOrEqualTo(976));
          await tester.tap(find.text('Next'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
        await tester.pumpWidget(const SizedBox());
      }
    });
  }
}

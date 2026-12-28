import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/fake_app.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} fits a small phone with large text', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final controller = await pumpApp(tester, size: const Size(360, 640));
      await controller.setLook(look);
      await tester.pumpAndSettle();

      for (final tab in ['Voice', 'Recorder', 'Notes', 'Settings']) {
        await openTab(tester, tab);
      }
      final lookName = find.text('Dark, Green');
      await tester.scrollUntilVisible(
        lookName,
        100,
        scrollable: find.byType(Scrollable).hitTestable().last,
      );
      await tester.ensureVisible(lookName);
      await tester.pumpAndSettle();
      await tester.tap(lookName);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/fake_app.dart';

void main() {
  Future<void> check(WidgetTester tester) async {
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  }

  for (final look in Look.values) {
    testWidgets('${look.label} is easy to tap and has names', (tester) async {
      final semantics = tester.ensureSemantics();
      final controller = await pumpApp(tester, size: const Size(800, 600));
      await controller.setLook(look);
      await tester.pumpAndSettle();
      await check(tester);

      for (final tab in ['Voice', 'Recorder', 'Notes', 'Settings']) {
        await openTab(tester, tab);
        await check(tester);
      }
      await tester.tap(find.text('Dark, Green'));
      await tester.pumpAndSettle();
      await check(tester);
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();

      await openTab(tester, 'Home');
      await tester.tap(find.textContaining('Translate'));
      await tester.pumpAndSettle();
      final arrow = tester.getSize(find.bySemanticsLabel('Back'));
      expect(arrow.shortestSide, greaterThanOrEqualTo(48));
      semantics.dispose();
    });
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/welcome/welcome_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';

void main() {
  const titles = ['Say it,\nread it', 'It stays\nwith you', 'Pick\na look'];
  late int done;

  setUp(() => done = 0);

  for (final look in Look.values) {
    testWidgets('${look.label} has three pages that can be skipped', (
      tester,
    ) async {
      final screen = WelcomeScreen(onDone: () => done++);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await pumpScreen(tester, screen, size: const Size(360, 640), look: look);
      for (final title in titles) {
        expect(find.text(title), findsOneWidget);
        await tester.tap(find.text('Skip'));
        if (title != titles.last) await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
      }
      expect(done, 3);
      await tester.tap(find.text('Start'));
      expect(done, 4);
    });
  }

  testWidgets('the last page changes the look', (tester) async {
    final controller = await pumpScreen(tester, WelcomeScreen(onDone: () {}));
    for (int page = 0; page < 2; page++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Studio'));
    await tester.pumpAndSettle();
    expect(controller.look, Look.studio);
    expect(find.text(titles.last), findsOneWidget);
  });

  testWidgets('pages do not move when the phone asks for less motion', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await pumpScreen(tester, WelcomeScreen(onDone: () {}));
    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(tester.getTopLeft(find.text(titles[1])).dx, 28);
  });
}

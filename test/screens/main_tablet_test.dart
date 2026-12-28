import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/main/bottom_bar.dart';
import 'package:voicerra/widgets/main/side_bar.dart';

import '../helpers/fake_app.dart';
import '../helpers/split_driver.dart';

void main() {
  testWidgets('a tablet has its tabs on the side', (tester) async {
    await pumpApp(tester, size: sideways);
    expect(find.byType(BottomBar), findsNothing);
    final bar = tester.getRect(find.byType(SideBar));
    expect(bar.width, lessThan(100));
    final recorder = tester.getCenter(find.bySemanticsLabel('Recorder'));
    expect(recorder.dy, closeTo(sideways.height / 2, 1));

    for (final name in ['Voice', 'Recorder', 'Notes', 'Settings', 'Home']) {
      await openTab(tester, name);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('turning keeps the open page and the typed text', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Translate a text'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Good morning');
    final page = tester.state(find.byType(TranslateScreen));

    for (final size in [upright, sideways, const Size(915, 412), phone]) {
      await resize(tester, size);
      expect(tester.state(find.byType(TranslateScreen)), page);
      expect(find.text('Good morning'), findsOneWidget);
    }
  });

  testWidgets('a phone held sideways keeps a short bar below', (tester) async {
    await pumpApp(tester, size: const Size(915, 412));
    expect(find.byType(SideBar), findsNothing);
    final home = tester.getRect(find.bySemanticsLabel('Home'));
    final settings = tester.getRect(find.bySemanticsLabel('Settings'));
    expect(settings.right - home.left, lessThanOrEqualTo(480));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a sheet stays narrow and in the middle', (tester) async {
    await pumpApp(tester, size: sideways);
    await openTab(tester, 'Settings');
    await tester.tap(find.text('Dark, Green'));
    await tester.pumpAndSettle();

    final sheet = tester.getRect(find.byType(AppSheet));
    expect(sheet.width, lessThanOrEqualTo(560));
    expect(sheet.center.dx, closeTo(sideways.width / 2, 1));
  });
}

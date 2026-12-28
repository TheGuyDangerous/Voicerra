import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/fake_app.dart';

void main() {
  final page = find.text('A page');

  Future<void> openPage(WidgetTester tester) async {
    await pumpApp(tester);
    final home = tester.element(find.text('Hear'));
    const screen = Scaffold(
      body: SafeArea(child: Column(children: [Text('A page'), TextField()])),
    );
    Navigator.of(home)
        .push(MaterialPageRoute<void>(builder: (_) => screen))
        .ignore();
    await tester.pumpAndSettle();
    expect(page, findsOneWidget);
  }

  testWidgets('every tab opens', (tester) async {
    await pumpApp(tester);

    expect(find.text('Write it in'), findsOneWidget);
    await openTab(tester, 'Voice');
    expect(find.text('Read it as'), findsOneWidget);
    await openTab(tester, 'Recorder');
    expect(find.byTooltip('Start recording'), findsOneWidget);
    await openTab(tester, 'Notes');
    expect(find.text('Say it instead'), findsOneWidget);
    await openTab(tester, 'Settings');
    expect(find.text('Dark, Green'), findsOneWidget);
  });

  testWidgets('Read aloud on the Studio page opens the Voice tab', (
    tester,
  ) async {
    final look = await pumpApp(tester);
    await look.setLook(Look.studio);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Read aloud'));
    await tester.pumpAndSettle();
    expect(find.text('Read aloud'), findsNothing);
    expect(find.byTooltip('Made audio'), findsOneWidget);
  });

  testWidgets('a page keeps the bar and the back button closes it', (
    tester,
  ) async {
    await openPage(tester);
    await openTab(tester, 'Notes');
    await openTab(tester, 'Home');
    expect(page, findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(page, findsNothing);
    expect(find.text('Write it in'), findsOneWidget);
  });

  testWidgets('a swipe from the left edge goes back on iPhone', (tester) async {
    await openPage(tester);

    await tester.flingFrom(const Offset(2, 300), const Offset(500, 0), 1500);
    await tester.pumpAndSettle();

    expect(page, findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a tap outside a text field closes the keyboard', (tester) async {
    await openPage(tester);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tap(page);
    await tester.pump();

    expect(tester.testTextInput.isVisible, isFalse);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';

import '../helpers/fake_app.dart';

void main() {
  Future<void> openTranslate(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Translate a text'));
    await tester.pumpAndSettle();
    expect(find.byType(TranslateScreen), findsOneWidget);
  }

  testWidgets('every tab opens', (tester) async {
    await pumpApp(tester);

    expect(find.text('Write it down'), findsOneWidget);
    await openTab(tester, 'Voice');
    expect(find.text('Read it as'), findsOneWidget);
    await openTab(tester, 'Recorder');
    expect(find.text('High Quality'), findsOneWidget);
    await openTab(tester, 'Notes');
    expect(find.text('empty!'), findsOneWidget);
    await openTab(tester, 'Settings');
    expect(find.text('Dark, Green'), findsOneWidget);
  });

  testWidgets('a page keeps the bar and the back button closes it', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Open an audio file'));
    await tester.pumpAndSettle();
    await openTab(tester, 'Notes');
    await openTab(tester, 'Home');
    expect(find.byType(TranscribeScreen), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(TranscribeScreen), findsNothing);
    expect(find.text('Write it down'), findsOneWidget);
  });

  testWidgets('a swipe from the left edge goes back on iPhone', (tester) async {
    await openTranslate(tester);

    await tester.flingFrom(const Offset(2, 300), const Offset(500, 0), 1500);
    await tester.pumpAndSettle();

    expect(find.byType(TranslateScreen), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a tap outside a text field closes the keyboard', (tester) async {
    await openTranslate(tester);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tap(find.text('English ( US )'));
    await tester.pump();

    expect(tester.testTextInput.isVisible, isFalse);
  });
}

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite/sqflite.dart';
import 'package:voicerra/main.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';

import '../helpers/app_driver.dart';

void main() {
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    databaseFactory = databaseFactorySqflitePlugin;
    mockChannel('com.tekartik.sqflite', (call) {
      return switch (call.method) {
        'getDatabasesPath' => '/databases',
        'openDatabase' => 1,
        'query' => <String, Object?>{},
        _ => null,
      };
    });
  });

  Future<void> openTranslate(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Translate'));
    await tester.pumpAndSettle();
    expect(find.byType(TranslateScreen), findsOneWidget);
  }

  testWidgets('every tab opens', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Press the mic icon to start'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Transcribe'));
    await tester.pumpAndSettle();
    expect(find.text('Online transcription is off'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Recorder'));
    await tester.pumpAndSettle();
    expect(find.text('High Quality'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Notes'));
    await tester.pumpAndSettle();
    expect(find.text('empty!'), findsOneWidget);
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

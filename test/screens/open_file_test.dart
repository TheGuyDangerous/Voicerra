import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_downloads.dart';
import '../helpers/home_driver.dart';

void main() {
  Future<HomeDriver> open(
    WidgetTester tester,
    String path, [
    Look look = Look.calm,
  ]) async {
    mockSupportFolder();
    final home = HomeDriver(pickAudio: () async => File(path));
    home.engine.total = const Duration(seconds: 10);
    await pumpScreen(tester, home.screen, look: look);
    await tester.tap(find.textContaining(RegExp('^Open (an audio )?file')));
    await pumpFiles(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('From this device'));
    await tester.pumpAndSettle();
    return home;
  }

  for (final look in Look.values) {
    testWidgets('${look.label} writes a file while the user goes on', (
      tester,
    ) async {
      final home = await open(tester, 'Interview.m4a', look);
      home.engine.finishPiece('First.', second: 5);
      await tester.pumpAndSettle();
      expect(find.text('50%'), findsOneWidget);
      expect(find.text('First.'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Writing the text, 50%'), findsOneWidget);

      home.engine.finishPiece('Second.', second: 10);
      home.engine.end();
      await tester.pumpAndSettle();
      expect(find.text('Interview.m4a'), findsOneWidget);
      expect(find.textContaining('First. Second.'), findsOneWidget);
      expect(find.textContaining('Writing'), findsNothing);
    });
  }

  testWidgets('keeps the text when it is stopped', (tester) async {
    final home = await open(tester, 'Lecture.wav');
    home.engine.finishPiece('First.', second: 5);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();

    expect(find.text('Lecture'), findsOneWidget);
    expect(find.text('First.'), findsOneWidget);
    expect(find.textContaining('Stopped'), findsOneWidget);
    expect(home.library.texts, hasLength(1));
  });

  testWidgets('says which files can be read', (tester) async {
    final home = await open(tester, 'Letter.pdf');

    expect(find.textContaining('MP3, M4A and WAV'), findsOneWidget);
    expect(home.library.texts, isEmpty);
  });
}

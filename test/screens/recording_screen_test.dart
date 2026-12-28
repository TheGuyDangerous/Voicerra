import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/screens/recorder/recording_screen.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/recording_page.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label}: a tap on a word jumps to it', (tester) async {
      final page = RecordingPage();
      await page.open(tester, look: look);

      await tester.tap(find.text('0:04'));
      await pumpFiles(tester);
      expect(page.player.jumps.last, 4000000);
      expect(find.text('0:04'), findsNWidgets(2));

      await tester.tap(find.text('Whales sing.'));
      await tester.pump();
      expect(page.player.jumps.last, inInclusiveRange(7000000, 9900000));
      await pumpFiles(tester);
    });

    testWidgets('${look.label}: renames, saves a note, deletes', (
      tester,
    ) async {
      final page = RecordingPage();
      await page.open(tester, look: look);

      await page.choose(tester, 'Rename');
      await tester.enterText(find.byType(EditableText), 'Sea');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await pumpFiles(tester);
      expect(page.name, 'Sea');
      expect(find.text('Sea'), findsOneWidget);

      await page.choose(tester, 'Save as note');
      final note = page.notes.notes!.single;
      expect(note.title, 'Sea');
      expect(note.description, 'Hello there. Whales sing.');
      expect(note.source, NoteSource.recording);

      await page.choose(tester, 'Delete');
      expect(page.recordings.library.recordings, hasLength(1));
      await tester.tap(find.text('Yes'));
      await tester.pumpAndSettle();
      await pumpFiles(tester);
      await tester.pumpAndSettle();
      expect(page.recordings.library.recordings, isEmpty);
      expect(find.byType(RecordingScreen), findsNothing);
    });
  }

  testWidgets('writes the text on request', (tester) async {
    final page = RecordingPage();
    await page.open(tester, hasText: false);
    expect(find.text('No text yet'), findsOneWidget);

    await tester.tap(find.text('Write the text'));
    await pumpFiles(tester);
    page.recordings.engine.finishPiece('Good morning.', second: 1);
    page.recordings.engine.end();
    await pumpFiles(tester);

    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.text('Write the text'), findsNothing);
  });

  testWidgets('says that it cannot be deleted', (tester) async {
    final page = RecordingPage();
    await page.open(tester);
    page.recordings.library.recordings.single.file.deleteSync();

    await page.choose(tester, 'Delete');
    await tester.tap(find.text('Yes'));
    await pumpFiles(tester);

    expect(find.text('The recording could not be deleted.'), findsOneWidget);
    expect(find.byType(RecordingScreen), findsOneWidget);
  });
}

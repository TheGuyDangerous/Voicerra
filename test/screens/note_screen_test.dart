import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_notes.dart';
import '../helpers/home_driver.dart';

void main() {
  late FakeNotes notes;

  Future<HomeDriver> open(WidgetTester tester, Look look, [Note? note]) async {
    notes = FakeNotes([?note]);
    final phone = HomeDriver();
    final screen = NoteScreen(
      note: note,
      library: NotesLibrary(notes),
      listening: phone.controller,
      downloads: phone.downloads,
    );
    await pumpScreen(tester, const Scaffold(), look: look);
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => screen));
    await tester.pumpAndSettle();
    return phone;
  }

  Future<void> goBack(WidgetTester tester) async {
    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
  }

  final old = Note(
    id: 1,
    title: 'Bank',
    description: 'Ask about the card',
    createdTime: DateTime(2026),
  );

  for (final look in Look.values) {
    testWidgets('${look.label} keeps what is written', (tester) async {
      await open(tester, look);
      await tester.enterText(find.byType(TextField).last, 'Buy rice');
      await tester.pump(const Duration(seconds: 2));
      expect(notes.saved.values.single.description, 'Buy rice');

      await tester.enterText(find.byType(TextField).first, 'Shopping');
      await goBack(tester);
      expect(notes.saved.values.single.title, 'Shopping');
      expect(notes.saved.values.single.source, NoteSource.typed);
    });

    testWidgets('${look.label} adds spoken words at the end', (tester) async {
      final phone = await open(tester, look, old);
      await phone.tapMic(tester);
      phone.engine.write('Before Fri');
      await tester.pump();
      expect(find.text('Ask about the card\nBefore Fri'), findsOneWidget);

      phone.engine.finishPiece('Before Friday.', second: 2);
      await goBack(tester);
      phone.engine.end();
      await tester.pumpAndSettle();
      expect(notes.saved[1]!.description, 'Ask about the card\nBefore Friday.');
    });

    testWidgets('${look.label} deletes a note and brings it back', (
      tester,
    ) async {
      await open(tester, look, old);
      await tester.tap(find.text('Star'));
      await tester.pumpAndSettle();
      expect(notes.saved[1]!.isImportant, isTrue);

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(notes.saved, isEmpty);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(notes.saved[1]!.title, 'Bank');
    });
  }

  testWidgets('an empty note is not kept', (tester) async {
    await open(tester, Look.calm);
    await goBack(tester);
    expect(notes.saved, isEmpty);
  });
}

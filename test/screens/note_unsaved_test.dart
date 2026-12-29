import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/note_saver.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/services/notes_library.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_notes.dart';
import '../helpers/home_driver.dart';

void main() {
  testWidgets('a note that could not be saved is not lost', (tester) async {
    final notes = FakeNotes()..isFull = true;
    final phone = HomeDriver();
    final screen = NoteScreen(
      library: NotesLibrary(notes),
      listening: phone.controller,
      downloads: phone.downloads,
    );
    await pumpScreen(tester, const Scaffold());
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => screen))
        .ignore();
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Buy rice');
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('The note could not be saved.'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(notes.saved, isEmpty);

    notes.isFull = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(notes.saved.values.single.description, 'Buy rice');
    expect(find.text('Try again'), findsNothing);
  });

  test('a second save waits for the first and tries again', () async {
    final notes = FakeNotes()..isFull = true;
    final messages = <String>[];
    final note = Note.now(description: 'Buy rice');
    final saver = NoteSaver(
      NotesLibrary(notes),
      Note.now(),
      onFailed: (message) {
        messages.add(message);
        notes.isFull = false;
      },
    );
    saver.save(note).ignore();
    await saver.save(note);
    expect(messages, [NoteSaver.failed]);
    expect(saver.has(note), isTrue);
  });
}

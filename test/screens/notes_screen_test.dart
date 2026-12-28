import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_notes.dart';

void main() {
  final notes = [
    for (final (index, title) in ['Shopping', 'Bank', 'Song'].indexed)
      Note(
        id: index,
        title: title,
        description: 'About $title',
        createdTime: DateTime(2026, 1, index + 1),
      ),
  ];

  for (final look in Look.values) {
    testWidgets('${look.label} finds notes while typing', (tester) async {
      final library = NotesLibrary(FakeNotes(notes));
      await pumpScreen(tester, NotesScreen(library: library), look: look);
      await tester.pump();
      expect(find.text('Shopping'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'bank');
      await tester.pump();
      expect(find.text('Bank'), findsOneWidget);
      expect(find.text('Shopping'), findsNothing);

      await tester.enterText(find.byType(TextField), 'xyz');
      await tester.pump();
      expect(find.text('No note has these words.'), findsOneWidget);
      expect(tester.testTextInput.isVisible, isTrue);
    });
  }
}

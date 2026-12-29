import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/theme/look.dart';

import '../../helpers/app_driver.dart';
import '../../helpers/fake_notes.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/notes_tab.dart';
import '../../helpers/split_driver.dart';

void main() {
  for (final look in Look.values) {
    testWidgets('${look.label} locks the list and the open note', (
      tester,
    ) async {
      final phone = FakePhone();
      await phone.load();
      await phone.lock.unlock();
      final notes = FakeNotes([
        for (final (index, title) in ['Shopping', 'Bank'].indexed)
          Note(id: index, title: title, createdTime: DateTime(2026, 1, 9)),
      ]);
      final page = NotesScreen(library: NotesLibrary(notes));
      await pumpScreen(tester, notesTab(page), size: sideways, look: look);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Bank'));
      await tester.pumpAndSettle();
      expect(find.text('Bank'), findsNWidgets(2));

      phone.leave(tester);
      phone.comeBack(tester, after: 60);
      await tester.pump();
      expect(find.text('Bank'), findsNothing);
      expect(find.text('Shopping'), findsNothing);
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Unlock'));
      await tester.pumpAndSettle();
      expect(find.text('Bank'), findsNWidgets(2));
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    });
  }
}

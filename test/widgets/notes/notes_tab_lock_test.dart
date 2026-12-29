import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/main/app_tabs.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_library.dart';

import '../../helpers/app_driver.dart';
import '../../helpers/fake_notes.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/notes_tab.dart';

void main() {
  test('only the Notes tab can be locked', () {
    final locked = appTabs.where((tab) => tab.isLockable);
    expect(locked.map((tab) => tab.label), ['Notes']);
  });

  testWidgets('a page opened from a note is locked too', (tester) async {
    final phone = FakePhone();
    await phone.load();
    await phone.lock.unlock();
    final library = NotesLibrary(FakeNotes());
    await pumpScreen(tester, notesTab(NotesScreen(library: library)));
    final notes = tester.element(find.byType(NotesScreen));
    Navigator.of(notes)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => const Scaffold(body: Text('Secret')),
          ),
        )
        .ignore();
    await tester.pumpAndSettle();
    expect(find.text('Secret'), findsOneWidget);

    phone.leave(tester);
    phone.comeBack(tester, after: 60);
    await tester.pump();
    expect(find.text('Secret'), findsNothing);

    await tester.tap(find.text('Unlock'));
    await tester.pumpAndSettle();
    expect(find.text('Secret'), findsOneWidget);
  });
}

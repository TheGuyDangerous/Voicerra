import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/app_tab.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/common/panel_page.dart';
import 'package:voicerra/widgets/main/tab_navigator.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_app.dart';
import '../helpers/fake_notes.dart';
import '../helpers/split_driver.dart';

void main() {
  Future<FakeNotes> openNotes(WidgetTester tester, Look look) async {
    final notes = FakeNotes([
      for (final (index, title) in ['Shopping', 'Bank'].indexed)
        Note(id: index, title: title, createdTime: DateTime(2026, 1, 9)),
    ]);
    final page = NotesScreen(library: NotesLibrary(notes));
    final tab = AppTab(
      label: 'Notes',
      icon: Icons.note,
      page: page,
      isList: true,
    );
    await pumpScreen(
      tester,
      TabNavigator(navigatorKey: GlobalKey(), isSelected: true, tab: tab),
      size: sideways,
      look: look,
    );
    await tester.pumpAndSettle();
    return notes;
  }

  for (final look in Look.values) {
    testWidgets('${look.label} writes a note beside the list', (tester) async {
      final notes = await openNotes(tester, look);
      await tester.tap(find.text('Bank'));
      await tester.pumpAndSettle();
      final words = find.byType(TextField).last;
      await tester.enterText(words, 'Ask for the form');

      await tester.tap(find.text('Bank').first);
      await tester.pumpAndSettle();
      expect(find.text('Ask for the form'), findsOneWidget);

      await tester.tap(find.text('Shopping'));
      await pumpFiles(tester);
      expect(find.byType(NoteScreen), findsOneWidget);
      expect(notes.saved[1]!.description, 'Ask for the form');

      await resize(tester, phone);
      expect(find.byType(NoteScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    });
  }

  testWidgets('settings open beside the list', (tester) async {
    await pumpApp(tester, size: sideways);
    await openTab(tester, 'Settings');
    expect(find.widgetWithText(PanelPage, 'Look'), findsOneWidget);

    await tester.ensureVisible(find.text('You speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('You speak'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Arabic'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Arabic'));
    await tester.pumpAndSettle();
    expect(find.text('Get Arabic'), findsOneWidget);
    expect(find.widgetWithText(PanelPage, 'Look'), findsNothing);
  });

  testWidgets('home keeps the texts beside the microphone', (tester) async {
    await pumpApp(tester, size: sideways);
    expect(find.text('Your texts are kept here.'), findsOneWidget);
    await resize(tester, upright);
    expect(find.text('Your texts are kept here.'), findsNothing);
    expect(find.byType(AppSheet), findsNothing);
  });
}

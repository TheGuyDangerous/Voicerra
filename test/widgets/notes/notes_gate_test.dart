import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/source_text.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/screens/notes/notes_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/services/notes_lock/unlock_result.dart';
import 'package:voicerra/theme/look.dart';
import 'package:voicerra/widgets/voice/source_sheet.dart';

import '../../helpers/app_driver.dart';
import '../../helpers/fake_notes.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/home_driver.dart';
import '../../helpers/notes_tab.dart';

void main() {
  late FakePhone phone;
  final library = NotesLibrary(FakeNotes());

  setUp(() => phone = FakePhone());

  for (final look in Look.values) {
    testWidgets('${look.label} asks before it shows the notes', (tester) async {
      await phone.load();
      phone.answer = UnlockResult.failed;
      await pumpScreen(
        tester,
        notesTab(NotesScreen(library: library)),
        look: look,
      );
      expect(find.byTooltip('New note'), findsNothing);

      await tester.tap(find.text('Unlock'));
      await tester.pumpAndSettle();
      expect(find.textContaining('stay locked'), findsOneWidget);

      phone.answer = UnlockResult.opened;
      await tester.tap(find.text('Unlock'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('New note'), findsOneWidget);
    });
  }

  testWidgets('an open note is locked and keeps its unsaved text', (
    tester,
  ) async {
    await phone.load();
    await phone.lock.unlock();
    final home = HomeDriver();
    final screen = NoteScreen(
      library: library,
      listening: home.controller,
      downloads: home.downloads,
    );
    await pumpScreen(tester, notesTab(screen));
    await tester.enterText(find.byType(TextField).last, 'Half a thou');
    phone.leave(tester);
    phone.comeBack(tester, after: 60);
    await tester.pump();
    expect(find.text('Half a thou'), findsNothing);
    expect(tester.testTextInput.isVisible, isFalse);

    await tester.tap(find.text('Unlock'));
    await tester.pumpAndSettle();
    expect(find.text('Half a thou'), findsOneWidget);
  });

  testWidgets('the notes are covered while an iPhone switches apps', (
    tester,
  ) async {
    await phone.load();
    await phone.lock.unlock();
    await pumpScreen(tester, notesTab(NotesScreen(library: library)));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    expect(find.byTooltip('New note'), findsNothing);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(find.byTooltip('New note'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('Voice does not show locked notes', (tester) async {
    await phone.load();
    const sources = [
      SourceText('Talk', 'From Home'),
      SourceText('Diary', 'Secret', isNote: true),
    ];
    await pumpScreen(
      tester,
      const Scaffold(body: SourceSheet(sources: sources)),
    );
    expect(find.text('Talk'), findsOneWidget);
    expect(find.text('Diary'), findsNothing);
  });
}

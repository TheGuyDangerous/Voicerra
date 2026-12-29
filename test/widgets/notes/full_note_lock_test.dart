import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';

import '../../helpers/fake_app.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/split_driver.dart' hide phone;

void main() {
  late FakePhone device;

  Future<void> writeNote(WidgetTester tester) async {
    device = FakePhone();
    await device.load();
    await device.lock.unlock();
    await pumpApp(tester);
    await openTab(tester, 'Notes');
    await tester.tap(find.byTooltip('New note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Secret');
  }

  Future<void> lock(WidgetTester tester) async {
    device.leave(tester);
    device.comeBack(tester, after: 60);
    await tester.pump();
    expect(find.text('Secret'), findsNothing);
    expect(find.text('Unlock'), findsOneWidget);
    expect(tester.takeException(), isNull);
  }

  testWidgets('a full screen note is locked and keeps its text', (
    tester,
  ) async {
    await writeNote(tester);
    await lock(tester);
    await tester.tap(find.text('Unlock'));
    await tester.pumpAndSettle();
    expect(find.text('Secret'), findsOneWidget);
  });

  testWidgets('back leaves the locked note without showing it', (tester) async {
    await writeNote(tester);
    await lock(tester);
    await tester.tap(find.text('Back'));
    for (int frame = 0; frame < 40; frame++) {
      expect(find.text('Secret'), findsNothing);
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(find.byType(NoteScreen), findsNothing);
    expect(find.text('Unlock'), findsOneWidget);
    await openTab(tester, 'Home');
    expect(find.text('Unlock'), findsNothing);
  });

  testWidgets('a page opened from the note is locked and stays', (
    tester,
  ) async {
    await writeNote(tester);
    final note = tester.element(find.byType(NoteScreen));
    openVoice(note, 'Diary', 'Secret').ignore();
    await tester.pumpAndSettle();
    final page = tester.state(find.byType(VoiceScreen).last);
    await resize(tester, sideways);
    expect(tester.state(find.byType(VoiceScreen).last), page);
    await lock(tester);
    await tester.tap(find.text('Unlock'));
    await tester.pumpAndSettle();

    Navigator.pop(tester.element(find.byType(VoiceScreen).last));
    await tester.pumpAndSettle();
    expect(find.byType(NoteScreen), findsOneWidget);
    expect(find.text('Notes'), findsOneWidget);
  });
}

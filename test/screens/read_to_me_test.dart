import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/note.dart';
import 'package:voicerra/models/note_source.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/screens/notes/note_screen.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/theme/look.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_app.dart';
import '../helpers/fake_notes.dart';
import '../helpers/fake_texts.dart';
import '../helpers/home_driver.dart';
import '../helpers/recording_page.dart';

void main() {
  final row = find.text('Read it to me');

  Future<void> read(WidgetTester tester) async {
    await tester.ensureVisible(row);
    await tester.tap(row);
    await tester.pumpAndSettle();
  }

  Finder onVoicePage(String text) => find.descendant(
    of: find.byType(VoiceScreen),
    matching: find.widgetWithText(TextField, text),
  );

  for (final look in Look.values) {
    testWidgets('${look.label} reads a saved text', (tester) async {
      const text = SavedText(id: 5, title: 'Letter.m4a', opening: 'Dear Nani.');
      const piece = SpeechPiece(
        text: 'Dear Nani.',
        start: Duration.zero,
        end: Duration(seconds: 1),
      );
      final phone = HomeDriver(texts: FakeTexts()..put(text, [piece]));
      final screen = TextScreen(text: text, live: phone.translation);
      await pumpScreen(tester, screen, look: look);
      await tester.pumpAndSettle();

      await read(tester);
      expect(onVoicePage('Dear Nani.'), findsOneWidget);
    });

    testWidgets('${look.label} reads a recording', (tester) async {
      final page = RecordingPage();
      await page.open(tester, look: look);
      await tester.tap(find.byTooltip('More'));
      await tester.pumpAndSettle();

      await read(tester);
      expect(onVoicePage('Hello there. Whales sing.'), findsOneWidget);
    });

    testWidgets('${look.label} reads a note', (tester) async {
      final note = Note(
        id: 1,
        title: 'Bank',
        description: 'Ask for the form.',
        source: NoteSource.typed,
        createdTime: DateTime(2026),
      );
      final phone = HomeDriver();
      final screen = NoteScreen(
        note: note,
        library: NotesLibrary(FakeNotes([note])),
        listening: phone.controller,
        downloads: phone.downloads,
      );
      await pumpScreen(tester, screen, look: look);

      await read(tester);
      expect(onVoicePage('Ask for the form.'), findsOneWidget);
    });

    testWidgets('${look.label} goes from Home to reading', (tester) async {
      tester.view.physicalSize = const Size(1200, 2700);
      addTearDown(tester.view.reset);
      final controller = await pumpApp(tester);
      await controller.setLook(look);
      await tester.pumpAndSettle();
      final way = look == Look.calm ? 'Read a text aloud' : 'Read aloud';
      await tester.ensureVisible(find.text(way));
      await tester.tap(find.text(way));
      await tester.pumpAndSettle();

      expect(find.byType(VoiceScreen).hitTestable(), findsOneWidget);
    });
  }
}

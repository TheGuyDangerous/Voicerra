import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recording_editor.dart';

import '../helpers/app_driver.dart';
import '../helpers/recording_page.dart';

void main() {
  testWidgets('a stopped text stays on its page and goes with it', (
    tester,
  ) async {
    final page = RecordingPage();
    await page.open(tester, hasText: false);
    await tester.tap(find.text('Write the text'));
    await pumpFiles(tester);
    page.recordings.engine.finishPiece('Good morning.', second: 1);
    await pumpFiles(tester);
    await tester.tap(find.text('Stop'));
    await pumpFiles(tester);

    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.text('Only a part of the text'), findsOneWidget);
    expect(find.text('Write the whole text'), findsOneWidget);

    final recordings = page.recordings;
    final editor = RecordingEditor(recordings.texts);
    final cut = editor.trim(
      recordings.library.recordings.single,
      Duration.zero,
      const Duration(milliseconds: 800),
    );
    await pumpFiles(tester);
    await cut;
    final (text, pieces) = recordings.savedTexts.saved.values.single;
    expect(text.length, const Duration(milliseconds: 800));
    expect(pieces.single.end, const Duration(milliseconds: 800));

    await page.choose(tester, 'Delete');
    expect(
      find.text('Delete the recording and its text for good ?'),
      findsOneWidget,
    );
    await tester.tap(find.text('Yes'));
    await tester.pumpAndSettle();
    await pumpFiles(tester);
    expect(recordings.savedTexts.saved, isEmpty);
  });
}

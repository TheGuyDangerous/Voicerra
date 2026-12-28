import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_player.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  testWidgets('a new recording gets its text without a tap', (tester) async {
    FakeRecorder();
    FakePlayer(canPlay: true);
    final recordings = RecordingsDriver();
    await pumpScreen(tester, RecorderScreen(texts: recordings.texts));
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Start recording'));
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Stop and save'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText), 'Lecture');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await pumpFiles(tester);
    expect(find.text('Writing the text, 0%'), findsOneWidget);

    await tester.tap(find.text('Lecture'));
    await tester.pumpAndSettle();
    recordings.engine.finishPiece('Good morning.', second: 1);
    recordings.engine.end();
    await pumpFiles(tester);
    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.text('Stop'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning.'), findsOneWidget);
    expect(find.textContaining('Writing the text'), findsNothing);
  });
}

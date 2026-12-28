import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';
import '../helpers/wav_bytes.dart';

void main() {
  testWidgets('a draft found by the next recording gets its text', (
    tester,
  ) async {
    final recorder = FakeRecorder();
    final recordings = RecordingsDriver();
    await pumpScreen(tester, RecorderScreen(texts: recordings.texts));
    await pumpFiles(tester);
    recorder.draft.writeAsBytesSync(wavBytes(100));

    await tester.tap(find.byTooltip('Start recording'));
    await pumpFiles(tester);

    expect(find.textContaining('An unsaved recording is back'), findsOneWidget);
    final lost = recordings.library.recordings.single;
    expect(lost.details.step, RecordingStep.waiting);
    expect(recordings.texts.isWriting(lost), isTrue);
    expect(find.text('Pause'), findsOneWidget);
    await pumpFiles(tester);
    recordings.engine.end();
    await pumpFiles(tester);
  });

  testWidgets('a name stays when the phone ends the recording', (tester) async {
    final recorder = FakeRecorder();
    final recordings = RecordingsDriver(hasModel: false);
    await pumpScreen(tester, RecorderScreen(texts: recordings.texts));
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Start recording'));
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Stop and save'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText).last, 'Lecture');
    recorder.endBySystem();
    await pumpFiles(tester);

    await tester.tap(find.text('Save').last);
    await tester.pumpAndSettle();
    await pumpFiles(tester);

    expect(recordings.library.recordings.single.title, 'Lecture');
  });
}

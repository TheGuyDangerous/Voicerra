import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  Future<void> startRecording(WidgetTester tester) async {
    await pumpScreen(
      tester,
      RecorderScreen(texts: RecordingsDriver(hasModel: false).texts),
    );
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Start recording'));
    await pumpFiles(tester);
    expect(find.text('Pause'), findsOneWidget);
  }

  testWidgets('a draft of the last start is saved', (tester) async {
    final recorder = FakeRecorder();
    recorder.draft.writeAsBytesSync(List.filled(500, 0));

    await pumpScreen(
      tester,
      RecorderScreen(texts: RecordingsDriver(hasModel: false).texts),
    );
    await pumpFiles(tester);

    expect(find.textContaining('An unsaved recording is back'), findsOneWidget);
    expect(find.textContaining('Recording_'), findsOneWidget);
  });

  testWidgets('a recording the system ended is saved', (tester) async {
    final recorder = FakeRecorder();
    await startRecording(tester);

    recorder.endBySystem();
    await pumpFiles(tester);

    expect(find.textContaining('The device ended'), findsOneWidget);
    expect(find.textContaining('Recording_'), findsOneWidget);
    expect(find.byTooltip('Start recording').hitTestable(), findsOneWidget);
  });

  testWidgets('a recording is kept when its name cannot be used', (
    tester,
  ) async {
    final recorder = FakeRecorder();
    await startRecording(tester);
    await tester.tap(find.text('Pause'));
    await pumpFiles(tester);
    recorder.failing.add('stop');

    await tester.tap(find.byTooltip('Stop and save'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await pumpFiles(tester);

    expect(find.textContaining('saved under its date'), findsOneWidget);
    expect(find.textContaining('Recording_'), findsOneWidget);
  });

  testWidgets('says that a recording cannot go on', (tester) async {
    final recorder = FakeRecorder();
    await startRecording(tester);
    await tester.tap(find.text('Pause'));
    await pumpFiles(tester);
    recorder.failing.add('resume');

    await tester.tap(find.text('Continue'));
    await pumpFiles(tester);

    expect(find.text('The recording could not go on.'), findsOneWidget);
    expect(find.byTooltip('Stop and save'), findsOneWidget);
  });
}

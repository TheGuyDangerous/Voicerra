import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  Future<FakeRecorder> record(WidgetTester tester) async {
    final recorder = FakeRecorder();
    final texts = RecordingsDriver().texts;
    await pumpScreen(tester, RecorderScreen(texts: texts));
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Start recording'));
    await pumpFiles(tester);
    return recorder;
  }

  Future<void> stopAndCancel(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Stop and save'));
    await pumpFiles(tester);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Cancel'));
    await pumpFiles(tester);
  }

  testWidgets('a cancelled save lets the recording go on', (tester) async {
    final recorder = await record(tester);
    await stopAndCancel(tester);
    expect(recorder.calls.last, 'resume');
  });

  testWidgets('a paused recording stays paused', (tester) async {
    final recorder = await record(tester);
    await tester.tap(find.text('Pause'));
    await pumpFiles(tester);
    await stopAndCancel(tester);
    expect(recorder.calls, isNot(contains('resume')));
  });
}

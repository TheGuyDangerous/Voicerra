import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:record/record.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';

import '../helpers/app_driver.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  Future<FakeRecorder> hideWhileRecording(
    WidgetTester tester, {
    required bool isServiceOn,
  }) async {
    final recorder = FakeRecorder();
    mockChannel('com.voicerra/device', (call) {
      return call.method == 'isRecordingServiceOn' ? isServiceOn : null;
    });
    final texts = RecordingsDriver().texts;
    await pumpScreen(tester, RecorderScreen(texts: texts));
    await pumpFiles(tester);
    await tester.tap(find.byTooltip('Start recording'));
    await pumpFiles(tester);
    sendToBackground(tester);
    await pumpFiles(tester);
    return recorder;
  }

  testWidgets('a recording goes on in the background', (tester) async {
    final recorder = await hideWhileRecording(tester, isServiceOn: true);

    expect(recorder.calls, isNot(contains('pause')));
    expect(find.text('Pause'), findsOneWidget);
  }, variant: TargetPlatformVariant.mobile());

  testWidgets('sound of other apps does not pause it on Android', (
    tester,
  ) async {
    final recorder = await hideWhileRecording(tester, isServiceOn: true);

    final isAndroid = defaultTargetPlatform == TargetPlatform.android;
    final mode = isAndroid
        ? AudioInterruptionMode.none
        : AudioInterruptionMode.pauseResume;
    expect(recorder.config['audioInterruption'], mode.index);
  }, variant: TargetPlatformVariant.mobile());

  testWidgets('it pauses when Android does not let it go on', (tester) async {
    final recorder = await hideWhileRecording(tester, isServiceOn: false);

    expect(recorder.calls, contains('pause'));
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}

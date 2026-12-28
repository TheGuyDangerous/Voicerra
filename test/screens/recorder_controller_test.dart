import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/services/recordings/recording_drafts.dart';

import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeRecorder recorder;
  late RecorderController controller;
  late RecordingsDriver recordings;
  late int endings;

  setUp(() {
    recorder = FakeRecorder();
    endings = 0;
    recordings = RecordingsDriver();
    controller = RecorderController(
      drafts: RecordingDrafts(recordings.library),
      onEndedBySystem: () => endings++,
    );
    addTearDown(() {
      controller.dispose();
      return pumpEventQueue();
    });
  });

  Future<void> start() async {
    await controller.start();
    await pumpEventQueue();
  }

  test('records, pauses, goes on and saves', () async {
    await start();
    expect(controller.isRecording, isTrue);

    await controller.pause();
    await pumpEventQueue();
    expect(controller.isPaused, isTrue);

    await controller.resume();
    await pumpEventQueue();
    expect(controller.isRecording, isTrue);

    await controller.save('Lecture');
    expect(controller.isIdle, isTrue);
    expect(recorder.saved.listSync().single.path, endsWith('Lecture.wav'));
    expect(endings, 0);
  });

  test('a cancelled recording is gone', () async {
    await start();
    await controller.cancel();

    expect(controller.isIdle, isTrue);
    expect(recorder.draft.existsSync(), isFalse);
    expect(await controller.recoverDraft(), isNull);
  });

  test('records again after the system ended a recording', () async {
    await start();
    recorder.endBySystem();
    await pumpEventQueue();
    expect(controller.isIdle, isTrue);
    expect(endings, 1);

    await start();

    expect(controller.isRecording, isTrue);
    expect(recorder.saved.listSync(), hasLength(1));
  });

  test('a running recording is not taken for a lost one', () async {
    await start();

    expect(await controller.recoverDraft(), isNull);
    expect(recorder.draft.existsSync(), isTrue);
  });

  for (final call in ['stop', 'cancel', 'dispose']) {
    test('can record again after a failed $call', () async {
      await start();
      recorder.failing.add(call);
      final action = call == 'cancel'
          ? controller.cancel()
          : controller.save('Lecture');
      await expectLater(action, throwsA(isA<PlatformException>()));
      recorder.failing.clear();

      await start();

      expect(controller.isRecording, isTrue);
      expect(recorder.saved.listSync(), hasLength(1));
    });
  }
}

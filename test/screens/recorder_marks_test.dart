import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/services/recordings/recording_drafts.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/utils/prepare_playing.dart';

import '../helpers/fake_microphone.dart';
import '../helpers/fake_recorder.dart';
import '../helpers/fake_recordings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeRecorder recorder;
  late RecordingsDriver recordings;
  late RecorderController controller;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    recorder = FakeRecorder();
    recordings = RecordingsDriver();
    controller = RecorderController(
      drafts: RecordingDrafts(recordings.library),
      onEndedBySystem: () {},
    );
    addTearDown(() {
      controller.dispose();
      return pumpEventQueue();
    });
  });

  test('marks stay with the saved recording', () async {
    await controller.start();
    await pumpEventQueue();
    await controller.mark();
    expect(recordings.rows.saved['draft.wav']!.marks, hasLength(1));

    final saved = (await controller.save('Lecture'))!;

    expect(saved.marks, controller.marks);
    expect(recordings.rows.saved.keys, ['Lecture.wav']);
  });

  test('the level moves while recording', () async {
    recorder.isRunning = true;
    await controller.start();
    await Future<void>.delayed(const Duration(milliseconds: 250));

    expect(controller.meter.value.last, greaterThan(0.5));
    recorder.isRunning = false;
  });

  test('knows who paused it', () async {
    await controller.start();
    await pumpEventQueue();
    recorder.pauseBySystem();
    await pumpEventQueue();
    expect(controller.isInterrupted, isTrue);

    await controller.pause();
    expect(recorder.calls.last, 'pause');
    expect(controller.isInterrupted, isFalse);

    await controller.resume();
    await pumpEventQueue();
    expect(controller.isRecording, isTrue);

    await controller.pause();
    await pumpEventQueue();
    expect(controller.isInterrupted, isFalse);
  });

  test('a recording ends listening and keeps its text', () async {
    final microphone = FakeMicrophone();
    final listening = ListeningController(
      engine: recordings.engine,
      microphone: microphone,
      library: recordings.library.texts,
    );
    await listening.start();
    recordings.engine.write('Good morn');
    await pumpEventQueue();

    await controller.start();

    expect(microphone.isOpen, isFalse);
    expect(listening.isOn, isFalse);
    expect(recordings.savedTexts.saved.values.single.$1.opening, 'Good morn');
    expect(MicrophoneTurn.instance.isRecording, isTrue);
    await expectLater(preparePlaying(), throwsA(isA<MicrophoneTaken>()));

    await controller.cancel();
    expect(MicrophoneTurn.instance.isRecording, isFalse);
  });
}

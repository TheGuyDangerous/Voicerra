import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';

import '../helpers/fake_player.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('jumps to a time but never out of the recording', () async {
    final player = FakePlayer(canPlay: true);
    final controller = AudioPlayerController(const Duration(seconds: 3));
    await controller.load('/recordings/Lecture.wav');

    await controller.jumpTo(const Duration(seconds: 2));
    await controller.moveBy(10);
    await controller.moveBy(-10);

    expect(player.jumps, [2000000, 3000000, 0]);
    controller.dispose();
  });

  test('does not play into a running recording', () async {
    FakePlayer(canPlay: true);
    final controller = AudioPlayerController(const Duration(seconds: 3));
    await controller.load('/recordings/Lecture.wav');
    MicrophoneTurn.instance.isRecording = true;
    addTearDown(() => MicrophoneTurn.instance.isRecording = false);

    await expectLater(controller.toggle(), throwsA(isA<MicrophoneTaken>()));
    expect(controller.isPlaying, isFalse);
    controller.dispose();
  });
}

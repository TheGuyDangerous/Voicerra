import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';

import '../helpers/fake_player.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final lecture = File('/recordings/Lecture.wav');

  test('plays a recording to its end', () async {
    final player = FakePlayer(canPlay: true);
    final controller = PlayerController();
    final playback = controller.toggle(lecture);
    await pumpEventQueue();

    expect(controller.playingPath, lecture.path);
    expect(controller.duration, const Duration(seconds: 3));

    player.finish();
    await playback;
    expect(controller.playingPath, isNull);
  });

  test('a second tap stops it', () async {
    FakePlayer(canPlay: true);
    final controller = PlayerController();
    unawaited(controller.toggle(lecture));
    await pumpEventQueue();

    await controller.toggle(lecture);

    expect(controller.playingPath, isNull);
  });

  test('a file that cannot be played is an error', () async {
    FakePlayer(canPlay: false);
    final controller = PlayerController();

    await expectLater(
      controller.toggle(lecture),
      throwsA(isA<PlayerException>()),
    );
    expect(controller.playingPath, isNull);
  });
}

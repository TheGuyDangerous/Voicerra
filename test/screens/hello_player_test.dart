import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/ready_voices.dart';
import 'package:voicerra/screens/voice/hello_player.dart';

import '../helpers/fake_downloads.dart';
import '../helpers/fake_pieces.dart';
import '../helpers/fake_voice.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every ready voice says hello without its model', () async {
    mockSupportFolder();
    final sounds = FakePieces();
    final engine = FakeVoice();
    final player = HelloPlayer(engine);

    for (final (index, voice) in readyVoices.indexed) {
      player.toggle(voice).ignore();
      expect(player.loadingId, isNull);
      await sounds.untilLoaded(index + 1);
    }
    expect(engine.lines, isEmpty);
    player.dispose();
  });

  test('the sounds stay small', () {
    final sounds = Directory('assets/hello').listSync().cast<File>();
    expect(sounds, hasLength(readyVoices.length));
    expect(sounds.every((sound) => sound.lengthSync() < 40000), isTrue);
  });
}

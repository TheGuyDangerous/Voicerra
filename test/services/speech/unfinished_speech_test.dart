import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/speech_update.dart';
import 'package:voicerra/services/speech/unfinished_speech.dart';

import '../../helpers/fake_downloads.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory folder;
  late UnfinishedSpeech speech;

  setUp(() {
    folder = mockSupportFolder();
    const offset = Duration(seconds: 60);
    speech = UnfinishedSpeech(textId: 7, offset: offset);
  });

  Future<void> hear(int seconds, {int sound = 1}) async {
    for (int i = 0; i < seconds * 10; i++) {
      speech.hear(Uint8List(3200)..fillRange(0, 3200, sound));
    }
    await pumpEventQueue();
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }

  void follow(int second, {String text = '', bool hasPiece = false}) {
    final at = Duration(seconds: second);
    final piece = SpeechPiece(text: 'Done.', start: Duration.zero, end: at);
    speech.follow(
      SpeechUpdate(position: at, text: text, pieces: [if (hasPiece) piece]),
      piecesBefore: hasPiece ? 4 : 3,
    );
  }

  List<File> files() {
    final listening = Directory('${folder.path}/listening');
    if (!listening.existsSync()) return [];
    return listening.listSync().cast<File>();
  }

  test('keeps nothing while nobody speaks', () async {
    for (int second = 1; second < 12; second++) {
      await hear(1);
      follow(second);
    }
    expect(files(), isEmpty);
  });

  test('keeps sound that is not written yet, until it is', () async {
    await hear(20);
    expect(files(), hasLength(1));
    follow(10);
    follow(20);
    await hear(0);
    expect(files(), isEmpty);
  });

  test('keeps the running sentence and a little before it', () async {
    await hear(20);
    follow(20);
    follow(20, text: 'Dear');
    await hear(3, sound: 2);

    final file = files().single;
    expect(file.path, endsWith('/7-75000-3.wav'));
    expect(file.lengthSync(), closeTo(8 * 32000, 32000));
    expect(file.readAsBytesSync().last, 2);
  });

  test('a finished sentence leaves only what was said after it', () async {
    follow(0, text: 'Dear');
    await hear(6);
    follow(4, hasPiece: true);
    await hear(0);
    expect(files(), isEmpty);

    follow(5, text: 'Nani');
    await hear(1);
    final file = files().single;
    expect(file.path, endsWith('/7-64000-3.wav'));
    expect(file.lengthSync(), closeTo(3 * 32000, 32000));
  });

  test('the end of listening deletes the sound', () async {
    follow(0, text: 'Dear');
    await hear(3);
    expect(files(), hasLength(1));
    await speech.drop();
    expect(files(), isEmpty);
  });
}

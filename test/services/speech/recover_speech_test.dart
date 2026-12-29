import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/speech/recover_speech.dart';
import 'package:voicerra/services/texts/text_library.dart';

import '../../helpers/fake_downloads.dart';
import '../../helpers/fake_engine.dart';
import '../../helpers/fake_microphone.dart';
import '../../helpers/fake_texts.dart';
import '../../helpers/installed_model.dart';

void main() {
  final models = FakeStore(isReady: true);
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory folder;
  late FakeTexts texts;
  late FakeEngine next;

  Future<void> wait() => Future.delayed(const Duration(milliseconds: 500));

  Future<ListeningController> talk() async {
    SharedPreferences.setMockInitialValues({});
    folder = mockSupportFolder();
    texts = FakeTexts();
    next = FakeEngine();
    final engine = FakeEngine();
    final microphone = FakeMicrophone();
    final controller = ListeningController(
      engine: engine,
      microphone: microphone,
      library: TextLibrary(texts),
    );
    await controller.start();
    microphone.send(Uint8List(5 * 32000));
    engine.finishPiece('Dear Nani.', second: 5);
    engine.write('My tr', second: 5);
    await pumpEventQueue();
    microphone.send(Uint8List(2 * 32000));
    await wait();
    return controller;
  }

  List<FileSystemEntity> files() =>
      Directory('${folder.path}/listening').listSync();

  test('writes a lost sentence into the same text', () async {
    await talk();
    expect(files(), hasLength(1));

    final recovery = recoverSpeech(next, TextLibrary(texts), models);
    await wait();
    next.finishPiece('My train is late.', second: 2);
    next.end();
    await recovery;

    final (text, pieces) = texts.saved.values.single;
    expect(pieces.map((piece) => piece.text), [
      'Dear Nani.',
      'My train is late.',
    ]);
    expect(pieces.last.end, const Duration(seconds: 7));
    expect(text.opening, 'Dear Nani. My train is late.');
    expect(files(), isEmpty);
  });

  test('does not write a sentence twice after a stop', () async {
    final controller = await talk();
    controller.stop().ignore();
    await wait();
    expect(texts.saved.values.single.$2, hasLength(2));

    final recovery = recoverSpeech(next, TextLibrary(texts), models);
    await wait();
    next.finishPiece('My train.', second: 2);
    next.end();
    await recovery;
    expect(texts.saved.values.single.$2, hasLength(2));
    expect(texts.saved.values.single.$2.last.text, 'My train.');
  });

  test('gives up on a sound that already broke one start', () async {
    await talk();
    final name = files().single.path;
    File(name).renameSync('$name.tried');

    await recoverSpeech(next, TextLibrary(texts), models);
    expect(next.actions, isEmpty);
    expect(files(), isEmpty);
  });
}

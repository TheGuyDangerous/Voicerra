import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/unfinished_sentence.dart';
import 'package:voicerra/services/speech/recover_speech.dart';
import 'package:voicerra/services/speech/sentence_store.dart';
import 'package:voicerra/services/texts/text_library.dart';

import '../../helpers/fake_downloads.dart';
import '../../helpers/fake_engine.dart';
import '../../helpers/fake_texts.dart';
import '../../helpers/installed_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory folder;
  late FakeTexts texts;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    folder = mockSupportFolder();
    texts = FakeTexts();
    const sentence = UnfinishedSentence(
      textId: 7,
      start: Duration.zero,
      piecesBefore: 0,
    );
    await const SentenceStore().create(sentence, Uint8List(32000));
  });

  List<FileSystemEntity> files() =>
      Directory('${folder.path}/listening').listSync();

  Future<void> recover(void Function(FakeEngine engine) answer) async {
    final engine = FakeEngine();
    final models = FakeStore(isReady: true);
    final recovery = recoverSpeech(engine, TextLibrary(texts), models);
    while (engine.actions.isEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    answer(engine);
    await recovery;
  }

  test('a sentence waits until the model is back', () async {
    final models = FakeStore(isReady: false);
    await recoverSpeech(FakeEngine(), TextLibrary(texts), models);
    expect(files(), hasLength(1));
  });

  test('a sentence is tried once more after an error', () async {
    await recover((engine) => engine.fail('no memory'));
    expect(files(), hasLength(1));

    await recover(
      (engine) => engine
        ..finishPiece('My train is late.', second: 1)
        ..end(),
    );
    expect(texts.saved[7]!.$1.opening, 'My train is late.');
    expect(files(), isEmpty);
  });

  test('a sentence that fails twice is given up', () async {
    await recover((engine) => engine.fail('no memory'));
    await recover((engine) => engine.fail('no memory'));
    expect(files(), isEmpty);
  });
}

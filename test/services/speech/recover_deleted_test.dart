import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/unfinished_sentence.dart';
import 'package:voicerra/services/speech/recover_speech.dart';
import 'package:voicerra/services/speech/sentence_store.dart';
import 'package:voicerra/services/texts/text_library.dart';

import '../../helpers/fake_downloads.dart';
import '../../helpers/fake_engine.dart';
import '../../helpers/fake_texts.dart';
import '../../helpers/installed_model.dart';

void main() {
  final models = FakeStore(isReady: true);
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<FakeTexts> recover({required bool isDeleted}) async {
    SharedPreferences.setMockInitialValues({});
    mockSupportFolder();
    const text = SavedText(id: 7, opening: 'Dear Nani.');
    final texts = FakeTexts()..put(text);
    final library = TextLibrary(texts);
    final engine = FakeEngine();
    const sentence = UnfinishedSentence(
      textId: 7,
      start: Duration.zero,
      piecesBefore: 0,
    );
    await const SentenceStore().create(sentence, Uint8List(32000));

    final recovery = recoverSpeech(engine, library, models);
    while (engine.actions.isEmpty) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    if (isDeleted) await library.delete(text);
    engine.finishPiece('My train is late.', second: 1);
    engine.end();
    await recovery;
    return texts;
  }

  test('a text deleted meanwhile does not come back', () async {
    expect((await recover(isDeleted: true)).saved, isEmpty);
  });

  test('a text that is still there gets its sentence', () async {
    final texts = await recover(isDeleted: false);
    expect(texts.saved[7]!.$1.opening, 'My train is late.');
  });
}

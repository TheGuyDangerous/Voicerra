import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/unfinished_sentence.dart';
import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/speech/sentence_store.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/services/texts/text_library.dart';

Future<void> recoverSpeech(
  SpeechEngine engine,
  TextLibrary library,
  ModelStore models,
) async {
  if (!await models.isInstalled(speechModel)) return;
  await library.load();
  for (final file in await const SentenceStore().takeLost()) {
    final sentence = UnfinishedSentence.fromName(
      p.basename(file.path).split('.').first,
    );
    try {
      if (sentence != null) await _write(engine, library, file, sentence);
      await file.delete();
    } catch (_) {
      await const SentenceStore().keepForLater(file);
    }
  }
}

Future<void> _write(
  SpeechEngine engine,
  TextLibrary library,
  File file,
  UnfinishedSentence sentence,
) async {
  final id = sentence.textId;
  SavedText? find() => library.texts.where((text) => text.id == id).firstOrNull;
  final wasSaved = find() != null;
  final language = await SpeechSettings.instance.load();
  final session = engine.transcribe(file.path, language: language.code);
  final found = <SpeechPiece>[
    await for (final update in session.updates)
      for (final piece in update.pieces) piece.moved(sentence.start),
  ];
  if (found.isEmpty) return;
  final saved = find();
  if (wasSaved && saved == null) return;
  final before = saved == null
      ? const <SpeechPiece>[]
      : (await library.piecesOf(saved)).take(sentence.piecesBefore);
  final pieces = [...before, ...found];
  final text = SavedText.fromPieces(
    pieces,
    id: id,
    title: saved?.title ?? '',
    length: sentence.start + session.total,
  );
  await library.save(text, pieces, from: before.length);
}

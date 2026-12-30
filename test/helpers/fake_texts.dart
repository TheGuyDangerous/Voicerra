import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/services/texts/texts_database.dart';

class FakeTexts extends TextsDatabase {
  final Map<int, (SavedText, List<SpeechPiece>)> saved = {};
  int reads = 0;

  void put(SavedText text, [List<SpeechPiece> pieces = const []]) =>
      saved[text.id] = (text, pieces);

  @override
  Future<List<SavedText>> readTexts() async {
    final texts = [for (final (text, _) in saved.values) text];
    return texts..sort((a, b) => b.id.compareTo(a.id));
  }

  @override
  Future<List<SpeechPiece>> readPieces(int id) async {
    reads++;
    return saved[id]!.$2;
  }

  @override
  Future<void> save(SavedText text, List<SpeechPiece> pieces, int from) async =>
      put(text, pieces);

  @override
  Future<void> move(SavedText text) async => put(text, saved[text.id]!.$2);

  @override
  Future<void> delete(int id) async => saved.remove(id);
}

class FakeSound extends SoundFile {
  FakeSound(super.path);

  @override
  Future<String> open(void Function(double progress) onProgress) async {
    if (path.endsWith('.pdf')) throw const FormatException('no sound');
    return path;
  }
}

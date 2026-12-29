import 'package:flutter/foundation.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/texts/translations.dart';

class TextLibrary with ChangeNotifier {
  static final TextLibrary instance = TextLibrary(TextsDatabase());

  final TextsDatabase _database;
  final Translations translations;
  List<SavedText> texts = [];

  TextLibrary(this._database, {Translations? translations})
    : translations = translations ?? Translations(_database);

  Future<void> load() async {
    texts = await _database.readTexts();
    notifyListeners();
  }

  Future<List<SpeechPiece>> piecesOf(SavedText text) =>
      _database.readPieces(text.id);

  Future<void> save(
    SavedText text,
    List<SpeechPiece> pieces, {
    int from = 0,
  }) async {
    await _database.save(text, pieces, from);
    texts = [
      text,
      for (final other in texts)
        if (other.id != text.id) other,
    ]..sort((a, b) => b.id.compareTo(a.id));
    notifyListeners();
  }

  Future<void> delete(SavedText text) async {
    await _database.delete(text.id);
    texts = texts.where((other) => other.id != text.id).toList();
    notifyListeners();
  }
}

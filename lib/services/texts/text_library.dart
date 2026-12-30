import 'package:flutter/foundation.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/texts/translations.dart';

class TextLibrary with ChangeNotifier {
  static final TextLibrary instance = TextLibrary(TextsDatabase());

  final TextsDatabase _database;
  final Translations translations;
  List<SavedText> texts = [];

  TextLibrary(this._database, {Translations? translations})
    : translations = translations ?? Translations(_database);

  List<SavedText> get shown => [
    ...inPlace(TextPlace.pinned),
    ...inPlace(TextPlace.latest),
  ];

  List<SavedText> inPlace(TextPlace place) =>
      texts.where((text) => text.place == place).toList();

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
    final old = texts.where((other) => other.id == text.id).firstOrNull;
    final next = old == null ? text : text.movedTo(old.place);
    await _database.save(next, pieces, from);
    _show(next);
  }

  Future<void> move(SavedText text, TextPlace place) async {
    final next = text.movedTo(place);
    _show(next);
    try {
      await _database.move(next);
    } catch (_) {
      _show(text);
      rethrow;
    }
  }

  void _show(SavedText text) {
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

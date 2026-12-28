import 'package:characters/characters.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/utils/first_words.dart';

class SavedText {
  static const int _openingLength = 240;

  final int id;
  final String title;
  final String opening;
  final String language;
  final Duration length;

  const SavedText({
    required this.id,
    this.title = '',
    this.opening = '',
    this.language = '',
    this.length = Duration.zero,
  });

  factory SavedText.fromPieces(
    List<SpeechPiece> pieces, {
    required int id,
    required String title,
    required Duration length,
  }) {
    final start = pieces.take(20).map((piece) => piece.text).join(' ');
    return SavedText(
      id: id,
      title: title,
      opening: '${start.characters.take(_openingLength)}',
      language: _mainLanguage(pieces),
      length: length,
    );
  }

  factory SavedText.fromRow(Map<String, Object?> row) {
    return SavedText(
      id: row['id'] as int,
      title: row['title'] as String,
      opening: row['opening'] as String,
      language: row['language'] as String,
      length: Duration(milliseconds: row['length'] as int),
    );
  }

  DateTime get createdTime => DateTime.fromMicrosecondsSinceEpoch(id);

  String get heading => title.isEmpty ? _firstWords : title;

  String get rest =>
      title.isEmpty ? opening.substring(_firstWords.length).trim() : opening;

  String get _firstWords => firstWords(opening);

  static String _mainLanguage(List<SpeechPiece> pieces) {
    final letters = <String, int>{};
    for (final piece in pieces) {
      if (piece.language.isEmpty) continue;
      letters[piece.language] =
          (letters[piece.language] ?? 0) + piece.text.length;
    }
    if (letters.isEmpty) return '';
    return letters.entries.reduce((a, b) => b.value > a.value ? b : a).key;
  }

  SavedText renamed(String title) {
    return SavedText(
      id: id,
      title: title,
      opening: opening,
      language: language,
      length: length,
    );
  }

  Map<String, Object?> toRow() {
    return {
      'id': id,
      'title': title,
      'opening': opening,
      'language': language,
      'length': length.inMilliseconds,
    };
  }
}

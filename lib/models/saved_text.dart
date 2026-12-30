import 'package:characters/characters.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/utils/first_words.dart';
import 'package:voicerra/utils/languages_of.dart';

class SavedText {
  static const int _openingLength = 240;

  final int id;
  final String title;
  final String opening;
  final List<String> languages;
  final Duration length;

  const SavedText({
    required this.id,
    this.title = '',
    this.opening = '',
    this.languages = const [],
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
      languages: languagesOf(pieces),
      length: length,
    );
  }

  factory SavedText.fromRow(Map<String, Object?> row) {
    return SavedText(
      id: row['id'] as int,
      title: row['title'] as String,
      opening: row['opening'] as String,
      languages: [
        for (final code in (row['language'] as String).split(','))
          if (code.isNotEmpty) code,
      ],
      length: Duration(milliseconds: row['length'] as int),
    );
  }

  DateTime get createdTime => DateTime.fromMicrosecondsSinceEpoch(id);

  String get language => languages.isEmpty ? '' : languages.first;

  String get heading => title.isEmpty ? _firstWords : title;

  String get rest =>
      title.isEmpty ? opening.substring(_firstWords.length).trim() : opening;

  String get _firstWords => firstWords(opening);

  SavedText renamed(String title) {
    return SavedText(
      id: id,
      title: title,
      opening: opening,
      languages: languages,
      length: length,
    );
  }

  Map<String, Object?> toRow() {
    return {
      'id': id,
      'title': title,
      'opening': opening,
      'language': languages.join(','),
      'length': length.inMilliseconds,
    };
  }
}

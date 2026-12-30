import 'package:characters/characters.dart';
import 'package:voicerra/models/speech_piece.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/utils/first_words.dart';
import 'package:voicerra/utils/languages_of.dart';

class SavedText {
  static const int _openingLength = 240;

  final int id;
  final String title;
  final String opening;
  final List<String> languages;
  final Duration length;
  final TextPlace place;

  const SavedText({
    required this.id,
    this.title = '',
    this.opening = '',
    this.languages = const [],
    this.length = Duration.zero,
    this.place = TextPlace.latest,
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
      place: TextPlace.values.byName(row['place'] as String),
    );
  }

  DateTime get createdTime => DateTime.fromMicrosecondsSinceEpoch(id);

  String get language => languages.isEmpty ? '' : languages.first;

  String get heading => title.isEmpty ? _firstWords : title;

  String get rest =>
      title.isEmpty ? opening.substring(_firstWords.length).trim() : opening;

  String get _firstWords => firstWords(opening);

  SavedText renamed(String title) => _copy(title: title);

  SavedText movedTo(TextPlace place) => _copy(place: place);

  SavedText _copy({String? title, TextPlace? place}) {
    return SavedText(
      id: id,
      title: title ?? this.title,
      opening: opening,
      languages: languages,
      length: length,
      place: place ?? this.place,
    );
  }

  Map<String, Object?> toRow() {
    return {
      'id': id,
      'title': title,
      'opening': opening,
      'language': languages.join(','),
      'length': length.inMilliseconds,
      'place': place.name,
    };
  }
}

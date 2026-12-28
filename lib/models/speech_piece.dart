class SpeechPiece {
  final String text;
  final Duration start;
  final Duration end;
  final String language;

  const SpeechPiece({
    required this.text,
    required this.start,
    required this.end,
    this.language = '',
  });

  factory SpeechPiece.fromRow(Map<String, Object?> row) {
    return SpeechPiece(
      text: row['words'] as String,
      start: Duration(milliseconds: row['started'] as int),
      end: Duration(milliseconds: row['ended'] as int),
      language: row['language'] as String,
    );
  }

  SpeechPiece moved(Duration offset) {
    return SpeechPiece(
      text: text,
      start: start + offset,
      end: end + offset,
      language: language,
    );
  }

  Map<String, Object?> toRow() {
    return {
      'words': text,
      'started': start.inMilliseconds,
      'ended': end.inMilliseconds,
      'language': language,
    };
  }
}

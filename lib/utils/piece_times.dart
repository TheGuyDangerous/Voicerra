import 'package:voicerra/models/speech_piece.dart';

int pieceAt(List<SpeechPiece> pieces, Duration position) =>
    pieces.lastIndexWhere((piece) => piece.start <= position);

Duration timeOfLetter(SpeechPiece piece, int letter) {
  if (piece.text.isEmpty) return piece.start;
  final part = letter.clamp(0, piece.text.length) / piece.text.length;
  return piece.start + (piece.end - piece.start) * part;
}

List<Duration> trimMarks(List<Duration> marks, Duration start, Duration end) {
  return [
    for (final mark in marks)
      if (mark >= start && mark <= end) mark - start,
  ];
}

List<SpeechPiece> trimPieces(
  List<SpeechPiece> pieces,
  Duration start,
  Duration end,
) {
  return [
    for (final piece in pieces)
      if (_isInside((piece.start + piece.end) ~/ 2, start, end))
        SpeechPiece(
          text: piece.text,
          start: _later(piece.start, start) - start,
          end: _earlier(piece.end, end) - start,
          language: piece.language,
        ),
  ];
}

bool _isInside(Duration time, Duration start, Duration end) =>
    time >= start && time < end;

Duration _later(Duration a, Duration b) => a > b ? a : b;

Duration _earlier(Duration a, Duration b) => a < b ? a : b;

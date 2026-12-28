import 'package:voicerra/models/speech_piece.dart';

List<SpeechPiece> translatedPieces(
  List<SpeechPiece> original,
  Map<int, String> words, {
  required String language,
}) {
  return [
    for (final (number, piece) in original.indexed)
      if (words[number] case final text?)
        SpeechPiece(
          text: text,
          start: piece.start,
          end: piece.end,
          language: language,
        )
      else
        piece,
  ];
}

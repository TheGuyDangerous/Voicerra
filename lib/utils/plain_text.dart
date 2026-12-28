import 'package:voicerra/models/speech_piece.dart';

const int _paragraphLength = 400;

String plainText(List<SpeechPiece> pieces) {
  final paragraphs = <String>[];
  for (final piece in pieces) {
    if (paragraphs.isEmpty || paragraphs.last.length > _paragraphLength) {
      paragraphs.add(piece.text);
    } else {
      paragraphs.last = '${paragraphs.last} ${piece.text}';
    }
  }
  return paragraphs.join('\n\n');
}

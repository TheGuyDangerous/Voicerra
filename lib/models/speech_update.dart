import 'package:voicerra/models/speech_piece.dart';

class SpeechUpdate {
  final Duration position;
  final String text;
  final List<SpeechPiece> pieces;

  const SpeechUpdate({
    required this.position,
    this.text = '',
    this.pieces = const [],
  });
}

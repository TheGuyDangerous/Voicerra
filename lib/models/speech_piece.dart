class SpeechPiece {
  final String text;
  final Duration start;
  final Duration end;

  const SpeechPiece({
    required this.text,
    required this.start,
    required this.end,
  });
}

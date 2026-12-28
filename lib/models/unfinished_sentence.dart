class UnfinishedSentence {
  final int textId;
  final Duration start;
  final int piecesBefore;

  const UnfinishedSentence({
    required this.textId,
    required this.start,
    required this.piecesBefore,
  });

  static UnfinishedSentence? fromName(String name) {
    final parts = name.split('-').map(int.tryParse).nonNulls.toList();
    if (parts.length != 3) return null;
    return UnfinishedSentence(
      textId: parts[0],
      start: Duration(milliseconds: parts[1]),
      piecesBefore: parts[2],
    );
  }

  String get name => '$textId-${start.inMilliseconds}-$piecesBefore';
}

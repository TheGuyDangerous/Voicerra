class TinyWord {
  final String text;
  final Duration start;
  final Duration end;
  final bool isJoined;

  const TinyWord(
    this.text, {
    required this.start,
    required this.end,
    this.isJoined = false,
  });

  factory TinyWord.fromJson(Map<String, Object?> json) {
    return TinyWord(
      json['text'] as String,
      start: _time(json['start']),
      end: _time(json['end']),
      isJoined: json['join'] == true,
    );
  }

  static Duration _time(Object? seconds) =>
      Duration(milliseconds: ((seconds as num) * 1000).round());
}

List<TinyWord> tinyWordsOf(Object? list) => [
  for (final word in list as List)
    TinyWord.fromJson((word as Map).cast<String, Object?>()),
];

String joinTinyWords(Iterable<TinyWord> words) {
  final text = StringBuffer();
  for (final word in words) {
    if (text.isNotEmpty && !word.isJoined) text.write(' ');
    text.write(word.text);
  }
  return '$text'.trim();
}

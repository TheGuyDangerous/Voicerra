import 'dart:math';

final RegExp _noLetters = RegExp(r'[^\p{L}\p{M}\p{N}\s]', unicode: true);

List<String> plainWords(String text) {
  return text
      .toLowerCase()
      .replaceAll('\u093c', '')
      .replaceAll('\u0901', '\u0902')
      .replaceAll(_noLetters, '')
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .toList();
}

bool isSameWord(String wanted, String heard) {
  if (wanted == heard) return true;
  final longer = max(wanted.length, heard.length);
  if (longer < 4 || (wanted.length - heard.length).abs() > longer ~/ 3) {
    return false;
  }
  return _changes(wanted, heard) <= longer ~/ 3;
}

int _changes(String from, String to) {
  var row = List.generate(to.length + 1, (index) => index);
  for (int i = 0; i < from.length; i++) {
    final next = [i + 1];
    for (int j = 0; j < to.length; j++) {
      final swap = row[j] + (from[i] == to[j] ? 0 : 1);
      next.add(min(swap, min(row[j + 1], next[j]) + 1));
    }
    row = next;
  }
  return row.last;
}

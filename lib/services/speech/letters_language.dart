import 'package:voicerra/services/speech/letter_groups.dart';

const int _mostGroups = 300;
final RegExp _word = RegExp(r'\p{L}+', unicode: true);

final Map<String, Map<String, double>> _weights = {
  for (final MapEntry(key: code, value: letters) in letterGroups.entries)
    code: {
      for (int place = 0; place < _mostGroups; place++)
        letters.substring(place * 3, place * 3 + 3):
            1 - place / _mostGroups / 2,
    },
};

String languageOfLetters(String text) {
  final groups = _groupsOf(text);
  if (groups.length < 8) return '';
  String best = '';
  double most = 0;
  double second = 0;
  for (final MapEntry(key: code, value: weights) in _weights.entries) {
    double sum = 0;
    for (final group in groups) {
      sum += weights[group] ?? 0;
    }
    final score = sum / groups.length;
    if (score > most) {
      (best, second, most) = (code, most, score);
    } else if (score > second) {
      second = score;
    }
  }
  final lead = groups.length < 30 ? 0.05 : 0.02;
  return most > 0.25 && most - second > lead ? best : '';
}

List<String> _groupsOf(String text) {
  final groups = <String>[];
  for (final match in _word.allMatches(text.toLowerCase())) {
    final word = '_${match[0]}_';
    for (int start = 0; start + 3 <= word.length; start++) {
      groups.add(word.substring(start, start + 3));
    }
  }
  return groups;
}

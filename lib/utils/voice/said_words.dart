import 'dart:math';

import 'package:voicerra/utils/voice/same_word.dart';

class SaidWords {
  static const double _enough = 0.8;

  final int matching;
  final int reached;
  final int total;

  const SaidWords(this.matching, this.reached, this.total);

  factory SaidWords.of(String sentence, String heard) {
    final wanted = plainWords(sentence);
    final words = plainWords(heard);
    var best = List.filled(words.length + 1, 0);
    int reached = 0;
    for (int index = 0; index < wanted.length; index++) {
      final row = List.filled(words.length + 1, 0);
      for (int at = 0; at < words.length; at++) {
        final isSame = isSameWord(wanted[index], words[at]);
        row[at + 1] = isSame ? best[at] + 1 : max(best[at + 1], row[at]);
      }
      if (row.last > best.last) reached = index + 1;
      best = row;
    }
    return SaidWords(best.last, reached, wanted.length);
  }

  bool get isEnough => matching >= total * _enough;
}

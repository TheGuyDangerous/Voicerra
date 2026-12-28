import 'package:characters/characters.dart';

const int _mostLetters = 32;

String firstWords(String text) {
  if (text.characters.length <= _mostLetters) return text;
  final start = '${text.characters.take(_mostLetters)}';
  final end = start.lastIndexOf(' ');
  return end < 1 ? start : start.substring(0, end);
}

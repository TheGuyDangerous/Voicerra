import 'package:characters/characters.dart';

const int _longest = 28;

String titleOf(String text) {
  final line = text.trim().split('\n').first.trim();
  if (line.characters.length <= _longest) return line;
  final start = '${line.characters.take(_longest)}';
  final space = start.lastIndexOf(' ');
  return space > 0 ? start.substring(0, space) : start;
}

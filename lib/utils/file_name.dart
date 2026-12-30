import 'package:characters/characters.dart';

const int _longestName = 60;

String safeFileName(String title) {
  return '${title.characters.take(_longestName)}'
      .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1f]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

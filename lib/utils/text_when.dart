import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/text_place.dart';
import 'package:voicerra/utils/format.dart';

String textWhen(SavedText text) {
  final when = formatWhen(text.createdTime, DateTime.now());
  return text.place == TextPlace.pinned ? 'Pinned, $when' : when;
}

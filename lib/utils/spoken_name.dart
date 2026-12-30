import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/utils/spoken_names.dart';

String spokenName(SavedText text, {SpokenLanguage? reading}) {
  final languages = text.languages;
  if (languages.length != 1) return 'As spoken';
  final name = spokenNames(languages);
  return name == reading?.name ? 'As spoken' : name;
}

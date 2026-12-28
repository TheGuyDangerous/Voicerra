import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';

String spokenName(SavedText text, {SpokenLanguage? reading}) {
  final name = languageOf(text.language).name;
  final isUnclear = text.language.isEmpty || name == reading?.name;
  return isUnclear ? 'As spoken' : name;
}

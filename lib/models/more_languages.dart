import 'package:voicerra/models/spoken_language.dart';

const SpokenLanguage hinglishLanguage = SpokenLanguage(
  'hi-Latn',
  'Hinglish',
  'Main theek hoon',
);

const List<SpokenLanguage> moreLanguages = [
  hinglishLanguage,
  SpokenLanguage('bs', 'Bosnian', 'Bosanski'),
  SpokenLanguage('sr-Latn', 'Serbian, Latin', 'Srpski'),
];

import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/translation_languages.dart';

final SpokenLanguage anyLanguage = SpokenLanguage(
  '',
  '${spokenLanguages.length} languages',
  'Found by itself',
);

SpokenLanguage languageOf(String code) {
  return [
    ...spokenLanguages,
    ...translationLanguages,
    ...moreLanguages,
  ].firstWhere((language) => language.code == code, orElse: () => anyLanguage);
}

const List<SpokenLanguage> spokenLanguages = [
  SpokenLanguage('ar-AR', 'Arabic', 'العربية'),
  SpokenLanguage('bg-BG', 'Bulgarian', 'Български'),
  SpokenLanguage('zh-CN', 'Chinese', '中文'),
  SpokenLanguage('hr-HR', 'Croatian', 'Hrvatski'),
  SpokenLanguage('cs-CZ', 'Czech', 'Čeština'),
  SpokenLanguage('da-DK', 'Danish', 'Dansk'),
  SpokenLanguage('nl-NL', 'Dutch', 'Nederlands'),
  SpokenLanguage('en-US', 'English', 'English'),
  SpokenLanguage('et-EE', 'Estonian', 'Eesti'),
  SpokenLanguage('fi-FI', 'Finnish', 'Suomi'),
  SpokenLanguage('fr-FR', 'French', 'Français'),
  SpokenLanguage('de-DE', 'German', 'Deutsch'),
  SpokenLanguage('hi-IN', 'Hindi', 'हिन्दी'),
  SpokenLanguage('hu-HU', 'Hungarian', 'Magyar'),
  SpokenLanguage('it-IT', 'Italian', 'Italiano'),
  SpokenLanguage('ja-JP', 'Japanese', '日本語'),
  SpokenLanguage('ko-KR', 'Korean', '한국어'),
  SpokenLanguage('nb-NO', 'Norwegian', 'Norsk'),
  SpokenLanguage('pl-PL', 'Polish', 'Polski'),
  SpokenLanguage('pt-BR', 'Portuguese', 'Português'),
  SpokenLanguage('ro-RO', 'Romanian', 'Română'),
  SpokenLanguage('ru-RU', 'Russian', 'Русский'),
  SpokenLanguage('sk-SK', 'Slovak', 'Slovenčina'),
  SpokenLanguage('es-US', 'Spanish', 'Español'),
  SpokenLanguage('sv-SE', 'Swedish', 'Svenska'),
  SpokenLanguage('tr-TR', 'Turkish', 'Türkçe'),
  SpokenLanguage('uk-UA', 'Ukrainian', 'Українська'),
  SpokenLanguage('vi-VN', 'Vietnamese', 'Tiếng Việt'),
];

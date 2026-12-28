import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';

class HeardLanguage {
  static const String hint =
      'It goes on when you open another tab. It stops when you leave the app.';

  final SpokenLanguage language;
  final String source;

  const HeardLanguage._(this.language, this.source);

  factory HeardLanguage({
    required SpokenLanguage chosen,
    required String found,
  }) {
    if (chosen.code.isNotEmpty) return HeardLanguage._(chosen, 'Chosen by you');
    return HeardLanguage._(languageOf(found), 'Found by itself');
  }
}

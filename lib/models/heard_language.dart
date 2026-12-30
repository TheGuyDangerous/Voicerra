import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/utils/spoken_names.dart';

class HeardLanguage {
  static const String hint =
      'It goes on when you open another tab. It stops when you leave the app.';

  final SpokenLanguage language;
  final String source;

  const HeardLanguage._(this.language, this.source);

  factory HeardLanguage({
    required SpokenLanguage chosen,
    required String found,
    List<String> all = const [],
  }) {
    if (chosen.code.isNotEmpty) return HeardLanguage._(chosen, 'Chosen by you');
    final language = languageOf(found);
    final isFound = language.code.isNotEmpty;
    final source = all.length > 1
        ? 'Heard so far: ${spokenNames(all)}'
        : (isFound ? 'Found by itself' : 'Waiting for your voice');
    return HeardLanguage._(language, source);
  }
}

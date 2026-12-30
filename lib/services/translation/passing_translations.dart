import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/texts/translations.dart';

class PassingTranslations extends Translations {
  PassingTranslations() : super(TextsDatabase());

  @override
  Future<Map<int, String>> read(int text, String language) async => {};

  @override
  Future<void> save(
    int text,
    String language,
    int number, {
    required String original,
    required String words,
  }) async {}
}

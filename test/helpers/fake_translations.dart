import 'package:voicerra/services/texts/text_library.dart';
import 'package:voicerra/services/texts/texts_database.dart';
import 'package:voicerra/services/texts/translations.dart';

TextLibrary fakeLibrary(TextsDatabase texts) =>
    TextLibrary(texts, translations: FakeTranslations(texts));

class FakeTranslations extends Translations {
  final Map<(int, String), Map<int, String>> saved = {};

  FakeTranslations(super.texts);

  @override
  Future<List<String>> languagesOf(int text) async => [
    for (final (id, language) in saved.keys)
      if (id == text) language,
  ];

  @override
  Future<Map<int, String>> read(int text, String language) async => {
    ...?saved[(text, language)],
  };

  @override
  Future<List<Map<String, Object?>>> rowsOf(int text) async => [];

  @override
  Future<void> putBack(List<Map<String, Object?>> rows) async {}

  @override
  Future<void> save(
    int text,
    String language,
    int number, {
    required String original,
    required String words,
  }) async => saved.putIfAbsent((text, language), () => {})[number] = words;
}

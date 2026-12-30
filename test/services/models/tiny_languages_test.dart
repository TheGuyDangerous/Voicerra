import 'package:flutter_test/flutter_test.dart';
import 'package:voicerra/models/more_languages.dart';
import 'package:voicerra/models/spoken_languages.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/models/tiny_pack.dart';

void main() {
  test('every language has a name and one pack', () {
    final codes = [for (final pack in tinyPacks) ...pack.codes.keys];

    expect(codes.toSet(), hasLength(codes.length));
    expect(tinyLanguages, hasLength(codes.length));
    expect(tinyLanguages, isNot(contains(anyLanguage)));
    expect(tinyLanguages, containsAll(spokenLanguages));
  });

  test('Hinglish and Hindi use the same pack', () {
    expect(tinyPackOf('hi-Latn'), tinyPackOf('hi-IN'));
    expect(tinyPackOf('hi-Latn').codes['hi-Latn'], 'hi');
    expect(
      tinyPackOf('hi-IN').model.use,
      'Speech to text: Hinglish, Hindi, Marathi, Urdu',
    );
  });

  test('a pack is small and has a checksum', () {
    for (final pack in tinyPacks) {
      expect(pack.model.bytes, lessThan(45000000));
      expect(pack.model.files.first.sha256, hasLength(64));
    }
  });

  test('the groups show every language once', () {
    final ready = [languageOf('pa')];
    final byName = tinyLanguageGroups(ready);
    final groups = byName.values.expand((group) => group).toList();

    expect(groups, hasLength(tinyLanguages.length - 1));
    expect(groups, isNot(contains(hinglishLanguage)));
    expect(
      byName['Indian languages']!.map((one) => one.name),
      containsAll(['Hindi', 'Marathi', 'Tamil']),
    );
  });
}

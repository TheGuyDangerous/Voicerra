import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/models/tiny_pack.dart';

Future<List<SpokenLanguage>> readyLanguages(ModelStore store) async {
  if (!canUseTinyAsr) return [];
  return [
    for (final pack in tinyPacks)
      if (await store.isInstalled(pack.model)) ...pack.languages,
  ];
}

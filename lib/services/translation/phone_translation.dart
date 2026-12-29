import 'package:path/path.dart' as p;
import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/translation_model.dart';
import 'package:voicerra/services/translation/translation_engine.dart';

final TranslationEngine phoneTranslation = TranslationEngine(file: _modelFile);

Future<String> _modelFile() async {
  const store = ModelStore();
  if (!await store.isInstalled(translationModel)) {
    throw const FormatException('The translation model is not on this device.');
  }
  final folder = await store.folderOf(translationModel);
  return p.join(folder, translationModel.files.single.name);
}

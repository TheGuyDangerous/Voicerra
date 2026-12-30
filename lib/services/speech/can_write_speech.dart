import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

Future<bool> canWriteSpeech(ModelStore models, [String? language]) async {
  final model = await SpeechSettings.instance.loadModel(language);
  return models.isInstalled(model);
}

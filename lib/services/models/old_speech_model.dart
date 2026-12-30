import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/models/tiny_languages.dart';
import 'package:voicerra/services/speech/speech_settings.dart';

extension OldSpeechModel on ModelDownloads {
  Future<void> deleteOldSpeechModel() async {
    if (!canUseTinyAsr || !await store.hasFolder(speechModel)) return;
    final model = await SpeechSettings.instance.loadModel();
    if (await store.isInstalled(model)) await store.delete(speechModel);
  }
}

import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/speech_model.dart';
import 'package:voicerra/services/speech/speech_engine.dart';

final SpeechEngine phoneSpeech = SpeechEngine(
  folder: () => const ModelStore().folderOf(speechModel),
);

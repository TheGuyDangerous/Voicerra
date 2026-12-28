import 'package:voicerra/services/models/model_store.dart';
import 'package:voicerra/services/models/voice_models.dart';
import 'package:voicerra/services/voice/voice_engine.dart';

final VoiceEngine phoneVoice = VoiceEngine(
  folderOf: (kind) => const ModelStore().folderOf(voiceModels[kind]!),
);

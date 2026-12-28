import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/services/models/english_voice_model.dart';
import 'package:voicerra/services/models/hindi_voice_model.dart';
import 'package:voicerra/services/models/ready_voice_model.dart';

const Map<VoiceKind, PhoneModel> voiceModels = {
  VoiceKind.ready: readyVoiceModel,
  VoiceKind.english: englishVoiceModel,
  VoiceKind.hindi: hindiVoiceModel,
};

import 'package:flutter/foundation.dart';
import 'package:voicerra/models/phone_model.dart';
import 'package:voicerra/services/models/english_voice_model.dart';
import 'package:voicerra/services/models/hindi_voice_model.dart';
import 'package:voicerra/services/models/ready_voice_model.dart';
import 'package:voicerra/services/models/speech_model.dart';

bool get canReadHindiInOwnVoice =>
    defaultTargetPlatform == TargetPlatform.android;

List<PhoneModel> get phoneModels => [
  speechModel,
  readyVoiceModel,
  englishVoiceModel,
  if (canReadHindiInOwnVoice) hindiVoiceModel,
];

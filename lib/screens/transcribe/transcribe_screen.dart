import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen_state.dart';
import 'package:voicerra/services/speech_api_service.dart';
import 'package:voicerra/utils/files.dart';

class TranscribeScreen extends StatefulWidget {
  final Future<File?> Function() pickAudio;
  final SpeechApiService speech;

  const TranscribeScreen({
    super.key,
    this.pickAudio = pickAudioFromStorage,
    this.speech = const SpeechApiService(),
  });

  @override
  State<TranscribeScreen> createState() => TranscribeScreenState();
}

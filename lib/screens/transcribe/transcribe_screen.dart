import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/speech_engine.dart';
import 'package:voicerra/utils/files.dart';

class TranscribeScreen extends StatefulWidget {
  final Future<File?> Function() pickAudio;
  final SpeechEngine? engine;
  final ModelDownloads? downloads;

  const TranscribeScreen({
    super.key,
    this.pickAudio = pickAudioFromStorage,
    this.engine,
    this.downloads,
  });

  @override
  State<TranscribeScreen> createState() => TranscribeScreenState();
}

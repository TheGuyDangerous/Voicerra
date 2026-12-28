import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen_state.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/utils/files.dart';

class HomeScreen extends StatefulWidget {
  final ListeningController? controller;
  final ModelDownloads? downloads;
  final LiveTranslation? translation;
  final Future<File?> Function() pickAudio;
  final SoundFile Function(String path) openSound;

  const HomeScreen({
    super.key,
    this.controller,
    this.downloads,
    this.translation,
    this.pickAudio = pickAudioFromStorage,
    this.openSound = SoundFile.new,
  });

  ListeningController get listening =>
      controller ?? ListeningController.instance;
  LiveTranslation get live => translation ?? LiveTranslation.instance;

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

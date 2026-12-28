import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen_state.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/sound_file.dart';
import 'package:voicerra/utils/files.dart';

class HomeScreen extends StatefulWidget {
  final ListeningController? controller;
  final ModelDownloads? downloads;
  final Future<File?> Function() pickAudio;
  final SoundFile Function(String path) openSound;

  const HomeScreen({
    super.key,
    this.controller,
    this.downloads,
    this.pickAudio = pickAudioFromStorage,
    this.openSound = SoundFile.new,
  });

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

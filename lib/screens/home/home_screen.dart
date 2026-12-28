import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen_state.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/speech_engine.dart';

class HomeScreen extends StatefulWidget {
  final SpeechEngine? engine;
  final Microphone? microphone;
  final ModelDownloads? downloads;

  const HomeScreen({super.key, this.engine, this.microphone, this.downloads});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen_state.dart';
import 'package:voicerra/utils/files.dart';

class TranscribeScreen extends StatefulWidget {
  final Future<List<int>?> Function() pickAudio;

  const TranscribeScreen({super.key, this.pickAudio = pickAudioFromStorage});

  @override
  State<TranscribeScreen> createState() => TranscribeScreenState();
}

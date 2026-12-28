import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recorder_screen_state.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';

class RecorderScreen extends StatefulWidget {
  final RecordingTexts? texts;

  const RecorderScreen({super.key, this.texts});

  @override
  State<RecorderScreen> createState() => RecorderScreenState();
}

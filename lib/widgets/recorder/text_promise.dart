import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/services/speech/can_write_speech.dart';

class TextPromise extends StatefulWidget {
  final RecordingTexts texts;
  final TextStyle? style;

  const TextPromise({super.key, required this.texts, required this.style});

  @override
  State<TextPromise> createState() => _TextPromiseState();
}

class _TextPromiseState extends State<TextPromise> {
  bool _comesByItself = true;

  @override
  void initState() {
    super.initState();
    _check();
  }

  @override
  void didUpdateWidget(TextPromise oldWidget) {
    super.didUpdateWidget(oldWidget);
    _check();
  }

  Future<void> _check() async {
    final canWrite = await canWriteSpeech(widget.texts.models);
    if (!mounted || canWrite == _comesByItself) return;
    setState(() => _comesByItself = canWrite);
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _comesByItself
          ? 'The text is written by itself while Voicerra is open.'
          : 'The recording is saved. You can ask for its text then.',
      style: widget.style,
    );
  }
}

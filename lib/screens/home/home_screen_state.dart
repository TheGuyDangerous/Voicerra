import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';
import 'package:voicerra/widgets/common/transcript_header.dart';
import 'package:voicerra/widgets/common/transcript_text.dart';
import 'package:voicerra/widgets/home/home_body.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

class HomeScreenState extends State<HomeScreen> {
  late final ListeningController _controller = ListeningController(
    engine: widget.engine ?? phoneSpeech,
    microphone: widget.microphone ?? Microphone(),
    onFailed: () {
      if (mounted) showMessage(context, speechStopped);
    },
  );
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _controller.load();
    _lifecycle = AppLifecycleListener(onHide: _controller.stop);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isOnTop = ModalRoute.isCurrentOf(context) ?? true;
    if (!isOnTop || !Visibility.of(context)) _controller.stop();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _toggleListening() async {
    if (_controller.isOn) return _controller.stop();
    if (!await askForSpeechModel(context, widget.downloads)) return;
    if (!mounted || !await askForMicrophone(context) || !mounted) return;
    await _controller.start();
  }

  void _clear() {
    final cleared = _controller.transcript.finished;
    _controller.show([]);
    showMessage(
      context,
      'The text is cleared.',
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () =>
            _controller.show([...cleared, ..._controller.transcript.finished]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final transcript = _controller.transcript;

          return SlidingPanel(
            body: HomeBody(controller: _controller, onMicTap: _toggleListening),
            children: [
              TranscriptHeader(
                text: transcript.text,
                onClear: transcript.isEmpty ? null : _clear,
              ),
              if (transcript.isEmpty)
                const TranscriptText(text: 'Press the mic icon to start'),
              for (final paragraph in transcript.paragraphs)
                TranscriptText(text: paragraph),
            ],
          );
        },
      ),
    );
  }
}

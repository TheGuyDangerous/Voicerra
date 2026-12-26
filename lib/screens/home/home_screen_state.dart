import 'package:material_ui/material_ui.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';
import 'package:voicerra/widgets/common/transcript_header.dart';
import 'package:voicerra/widgets/common/transcript_text.dart';
import 'package:voicerra/widgets/home/accuracy_glass.dart';
import 'package:voicerra/widgets/home/home_header.dart';
import 'package:voicerra/widgets/home/shortcut_list.dart';

class HomeScreenState extends State<HomeScreen> {
  final SpeechToText _speech = SpeechToText();
  late final AppLifecycleListener _lifecycle;
  bool _isListening = false;
  String _text = 'Press the mic icon to start';
  double _confidence = 1;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _stopListening);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isOnTop = ModalRoute.isCurrentOf(context) ?? true;
    if (!isOnTop || !Visibility.of(context)) _stopListening();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _speech.cancel();
    super.dispose();
  }

  Future<void> _toggleListening() async {
    if (_isListening) return _stopListening();
    if (!await askForMicrophone(context) || !mounted) return;
    final isAvailable = await _speech.initialize(
      onStatus: (status) {
        if (status == SpeechToText.doneStatus) _showListening(false);
      },
      onError: (_) => _showListening(false),
    );
    if (!mounted) return;
    if (!isAvailable) return showPermissionMessage(context, speechDenied);
    _showListening(true);
    await _speech.listen(onResult: _showResult);
  }

  Future<void> _stopListening() async {
    if (!_isListening) return;
    _showListening(false);
    await _speech.stop();
  }

  void _showListening(bool isListening) {
    if (mounted) setState(() => _isListening = isListening);
  }

  void _showResult(SpeechRecognitionResult result) {
    if (!mounted) return;
    setState(() {
      _text = result.recognizedWords;
      if (result.confidence > 0) _confidence = result.confidence;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SlidingPanel(
        body: Column(
          children: [
            HomeHeader(isListening: _isListening, onTap: _toggleListening),
            const ShortcutList(),
            const SizedBox(height: 40),
            Flexible(
              child: AccuracyGlass(
                isListening: _isListening,
                confidence: _confidence,
              ),
            ),
          ],
        ),
        children: [
          TranscriptHeader(text: _text),
          TranscriptText(text: _text),
        ],
      ),
    );
  }
}

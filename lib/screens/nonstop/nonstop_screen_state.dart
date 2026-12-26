import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/nonstop/nonstop_screen.dart';
import 'package:voicerra/services/deepgram_service.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/common/header_button.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/common/round_button.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';
import 'package:voicerra/widgets/common/transcript_header.dart';
import 'package:voicerra/widgets/common/transcript_text.dart';

class NonstopScreenState extends State<NonstopScreen> {
  late final DeepgramService _service = widget.service ?? DeepgramService();
  late final AppLifecycleListener _lifecycle;
  bool _isRunning = false;
  String _text = 'To start transcribing your voice, press start.';

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _stop);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _service.stop();
    super.dispose();
  }

  Future<void> _start() async {
    if (!_service.hasKey) {
      return showMessage(context, 'Nonstop mode needs a Deepgram key.');
    }
    if (!await askForMicrophone(context) || !mounted) return;
    setState(() {
      _isRunning = true;
      _text = '';
    });
    await _service.start(onText: _addText, onFailed: _showFailure);
  }

  Future<void> _stop() async {
    await _service.stop();
    if (mounted) setState(() => _isRunning = false);
  }

  void _addText(String text) {
    if (mounted) setState(() => _text = '$_text $text'.trim());
  }

  void _showFailure() {
    _stop();
    if (mounted) showMessage(context, 'The transcription was interrupted.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SlidingPanel(
        body: Column(
          children: [
            PageHeader(
              title: 'Continuous\nTranscription',
              trailing: HeaderButton(
                icon: Iconsax.copy_copy,
                tooltip: 'Copy text',
                onTap: () => copyToClipboard(_text),
              ),
            ),
            const Spacer(),
            RoundButton(
              icon: _isRunning ? Icons.stop : Icons.mic,
              color: _isRunning ? Colors.red : Colors.green,
              tooltip: _isRunning ? 'Stop' : 'Start',
              onPressed: _isRunning ? _stop : _start,
            ),
            const Spacer(),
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

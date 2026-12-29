import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/live_visibility.dart';
import 'package:voicerra/screens/voice/read_aloud.dart';
import 'package:voicerra/screens/voice/swap_voice.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/screens/voice/voice_pages.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/screens/voice/voice_sheets.dart';
import 'package:voicerra/screens/voice/warm_voice.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/voice/phone_voice.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';
import 'package:voicerra/widgets/voice/voice_sheet.dart';
import 'package:voicerra/widgets/voice/voice_view.dart';

class VoiceScreenState extends State<VoiceScreen> {
  late final VoiceController _controller = VoiceController(
    engine: widget.engine ?? phoneVoice,
    speech: widget.speech ?? phoneSpeech,
  );
  late final LiveVisibility _visibility = LiveVisibility(_controller.live);

  @override
  void initState() {
    super.initState();
    WarmVoice(_controller, widget.downloads).start();
    if (widget.source != null) _controller.text.take(widget.source!);
    _controller.load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _visibility.update(context);
  }

  @override
  void dispose() {
    _visibility.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _make() =>
      readAloud(context, controller: _controller, downloads: widget.downloads);

  Future<void> _chooseVoice() => showVoiceSheet(
    context,
    choice: _controller.choice,
    engine: _controller.maker.engine,
    downloads: widget.downloads,
    onOwnVoice: _makeVoice,
  );

  Future<void> _swap() async {
    final isTaken = await takeRecording(
      context,
      controller: _controller,
      downloads: widget.downloads,
    );
    if (isTaken) await _chooseVoice();
  }

  Future<void> _makeVoice() => makeOwnVoice(
    context,
    choice: _controller.choice,
    speech: widget.speech,
    downloads: widget.downloads,
  );

  Future<void> _showMade() async {
    final audio = await pickMadeAudio(context, _controller.made);
    if (audio != null) await _open(audio);
  }

  Future<void> _open(MadeAudio audio) => openMade(context, _controller, audio);

  @override
  Widget build(BuildContext context) {
    return VoiceView(
      controller: _controller,
      actions: VoiceActions(
        onMake: _make,
        onStop: _controller.stop,
        onPause: () => pauseReading(context, _controller.live),
        onVoice: _chooseVoice,
        onLanguage: () => chooseTextLanguage(context, _controller.text),
        onPaste: _controller.text.paste,
        onTakeText: () => takeText(context, _controller.text),
        onSwap: _swap,
        onOwnVoice: _makeVoice,
        onAllMade: _showMade,
        onOpen: _open,
      ),
    );
  }
}

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/screens/transcribe/file_transcriber.dart';
import 'package:voicerra/screens/voice/audio_screen.dart';
import 'package:voicerra/screens/voice/make_audio.dart';
import 'package:voicerra/screens/voice/own_voice_screen.dart';
import 'package:voicerra/screens/voice/swap_voice.dart';
import 'package:voicerra/screens/voice/voice_controller.dart';
import 'package:voicerra/screens/voice/voice_screen.dart';
import 'package:voicerra/screens/voice/voice_sheets.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/voice/audio_maker.dart';
import 'package:voicerra/services/voice/phone_voice.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/voice/voice_actions.dart';
import 'package:voicerra/widgets/voice/voice_sheet.dart';
import 'package:voicerra/widgets/voice/voice_view.dart';

class VoiceScreenState extends State<VoiceScreen> {
  final VoiceController _controller = VoiceController();
  late final AudioMaker _maker = AudioMaker(widget.engine ?? phoneVoice);
  late final FileTranscriber _writer = FileTranscriber(
    widget.speech ?? phoneSpeech,
  );

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _maker.dispose();
    _writer.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _make() async {
    final audio = await makeAudio(
      context,
      controller: _controller,
      maker: _maker,
      downloads: widget.downloads,
    );
    await _controller.loadMade();
    if (audio == null || !mounted) return;
    final isOnTop = ModalRoute.of(context)?.isCurrent ?? true;
    if (isOnTop) return _open(audio, startsPlaying: true);
    showMessage(context, 'Your audio is ready.');
  }

  void _stop() {
    _maker.stop();
    if (_writer.progress != null) _writer.stop();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    _controller.text.text = data?.text ?? '';
  }

  Future<void> _chooseVoice() => showVoiceSheet(
    context,
    choice: _controller.choice,
    engine: _maker.engine,
    downloads: widget.downloads,
    onOwnVoice: _makeVoice,
  );

  Future<void> _swap() async {
    final isTaken = await takeRecording(
      context,
      controller: _controller,
      writer: _writer,
      downloads: widget.downloads,
    );
    if (isTaken) await _chooseVoice();
  }

  Future<void> _makeVoice() async {
    final voice = await Navigator.of(context).push(
      MaterialPageRoute<Voice>(
        builder: (_) =>
            OwnVoiceScreen(engine: widget.speech, downloads: widget.downloads),
      ),
    );
    if (voice == null || !mounted) return;
    await _controller.choice.load();
    await _controller.choice.choose(voice);
    if (mounted) showMessage(context, '${voice.name} is ready to read.');
  }

  Future<void> _showMade() async {
    final audio = await pickMadeAudio(context, _controller.made);
    if (audio != null) await _open(audio);
  }

  Future<void> _open(MadeAudio audio, {bool startsPlaying = false}) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AudioScreen(audio: audio, startsPlaying: startsPlaying),
      ),
    );
    await _controller.loadMade();
  }

  @override
  Widget build(BuildContext context) {
    return VoiceView(
      controller: _controller,
      maker: _maker,
      writer: _writer,
      actions: VoiceActions(
        onMake: _make,
        onStop: _stop,
        onVoice: _chooseVoice,
        onLanguage: () => chooseTextLanguage(context, _controller),
        onPaste: _paste,
        onTakeText: () => takeText(context, _controller),
        onSwap: _swap,
        onOwnVoice: _makeVoice,
        onAllMade: _showMade,
        onOpen: _open,
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/sound.dart';
import 'package:voicerra/screens/voice/own_voice_controller.dart';
import 'package:voicerra/screens/voice/own_voice_screen.dart';
import 'package:voicerra/screens/voice/sample_reading.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/microphone_turn.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/voice/own_voices.dart';
import 'package:voicerra/utils/app_hidden.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';
import 'package:voicerra/widgets/own_voice/calm/calm_own_voice.dart';
import 'package:voicerra/widgets/own_voice/studio/studio_own_voice.dart';

class OwnVoiceScreenState extends State<OwnVoiceScreen> {
  late final OwnVoiceController _controller = OwnVoiceController(
    widget.engine ?? phoneSpeech,
    widget.microphone ?? Microphone(rate: SampleReading.rate),
    onMade: _save,
    onFailed: (problem) {
      if (mounted) showMessage(context, problem);
    },
  );
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _stop);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isOnTop = ModalRoute.isCurrentOf(context) ?? true;
    if (!isOnTop || !Visibility.of(context)) _stop();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _stop() {
    if (_controller.reading != null) _controller.stop();
  }

  Future<void> _start() async {
    final language = _controller.text.language;
    if (!await askForSpeechModel(
      context,
      widget.downloads,
      language: language,
    )) {
      return;
    }
    if (!mounted || isAppHidden) return;
    if (!await askForMicrophone(context) || !mounted || isAppHidden) return;
    MicrophoneTurn.instance.use(() async => _stop());
    await _controller.start();
  }

  Future<void> _save(Sound sample) => attempt(context, () async {
    final voice = await const OwnVoices().save(sample);
    if (mounted) Navigator.pop(context, voice);
  }, onError: 'The voice could not be saved.');

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => ByLook(
        calm: CalmOwnVoice(controller: _controller, onStart: _start),
        studio: StudioOwnVoice(controller: _controller, onStart: _start),
      ),
    );
  }
}

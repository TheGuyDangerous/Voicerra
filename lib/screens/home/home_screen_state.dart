import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/following_scroll.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/services/speech/microphone.dart';
import 'package:voicerra/services/speech/phone_speech.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/home/home_view.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';

class HomeScreenState extends State<HomeScreen> {
  late final ListeningController _controller = ListeningController(
    engine: widget.engine ?? phoneSpeech,
    microphone: widget.microphone ?? Microphone(),
    onFailed: () {
      if (mounted) showMessage(context, speechStopped);
    },
  );
  final FollowingScroll _scroll = FollowingScroll();
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _controller.load();
    _controller.addListener(_followText);
    SpeechSettings.instance.load();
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
    _scroll.dispose();
    super.dispose();
  }

  bool get _isHidden {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused;
  }

  void _followText() {
    if (_controller.isOn) _scroll.follow();
  }

  Future<void> _toggleListening() async {
    if (_controller.isOn) return _controller.stop();
    if (!await askForSpeechModel(context, widget.downloads)) return;
    if (!mounted || _isHidden) return;
    if (!await askForMicrophone(context) || !mounted || _isHidden) return;
    _scroll.follow(fromAnywhere: true);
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

  void _open(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return HomeView(
      controller: _controller,
      scroll: _scroll,
      onListen: _toggleListening,
      onClear: _clear,
      onOpenFile: () => _open(const TranscribeScreen()),
      onTranslate: () => _open(const TranslateScreen()),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/saved_text.dart';
import 'package:voicerra/screens/home/following_scroll.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/home/home_visibility.dart';
import 'package:voicerra/screens/home/listening_controller.dart';
import 'package:voicerra/screens/texts/file_controller.dart';
import 'package:voicerra/screens/texts/open_audio_file.dart';
import 'package:voicerra/screens/texts/text_screen.dart';
import 'package:voicerra/services/models/model_downloads.dart';
import 'package:voicerra/services/speech/recover_speech.dart';
import 'package:voicerra/services/speech/speech_settings.dart';
import 'package:voicerra/utils/app_hidden.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/home/home_view.dart';
import 'package:voicerra/widgets/models/ask_for_speech.dart';

class HomeScreenState extends State<HomeScreen> {
  late final ListeningController _controller = widget.listening;
  late final FileController _files = FileController(
    engine: _controller.engine,
    library: _controller.library,
    openSound: widget.openSound,
  );
  late final HomeVisibility _visibility = HomeVisibility(_controller, _say);
  final FollowingScroll _scroll = FollowingScroll();

  @override
  void initState() {
    super.initState();
    _controller.onFailed = _say;
    _controller.onFinished = _showFinished;
    _controller.addListener(_followText);
    final models = (widget.downloads ?? ModelDownloads.instance).store;
    recoverSpeech(_controller.engine, _controller.library, models).ignore();
    SpeechSettings.instance.load();
    widget.live.load().ignore();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _visibility.update(context);
  }

  @override
  void dispose() {
    _controller.removeListener(_followText);
    Future.microtask(_controller.stop);
    _visibility.dispose();
    _files.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _say(String message) {
    if (mounted) showMessage(context, message);
  }

  void _followText() {
    if (_controller.isOn) _scroll.follow();
  }

  void _showFinished(SavedText text) {
    _scroll.showStart();
    if (!mounted || !_controller.isInView.value || isAppHidden) return;
    if (text.opening.isEmpty) return _say('No words were heard.');
    openText(context, text, widget.live);
  }

  Future<void> _toggleListening() async {
    if (_controller.isOn) return _controller.stop();
    if (!await askForSpeechModel(context, widget.downloads)) return;
    if (!mounted || isAppHidden) return;
    if (!await askForMicrophone(context) || !mounted || isAppHidden) return;
    _scroll.follow(fromAnywhere: true);
    await _controller.start();
  }

  @override
  Widget build(BuildContext context) {
    return HomeView(
      controller: _controller,
      files: _files,
      translation: widget.live,
      scroll: _scroll,
      downloads: widget.downloads,
      onListen: _toggleListening,
      onOpenFile: (page) => openAudioFile(page, widget, _files),
    );
  }
}

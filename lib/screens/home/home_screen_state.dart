import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/home/home_controller.dart';
import 'package:voicerra/screens/home/home_screen.dart';
import 'package:voicerra/screens/transcribe/transcribe_screen.dart';
import 'package:voicerra/screens/translate/translate_screen.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/home/calm/calm_home.dart';
import 'package:voicerra/widgets/home/studio/studio_home.dart';

class HomeScreenState extends State<HomeScreen> {
  late final HomeController _controller = HomeController(
    onFailed: (message) => showMessage(context, message),
    onDenied: () => showPermissionMessage(context, speechDenied),
  );
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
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
    if (_controller.isListening) return _controller.stop();
    if (!await askForMicrophone(context) || !mounted) return;
    await _controller.start();
  }

  void _open(Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _openFile() => _open(const TranscribeScreen());

  void _translate() => _open(const TranslateScreen());

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => ByLook(
        calm: CalmHome(
          controller: _controller,
          onListen: _toggleListening,
          onOpenFile: _openFile,
          onTranslate: _translate,
        ),
        studio: StudioHome(
          controller: _controller,
          onListen: _toggleListening,
          onOpenFile: _openFile,
          onTranslate: _translate,
        ),
      ),
    );
  }
}

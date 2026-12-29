import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/recording_step.dart';
import 'package:voicerra/models/spoken_language.dart';
import 'package:voicerra/screens/recorder/change_recording.dart';
import 'package:voicerra/screens/recorder/recording_controller.dart';
import 'package:voicerra/screens/recorder/recording_screen.dart';
import 'package:voicerra/screens/recorder/use_recording.dart';
import 'package:voicerra/screens/recorder/write_recording.dart';
import 'package:voicerra/screens/translation/choose_translation.dart';
import 'package:voicerra/screens/translation/live_translation.dart';
import 'package:voicerra/services/notes_library.dart';
import 'package:voicerra/utils/clipboard.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/plain_text.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';
import 'package:voicerra/widgets/recording/recording_actions.dart';
import 'package:voicerra/widgets/recording/recording_view.dart';

class RecordingScreenState extends State<RecordingScreen> {
  late final RecordingController _controller = RecordingController(
    widget.texts,
    widget.live ?? LiveTranslation.instance,
    widget.recording,
  );
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: () => _controller.player.pause());
    _load();
    final isOpen = _controller.step == RecordingStep.open;
    if (!widget.writesText || !isOpen) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _writeText());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!Visibility.of(context)) _controller.player.pause();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() => attempt(
    context,
    _controller.open,
    onError: 'This recording could not be opened.',
  );

  Future<void> _change(Future<bool> Function() change) async {
    if (!await change() || !mounted) return;
    renameOpenEntry(context, _controller.recording.name);
    await _load();
  }

  Future<void> _writeText() =>
      writeRecording(context, _controller, widget.downloads);

  void _translate([SpokenLanguage? language]) => translateText(
    context,
    _controller.translation!,
    widget.downloads,
    language,
  );

  @override
  Widget build(BuildContext context) {
    return RecordingView(
      controller: _controller,
      actions: RecordingActions(
        onWriteText: _writeText,
        onWriteAgain: () =>
            rewriteRecording(context, _controller, widget.downloads),
        onReadingLanguage: _translate,
        onTranslate: () => _translate(_controller.translation?.language),
        onShare: () => shareRecording(context, _controller),
        onRead: () => readRecording(context, _controller),
        onCopy: () => copyToClipboard(plainText(_controller.pieces)),
        onSaveAsNote: () => saveRecordingAsNote(
          context,
          _controller,
          widget.notes ?? NotesLibrary.instance,
        ),
        onRename: () => _change(() => renameRecording(context, _controller)),
        onTrim: () => _change(() => trimRecording(context, _controller)),
        onDelete: () => deleteRecording(context, _controller),
      ),
    );
  }
}

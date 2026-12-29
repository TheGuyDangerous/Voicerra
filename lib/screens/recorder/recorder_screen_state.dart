import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/keep_recording.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/screens/recorder/recording_finder.dart';
import 'package:voicerra/screens/recorder/recording_screen.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/services/recordings/recording_drafts.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/common/split/open_entry.dart';
import 'package:voicerra/widgets/recorder/recorder_actions.dart';
import 'package:voicerra/widgets/recorder/recorder_view.dart';

class RecorderScreenState extends State<RecorderScreen> {
  static const String _recovered =
      'An unsaved recording is back in the Recorder.';

  late final RecordingTexts _texts = widget.texts ?? RecordingTexts.instance;
  late final RecordingFinder _finder = RecordingFinder(_texts.library);
  late final RecorderController _recorder = RecorderController(
    drafts: RecordingDrafts(_texts.library),
    onEndedBySystem: () =>
        _recover('The device ended the recording. It is saved.'),
  );
  late final AppLifecycleListener _lifecycle;
  late final Future<void> _opening;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _recorder.hide);
    _opening = _open();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _recorder.dispose();
    _finder.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    await attempt(
      context,
      _finder.load,
      onError: 'The recordings could not be opened.',
    );
    await _recover(_recovered);
    if (mounted) _texts.goOn().ignore();
  }

  Future<void> _recover(String message) async {
    if (mounted) await recoverRecording(context, _recorder, _texts, message);
  }

  Future<void> _record() async {
    if (!_recorder.isIdle) return closeEntries(context);
    if (!await askForMicrophone(context) || !mounted) return;
    await _opening;
    await _recover(_recovered);
    if (!mounted) return;
    closeEntries(context);
    await attempt(context, () async {
      await _recorder.start();
      _finder.clear();
    }, onError: 'The recording could not start.');
  }

  Future<void> _pause() async {
    if (_recorder.isRecording) return _recorder.pause();
    await attempt(
      context,
      _recorder.resume,
      onError: 'The recording could not go on.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return RecorderView(
      recorder: _recorder,
      finder: _finder,
      texts: _texts,
      actions: RecorderActions(
        onRecord: _record,
        onPause: _pause,
        onMark: _recorder.mark,
        onSave: () => saveRecording(context, _recorder, _texts),
        onDiscard: () => discardRecording(context, _recorder),
        onOpen: (recording) => openRecording(context, recording, texts: _texts),
      ),
    );
  }
}

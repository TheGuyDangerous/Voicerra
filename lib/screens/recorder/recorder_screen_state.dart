import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/screens/recorder/recording_texts.dart';
import 'package:voicerra/services/recordings/recording_drafts.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/recorder/recorder_controls.dart';
import 'package:voicerra/widgets/recorder/recorder_status.dart';
import 'package:voicerra/widgets/recorder/recorder_timer.dart';
import 'package:voicerra/widgets/recorder/recording_list.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

class RecorderScreenState extends State<RecorderScreen> {
  late final RecordingTexts _texts = widget.texts ?? RecordingTexts.instance;
  late final RecorderController _recorder = RecorderController(
    drafts: RecordingDrafts(_texts.library),
    onEndedBySystem: () =>
        _recoverDraft('The phone ended the recording. It is saved.'),
  );
  final PlayerController _player = PlayerController();
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _recorder.hide);
    _open();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    await attempt(
      context,
      _texts.library.load,
      onError: 'The recordings could not be opened.',
    );
    await _recoverDraft('An unsaved recording is back in the Recorder.');
    if (mounted) _texts.goOn().ignore();
  }

  Future<void> _recoverDraft(String message) async {
    if (!mounted) return;
    await attempt(context, () async {
      final recording = await _recorder.recoverDraft();
      if (recording == null) return;
      if (mounted) showMessage(context, message);
      _texts.write(recording).ignore();
    }, onError: 'Saving failed. The recording is kept for the next try.');
  }

  Future<void> _record() async {
    if (!await askForMicrophone(context) || !mounted) return;
    await attempt(context, () async {
      await _player.stop();
      await _recorder.start();
    }, onError: 'The recording could not start.');
  }

  Future<void> _save() async {
    final title = await showTitleSheet(
      context,
      heading: 'Save Recording',
      label: 'Name the recording',
    );
    if (title == null || !mounted) return;
    await attempt(context, () async {
      final recording = await _recorder.save(title);
      if (recording != null) _texts.write(recording).ignore();
    }, onError: 'The recording could not be saved.');
    await _recoverDraft('The recording was saved under its date.');
  }

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      title: 'Recorder',
      button: RecorderStatus(
        recorder: _recorder,
        onRecord: _record,
        onSave: _save,
      ),
      children: [
        RecorderTimer(stopWatch: _recorder.stopWatch),
        RecorderControls(recorder: _recorder, onRecord: _record, onSave: _save),
        RecordingList(texts: _texts, player: _player, recorder: _recorder),
      ],
    );
  }
}

import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/utils/recording_names.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/recorder/recorder_controls.dart';
import 'package:voicerra/widgets/recorder/recorder_status.dart';
import 'package:voicerra/widgets/recorder/recorder_timer.dart';
import 'package:voicerra/widgets/recorder/recording_list.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

class RecorderScreenState extends State<RecorderScreen> {
  late final RecorderController _recorder = RecorderController(
    onEndedBySystem: () =>
        _recoverDraft('The phone ended the recording. It is saved.'),
  );
  final PlayerController _player = PlayerController();
  late final AppLifecycleListener _lifecycle;
  List<File> _recordings = [];

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _recorder.pause);
    _recoverDraft('An unsaved recording is back in the Recorder.');
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  Future<void> _recoverDraft(String message) async {
    await attempt(context, () async {
      final isRecovered = await _recorder.recoverDraft();
      if (isRecovered && mounted) showMessage(context, message);
    }, onError: 'Saving failed. The recording is kept for the next try.');
    await _loadRecordings();
  }

  Future<void> _loadRecordings() async {
    final recordings = await const RecordingsService().list();
    if (mounted) setState(() => _recordings = recordings);
  }

  Future<void> _record() async {
    if (!await askForMicrophone(context) || !mounted) return;
    await attempt(context, () async {
      await _player.stop();
      await _recorder.start();
    }, onError: 'The recording could not start.');
    await _loadRecordings();
  }

  Future<void> _save() async {
    final title = await showTitleSheet(
      context,
      heading: 'Save Recording',
      label: 'Name the recording',
    );
    if (title == null || !mounted) return;
    await attempt(
      context,
      () => _recorder.save(recordingTitle(title, DateTime.now())),
      onError: 'The recording could not be saved.',
    );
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
        RecordingList(
          recordings: _recordings,
          player: _player,
          recorder: _recorder,
          onChanged: _loadRecordings,
        ),
      ],
    );
  }
}

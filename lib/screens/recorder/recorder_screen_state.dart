import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:voicerra/screens/recorder/player_controller.dart';
import 'package:voicerra/screens/recorder/recorder_controller.dart';
import 'package:voicerra/screens/recorder/recorder_screen.dart';
import 'package:voicerra/services/recordings_service.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/permissions.dart';
import 'package:voicerra/utils/recording_names.dart';
import 'package:voicerra/widgets/common/page_header.dart';
import 'package:voicerra/widgets/common/sliding_panel.dart';
import 'package:voicerra/widgets/recorder/recorder_controls.dart';
import 'package:voicerra/widgets/recorder/recorder_status.dart';
import 'package:voicerra/widgets/recorder/recorder_timer.dart';
import 'package:voicerra/widgets/recorder/recording_list.dart';
import 'package:voicerra/widgets/recorder/title_sheet.dart';

class RecorderScreenState extends State<RecorderScreen> {
  final RecorderController _recorder = RecorderController();
  final PlayerController _player = PlayerController();
  late final AppLifecycleListener _lifecycle;
  List<File> _recordings = [];

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _recorder.pause);
    _loadRecordings();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  Future<void> _loadRecordings() async {
    final recordings = await const RecordingsService().list();
    if (mounted) setState(() => _recordings = recordings);
  }

  Future<void> _record() async {
    if (!await askForMicrophone(context)) return;
    await _player.stop();
    try {
      await _recorder.start();
    } catch (_) {
      if (mounted) showMessage(context, 'The recording could not start.');
    }
  }

  Future<void> _save() async {
    final title = await showTitleSheet(
      context,
      heading: 'Save Recording',
      label: 'Name the recording',
    );
    if (title == null) return;
    await _recorder.save(recordingTitle(title, DateTime.now()));
    await _loadRecordings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SlidingPanel(
        body: Column(
          children: [
            PageHeader(
              title: 'Recorder',
              trailing: RecorderStatus(recorder: _recorder),
            ),
            RecorderTimer(stopWatch: _recorder.stopWatch),
            const Spacer(),
            RecorderControls(
              recorder: _recorder,
              onRecord: _record,
              onSave: _save,
            ),
            const Spacer(),
          ],
        ),
        children: [
          RecordingList(
            recordings: _recordings,
            player: _player,
            recorder: _recorder,
            onChanged: _loadRecordings,
          ),
        ],
      ),
    );
  }
}

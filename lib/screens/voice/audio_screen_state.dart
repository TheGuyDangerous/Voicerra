import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/screens/voice/audio_screen.dart';
import 'package:voicerra/services/voice/audio_export.dart';
import 'package:voicerra/services/voice/made_audio_store.dart';
import 'package:voicerra/utils/app_hidden.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/utils/share_file.dart';
import 'package:voicerra/widgets/made_audio/audio_actions.dart';
import 'package:voicerra/widgets/made_audio/audio_view.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';

class AudioScreenState extends State<AudioScreen> {
  late final AudioPlayerController _player = AudioPlayerController(
    widget.audio.length,
  );
  late final AppLifecycleListener _lifecycle;
  AudioFormat _format = AudioFormat.m4a;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: _player.pause);
    _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!Visibility.of(context)) _player.pause();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _player.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    await attempt(context, () async {
      await _player.load(widget.audio.path, start: widget.start);
      if (!mounted || isAppHidden || !Visibility.of(context)) return;
      if (widget.startsPlaying) await _player.toggle();
    }, onError: 'This audio could not be played.');
  }

  Future<void> _export(Future<void> Function(File file) use) => attempt(
    context,
    () async => use(await const AudioExport().make(widget.audio, _format)),
    onError: 'The file could not be made. Please try again.',
  );

  Future<void> _share() => _export(
    (file) => shareFile(
      context,
      file.path,
      title: widget.audio.title,
      mimeType: _format.mimeType,
    ),
  );

  Future<void> _save() => _export((file) async {
    final saved = await FilePicker.saveFile(
      fileName: const AudioExport().fileName(widget.audio, _format),
      bytes: await file.readAsBytes(),
      mimeType: _format.mimeType,
    );
    if (saved != null && mounted) showMessage(context, 'The file is saved.');
  });

  Future<void> _delete() async {
    if (!await confirmDelete(context) || !mounted) return;
    await attempt(context, () async {
      await _player.pause();
      await const MadeAudioStore().delete(widget.audio);
      if (mounted) Navigator.pop(context);
    }, onError: 'The audio could not be deleted.');
  }

  @override
  Widget build(BuildContext context) {
    return AudioView(
      audio: widget.audio,
      player: _player,
      format: _format,
      actions: AudioActions(
        onFormat: (format) => setState(() => _format = format),
        onShare: _share,
        onSave: _save,
        onDelete: _delete,
      ),
    );
  }
}

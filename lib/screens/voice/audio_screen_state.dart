import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/screens/voice/audio_screen.dart';
import 'package:voicerra/screens/voice/export_audio.dart';
import 'package:voicerra/screens/voice/made_audio_controller.dart';
import 'package:voicerra/utils/app_hidden.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/made_audio/audio_actions.dart';
import 'package:voicerra/widgets/made_audio/audio_view.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';
import 'package:voicerra/widgets/recording/trim_sheet.dart';

class AudioScreenState extends State<AudioScreen> {
  late final MadeAudioController _controller = MadeAudioController(
    widget.audio,
  );
  late final AppLifecycleListener _lifecycle;
  AudioFormat _format = AudioFormat.m4a;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: () => _controller.player.pause());
    _load();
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

  Future<void> _load() async {
    await attempt(context, () async {
      await _controller.open(start: widget.start);
      if (!mounted || isAppHidden || !Visibility.of(context)) return;
      if (widget.startsPlaying) await _controller.player.toggle();
    }, onError: 'This audio could not be played.');
  }

  Future<void> _trim() async {
    final part = await showTrimSheet(context, _controller.player);
    if (part == null || !mounted) return;
    await attempt(context, () async {
      await _controller.trim(part.$1, part.$2);
      await _controller.open();
    }, onError: 'The audio could not be trimmed.');
  }

  Future<void> _delete() async {
    if (!await confirmDelete(context) || !mounted) return;
    await attempt(context, () async {
      await _controller.delete();
      if (mounted) Navigator.pop(context);
    }, onError: 'The audio could not be deleted.');
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => AudioView(
        audio: _controller.audio,
        player: _controller.player,
        format: _format,
        actions: AudioActions(
          onFormat: (format) => setState(() => _format = format),
          onShare: () => shareAudio(context, _controller.audio, _format),
          onSave: () => saveAudio(context, _controller.audio, _format),
          onTrim: _trim,
          onDelete: _delete,
        ),
      ),
    );
  }
}

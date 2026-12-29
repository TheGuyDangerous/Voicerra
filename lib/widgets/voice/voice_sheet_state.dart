import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/models/voice_kind.dart';
import 'package:voicerra/screens/voice/hello_player.dart';
import 'package:voicerra/services/models/voice_models.dart';
import 'package:voicerra/utils/messages.dart';
import 'package:voicerra/widgets/common/app_sheet.dart';
import 'package:voicerra/widgets/models/model_sheet.dart';
import 'package:voicerra/widgets/recorder/delete_dialog.dart';
import 'package:voicerra/widgets/voice/add_voice.dart';
import 'package:voicerra/widgets/voice/voice_row.dart';
import 'package:voicerra/widgets/voice/voice_sheet.dart';

class VoiceSheetState extends State<VoiceSheet> {
  late final HelloPlayer _hello = HelloPlayer(widget.engine);

  @override
  void dispose() {
    _hello.dispose();
    super.dispose();
  }

  Future<void> _choose(Voice voice) async {
    Navigator.pop(context);
    await widget.choice.choose(voice);
  }

  void _addVoice() {
    Navigator.pop(context);
    widget.onOwnVoice();
  }

  Future<void> _hear(Voice voice) async {
    final kind = voice.isOwn ? VoiceKind.english : VoiceKind.ready;
    if (!await askForModel(context, voiceModels[kind]!, widget.downloads)) {
      return;
    }
    if (!mounted) return;
    await attempt(
      context,
      () => _hello.toggle(voice, kind),
      onError: 'This voice could not be played.',
    );
  }

  Future<void> _delete(Voice voice) async {
    if (!await confirmDelete(context) || !mounted) return;
    await attempt(
      context,
      () => widget.choice.delete(voice),
      onError: 'The voice could not be deleted.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        _hello,
        widget.choice,
        widget.engine.isWaiting,
      ]),
      builder: (context, _) => AppSheet(
        title: 'Read by',
        subtitle: widget.engine.isWaiting.value
            ? 'It plays as soon as other work is done.'
            : 'Tap play to hear a voice say hello.',
        children: [
          for (final voice in widget.choice.all)
            VoiceRow(
              voice: voice,
              isPicked: voice.id == widget.choice.value.id,
              isLoading: _hello.loadingId == voice.id,
              isPlaying: _hello.isPlaying(voice),
              onTap: () => _choose(voice),
              onHear: () => _hear(voice),
              onDelete: voice.isOwn ? () => _delete(voice) : null,
            ),
          AddVoice(onTap: _addVoice),
        ],
      ),
    );
  }
}

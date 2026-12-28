import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/audio_format.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/screens/voice/audio_player_controller.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/calm/sentence_line.dart';
import 'package:voicerra/widgets/common/page_frame.dart';
import 'package:voicerra/widgets/common/read_text.dart';
import 'package:voicerra/widgets/common/show_app_sheet.dart';
import 'package:voicerra/widgets/made_audio/audio_actions.dart';
import 'package:voicerra/widgets/made_audio/calm/audio_dock.dart';
import 'package:voicerra/widgets/made_audio/calm/format_sheet.dart';
import 'package:voicerra/widgets/made_audio/calm/player_button.dart';
import 'package:voicerra/widgets/made_audio/share_button.dart';
import 'package:voicerra/widgets/made_audio/trim_row.dart';

class CalmAudio extends StatelessWidget {
  final MadeAudio audio;
  final AudioPlayerController player;
  final AudioFormat format;
  final AudioActions actions;

  const CalmAudio({
    super.key,
    required this.audio,
    required this.player,
    required this.format,
    required this.actions,
  });

  void _chooseFormat(BuildContext context) => showAppSheet<void>(
    context,
    FormatSheet(audio: audio, format: format, actions: actions),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final length = formatTime(audio.length);

    return PageFrame(
      title: audio.title,
      button: ShareButton(onTap: actions.onShare),
      dock: AudioDock(
        player: player,
        last: PlayerButton(
          tooltip: 'Delete',
          alignment: Alignment.centerRight,
          onTap: actions.onDelete,
          child: const Icon(Iconsax.trash_copy, size: 24),
        ),
      ),
      children: [
        const SentenceLine(text: 'Save it as'),
        SentenceLine(text: format.label, onTap: () => _chooseFormat(context)),
        const SizedBox(height: 12),
        Text(
          'Read by ${audio.voiceName}, $length, '
          '${formatFileSize(audio.sizeAs(format))}.\n'
          'Marked as made by a machine.',
          style: theme.textTheme.bodyMedium,
        ),
        TrimRow(onTap: actions.onTrim),
        const SizedBox(height: 16),
        ListenableBuilder(
          listenable: player,
          builder: (context, _) => ReadText(
            text: audio.text,
            letters: audio.lettersReadAt(player.position),
            style: theme.textTheme.headlineMedium,
            restColor: theme.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}

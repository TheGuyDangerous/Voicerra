import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/made_audio.dart';
import 'package:voicerra/utils/format.dart';
import 'package:voicerra/widgets/common/by_look.dart';
import 'package:voicerra/widgets/common/calm/calm_row.dart';
import 'package:voicerra/widgets/common/studio/line_card.dart';
import 'package:voicerra/widgets/voice/voice_print.dart';

class MadeRow extends StatelessWidget {
  final MadeAudio audio;
  final VoidCallback onTap;
  final bool isOnSheet;

  const MadeRow({
    super.key,
    required this.audio,
    required this.onTap,
    this.isOnSheet = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final length = formatTime(audio.length);
    final day = formatRecordedAt(audio.madeAt, DateTime.now());

    return ByLook(
      calm: CalmRow(
        title: audio.title,
        subtitle: '${audio.voiceName}, $length',
        trailing: Text(day, style: theme.textTheme.bodySmall),
        onTap: onTap,
      ),
      studio: LineCard(
        leading: VoicePrint(id: audio.voiceId),
        title: audio.title,
        subtitle: '${audio.voiceName}, $length',
        color: isOnSheet ? theme.colorScheme.surfaceContainerHighest : null,
        trailing: Text(day, style: theme.textTheme.titleSmall),
        onTap: onTap,
      ),
    );
  }
}

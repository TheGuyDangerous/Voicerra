import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:voicerra/models/voice.dart';
import 'package:voicerra/widgets/common/studio/label_line.dart';
import 'package:voicerra/widgets/common/studio/studio_card.dart';
import 'package:voicerra/widgets/voice/voice_print.dart';

class VoiceCard extends StatelessWidget {
  final Voice voice;
  final VoidCallback onTap;

  const VoiceCard({super.key, required this.voice, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return StudioCard(
      onTap: onTap,
      child: Row(
        spacing: 16,
        children: [
          VoicePrint(id: voice.id, size: 64),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LabelLine(label: 'Read by', name: voice.name),
                Text(voice.about, style: theme.textTheme.titleSmall),
              ],
            ),
          ),
          Icon(
            Iconsax.arrow_down_1_copy,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
